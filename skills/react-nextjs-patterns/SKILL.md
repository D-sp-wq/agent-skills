---
name: react-nextjs-patterns
description: >-
  Unified React and Next.js engineering suite: performance rules, composition
  patterns, state management, App Router architecture, Turbopack, and native
  View Transitions. Use when writing, reviewing, refactoring, or debugging
  React/Next.js code, choosing state management, optimizing rendering or bundle
  size, or adding route/shared-element transitions. 中文：React/Next.js 性能优化、
  组件组合、状态管理、App Router、Turbopack 与页面过渡动画时使用。
version: "2.0.0"
metadata:
  domain: "react-nextjs-patterns"
  merged-from: "vercel-react-best-practices, vercel-composition-patterns, react-state-management, nextjs-app-router-patterns, nextjs-turbopack, vercel-react-view-transitions"
  upgraded-at: "2026-12-23"
---

# React / Next.js Patterns（React/Next.js 工程主技能）

## 定位

这是 React / Next.js 能力域的唯一入口：覆盖渲染与数据获取、性能优化、组件组合、状态管理、App Router、Turbopack 构建和 View Transitions 动效。

## 何时使用

- 编写、评审、重构 React 18/19 或 Next.js 14/15/16 代码。
- 优化 Core Web Vitals、首屏、bundle、渲染/重渲染、数据瀑布流。
- 选择或重构状态管理（local / Context / Zustand / Jotai / Redux Toolkit / React Query）。
- 使用 App Router（Server Components、streaming、parallel/intercepting routes、caching）。
- 排查 Next.js 16+ / Turbopack 开发启动或 HMR 问题，或实现页面/共享元素过渡动画。

## 统一工作流

### 1. 确认版本与渲染模型

1. 先确认 React 版本、Next 版本、App Router 还是 Pages Router、部署目标。
2. 默认 Server Components 优先：能放服务端就不放客户端；只在需要交互/浏览器 API 时加 `"use client"`。
3. 数据获取靠近使用点；避免客户端瀑布流；需要并行时用 `Promise.all` 或并行路由。

### 2. 性能优化（按影响排序）

按 `vercel-react-best-practices` 的优先级处理：

1. **消除瀑布流（CRITICAL）**：并行数据获取、预加载、避免串行 await。
2. **Bundle 体积（CRITICAL）**：避免 barrel 引入、动态导入、服务端优先、精简依赖。
3. **服务端性能（HIGH）**：缓存、流式渲染、减少序列化开销。
4. **客户端数据获取（MEDIUM-HIGH）**：SWR/React Query、去重、缓存、乐观更新。
5. **重渲染（MEDIUM）**：状态下沉、memo 只在必要时、稳定引用、拆分 context。
6. **渲染性能（MEDIUM）**：虚拟化长列表、避免布局抖动、CSS 动画优先。
7. **JS 微优化（LOW-MEDIUM）**：先测量再改。
8. **高级模式（LOW）**：仅在确有需要时使用。

### 3. 组件组合与状态

1. 组合优先：compound components、render props、context provider；避免布尔 prop 泛滥。
2. 状态分类：局部 UI 状态 → 提升 → Context/Reducer → Zustand/Jotai → Redux Toolkit；服务端状态用 React Query/SWR。
3. React 19 API 按需使用；保持输入/输出清晰、可测试。
4. 参考 `react-state-management` 的选择矩阵与迁移指南。

### 4. App Router 与构建

1. 按 `nextjs-app-router-patterns`：文件约定、Server/Client 边界、streaming、parallel/intercepting routes、缓存与 revalidate。
2. Next.js 16+ 开发默认 Turbopack；只在 Turbopack 不兼容时回退 webpack；注意 `middleware.ts` → `proxy.ts` 命名变化。
3. 构建/部署前验证：typecheck、lint、build；关注 bundle 分析与首屏指标。

### 5. View Transitions（按需）

1. 只有当过渡能表达空间关系或连续性时才加动画。
2. 按 `vercel-react-view-transitions`：`<ViewTransition>` 放置位置、`startTransition`/`Suspense` 触发、CSS 类控制、共享元素、列表重排。
3. 尊重 `prefers-reduced-motion`；不支持 View Transitions 的浏览器优雅降级。

## 核心原则（合并去重）

- **服务端优先、客户端按需**：减少 JS 与瀑布流。
- **测量驱动**：性能改动前先量化（Lighthouse、Profiler、bundle 分析）。
- **组合优于配置**：用组合和清晰边界替代布尔 prop 和巨型组件。
- **状态就近**：不要为局部状态引入全局 store；服务端状态交给数据层。
- **动画表达关系**：无空间含义的动画不加；尊重减少动效。
- **不为微优化牺牲可读性**。

## 冲突与优先级

1. 正确性与可访问性。
2. 已测量的性能瓶颈（按影响排序）。
3. 项目既有架构与团队约定。
4. 通用最佳实践与微优化。

## 交付前检查清单

- [ ] Server/Client 边界合理，无多余 `"use client"`。
- [ ] 无串行数据瀑布流；关键路径可并行或流式。
- [ ] bundle 无明显膨胀；重依赖按需加载。
- [ ] 状态放在最近合适层级；服务端状态有缓存/失效策略。
- [ ] App Router 路由、缓存、错误/加载边界正确。
- [ ] 过渡动画有空间语义，且支持 reduced motion。
- [ ] typecheck / lint / build 通过，关键指标有数据。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/vercel-react-best-practices/SKILL.md` | Vercel 70 条 React/Next 性能规则（8 类，按影响排序） | 写/评审/重构 React/Next 性能时 |
| `references/vercel-composition-patterns/SKILL.md` | React 组合模式、compound components、状态提升、React 19 API | 重构布尔 prop 爆炸/组件库时 |
| `references/react-state-management/SKILL.md` | 状态分类、Zustand/Redux Toolkit/Jotai/React Query、迁移指南 | 选型或重构状态管理时 |
| `references/nextjs-app-router-patterns/SKILL.md` | App Router、RSC、streaming、并行/拦截路由、数据获取 | 构建/迁移 Next.js App Router 时 |
| `references/nextjs-turbopack/SKILL.md` | Next.js 16+ Turbopack、缓存、HMR、middleware→proxy | 开发/调试 Next 16+ 构建时 |
| `references/vercel-react-view-transitions/SKILL.md` | `<ViewTransition>`、触发、CSS 类、共享元素、列表重排 | 实现页面/共享元素过渡时 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录；其中相对路径以该子目录为基准解析。

## 相关主技能

- 前端设计方向与视觉审查：`frontend-design`
- 生产级 UI 实现、无障碍、浏览器验证：`frontend-engineering`

## 来源与许可

本技能合并自：`vercel-react-best-practices`、`vercel-composition-patterns`、`react-state-management`、`nextjs-app-router-patterns`、`nextjs-turbopack`、`vercel-react-view-transitions`（完整原文与许可文件见各 `references/<原名>/`）。
