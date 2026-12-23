---
name: frontend-design
description: >-
  Unified frontend design suite covering art direction, UI/UX intelligence,
  premium visual craft, design-engineering polish, and visual review. Use when
  designing, redesigning, building, polishing, or critiquing websites, landing
  pages, product pages, portfolios, dashboards, or any user interface — especially
  when the result must look distinctive and intentional instead of generic AI
  output. 中文：前端设计、UI/UX 设计方向、视觉品味、落地页与界面打磨、设计审查时使用。
version: "2.0.0"
metadata:
  domain: "frontend-design"
  merged-from: "frontend-design, design-taste-frontend, ui-ux-pro-max, premium-frontend-ui, design-review, make-interfaces-feel-better"
  upgraded-at: "2026-12-23"
---

# Frontend Design（前端设计主技能）

## 定位

这是前端设计能力域的唯一入口：从**设计方向**、**UI/UX 决策**、**高质感实现**到**视觉审查与打磨**都在本技能内完成。目标不是“能看”，而是做出**有明确意图、贴合 brief、不像模板/AI 生成**的界面。

## 何时使用

- 新建或改版网站、落地页、产品页、作品集、Dashboard、移动端界面。
- 用户说“界面不好看 / 太 AI / 太平 / 太挤 / 不够高级 / 帮我设计一下”。
- 需要制定配色、字体、布局、动效方向，或做上线前的视觉审查。
- 不适用：纯后端逻辑、API/数据库设计；这些交给 `backend-*` / `database-patterns`。

## 统一工作流

### 阶段 0：看现状与约束（先看再问）

1. 先读现有代码、设计系统、组件库、品牌资产和项目约定，不要凭空给方案。
2. 明确 brief：产品是什么、给谁用、核心任务、必须保留的身份/文案/技术栈。
3. 信息不足时只问最关键的问题；能从代码或页面推断的先推断。

### 阶段 1：确立设计方向（Art Direction）

1. 先定**一个主导想法**（一个主体、一个排版概念或一个视觉母题），不要堆砌风格。
2. 给出明确的 palette / typography / layout / motion 方向，并说明为什么适合这个 brief。
3. 主动避开模板化默认值：紫蓝渐变、居中大标题+三卡片、无意义玻璃拟态、通用 SaaS 味。
4. 需要快速比较方向时，用 `ui-ux-pro-max` 的搜索数据（风格、配色、字体、UX 规则、图标、图表、技术栈）。

### 阶段 2：用设计智能补齐细节

1. 新页面/新项目先建立设计系统：主色/中性色、字体层级、间距、圆角、阴影、动效曲线、组件规范。
2. 搜索并落地具体规则：`ui-ux-pro-max` 的 style / palette / font pairing / UX guideline / stack guideline。
3. 复杂或高要求页面参考 `premium-frontend-ui`：入场序列、Hero 架构、导航、滚动叙事、微交互、排版质感、性能预算。

### 阶段 3：构建高质感界面

1. 遵守 `design-taste-frontend`：尊重 brief、语言、身份、技术栈、可访问性和行为；先修最大问题。
2. 落地页/产品页要有清晰开场：3 秒内看懂“是什么 + 下一步做什么”。
3. 视觉层级：一个主导元素、清晰分组、克制的对比；避免所有元素同时抢注意力。
4. 动效服务于空间关系与反馈，尊重 `prefers-reduced-motion`，不牺牲首屏性能。

### 阶段 4：打磨设计工程细节

按 `make-interfaces-feel-better` 检查：同心圆角、光学对齐、阴影与描边、文字换行与平衡、字体平滑、图片描边、动效范围、点击热区、图标与交互状态。

### 阶段 5：视觉审查与修复

1. 按 `design-review` 做视觉审计：先看截图/实际页面，再列问题，按影响排序。
2. 每个修复保持原子化（一次只改一个视觉问题），保留 before/after 证据。
3. 用 `frontend-engineering` 主技能中的 Web Interface Guidelines 与可访问性规则复核；如项目可运行，优先用真实浏览器截图验证。

## 核心原则（合并去重）

- **主体优先**：视觉选择来自产品、行业、材料和用户，而不是流行模板。
- **反 AI 感**：有意的排版、配色、布局和细节；拒绝默认渐变、通用卡片堆叠和无意义装饰。
- **层级与克制**：一个主导想法；少即是多；留白和节奏比堆元素更高级。
- **可访问性是硬约束**：对比度、焦点可见、键盘可达、语义结构、减少动效，不得为“好看”牺牲。
- **性能是设计的一部分**：首屏加载、字体、图片、动效预算纳入设计决策。
- **真实证据**：设计审查以实际渲染/截图为准，不凭想象验收。

## 冲突与优先级

1. 用户 brief、品牌规范、现有设计系统与技术栈约束。
2. 可访问性（WCAG）与性能预算。
3. 本技能的设计方向与品味规则。
4. 通用风格偏好与参考案例。

当 `ui-ux-pro-max` 的搜索结果与 brief 冲突时，以 brief 为准；当“高级感”与可读性/可访问性冲突时，以可访问性为准。

## 交付前检查清单

- [ ] 3 秒内能看懂页面主题与下一步动作。
- [ ] 有一个明确的主导视觉想法，不像模板或通用 AI 页面。
- [ ] 配色、字体、间距、圆角、阴影、动效风格一致。
- [ ] 关键状态齐全：hover / focus / active / disabled / loading / empty / error。
- [ ] 对比度、键盘导航、焦点可见、减少动效达标。
- [ ] 移动端与桌面端布局都成立，文字不溢出、不截断。
- [ ] 真实渲染截图检查通过，无明显布局跳动或视觉瑕疵。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/frontend-design/SKILL.md` | 设计方向、排版、克制与自我批判、设计流程 | 需要完整设计理念与流程时 |
| `references/design-taste-frontend/SKILL.md` | 品味规则、brief 对齐、响应式浏览器检查 | 新建/改版/审查页面，或判断“AI 味”时 |
| `references/ui-ux-pro-max/SKILL.md` | 风格/配色/字体/UX 规则/图标/图表/技术栈搜索工具与工作流 | 需要查具体设计数据或建立设计系统时 |
| `references/premium-frontend-ui/SKILL.md` | 高端沉浸式 UI：入场、Hero、导航、滚动叙事、微交互、性能 | 做高质感品牌页/作品集/产品页时 |
| `references/design-review/SKILL.md` | 视觉审计 → 原子修复 → before/after 截图 | 上线前视觉审查与修复时 |
| `references/make-interfaces-feel-better/SKILL.md` | 圆角、光学对齐、阴影描边、换行、动效范围、热区等细节 | 界面“感觉不对/不精致”时 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录（含 `scripts/`、`assets/`、数据文件）；其中出现的相对路径以该子目录为基准解析。

## 相关主技能

- 生产级前端实现、无障碍、浏览器测试：`frontend-engineering`
- React / Next.js 性能、组合模式、状态与路由：`react-nextjs-patterns`

## 来源与许可

本技能合并自以下上游技能（完整原文与许可文件保留在各自 `references/<原名>/` 中）：`frontend-design`、`design-taste-frontend`、`ui-ux-pro-max`、`premium-frontend-ui`、`design-review`、`make-interfaces-feel-better`。
