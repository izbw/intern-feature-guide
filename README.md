<div align="center">

# intern-feature-guide

**刚进企业面对几十万行存量代码无从下手？让 AI 像资深带教 Mentor 一样，带实习生看懂项目、找对位置、写对代码、守住生产红线。**

<p>
  <a href="https://agentskills.io/"><img src="https://img.shields.io/badge/Standard-Agent%20Skills-blue" alt="Agent Skills Standard" /></a>
  <img src="https://img.shields.io/badge/Agents-12%2B%20Coding%20Agents-brightgreen" alt="12+ Coding Agents" />
  <img src="https://img.shields.io/badge/Workflow-Read--Only%20Gated-orange" alt="Read-Only Gated Workflow" />
  <img src="https://img.shields.io/badge/Evals-4%20Real%20Repos%20Tested-purple" alt="4 Real Repos Tested" />
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-MIT-lightgrey" alt="MIT License" /></a>
</p>

[痛点与理念](#为什么需要这个-skill) · [它是怎么工作的](#它是怎么工作的) · [效果预览](#真实效果预览) · [快速安装](#快速安装通用兼容-12-主流工具) · [开箱提示词](#开箱即用提示词) · [实测报告](./evals/eval-report.md)

</div>

---

## 为什么需要这个 Skill？

几乎每个新人刚进企业都会经历同样的崩溃时刻——原因不是能力不够，而是还在用**学校从零写课程设计**的思路做企业开发：

<table>
<tr>
<td width="50%">

### 😵 刚入职：项目太大看不懂

| 常见困境 | 真实内心活动 |
|:---|:---|
| 几十个目录 / 多个子系统 | 打开仓库直接蒙圈，不知道先看哪 |
| 分层嵌套（api / domain / db / use） | 看懂单个文件，却拼不出请求全貌 |
| 没有完整新人文档 | 怕问太基础的问题被嫌弃 |

</td>
<td width="50%">

### 💥 接需求：代码能跑却埋雷

| 常见困境 | 真实隐患 |
|:---|:---|
| AI 直接帮你写完代码 | 测试能过，但把发短信写进了数据库事务里 |
| 不清楚项目已有规矩 | 自己造轮子、漏改联动枚举或配置表 |
| 出问题说不清为什么这样写 | 被 Mentor / Code Review 追问当场卡壳 |

</td>
</tr>
</table>

> **核心理念**：企业开发里，90% 的需求不是从零设计，而是**在已有代码里找到正确位置，按项目已有的规矩把功能安全加进去**。没有人能看懂整个项目，AI 已经能帮你读代码、追调用链和写测试；真正决定你工程水平的，是这三种能力：
>
> 1. **定位能力（Locate）**：不溺死在文件海里，精准找出最相似功能的完整调用链。
> 2. **判断能力（Judge）**：能在 2–3 套能跑通的实现里，看出事务边界、并发竞态、幂等、老数据兼容与回滚隐患。
> 3. **验证能力（Verify）**：先补基线测试再小步改代码，**讲不清楚 AI 写的每一行为什么这样写，就绝不提交**。

---

## 它是怎么工作的？

普通的 AI 助手一接到需求就迫不及待开始改代码。`intern-feature-guide` 会**强行拉住 AI 的手**——先判断你的意图，如果是新需求，**Stage 1–4 绝对只读、绝不改业务代码**，每个 Gate 都等你确认后再放行：

```mermaid
flowchart LR
    U[实习生提问] --> R{识别场景}
    R -->|刚入职 / 看不懂代码| A[模式 A: 四层渐进导读]
    A --> A1[顶层子系统地图]
    A1 --> A2[大白话术语 + 模块分级]
    A2 --> A3[Top 5 入门文件 + 30分钟任务]
    R -->|接到新需求 / 准备开发| B[模式 B: 6步强门禁落地]
    B --> S1[Stage 1: 边界追问 + PM清单]
    S1 --> S2[Stage 2: 只读定位调用链]
    S2 --> S3[Stage 3: 2-3方案 + 5问红线]
    S3 --> S4[Stage 4: Mentor评审简报]
    S4 --> S5[Stage 5: 测试兜底 + 小步改]
    S5 --> S6[Stage 6: 本地笔记沉淀]
```

<details>
<summary><strong>展开查看双模式完整阶段说明（Mode A + Mode B Stage 1–6）</strong></summary>

### 模式 A：项目快速熟悉（4 层渐进导读）
按「鸟瞰层 → 业务层 → 模块层 → 代码层」推进，单轮回答控制在 **5 分钟可消化** 内：
- **多子系统大仓防迷失**：检测到多个独立子工程时，**禁止 AI 递归扫全仓源码**，先出顶层依赖拓扑与文档清单，让你选定 **1 个目标子系统** 再深潜。
- **结构化新手地图**：每次必出 Mermaid 架构图（标注“你在这里”）、`术语（大白话）` 表、核心模块 `⭐ 必看 / ⚪ 用到再看` 分级、`<= 5` 个入门文件清单（含耗时），以及 1 个 30 分钟可验证的只读小任务。

### 模式 B：新需求安全落地（6 步强门禁）
1. **Stage 1 — 需求拆解与边界追问**：从重复提交、空值/老数据、权限、存量冲突、失败补偿 5 维度生成 [PM 确认清单](./templates/pm-questions.md)。**Gate 1 停机等确认。**
2. **Stage 2 — 只读定位与调用链测绘**：找最相似存量功能，输出 Mermaid 时序图与**经实际核验的文件路径及行号**，梳理项目约定（事务放 Interface 还是 Impl、HTTP 日志与业务审计是否同事务、DB 模板/开关表）。**Gate 2 要求你亲自打开文件并在测试环境跑通一次请求。**
3. **Stage 3 — 多方案对比与工程判断**：输出 2–3 套方案、**5 问判断表**（一致性/最小范围/可回滚/老数据兼容/性能锁），并逐条核查 [6 大生产级工程红线](./references/engineering-guardrails.md)。**Gate 3 由你拍板选型。**
4. **Stage 4 — 起草 Mentor 评审简报**：生成可直接发给导师的 [评审简报](./templates/mentor-proposal.md)，附带仍拿不准的问题，确保每句都能讲清。**Gate 4 审批后才解锁写代码。**
5. **Stage 5 — 小步实现与测试兜底**：先补存量基线测试 → 小步改并步步跑测试 → Diff 4 项审计 → AI 切换严格 Reviewer 查并发/幂等/回滚（详见 [Code Review 手册](./references/code-review-playbook.md)） → **Gate 5 答出“讲清每一行”4 问验收题再提交。**
6. **Stage 6 — 本地知识沉淀**：将联动改动点、统一工具类、高危表负责人写入 `CLAUDE.local.md` / `AGENTS.local.md` 或 `.git/info/exclude` 忽略的 [本地笔记](./templates/local-notes.md)，**核对 `git status` 不提交到仓库。**

</details>

---

## 真实效果预览

### 场景 1：拦截“能跑通但上线必炸”的常见陷阱（Stage 3）

当需求是 **“审批通过后给用户发一条短信通知”** 时，普通 AI 往往直接把 `smsClient.send(...)` 写进 `@Transactional` 事务里；而本 Skill 会在 Stage 3 强行亮红灯并给出对比方案：

| 对比维度 | ❌ 事务内直接发短信（普通 AI 写法） | ✅ 事务提交后监听（非强一致场景） | ✅ 本地消息表 Outbox + 定时补偿（核心业务推荐） |
|---|---|---|---|
| **后半段异常回滚** | 数据库没通过，用户却收到“已通过”短信 | 主业务不回滚；极少数宕机可能丢通知 | 同事务落待发记录，**绝对不丢不错发** |
| **短信接口响应慢** | 长事务占死数据库连接池，高并发雪崩 | 主事务瞬间提交释放连接 | 异步离线重试，主链路零阻塞 |
| **多实例 / 重试防重** | 无防重，连点或重试直接发多条 | 需传确定性业务幂等键 | `biz_key` 唯一索引 + 原子抢占更新（`WHERE status='PENDING'`） |

### 场景 2：面对十几个子系统的企业超大仓（Mode A）

```text
❌ 普通 AI：直接遍历所有子目录，一口气输出几千行无关类说明，越看越蒙。
✅ intern-feature-guide：
   1. 仅读取顶层目录与 pom/manifest，识别出 6 个子工程的 Maven 依赖拓扑（底座 → 核心库 → 应用层）
   2. 醒目标注哪些是“全仓共享底座，新人严禁擅改”
   3. 给出 5 份入职必看文档/配置清单（预计 35 分钟），最后请你只选 1 个子系统进入深潜
```

---

## 什么时候应该用它？

- **刚入职 / 接手陌生仓库**：“不知道这个项目怎么跑起来的”“文件夹太多不知道先看哪 5 个文件”
- **刚拿到需求 / PRD**：“帮我先把模糊点和异常边界挑出来去问产品”“先别写代码，带我摸清最相似的已有实现”
- **准备找 Mentor 评审 / 提交 PR 前**：“帮我对比几种方案的风险”“帮我做一次并发/幂等视角的严格 Code Review”

---

## 快速安装（通用兼容 12+ 主流工具）

本 Skill 遵循开放的 [Agent Skills](https://agentskills.io/) 标准，一套资产包通用支持 Antigravity、Claude Code、Codex、Cursor、Windsurf、GitHub Copilot、Gemini CLI、Trae、OpenCode、Cline、Roo Code。

### 方式一：通过 `skills` CLI 一键安装（推荐）

```bash
# 交互式选择要安装到的 Coding Agent（可加 -g 全局安装）
npx skills add izbw/intern-feature-guide
```

### 方式二：通过仓库脚本安装（支持 `auto` 自动探测本机工具）

**Windows (PowerShell 5.1+)**

```powershell
git clone https://github.com/izbw/intern-feature-guide.git
cd intern-feature-guide

.\install.ps1                                          # 默认 auto：自动探测本机已装的全部 Agent 并安装
.\install.ps1 -Target universal -Scope global          # 安装到通用标准目录 ~/.agents/skills/
.\install.ps1 -Target auto -Scope project -ProjectPath "D:\your\project"  # 安装到单个项目 .agents/skills/
.\install.ps1 -Target auto -DryRun                     # 预览安装路径（不实际写入）
```

**macOS / Linux (Bash)**

```bash
git clone https://github.com/izbw/intern-feature-guide.git
cd intern-feature-guide

./install.sh                                           # 默认 auto：自动探测本机已装工具全局安装
./install.sh --target universal --scope global         # 安装到通用 ~/.agents/skills/
./install.sh --target cursor --scope global            # 指定单个工具（也支持 claude / copilot / trae 等）
```

<details>
<summary><strong>展开查看全部 12+ 工具的路径兼容映射表</strong></summary>

| Target 参数 | 适用工具 | 全局安装路径（`global`） | 项目安装路径（`project`） |
|---|---|---|---|
| `auto`（默认） | 自动探测本机已装工具 | 扫描本机已有的各工具配置目录（无则 `~/.agents/skills/`） | `.agents/skills/`（含 `.claude` 时同步一份） |
| `universal` | 开放标准通用目录 | `~/.agents/skills/` | `.agents/skills/` |
| `antigravity` | Antigravity | `~/.gemini/config/skills/` | `.agents/skills/` |
| `claude` | Claude Code | `~/.claude/skills/` | `.claude/skills/` |
| `codex` | OpenAI Codex | `~/.codex/skills/` | `.agents/skills/` |
| `cursor` | Cursor | `~/.cursor/skills/` | `.cursor/skills/` |
| `windsurf` | Windsurf | `~/.windsurf/skills/` | `.windsurf/skills/` |
| `copilot` | GitHub Copilot (VS Code) | `~/.copilot/skills/` | `.github/skills/` |
| `gemini` | Gemini CLI | `~/.gemini/skills/` | `.gemini/skills/` |
| `trae` | Trae | `~/.trae/skills/` | `.trae/skills/` |
| `opencode` | OpenCode | `~/.opencode/skills/` | `.opencode/skills/` |
| `cline` / `roo` | Cline / Roo Code | `~/.cline/skills/` / `~/.roo/skills/` | `.cline/skills/` / `.roo/skills/` |

</details>

---

## 开箱即用提示词

```text
💬 入门熟悉项目（Mode A）：
"我是新来的实习生，刚拉下这个仓库完全不知道从哪看起。请用 intern-feature-guide 带我梳理全景架构，并告诉我最推荐先看哪 5 个文件。"

💬 需求来了先审边界（Mode B — Stage 1）：
"我接到一个新需求：【粘贴产品需求】。请用 intern-feature-guide 从 Stage 1 开始，列出模糊点和异常场景清单让我找 PM 确认，先不要改任何代码。"

💬 已确认边界，直接定位与选型（Mode B — Stage 2 & 3）：
"需求边界已经和 PM 确认好了：【附上结论】。请用 intern-feature-guide 跳过 Stage 1，只读追踪最相似功能的调用链（精确到文件路径和行号），并给出 Stage 3 的 2–3 套方案对比，在 Gate 3 停住等我拍板。"
```

---

## 目录结构

采用渐进式披露（Progressive Disclosure）组织，主控 `SKILL.md` 仅百余行，深度红线与模板按需读取：

```text
intern-feature-guide/
├── SKILL.md                          # 主控路由、双模式规范与 6 步硬门禁
├── README.md                         # 项目介绍、效果对比、安装与触发指南
├── LICENSE                           # MIT 开源协议
├── install.ps1 / install.sh          # 全主流 Agent 自动探测一键安装/卸载脚本
├── references/                       # 按需加载深度工程知识库
│   ├── onboarding-checklist.md       # 12 项导读清单 + 5 类企业仓策略 + 术语大白话
│   ├── engineering-guardrails.md     # 5 问对比框架 + 6 大生产红线（Java/Go/前端正反例）
│   └── code-review-playbook.md       # Diff 4 项审计 + 严格 Reviewer 5 问 + 提交前验收题
├── templates/                        # 实习生可直接复制交付的文档模板
│   ├── pm-questions.md               # 发给 PM 的边界与异常确认清单
│   ├── mentor-proposal.md            # 发给 Mentor 的技术评审简报
│   └── local-notes.md                # 不进仓库的个人本地项目笔记模板
└── evals/                            # 真实仓库只读实测与调优留档
    └── eval-report.md                # 跨技术栈 4 类真实仓库实测验收报告
```

---

## 多项目实测战绩

为确保不是“纸上谈兵的空架子”，本 Skill 已在 **4 类不同技术栈与体量的真实仓库**上完成只读端到端实测与 7 项反向调优（详见 [eval-report.md](./evals/eval-report.md)）：

| 实测仓库类型 | 实测模式 | 验证亮点 |
|---|---|---|
| 轻量 Python MCP / CLI 工具仓 | Mode A | ✅ 精确识别双入口与 5 个带行号起步文件，针对小仓自适应裁剪无关检查项 |
| 企业级多模块 Java 后端（Spring + Hibernate） | Mode B (Stage 2–3) | ✅ 跨模块追踪完整调用链，直接揪出存量代码异步长事务占连接、先查后改并发与 NPE 隐患 |
| 企业级多子系统超大合集仓（6 工程串联） | Mode A | ✅ 零递归扫描 `src/`，5 分钟输出顶层 Maven 依赖拓扑，引导先选定 1 个子系统深潜 |
| GitHub 高赞 Go 开源后台（`gin-vue-admin`） | Mode A + B 衔接 | ✅ 核验 25+ 处行号，挖出中间件非同事务审计、请求体截断、Redis 默认关闭等框架暗坑 |

---

## License

[MIT](./LICENSE)
