# intern-feature-guide

<p align="center">
  <strong>让实习生与企业新人不再面对几十万行存量代码手足无措的 AI 带教 Skill</strong>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Standard-Agent%20Skills%20(SKILL.md)-blue" alt="Agent Skills Standard" />
  <img src="https://img.shields.io/badge/Agents-12%2B%20Supported-brightgreen" alt="Supported Agents" />
  <img src="https://img.shields.io/badge/Mode-Read--Only%20Gated%20Workflow-orange" alt="Gated Workflow" />
  <img src="https://img.shields.io/badge/Eval-4%20Real%20Repos%20Verified-purple" alt="Verified on 4 Real Repos" />
  <img src="https://img.shields.io/badge/License-MIT-lightgrey" alt="MIT License" />
</p>

---

## 为什么需要这个 Skill？

几乎每个新人刚进企业都会经历同一种无力感：**项目运行了很多年、目录上百个，根本看不懂全貌，接到一个看似简单的新需求却完全不知道从哪下手。**

问题的根源不是能力不够，而是还在用“学校从零写课程设计”的思路做企业开发：

- 在企业里，**90% 的日常需求不是从零设计架构**，而是在存量代码里**找对位置、按项目已有的规矩把功能安全加进去**。
- 没有人能看懂整个项目，也不需要看懂整个项目。AI 已经能帮我们读代码、追调用链、写单测，真正决定实习生能不能快速转正、写的代码靠不靠谱的，是三种能力：
  1. **定位能力（Locate）**：不迷失在海量文件里，精准找到相似功能在业务链路中的真实位置。
  2. **判断能力（Judge）**：能在 2–3 套能跑通的代码里，一眼看出事务边界、外部 I/O、并发竞态、幂等、老数据兼容和回滚隐患。
  3. **验证能力（Verify）**：先补基线测试，小步改动并做严格 Code Review，守住“自己讲不清每一行为什么这样写，就不提交”的底线。

**`intern-feature-guide`** 就是把这套方法论固化成**硬门禁、可渐进披露、跨全部主流 AI 编程工具**的工程带教 Skill。

---

## 双模式核心工作流

Skill 会根据你的提问自动路由到对应模式；即使需求刚来，也坚决 **在 Stage 1–4 保持绝对只读，不让你和 AI 抢跑改代码**：

```mermaid
flowchart LR
    U[实习生提问] --> R{意图识别}
    R -->|刚入职 / 看不懂项目| A[模式 A: 四层渐进导读]
    A --> A1[顶层全景 / 依赖图]
    A1 --> A2[大白话术语 + 核心模块]
    A2 --> A3[Top 5 入门文件 + 30分钟任务]
    R -->|接到新需求 / 准备改代码| B[模式 B: 6步强门禁落地]
    B --> S1[Stage 1: 边界追问与 PM 清单]
    S1 --> S2[Stage 2: 只读定位调用链与行号]
    S2 --> S3[Stage 3: 多方案 5 问对比与红线]
    S3 --> S4[Stage 4: Mentor 技术评审简报]
    S4 --> S5[Stage 5: 测试兜底与小步实现]
    S5 --> S6[Stage 6: 本地笔记沉淀]
```

### 模式 A：项目快速熟悉（4 层渐进导读）

专治“刚拉下代码库完全懵了”，严格控制单次阅读量在 **5 分钟可消化** 内：

- **超大仓防迷失机制**：遇到多子系统合集大仓时，**禁止 AI 一次扫完所有 `src/`**，强制先出顶层子系统依赖全景表 + Mermaid 架构图，让实习生先选定 **1 个目标子系统** 再深潜。
- **结构化新手地图**：每次必出 Mermaid 架构图（中文节点、标注“你在这里”）、术语大白话对照表（`术语（大白话解释）`）、核心模块 `⭐ 必看 / ⚪ 用到再看` 分级、严格 `<= 5` 个的阅读优先级文件清单（含耗时估算），以及 1 个 30 分钟内只读可验证的动手小任务。

### 模式 B：新需求安全落地（6 步强门禁 + 工程红线）

