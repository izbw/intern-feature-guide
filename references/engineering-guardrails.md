# 工程判断红线与方案对比指南（Engineering Guardrails）

本指南用于 **模式 B — Stage 3（多方案对比与工程判断）**。核心目的不是“写出能跑的代码”，而是避免实习生写出“测试能过、上线就爆”的隐患代码。

---

## 一、5 问方案对比框架（Stage 3 必用表）

给出 2–3 套候选方案后，必须使用下面 5 个维度横向对比：

| 评估维度 | 方案 A | 方案 B | 方案 C（如有） |
|---------|--------|--------|---------------|
| **1. 与项目现有写法是否一致？**（沿用已有模式还是另起炉灶） | | | |
| **2. 改动范围是否最小？**（影响几个模块/公共类/表） | | | |
| **3. 出问题能否安全回滚？**（代码回退、开关降级、数据可逆） | | | |
| **4. 老数据/存量请求是否兼容？**（历史空字段、旧状态枚举、旧版本调用方） | | | |
| **5. 性能与锁/连接占用如何？**（慢 I/O、循环查库 N+1、长事务、大表扫描） | | | |

---

## 二、6 大生产级工程红线（带正反例）

### 红线 1：事务边界与外部调用（高频致命坑）

**典型场景**：审批通过后发短信 / 推消息 / 调第三方 HTTP/RPC 接口。

- ❌ **危险写法（事务内直接调外部 I/O）**：
  ```java
  @Transactional(rollbackFor = Exception.class)
  public void approve(Long orderId) {
      orderMapper.updateStatus(orderId, APPROVED);
      smsClient.sendApprovedSms(orderId); // 隐患1：后续异常回滚时短信收不回；隐患2：短信慢拖死数据库连接池
      auditLogMapper.insert(...);         // 若这里抛异常，数据库回滚但短信已发出！
  }
  ```
- ✅ **稳妥写法 A（事务提交后监听 — 适合允许极少数极端宕机丢失的非强一致通知）**：
  ```java
  @Transactional(rollbackFor = Exception.class)
  public void approve(Long orderId) {
      orderMapper.updateStatus(orderId, APPROVED);
      eventPublisher.publishEvent(new OrderApprovedEvent(orderId));
  }

  // Spring 4.2+ 推荐：
  @TransactionalEventListener(phase = TransactionPhase.AFTER_COMMIT)
  public void onApproved(OrderApprovedEvent event) {
      // 事务提交成功后才执行，并传入业务幂等键避免重试重复发送
      smsClient.send(event.getOrderId(), "APPROVE_" + event.getOrderId());
  }
  ```
  - *老版本 Spring（< 4.2）兼容提醒*：如果项目还在用 Spring 3.x / 老式 XML + Hibernate，没有 `@TransactionalEventListener`，改用 `TransactionSynchronizationManager.registerSynchronization(new TransactionSynchronizationAdapter() { @Override public void afterCommit() { ... } })`。
  - *审计日志区分提醒*：不少框架（如 Gin/Spring 全局中间件）自带的请求操作日志是在接口返回前后**事务外**落库的，不能把它等同于“与业务同生共死的业务审计日志”；强合规审计必须在同一个 DB 事务内写入。
  - *Go / GORM 事务红线*：在 `db.Transaction(func(tx *gorm.DB) error { ... })` 内必须全部使用传入的 **`tx`**，严禁误用全局 `global.DB`（会脱离事务）；在事务外开 goroutine 异步处理时，必须加 `defer recover()`、记录错误日志，且不要直接复用会随 HTTP 请求结束而取消的 `ctx`。
- ✅ **稳妥写法 B（本地消息表 / Outbox + 后台重试 + 幂等键 — 适合核心业务强可靠通知）**：
  1. 在同一个 `@Transactional` 内，更新业务表状态 + 插入一条 `local_message` 待发送记录（带唯一业务单号 `biz_key`）。
  2. 事务提交后触发异步发送（或由定时任务扫描 `PENDING` 记录补偿发送）。
  3. 失败按退避策略重试，超过上限告警人工介入；下游凭 `biz_key` 去重，确保不重不漏。

### 红线 2：并发竞争与状态机“先查后改”

- ❌ **危险写法**：先 `select status`，在内存里判断 `if (status == PENDING)`，再 `update set status = APPROVED where id = ?`。两个请求并发进来都会校验通过，重复审批/重复扣款。
- ✅ **稳妥写法**：把前置状态条件写进数据库原子更新（CAS）：
  ```sql
  UPDATE t_order
  SET status = 'APPROVED', version = version + 1
  WHERE id = #{id} AND status = 'PENDING';
  ```
  检查影响行数 `affectedRows == 1`，为 `0` 则说明已被他人处理，直接返回明确提示，不发后续通知。
- **多实例定时任务抢占**：若由 `@Scheduled` / Cron 扫描待发送表（Outbox）发通知，禁止“全表查出来循环直接发”；发前必须做原子抢占更新（`UPDATE t_outbox SET status = 'SENDING' WHERE id = ? AND status IN ('PENDING', 'FAIL')` 并校验 `affectedRows == 1`）或加分布式锁，防止多台机器同时发出两份。

### 红线 3：幂等性与重复提交

- **前端双击 / 网关超时重试 / MQ 重复投递** 都会让同一个请求进来多次。
- 必须核查：
  1. 新增记录是否有 **数据库唯一索引**（如 `(biz_type, biz_no)`）兜底？
  2. 状态流转是否只允许合法前置状态进入？
  3. 外部通知/回调接口是否携带 **业务幂等键**（不能用每次重新生成的 UUID，必须由业务单号+动作类型确定性拼接）？

### 红线 4：老数据兼容与可回滚性

- 新增表字段优先设为 **可空** 或带安全默认值；读取时做好 `null` 兜底，不能假设线上存量几百万条老数据都有这个值。
- 新增枚举/类型时，检查项目里所有 `switch / if-else` 分支、定时任务、报表导出、权限校验是否会因为出现未知新枚举而报错或漏掉。
- **配置表与开关联动**：如果项目依赖数据库模板表（如短信模板表）、字典表或全局配置开关（`.properties` / 配置中心），必须在方案和上线步骤中明确“先配数据与开关，再走流量”，否则测试/线上环境必报“类型不存在”。
- 高风险改动优先思考：**能不能加配置开关 / 灰度名单？一旦回滚会不会留下脏数据？**

### 红线 5：异常处理与可观测性

- 严禁写空 `catch (Exception e) {}` 吞掉异常，导致线上静默失败、完全无法排查。
- 关键状态变更和外部调用失败必须打印包含 **业务单号/主键 ID** 的结构化日志（同时注意脱敏：不打印密码、Token、完整身份证/手机号）。
- 异步线程（`@Async` / 线程池 / goroutine）里的异常不会抛回主线程，必须在任务内部显式捕获记录或更新失败状态。

### 红线 6：前端 / 客户端对照红线

- **防重复提交**：提交按钮必须有 loading 锁，并在 `finally` 中安全释放；避免接口报错后按钮永久锁死。
- **竞态条件（Race Condition）**：搜索/切换 Tab 快速触发多次请求时，旧请求晚返回覆盖新数据（需使用请求取消 `AbortController` 或序列号校验）。
- **状态一致与回滚**：乐观更新失败时必须回滚 UI 状态并提示用户；分页/筛选参数变更时重置页码到第 1 页。
