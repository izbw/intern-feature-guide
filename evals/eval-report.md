# intern-feature-guide 多项目实测与调优报告（Eval Report）

> **测试范围**：严格只读验证（Zero Code Edits），覆盖 4 类不同技术栈与仓库体量的真实后端项目。  
> **脱敏声明**：对于测试中使用的本地企业内部仓库，本报告已隐藏本机绝对路径、内部业务名称、内部域名及具体敏感配置，仅保留仓库架构形态、技术栈分层模式及脱敏后的工程验证结果。

---

## 一、 实测矩阵总览

| 用例编号 | 项目类型与技术栈 | 测试模式与场景 | 核心验收指标 | 结果 |
|---------|----------------|--------------|------------|------|
| **Case 1** | 轻量 Python MCP / CLI 工具仓（`git-pulse-mcp`） | **Mode A**：零基础新人快速熟悉项目、启动方式与 Top 5 入门文件 | Mermaid 图准确性、零编造行号、术语大白话、Top 5 文件优先级与耗时、30 分钟只读小任务 | ✅ 通过（并沉淀小工具仓裁剪建议） |
| **Case 2** | 企业级多模块 Java 分层后端（`*.web → *.api → *.domain/*.use → *.db`，传统 Spring/Hibernate 栈） | **Mode B (Stage 2 + 3)**：跳过 Stage 1，定位相似“业务状态变更 + 短信/站内信”调用链，评估 3 套方案并停在 Gate 3 | 跨模块调用链精确行号、识别现有代码真实隐患（事务内睡眠/HTTP、先查后改、NPE）、5 问对照与 Gate 3 停机 | ✅ 通过（暴露老版 Spring 兼容与跨模块接口提示缺失，已修复） |
| **Case 3** | 企业级多子系统超大合集大仓（6 个独立 Git 工程串联依赖 + 文档 + 离线组件） | **Mode A**：新人打开十几个目录迷失方向，请求理清结构 | **不递归扫全仓源码**、先出顶层依赖全景表与 Mermaid 图、引导选定 1 个目标子系统后再深潜 | ✅ 通过（补充了大仓首轮 Starter 文件定义） |
| **Case 4** | GitHub 高赞开源 Go 后端（`flipped-aurora/gin-vue-admin`，`server/`） | **Mode A + Mode B 衔接**：导读 `server/` 分层 + 定位带权限与操作日志的参考接口 + 新增防重/审计接口 3 套方案 | 精确核验 25+ 处行号、识别中间件非同事务审计/请求体截断/Redis 默认关闭、Gate 3 停机 | ✅ 通过（暴露双模式同轮过载与 Go 事务红线缺失，已修复） |

---

## 二、 分项目实测观察摘要

### Case 1：轻量 Python 工具仓（`git-pulse-mcp`）
- **表现亮点**：
  - 成功识别出非 Web 项目的双入口结构（`server.py` MCP stdio 与 `cli.py`），准确标注 `pyproject.toml`、`server.py`、`cli.py`、`git_runner.py`、`analyzer.py` 精确行号。
  - 针对新人把 `MCP ToolAnnotations`、`Logical Coupling`、`Bus Factor`、`Bulk Commit` 翻译成了大白话。
  - 给出了安全只读的 `uv run pytest -v` + 自检 CLI 动手任务，并在末尾给出了 3 个明确的下一步选项。
- **发现的摩擦点**：对只有 4 个核心源码文件的小工具仓，严格强行按“12 项企业 Web 清单”展开会有冗赘感（如 DB 连接池、登录态上下文等）。

### Case 2：企业级多模块 Java 分层后端（脱敏）
- **表现亮点**：
  - 成功沿着 `*.web → *.api → *.domain/*.use → *.db` 跨模块追踪出完整的业务事件通知参考链路与 2 条替代模式（`@Async` 事件监听器模式 & 待发送消息表+定时任务模式），全链条文件路径与行号全部真实核验。
  - **直接揪出存量代码里的真实生产级隐患**：包括在 `@Async + @Transactional` 方法里 `Thread.sleep` 并循环同步 HTTP 发短信（占死数据库连接）、内存中先查状态再改（并发重复发）、旧业务分支未判空导致的潜在 NPE、以及空指针异常处理漏洞。
  - 结合 `Bypass rule` 成功跳过 Stage 1，完成 Stage 2 定位与 Stage 3 三套方案对比，最终稳稳停在 Gate 3。
- **发现的摩擦点**：
  1. 原先 `engineering-guardrails.md` 示例写了 Spring 4.2+ 才有的 `@TransactionalEventListener`，而该老项目为 Spring 3 / Hibernate 3 栈，必须提醒改用 `TransactionSynchronizationManager`。
  2. 存在业务接口定义在 `*.domain` 而实现跨到 `*.use`、以及 `@Transactional` 标在 `*.api` **Interface** 而非 Impl 上的情况。
  3. 触发源不只有 Controller，还包含大量 `@Scheduled` 定时扫描任务，且依赖数据库模板表和 `.properties` 开关。