| 阶段 | 阶段目标 | 硬门禁（Gate）与核心产出 |
|---|---|---|
| **Stage 1** | 需求拆解与边界追问 | 从重复提交、空数据、权限范围、存量冲突、失败补偿 5 维度审计，套用 [PM 确认清单模板](./templates/pm-questions.md) 输出问题，**Gate 1 停机等 PM 确认** |
| **Stage 2** | 只读定位与调用链测绘 | 找最相似存量功能，输出 Mermaid 时序图与 **逐行核验过的文件路径/行号** 映射表，总结项目工程规矩（如事务位置、HTTP 日志 vs 业务审计、DB 模板开关），**Gate 2 要求亲自打开核对并跑通一次请求** |
| **Stage 3** | 多方案对比与工程判断 | 给出 2–3 套方案，用 **5 问判断表** 横向评估（写法一致性、最小范围、可回滚、老数据兼容、性能锁），逐条过 **6 大生产级红线**，**Gate 3 由实习生拍板选型** |
| **Stage 4** | 起草 Mentor 评审简报 | 套用 [Mentor 评审模板](./templates/mentor-proposal.md) 生成简明方案稿，附带拿不准的关键问题，确保每句都能自己讲清楚，**Gate 4 审批通过后才解锁改代码** |
| **Stage 5** | 小步实现与测试兜底 | 先为待改存量逻辑补基线测试 → 小步改并每步跑测试 → Diff 4 项审计 → AI 切换严格 Reviewer 审查并发/幂等/回滚 → **Gate 5 答出 4 问验收题再提交** |
| **Stage 6** | 本地知识沉淀 | 套用 [本地笔记模板](./templates/local-notes.md) 将项目潜规则写入 `CLAUDE.local.md` / `AGENTS.local.md` 或 `.git/info/exclude` 忽略文件，**检查 `git status` 确保不提交仓库** |

---

## 为什么这套红线检查能救命？（真实示例）

> **典型需求**：“审批通过后给用户发一条短信通知”

普通 AI 很容易直接把 `smsClient.send(...)` 写进审批通过的 `@Transactional` 方法里。功能能跑通、单测也能过，但上线隐藏两颗雷：
1. **数据不一致**：短信发出后，事务因后续逻辑或异常回滚了——数据库里审批没通过，用户却收到了“已通过”短信。
2. **连接池拖死**：短信网关响应慢，导致数据库事务一直不提交，高并发下直接打满数据库连接池。

`intern-feature-guide` 在 **Stage 3** 会强迫 AI 对比并拦截这种写法，引导给出基于项目技术栈的稳妥落地方案（参考 [engineering-guardrails.md](./references/engineering-guardrails.md)）：
- 若允许极低概率宕机丢失：使用事务提交后监听（Spring 4.2+ `@TransactionalEventListener` / 老版本 Spring `TransactionSynchronizationManager#afterCommit`）。
- 若要求强可靠投递：在同事务内写**本地待发送消息表（Outbox）** + 事务后异步触发 + 定时任务原子抢占（`WHERE status IN ('PENDING','FAIL')`）补偿重试 + **确定性业务幂等键**防重发。

---

## 全主流 Coding Agent 通用安装

本 Skill 遵循开放的 **Agent Skills（`SKILL.md`）标准**，一套资产包通用兼容当前主流 AI 编程工具。

### 方式一：通过 `skills` CLI 一键安装（推荐）

```bash
npx skills add izbw/intern-feature-guide
```

### 方式二：使用仓库自带的一键脚本安装（支持 `auto` 自动探测本机所有工具）

#### Windows (PowerShell 5.1+)

```powershell
git clone https://github.com/izbw/intern-feature-guide.git
cd intern-feature-guide

# 推荐：自动探测本机所有已安装的 Agent 工具并全局安装（默认）
.\install.ps1

# 安装到通用标准目录 ~/.agents/skills/ 或指定工具（如 cursor / claude / copilot / antigravity）
.\install.ps1 -Target universal -Scope global
.\install.ps1 -Target cursor -Scope global

# 仅安装到当前项目（写入 .agents/skills/，若存在 .claude 则同步）
.\install.ps1 -Target auto -Scope project -ProjectPath "D:\your\project"

# 预览将安装的目录（不写入）或卸载
.\install.ps1 -Target auto -DryRun
.\install.ps1 -Target auto -Uninstall
```

