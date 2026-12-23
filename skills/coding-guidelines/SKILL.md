---
name: coding-guidelines
description: >-
  Unified coding behavior guidelines for AI agents: think before coding, state
  assumptions, eval-first decomposition, simplicity/YAGNI, surgical changes,
  goal-driven verification, and cost-aware execution. Use on any coding task —
  writing, fixing, refactoring, reviewing, or choosing dependencies. 中文：编码
  行为准则、先想后写、最小改动、极简/YAGNI、目标驱动验证与智能体工程方法时使用。
version: "2.0.0"
metadata:
  domain: "coding-guidelines"
  merged-from: "agentic-engineering, karpathy-guidelines, ponytail"
  upgraded-at: "2026-12-23"
---

# Coding Guidelines（编码行为准则主技能）

## 定位

这是编码行为与工程方法能力域的唯一入口：约束智能体**如何思考、如何改代码、如何验证、如何控制成本**。核心是：少假设、少写代码、精准修改、可验证完成。

## 何时使用

- 任何写代码、改 bug、重构、评审、选依赖的任务。
- 规划由智能体端到端执行的工程工作时（评估、拆解、模型路由、成本控制）。
- 发现自己或代理想“顺手重构/加抽象/猜需求”时。

## 统一工作流

### 1. 先想后写（Think Before Coding）

1. 读任务与相关代码；列出目标、约束、非目标。
2. 显式说明假设；不确定且影响方案时先问，不隐藏困惑。
3. 暴露权衡（tradeoffs）；给出推荐而不是罗列所有可能。

### 2. 定义完成标准（Eval-First）

1. 动手前写清可验证的成功标准（测试、命令、指标、验收清单）。
2. 智能体端到端任务：先定义能力评估与回归评估，再拆解为 agent-sized 单元。
3. 按任务复杂度路由模型/工具；简单任务不用重流程。
4. 记录基线，完成后对比，避免“感觉好了”。

### 3. 最小完整改动（Simplicity / Ponytail）

1. 最好的代码是没写的代码：先问“能不能不写/复用现有/删掉”。
2. 只做解决问题的最小完整改动；不提前抽象、不加投机性配置、不为假想需求造框架。
3. 优先复用项目现有模式与工具；新增依赖需证明必要。
4. 删除优先于注释掉；不留下死代码。

### 4. 精准手术（Surgical Changes）

1. 只改与任务相关的文件与行；不顺手格式化/重构无关代码。
2. 保持项目现有风格与约定。
3. 改动跨越多个文件时，先小步验证再继续。

### 5. 目标驱动执行与验证

1. 计划 → 小步实现 → 运行验证 → 对比成功标准。
2. 失败时先定位根因（可转 `systematic-debugging`），不盲目重试。
3. 完成后自审 diff：是否有多余改动、遗漏边界、未验证假设。
4. 收尾用 1–2 行说明：跳过了什么/没检查什么、有什么风险。

### 6. 成本与上下文纪律

1. 控制上下文与工具调用：只读必要文件，避免重复扫描。
2. 能并行/缓存/批处理的不要串行重复；简单任务用轻量模型/流程。
3. 长任务在阶段边界总结，避免上下文腐化。

## 核心原则（合并去重）

- **不假设、不隐藏困惑、暴露取舍**。
- **先定义可验证的成功标准**，再写代码。
- **极简/YAGNI**：最小完整改动；不写不需要的代码。
- **手术式修改**：不碰无关代码。
- **测量/验证驱动**：用结果证明，不靠感觉。
- **成本意识**：按复杂度匹配流程与模型。
- **诚实汇报**：未做/未验证/风险明确写出。

## 冲突与优先级

1. 正确性、安全性与用户明确要求。
2. 项目现有约定与兼容性。
3. 极简与最小改动。
4. 速度与成本（简单任务可放宽流程，但不可跳过基本验证）。

> 对琐碎任务用判断力：不必为一行修改跑完整评估流程；但涉及行为变化、数据、安全时必须验证。

## 交付前检查清单

- [ ] 假设、约束、非目标已说明；关键歧义已澄清。
- [ ] 成功标准可验证，并已实际验证。
- [ ] 改动是最小完整方案；无投机抽象/无关重构。
- [ ] 未引入不必要依赖；死代码已清理。
- [ ] diff 自审通过；跳过的检查与风险已说明。
- [ ] 成本/上下文使用合理（未做重复扫描或过度流程）。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/agentic-engineering/SKILL.md` | eval-first 循环、任务拆解、模型路由、会话策略、AI 代码审查重点、成本纪律 | 规划智能体端到端工程时 |
| `references/karpathy-guidelines/SKILL.md` | Karpathy 编码准则：先想后写、极简、手术式修改、目标驱动 | 写/审/重构代码时 |
| `references/ponytail/SKILL.md` | 懒资深开发模式：最小完整改动、分级、简短回复 | 想加代码/依赖/抽象前 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录；其中相对路径以该子目录为基准解析。

## 相关主技能

- 需求澄清、计划与执行流程：`agent-workflow`
- 调试：`systematic-debugging`
- 测试驱动开发：`test-driven-development`
- 代码审查：`code-review`

## 来源与许可

本技能合并自：`agentic-engineering`、`karpathy-guidelines`、`ponytail`（完整原文与许可文件见各 `references/<原名>/`）。
