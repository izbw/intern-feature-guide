<div align="center">

# intern-feature-guide

**让刚进企业的实习生和新人，不再对着几十万行老代码发懵——像有位资深导师在旁边手把手带你认路、定方案、避大坑、稳稳上线。**

<p>
  <a href="https://agentskills.io/"><img src="https://img.shields.io/badge/Standard-Agent%20Skills-blue" alt="Agent Skills Standard" /></a>
  <img src="https://img.shields.io/badge/Agents-12%2B%20Coding%20Agents-brightgreen" alt="12+ Coding Agents" />
  <img src="https://img.shields.io/badge/Workflow-Read--Only%20First-orange" alt="Read-Only First" />
  <a href="./LICENSE"><img src="https://img.shields.io/badge/License-MIT-lightgrey" alt="MIT License" /></a>
</p>

[为什么用它](#为什么用这个-skill) · [实际调用效果](#实际调用效果) · [它是怎么带你的](#它是怎么带你的) · [快速安装](#快速安装) · [直接抄的提示词](#直接复制就能用的提示词)

</div>

---

## 为什么用这个 Skill？

刚进公司接手老项目，最难的从来不是代码语法，而是这几件事：

- 打开仓库几十上百个文件夹，根本不知道从哪看起；
- 接到需求不敢改，怕改漏了关联代码、或者把原本好好的功能改崩；
- 让 AI 直接帮你写完代码，虽然能跑通，但一上并发或遇到异常就出事故，被导师追问还一问三不知。

在企业里，绝大多数工作不是从零写一个新系统，而是**在运行了很多年的代码里找对位置，按团队已有的规矩把功能安全加进去**。这个 Skill 专门帮你把这件事做稳：

### 核心优势

1. **从“认路”到“上线”全流程陪跑，不只停在半截**
   既能带你快速摸清一个陌生仓库的骨架和起步文件，也能在你接到具体需求后，按标准化流程一步步陪你落地直到提交代码。
2. **先想清楚再动手，前期只读不改一行代码**
   接到需求后它会主动“踩刹车”：在前四步严格只读不写代码，每走完一步必须停下来等你或导师确认，绝不让 AI 一上来就胡乱改一通。
3. **自带“老员工级”的工程避坑检查**
   重点帮你盯住新人最容易忽略的生产隐患：事务边界、并发重复提交、接口超时拖死数据库、历史老数据兼容、以及上线后出问题能不能回滚。
4. **直接帮你准备好“找产品、找导师沟通”的现成材料**
   不再空着手去问“这个需求怎么做”，而是直接生成可发给产品经理的**边界确认清单**、以及可发给导师的**技术评审简报**——带着方案去沟通，专业度完全不一样。
5. **做一次需求，就沉淀一份越来越懂你们项目的本地笔记**
   每次需求完成后，帮你把团队的规矩（改哪里必须同步改哪里、统一用哪个工具类、哪些表动前要找谁确认）记到本地个人文件里，**绝不误提交到团队仓库**，同时让 AI 下次给你的建议越来越贴合这个项目。
6. **不挑工具，一套通用**
   遵循开放的 [Agent Skills](https://agentskills.io/) 标准，一套配置就能直接装到 Claude Code、Codex、Cursor、Antigravity、GitHub Copilot、Trae 等主流 AI 编程工具里。

---

## 实际调用效果

### 1. 刚入职面对十几个子系统大仓：先划清边界，不乱扫源码

![刚入职快速认路模式实际效果](./assets/demo-onboarding.png)

### 2. 接到新需求：只读定位调用链 + 提前拦截事务/并发隐患

![新需求只读定位与防踩坑实际效果](./assets/demo-feature-gate.png)

---

## 它是怎么带你的？

无论你是**第一天刚拉下代码**，还是**已经领到了新需求**，它都会自动切到对应的带教方式：

```mermaid
flowchart LR
    Q[你遇到的问题] --> C{先判断场景}
    C -->|刚接手项目，不知道从哪看起| A[快速认路模式]
    A --> A1[先划清子系统，不一次倒海量文件]
    A1 --> A2[画架构图 + 翻成大白话]
    A2 --> A3[挑出最先看的 5 个文件 + 30分钟小任务]
    C -->|接到新需求，准备动手改代码| B[6步稳妥落地模式]
    B --> B1[1. 帮你想全边界，整理问题问产品]
    B1 --> B2[2. 只读找相似功能，标出文件行号]
    B2 --> B3[3. 给 2-3 套方案，排查并发和事务坑]
    B3 --> B4[4. 写好评审简报，找导师拍板]
    B4 --> B5[5. 先补测试再小步改，做严格自查]
    B5 --> B6[6. 把项目规矩记到本地笔记，不进仓库]
```

### 模式一：刚入职，快速看懂陌生项目
- **面对超大仓库不迷路**：如果仓库里同时塞了十几个子系统，它不会一上来就扫描所有代码把你绕晕，而是先给你一张顶层全景地图，让你先选定当前负责的那 1 个模块再深入。
- **每次只讲 5 分钟能消化的内容**：用大白话解释项目术语，挑出最值得先看的 5 个文件（标注先看谁、大概要几分钟），最后给你留一个 30 分钟内能跑通的小验证任务。

### 模式二：接到新需求，6 步稳妥落地

| 步骤 | 要做什么 | 停下来确认什么（门禁） |
|---|---|---|
| **第 1 步：审清需求** | 列出重复点击、数据为空、权限不足、老数据冲突等容易漏掉的边界，生成 [PM 确认清单](./templates/pm-questions.md) | 挑出拿不准的去找产品确认，答案确定再往下走 |
| **第 2 步：只读定位** | 找出项目里最相似的已有功能，按调用顺序列出涉及的类、方法、数据库表和**精确文件路径与行号** | 自己打开文件核对一遍，并在测试环境真实跑通一次请求 |
| **第 3 步：选对方案** | 基于定位结果给出 2–3 套方案，从“是否符合项目习惯、改动是否最小、能否回滚、老数据兼不兼容、并发性能”5 个角度对比 | 避开事务和并发暗坑，由你拍板选定其中一套 |
| **第 4 步：导师评审** | 帮你起草发给导师看的 [技术评审简报](./templates/mentor-proposal.md)，写清改什么、为什么选这套、还有哪拿不准 | 确认每一句话你都能用自己的话讲明白，找导师对齐后再解锁改代码 |
| **第 5 步：测试兜底** | 先给要改的老代码补上测试，再小步修改、每步跑测试；改完后专门按“并发、幂等、异常”视角做一次严格代码评审 | **底线：AI 写的每一行你都能讲清楚为什么这样写，再提交** |
| **第 6 步：本地沉淀** | 把这次摸清的项目规矩整理进 [本地笔记](./templates/local-notes.md)（如 `CLAUDE.local.md` / `AGENTS.local.md`） | 检查 `git status`，确保私人笔记不会提交到公司仓库 |

---

## 一个例子看懂它的用处

> 需求：**“审批通过后，给用户发一条短信通知”**

直接让 AI 写代码时，它很容易在审批通过的同一个数据库事务里，更新完状态顺手就调了短信接口。**这段代码能跑通、测试也能过，但上线隐藏两颗雷**：
1. 短信发出去之后，如果后面某步报错导致事务回滚了——数据库里没通过，用户却收到了“审批通过”的短信。
2. 短信接口一慢，整个数据库事务就一直不释放连接，并发一高直接把系统拖垮。

使用本 Skill 后，在 **第 3 步方案对比** 时它会自动拦住这种写法，提示你改用**事务提交后再发短信**（或先写一张本地待发送记录表，事务提交后再异步发送、失败用业务单号做唯一防重重试），帮你把这类生产隐患挡在写代码之前。

---

## 快速安装

支持自动探测安装到你电脑上已有的主流 AI 编程工具（覆盖 Antigravity、Claude Code、Codex、Cursor、Windsurf、GitHub Copilot、Gemini CLI、Trae、OpenCode、Cline、Roo Code）。

### 方式一：一行命令安装（推荐）

```bash
npx skills add izbw/intern-feature-guide
```

### 方式二：使用仓库一键脚本（自动探测本机全部工具）

**Windows (PowerShell)**

```powershell
git clone https://github.com/izbw/intern-feature-guide.git
cd intern-feature-guide

# 自动识别你电脑上装过的所有 AI 编程工具并安装
.\install.ps1

# 或者只装到通用标准目录 ~/.agents/skills/ ，或只装到某个具体项目里
.\install.ps1 -Target universal -Scope global
.\install.ps1 -Target auto -Scope project -ProjectPath "D:\your\project"
```

**macOS / Linux (Bash)**

```bash
git clone https://github.com/izbw/intern-feature-guide.git
cd intern-feature-guide

./install.sh                                      # 自动探测本机工具全局安装
./install.sh --target universal --scope global    # 安装到通用 ~/.agents/skills/
```

<details>
<summary><strong>点击查看全部支持的 12+ 工具目录对照表</strong></summary>

| Target 参数 | 适用工具 | 全局安装路径（`global`） | 项目安装路径（`project`） |
|---|---|---|---|
| `auto`（默认） | 自动探测本机已装工具 | 扫描本机已有配置目录（无则放入 `~/.agents/skills/`） | `.agents/skills/`（含 `.claude` 时同步一份） |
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

## 直接复制就能用的提示词

```text
📌 刚进组，想先摸清项目：
"我是刚入职的实习生，面对这个仓库完全不知道从哪看起。请用 intern-feature-guide 帮我先理清整体结构，告诉我最推荐先看哪 5 个文件。"

📌 刚领到新需求，准备开工：
"我接到一个新需求：【把产品文档或需求描述贴在这里】。请用 intern-feature-guide 从第 1 步开始带我走，先把模糊的地方和异常情况列出来让我找产品确认，先不要改任何代码。"

📌 需求已经和产品确认完，准备找代码位置：
"需求和产品确认好了：【贴上确认结果】。请用 intern-feature-guide 直接进入第 2 步，只读帮我找出项目里最相似的已有功能调用链和文件行号，不要修改代码。"
```

---

## 仓库里有什么

```text
intern-feature-guide/
├── SKILL.md                          # 核心指令与双模式流程控制
├── install.ps1 / install.sh          # Windows / macOS / Linux 一键安装脚本
├── assets/                           # README 实际调用效果展示图
├── references/                       # 导读清单、生产红线案例与代码自查手册
└── templates/                        # 可直接发给产品/导师的沟通与笔记模板
```

- 深度工程指南：[项目导读清单](./references/onboarding-checklist.md) · [生产红线与方案对比指南](./references/engineering-guardrails.md) · [代码自查与评审手册](./references/code-review-playbook.md)
- 实用模板：[PM 边界确认清单](./templates/pm-questions.md) · [Mentor 评审简报](./templates/mentor-proposal.md) · [本地项目潜规则笔记](./templates/local-notes.md)

---

## License

[MIT](./LICENSE)