#### macOS / Linux (Bash)

```bash
git clone https://github.com/izbw/intern-feature-guide.git
cd intern-feature-guide
chmod +x install.sh

./install.sh                                          # 默认 auto 全局自动探测安装
./install.sh --target universal --scope global        # 安装到通用 ~/.agents/skills/
./install.sh --target claude --scope global           # 指定安装到 Claude Code
./install.sh --target auto --scope project --project-path /path/to/project
```

### 兼容工具与路径一览表

| Target 参数 | 适用工具 | 全局安装路径（`global`） | 项目安装路径（`project`） |
|---|---|---|---|
| `auto`（默认） | 自动探测本机已装工具 | 自动扫描已存在的各工具配置目录（无则回落 `~/.agents/skills/`） | `.agents/skills/`（含 `.claude` 时同步一份） |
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

---

## 开箱即用提示词模板

### 1. 刚进组熟悉项目（触发模式 A）

> “我是新来的实习生，刚拉下这个仓库完全不知道从哪看起。请用 `intern-feature-guide` 带我梳理全景架构，并告诉我最推荐先看哪 5 个文件。”

### 2. 接到新需求，先审边界不写代码（触发模式 B — Stage 1）

> “我接到一个新需求：【粘贴产品需求描述】。请用 `intern-feature-guide` 从 Stage 1 开始，列出模糊点和异常场景清单让我找 PM 确认，先不要改任何代码。”

### 3. 已和产品对齐，直接只读定位与方案对比（触发模式 B — Stage 2 & 3）

> “需求边界已经和 PM 确认好了：【附上确认结论】。请用 `intern-feature-guide` 跳过 Stage 1，直接进入 Stage 2 只读追踪最相似功能的调用链（精确到文件路径和行号），再进入 Stage 3 给出 2–3 套方案对比并在 Gate 3 停住等我拍板。”

---

## 项目资产结构

采用渐进式披露（Progressive Disclosure）设计，主控文件保持精炼，深度规则与模板按需读取，不浪费上下文窗口：

```text
intern-feature-guide/
├── SKILL.md                          # 主控路由、双模式规范与 6 步硬门禁
├── README.md                         # 项目介绍、工作流、安装与触发指南
├── LICENSE                           # MIT 开源协议
├── install.ps1                       # Windows PowerShell 5.1+ 全工具安装/卸载脚本
├── install.sh                        # macOS / Linux Bash 全工具安装/卸载脚本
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

## 真实项目实测与迭代记录

为避免“纸上谈兵的流程提纲”，本 Skill 已在 **4 个不同规模与技术栈的真实仓库**上完成只读端到端实测与反向调优（完整报告见 [eval-report.md](./evals/eval-report.md)）：

| 实测项目类型 | 验证模式 | 实测验证结果 |
|---|---|---|
| 轻量 Python MCP / CLI 工具仓 | Mode A | ✅ 精确识别双入口与 5 个带行号起步文件，针对小仓自适应裁剪无关检查项 |
| 企业级多模块 Java 分层后端（Spring + Hibernate） | Mode B (Stage 2–3) | ✅ 跨模块精准测绘调用链，直接揪出存量代码中异步长事务占用连接、先查后改并发与 NPE 隐患 |
| 企业级多子系统超大合集大仓（6 个串联工程） | Mode A | ✅ 严格零递归扫 `src/`，5 分钟输出顶层 Maven 依赖拓扑与入职文档清单，引导先选定 1 个子系统 |
| GitHub 高赞 Go 企业后台（`gin-vue-admin`） | Mode A + B 衔接 | ✅ 核验 25+ 处行号，识别出中间件非同事务审计、请求体截断、Redis 默认关闭等框架暗坑 |

并根据实测反馈完成了 **7 项工程调优**：包括 Mode A+B 同轮防过载裁剪、老版 Spring（`< 4.2`）事务回调兼容、Go/GORM `tx` 隔离红线、多实例定时任务原子抢占、跨模块 SPI 接口/DB 模板开关表检查，以及 Mermaid 跨渲染器语法加固。

---

## License

[MIT](./LICENSE)
