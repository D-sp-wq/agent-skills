---
name: code-review
description: >-
  Unified code review suite: two-axis spec/standards review, five-axis quality
  review (correctness, readability, architecture, security, performance), and
  reviewer dispatch. Use before merging any change, when reviewing a diff/PR or
  agent-written code, or when requesting an independent review. 中文：代码审查、
  PR/diff 评审、规格与规范双轴审查、质量五轴审查、合并前检查时使用。
version: "2.0.0"
metadata:
  domain: "code-review"
  merged-from: "code-review, requesting-code-review, code-review-and-quality"
  upgraded-at: "2026-12-23"
---

# Code Review（代码审查主技能）

## 定位

这是代码审查能力域的唯一入口：在任何变更合并前，用**规格（Spec）+ 规范（Standards）**双轴和**正确性/可读性/架构/安全/性能**五维做系统审查，并给出可执行的修复建议。

## 何时使用

- 合并任何变更前；评审自己、其他 agent 或人类写的代码。
- 用户要求 review diff / PR / 分支 / 提交范围。
- 完成重大功能或准备合并到主分支时请求独立审查。
- 不适用：纯需求讨论（用 `agent-workflow`）、运行时 bug 定位（先 `systematic-debugging`）。

## 统一工作流

### 1. 固定审查范围与基准

1. 确定 fixed point：commit / branch / tag / merge-base；列出变更文件与 diff。
2. 找到 Spec 来源：issue / PRD / 计划 / 验收标准。
3. 找到 Standards 来源：仓库规范、lint/format 配置、架构文档、团队约定。
4. 变更过大时先要求拆分或分主题审查。

### 2. 双轴审查（并行、独立上下文）

1. **Spec 轴**：变更是否忠实实现原始 issue/spec？有无遗漏、越界、行为偏差？
2. **Standards 轴**：是否遵循仓库文档化规范与既有模式？有无不一致？
3. 两轴分别由独立子代理/独立上下文执行，避免互相污染；最后汇总去重。

### 3. 五维质量审查

1. **Correctness**：边界条件、错误路径、并发/幂等、数据一致性、测试是否真实验证行为。
2. **Readability & Simplicity**：命名、结构、复杂度、死代码、是否过度抽象。
3. **Architecture**：边界/分层、依赖方向、可扩展性、是否引入不必要耦合。
4. **Security**：输入校验、鉴权/越权、注入、密钥、敏感数据（必要时转 `security-audit`）。
5. **Performance**：N+1、无界循环/内存、渲染/查询热点、明显退化（有证据才提）。

### 4. 审查流程

1. 理解上下文与变更意图。
2. **先看测试**：测试是否覆盖需求、是否会在 bug 时失败；再看实现。
3. 逐文件检查；用 `file:line` 记录问题。
4. 分类发现：Blocker / Major / Minor / Nit；区分“必须修”与“建议”。
5. 验证验证：CI/测试是否真的运行并通过；不要只看作者声称。
6. 汇总：结论（Approve / Request Changes）、关键发现、最小修复建议、缺失测试。

### 5. 请求独立审查（Requesting Review）

1. 触发时机：完成重大功能后、合并到主分支前；鼓励早审、频审。
2. 给审查者精确上下文：变更范围、Spec、相关文件、验证命令；**不要**塞入整个会话历史。
3. 审查者独立读取代码与测试，输出结构化发现。
4. 收到反馈后：逐条核实（可转 `systematic-debugging` 验证），修复后复跑验证。

## 核心原则（合并去重）

- **每次变更都要审查，无例外**；但标准是“明确提升代码健康度”，不是追求完美。
- **先测试后实现**：测试是审查的第一证据。
- **具体可执行**：每个发现给位置、原因、影响、最小修复。
- **诚实**：不 rubber-stamp，不夸大，不隐藏未验证项。
- **区分阻塞与偏好**：正确性/安全/数据问题优先；风格 nit 不阻塞。
- **变更大小与描述**：小而聚焦的变更更易审；描述写清动机与验证。

## 冲突与优先级

1. 正确性、安全性、数据完整性（Blocker）。
2. Spec 符合度与测试有效性。
3. 架构与可维护性。
4. 可读性/风格/个人偏好（Nit）。

## 交付前检查清单

- [ ] 审查范围与 fixed point 明确。
- [ ] Spec 来源与 Standards 来源已找到并核对。
- [ ] 先审测试，再审查实现；验证命令真实运行。
- [ ] 五维（正确性/可读性/架构/安全/性能）均已覆盖。
- [ ] 发现按严重级别分类，含 `file:line` 与最小修复建议。
- [ ] 结论明确（Approve / Request Changes）并列出缺失测试/风险。
- [ ] 收到反馈后逐条核实并复跑验证。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/code-review/SKILL.md` | 双轴审查流程、并行子代理、汇总方式、为什么分两轴 | 需要严格 Spec/Standards 双轴审查时 |
| `references/requesting-code-review/SKILL.md` | 何时请求审查、如何构造审查上下文、红旗与常见借口 | 请求独立审查/派发 reviewer 时 |
| `references/code-review-and-quality/SKILL.md` | 五轴审查、结构修复、变更大小、审查流程、清单、分歧处理、依赖纪律 | 做全面质量审查时 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录；其中相对路径以该子目录为基准解析。

## 相关主技能

- 编码行为准则：`coding-guidelines`
- 调试：`systematic-debugging`
- 测试驱动开发：`test-driven-development`
- 安全审计：`security-audit`
- 智能体工作流：`agent-workflow`

## 来源与许可

本技能合并自：`code-review`、`requesting-code-review`、`code-review-and-quality`（完整原文与许可文件见各 `references/<原名>/`）。
