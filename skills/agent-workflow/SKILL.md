---
name: agent-workflow
description: >-
  Unified agent workflow suite: skill routing, requirements clarification,
  relentless design interviews, written implementation plans, and inline plan
  execution. Use at the start of any non-trivial task, when requirements are
  vague, before planning or coding multi-step work, or when executing an
  implementation plan. 中文：智能体工作流、技能路由、需求澄清、设计拷问、写实施
  计划、按计划执行任务时使用。
version: "2.0.0"
metadata:
  domain: "agent-workflow"
  merged-from: "using-superpowers, brainstorming, writing-plans, executing-plans, grill-with-docs"
  upgraded-at: "2026-12-23"
---

# Agent Workflow（智能体工作流主技能）

## 定位

这是智能体工作流能力域的唯一入口：把“**先想清楚 → 写成计划 → 按计划执行 → 验证收尾**”固化为一条可复用流程，并规定何时调用其他技能。适用于任何非平凡任务（功能、组件、重构、文档、方案）。

## 何时使用

- 开始一个非平凡任务、需求模糊、涉及多文件/多步骤。
- 需要把讨论整理成设计文档、ADR、术语表或实施计划。
- 已有计划需要当前会话内逐任务执行。
- 不确定该用哪个技能时，先走本技能的路由规则。

## 统一工作流

### 阶段 0：技能路由（每次对话开始）

1. 先判断是否有技能适用：只要有合理可能，就先加载对应主技能再行动。
2. 优先级：用户明确指令 > 项目约定 > 本技能默认流程。
3. 子代理只执行明确子任务时，不重复整套路由。
4. 常见路由：需求/计划 → 本技能；编码准则 → `coding-guidelines`；代码审查 → `code-review`；调试 → `systematic-debugging`；测试 → `test-driven-development`；前端 → `frontend-*`；后端 → `backend-*` / `database-patterns`；安全 → `security-audit`。

### 阶段 1：需求澄清与设计（Brainstorming）

1. **先看再问**：先读代码、文档、现有行为；能从上下文推断的不问。
2. 一次只问一个最关键的问题，帮用户想清楚“为什么”和“真正想要什么”。
3. 复述理解（Play It Back）：目标、约束、非目标、成功标准，请用户确认。
4. 评估工作量级，决定流程轻重；轻量任务可压缩步骤，但不能跳过理解与验证。
5. 需要狠挖方案/设计时，进入**设计拷问（grill）**：连续追问假设、边界、失败模式、取舍；同步产出 ADR/术语表（`docs/adr/`、`GLOSSARY.md` 或项目既有位置）。
6. 把确认后的设计写成简短文档（目标、约束、方案、取舍、风险、验收标准）。

### 阶段 2：写实施计划（Writing Plans）

1. 计划写给“没看过代码库和 spec 的工程师”：明确改哪些文件、名称/签名、来自 spec 的精确值、测试与验收。
2. 先做范围检查与文件结构规划；任务大小适中（每个任务可独立验证）。
3. 步骤粒度：每步包含动作、涉及文件、验证方式；避免“实现剩余部分”这类空话。
4. 计划头部包含：目标、全局约束、非目标、验证命令。
5. 自审：是否覆盖 spec、有无遗漏/矛盾/未定义接口；必要时先澄清再定稿。
6. 明确执行方式：当前会话内执行（本技能阶段 3），或交给子代理/他人执行。

### 阶段 3：执行计划（Executing Plans）

1. 准备：读计划与相关代码，确认工作区状态与验证命令。
2. 任务循环：
   - 领取一个任务，确认完成标准；
   - 按步骤实现，遵循 `coding-guidelines`；
   - 运行验证命令，满足完成契约后才标记完成；
   - 记录偏差与决策，必要时更新计划。
3. 遇到阻塞/计划错误：停下来澄清或修订计划，不硬编。
4. 收尾：整体验证（测试/lint/type/build）、自审 diff、清理临时产物；进入 `code-review` 并完成最终验证。

### 阶段 4：收尾与交接

1. 汇总：完成了什么、如何验证、遗留风险/未做项。
2. 需要审查：走 `code-review` 主技能。
3. 需要交付/合并：确认分支状态、提交信息与 PR 描述。

## 核心原则（合并去重）

- **先理解再动手**：不把假设当事实；先看代码再提问。
- **一次一个问题**：避免问卷式轰炸；帮用户做决定而不是替用户决定。
- **写下来**：设计、取舍、计划、验收标准落到文档，便于交接与复查。
- **计划可执行**：精确到文件/接口/测试/验证命令。
- **执行有完成契约**：每个任务验证通过才算完成。
- **按需用技能**：技能是工具不是仪式；轻量任务可合并阶段。

## 冲突与优先级

1. 用户明确指令与安全边界。
2. 项目既有流程/文档规范。
3. 本技能默认流程。
4. 个人偏好。

## 交付前检查清单

- [ ] 已检查适用技能并加载对应主技能。
- [ ] 目标、约束、非目标、成功标准已确认。
- [ ] 关键假设与取舍已记录（必要时有 ADR/术语表）。
- [ ] 计划包含文件、接口、测试、验证命令与任务顺序。
- [ ] 每个任务按完成契约验证通过。
- [ ] 最终整体验证通过，偏差与风险已说明。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/using-superpowers/SKILL.md` | 技能调用规则、优先级、红旗、平台适配 | 不确定是否该用技能时 |
| `references/brainstorming/SKILL.md` | 先看再问、首个消息、对话节奏、复述、规模评估、书面设计、视觉伴侣 | 需求澄清/设计阶段 |
| `references/grill-with-docs/SKILL.md` | 设计拷问 + ADR/术语表（上游指向 grilling/domain-modeling，本主技能已整合其流程） | 需要狠挖设计并沉淀文档时 |
| `references/writing-plans/SKILL.md` | 计划结构、任务大小、步骤粒度、计划模板、自审、交接 | 写实施计划时 |
| `references/executing-plans/SKILL.md` | 执行准备、任务循环、完成契约、最终审查、收尾 | 执行计划时 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录；其中相对路径以该子目录为基准解析。上游 `grill-with-docs` 依赖的 `grilling`/`domain-modeling` 未单独安装，本主技能已将其核心动作（连续追问 + ADR/术语表）内化。

## 相关主技能

- 编码行为准则与极简原则：`coding-guidelines`
- 代码审查：`code-review`
- 调试：`systematic-debugging`
- 测试驱动开发：`test-driven-development`

## 来源与许可

本技能合并自：`using-superpowers`、`brainstorming`、`writing-plans`、`executing-plans`、`grill-with-docs`（完整原文与许可文件见各 `references/<原名>/`）。