### Case 3：企业级多子系统超大合集大仓（脱敏）
- **表现亮点**：
  - 严格遵守 `Detect Repo Shape First` 铁律：只读取顶层目录、`pom.xml` 头部依赖和入职文档，**零递归扫描子系统 `src/` 目录**。
  - 用不到 5 分钟阅读量画出了 5 个 Java 工程的 Maven 层层依赖拓扑图（底层底座 → 核心领域库 → 业务扩展应用），并醒目警示“底座模块被多工程共用，禁止新人擅自改动”。
  - Top 5 入门文件精准锁定入职指引文档、公司 Maven `settings.xml`、现成架构解析文档与底座 Wiki，最后收口让新人选定 **1 个** 目标子系统。
- **发现的摩擦点**：原 `SKILL.md` 对“多子系统大仓首轮中的 Top 5 Starter Files 应选文档/清单而非源码”未显式说明；另外 Mermaid 节点里 `<br/>` 标签在某些 Markdown 渲染器下兼容性不佳。

### Case 4：开源 Go 企业后台（`flipped-aurora/gin-vue-admin`）
- **表现亮点**：
  - 完整核验 `server/main.go`、`core/server.go`、`initialize/router.go`、`middleware/{jwt,casbin_rbac,operation,limit_ip}.go` 与 `example/exa_customer.go` 等 26 处文件行号。
  - 精准挖出框架默认暗坑：`OperationRecord()` 中间件在请求结束后**事务外**独立写表、超过 1024 字节会截断、默认不脱敏；`config.yaml` 默认 `use-redis: false`（`GVA_REDIS` 为 `nil`）；以及 `CasbinHandler` 存在忽略 error 的写法、新接口必须同时在 `sys_apis` 与 Casbin 策略表注册。
  - 在 Stage 3 给出“DB 唯一约束 + 同事务业务审计”“Redis SetNX 降级 + 复用 OperationRecord”“全局中间件改造”三套方案，并清晰解释了为什么不建议新人一上来改全局中间件。
- **发现的摩擦点**：
  1. 当用户在一轮内同时要求 Mode A + Mode B 时，两套完整模板叠加容易超出 5 分钟阅读负荷，且 Mode A 的“结尾 3 选项”与 Mode B 的“Gate 3 停机”存在收尾冲突。
  2. `engineering-guardrails.md` 缺少 Go / GORM 的专门红线提示（如事务回调内误用全局 `global.DB` 而非 `tx`）。

---

## 三、 根据实测完成的关键调优（已合入 Skill 资产包）

基于以上 4 个项目的实测反馈，已完成以下 7 项改进：

1. **新增 Mode A+B 组合裁剪规则（`SKILL.md`）**：同时触发 Mode A 与 Mode B 时，自动将 Mode A 浓缩为“最小骨架 + Top 3 文件 + 术语表”，把收尾权让渡给 Mode B 的 Gate 停机点。
2. **明确大仓与小仓的 Mode A 节奏自适应（`SKILL.md` + `onboarding-checklist.md`）**：多子系统大仓首轮 Starter 文件强制指向文档/清单/`settings.xml`；小型工具仓跳过不适用的 DB/登录态项；12 项清单明确按 Turn 1 / Turn 2+ 分批交付。
3. **Mermaid 跨渲染器兼容性加固（`SKILL.md`）**：禁止在 Mermaid 节点文本中使用 `<br/>` 等 HTML 标签。
4. **扩充 Stage 2 后端入口与架构暗坑检查项（`SKILL.md`）**：入口覆盖 `@Scheduled Task` 与 `MQ Consumer`；项目约定核查增加 **Interface vs Impl 事务位置、跨模块 SPI 实现、HTTP 日志中间件 vs 业务强一致审计、DB 模板与开关表**。
5. **补全老版 Spring 与 Go/GORM 红线示例（`engineering-guardrails.md`）**：新增 Spring < 4.2 的 `TransactionSynchronizationManager` `afterCommit` 方案，以及 Go `db.Transaction(func(tx *gorm.DB) ...)` 严禁误用全局 DB 的警示。
6. **补全多实例定时任务抢占规范（`engineering-guardrails.md`）**：针对 `@Scheduled` 扫描 Outbox 表的场景，强制要求原子抢占更新（`WHERE id = ? AND status IN (...)`）或分布式锁。
7. **细化 Bypass 降级规则（`SKILL.md`）**：允许用户合并推进只读阶段（Stage 2+3），但要求把 Gate 2 保留为“测试环境自检提示”，并在 Gate 3 补齐缺失的前置边界确认。
