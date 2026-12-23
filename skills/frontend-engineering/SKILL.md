---
name: frontend-engineering
description: >-
  Unified production frontend engineering suite: component architecture, UI
  patterns, design systems, accessibility, Web Interface Guidelines, browser
  verification, and single-file HTML artifacts. Use when implementing or
  modifying production UI, building components or design systems, fixing
  accessibility issues, reviewing UI compliance, or testing in a real browser.
  中文：生产级前端实现、组件架构、设计系统、无障碍、界面规范审查、浏览器验证时使用。
version: "2.0.0"
metadata:
  domain: "frontend-engineering"
  merged-from: "frontend-ui-engineering, frontend-patterns, web-design-guidelines, accessibility-engineering, frontend-a11y, tailwind-design-system, browser-testing-with-devtools, web-artifacts-builder"
  upgraded-at: "2026-12-23"
---

# Frontend Engineering（前端工程主技能）

## 定位

这是前端工程实现能力域的唯一入口：把设计落成**可维护、可访问、响应式、经过真实验证**的生产级界面。覆盖组件架构、设计系统、无障碍、规范审查、浏览器测试与单文件 HTML artifact。

## 何时使用

- 编写/修改页面、组件、布局、表单、导航、弹窗、表格等生产 UI。
- 建立或遵循设计系统（尤其 Tailwind CSS v4 + design tokens）。
- 无障碍审计与修复（WCAG 2.2 AA、axe-core、pa11y、屏幕阅读器/对比度）。
- 按 Web Interface Guidelines 审查 UI，或需要真实浏览器验证 DOM/控制台/网络/性能/截图。
- 构建复杂的单文件 HTML artifact（React + Tailwind + shadcn/ui）。

## 统一工作流

### 1. 先看项目

1. 读项目结构、框架与版本、现有组件、设计 tokens、样式方案、lint/type/test/build 命令。
2. 确认项目已有的设计系统与组件约定，优先复用而不是另起一套。
3. 明确验收方式：用项目已有命令验证，不假设不存在的工具。

### 2. 组件与状态架构

1. 组件优先组合而非继承；避免布尔 prop 爆炸；合理拆分容器/展示、受控/非受控。
2. 状态就近原则：局部状态 → 提升 → Context/Reducer → 外部 store；服务端状态用 React Query/SWR。
3. 表单：受控输入、字段级校验、错误关联、提交态与禁用态清晰。
4. 处理加载、空、错误、离线与重试状态，不只做 happy path。

### 3. 实现生产级 UI

1. 语义化 HTML 优先；交互元素用真实按钮/链接，不用 `div` 模拟。
2. 可访问性内建：label 关联、键盘导航、焦点管理/恢复、ARIA 仅在必要时使用、动态内容 `aria-live`。
3. 响应式：移动优先、内容驱动断点、文字不溢出；触控目标足够大。
4. Tailwind v4 设计系统：CSS-first 配置、token 层级（primitive → semantic → component）、组件变体、暗色模式。
5. 视觉与排版遵循设计方向；避免通用“AI 味”，参考 `frontend-design` 主技能。

### 4. 验证（必须）

1. 运行项目已有的 lint / typecheck / test / build。
2. 无障碍：用 `accessibility-engineering` 的 axe-core / pa11y 流程（项目可用时），再做键盘与焦点手动检查。
3. 浏览器验证：如已配置 Chrome DevTools MCP，按 `browser-testing-with-devtools` 检查 DOM、控制台（要求 clean console）、网络、性能与截图；未配置时明确说明未做真机验证。
4. 按 `web-design-guidelines` 的检查表逐条复核，输出 `file:line` 形式的问题。

### 5. 单文件 HTML Artifact（按需）

需要交付复杂、多组件、带状态/路由/shadcn 的单文件 artifact 时，走 `web-artifacts-builder`：初始化 → 开发 → 打包成单 HTML → 可选测试/截图。

## 核心原则（合并去重）

- **可访问性是发布门槛**，不是收尾步骤：WCAG 2.2 AA 为目标，自动化 + 手动验证。
- **复用项目设计系统**，不另造 tokens/组件；一致性优先。
- **语义化、键盘可达、焦点可见**是默认，不是增强项。
- **真实浏览器证据**优于静态猜测；clean console 是标准。
- **状态完整**：loading / empty / error / disabled / focus / hover 都要设计。
- **不过度抽象**：组件按需拆分，避免为假想复用造框架。

## 冲突与优先级

1. 项目现有技术栈、设计系统、代码规范与验收命令。
2. 可访问性与正确性（语义、键盘、对比度、表单错误）。
3. 浏览器真实运行结果（DOM/控制台/网络/截图）。
4. 通用模式与个人偏好。

## 交付前检查清单

- [ ] lint / typecheck / test / build 通过（或说明无法运行的原因）。
- [ ] 语义化结构、键盘导航、焦点管理、表单 label/错误关联正确。
- [ ] 对比度、触控目标、减少动效达标。
- [ ] loading / empty / error / disabled 状态齐全。
- [ ] 移动端与桌面端均无溢出、遮挡、跳动。
- [ ] 控制台无错误；关键交互已用真实浏览器或测试验证。
- [ ] 未引入与项目设计系统冲突的样式或重复组件。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/frontend-ui-engineering/SKILL.md` | 生产级 UI 工程：组件架构、文件结构、状态、设计系统、WCAG、响应式、验证 | 实现或评审生产 UI 时 |
| `references/frontend-patterns/SKILL.md` | React/Next.js 组件、Hooks、状态、性能、表单、错误边界、动效、a11y 代码模式 | 需要具体代码模式时 |
| `references/web-design-guidelines/SKILL.md` | Web Interface Guidelines 审查流程与规则 | 做 UI 规范审查时 |
| `references/accessibility-engineering/SKILL.md` | WCAG 2.2 AA 审计流程：axe-core、pa11y、手动测试、修复与验证 | 无障碍审计/修复时 |
| `references/frontend-a11y/SKILL.md` | React/Next 可访问性代码模式：表单、ARIA、键盘、焦点、模态、reduced motion | 写具体 a11y 代码时 |
| `references/tailwind-design-system/SKILL.md` | Tailwind CSS v4 设计系统、token 层级、组件架构、响应式 | 搭建设计系统/组件库时 |
| `references/browser-testing-with-devtools/SKILL.md` | Chrome DevTools MCP 安装、工具、安全边界、调试工作流、截图验证 | 需要真实浏览器验证时 |
| `references/web-artifacts-builder/SKILL.md` | 单文件 HTML artifact：初始化、开发、打包、测试 | 构建复杂 HTML artifact 时 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录；其中相对路径以该子目录为基准解析。

## 相关主技能

- 设计方向、视觉品味、设计审查：`frontend-design`
- React / Next.js 性能、组合模式、状态、路由与动效：`react-nextjs-patterns`

## 来源与许可

本技能合并自：`frontend-ui-engineering`、`frontend-patterns`、`web-design-guidelines`、`accessibility-engineering`、`frontend-a11y`、`tailwind-design-system`、`browser-testing-with-devtools`、`web-artifacts-builder`（完整原文与许可文件见各 `references/<原名>/`）。
