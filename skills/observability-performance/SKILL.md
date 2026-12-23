---
name: observability-performance
description: >-
  Unified observability and performance suite: structured logs, metrics,
  tracing, alerting, runbooks, and measure-first optimization across frontend,
  backend, queries, and databases. Use when adding telemetry, investigating
  production behavior, improving Core Web Vitals, fixing N+1 or slow queries,
  or profiling and guarding against regressions. 中文：可观测性（日志/指标/追踪/
  告警/runbook）与性能优化（Core Web Vitals、N+1、慢查询、profiling、回归防护）时使用。
version: "2.0.0"
metadata:
  domain: "observability-performance"
  merged-from: "observability-and-instrumentation, performance-optimization"
  upgraded-at: "2026-12-23"
---

# Observability & Performance（可观测性与性能主技能）

## 定位

这是可观测性与性能能力域的唯一入口：让系统“从外部可回答发生了什么、为什么”，并用**测量驱动**的方式优化前端、后端、查询与数据库性能。

## 何时使用

- 新功能上线前需要日志/指标/追踪/告警，或线上问题无法定位。
- 需要编写/审查 runbook、SLO、告警规则。
- 有性能预算/SLA、Core Web Vitals 不达标、怀疑回归、N+1、慢查询、bundle 过大。
- 需要 profiling、Lighthouse CI、基准与回归防护。

## 统一工作流

### 1. 先定义“正常/达标”

1. 明确功能“working”的可验证定义与关键用户路径。
2. 定义性能预算：加载时间、响应时间 SLA、Core Web Vitals 目标（LCP/INP/CLS）。
3. 定义 SLO/SLI 与错误预算（如适用）。

### 2. 埋点与可观测性

1. 为每个问题选信号：日志（事件细节）、指标（趋势/告警）、追踪（跨服务延迟与依赖）。
2. 结构化日志：JSON、稳定字段（timestamp、level、service、traceId、userId 脱敏、error code）、无敏感数据。
3. 指标：请求率/错误率/延迟（RED）、资源使用（USE）、业务关键指标；控制基数。
4. 分布式追踪：跨服务传播 trace context；标注关键 span 与错误。
5. 告警：基于症状（错误率、延迟、饱和度），可操作、有阈值与 runbook；避免告警疲劳。
6. 验证遥测本身：触发一次已知路径，确认日志/指标/追踪/告警都能看到。

### 3. 性能优化（测量驱动）

1. **Measure**：用真实数据/Profiler/Lighthouse/EXPLAIN/慢查询日志定位，不猜测。
2. **Identify**：找最大瓶颈（前端：LCP/INP/CLS、bundle、图片/字体；后端：N+1、慢查询、序列化、锁；网络：瀑布流、缓存）。
3. **Fix**：一次只改一个瓶颈；选择最小有效改动。
4. **Verify**：同一指标前后对比；无改善则回滚。
5. **Guard**：加性能预算/CI 检查（bundle size、Lighthouse CI、查询基准、回归测试）。

### 4. 生产问题 Runbook

1. 先确认影响面与时间线（错误率、延迟、发布/配置变更）。
2. 用 traceId/requestId 串日志与追踪；定位最近变更与依赖。
3. 缓解优先（回滚/降级/限流/扩容），再根因分析；记录时间线与后续项。

## 核心原则（合并去重）

- **可观测性是功能的一部分**：与代码一起写，不是上线后补。
- **先测量再优化**：没有数据的优化是猜测。
- **症状告警 + 可操作 runbook**：每个告警都要能指向动作。
- **一次只改一个瓶颈**，验证后保留或回滚。
- **性能预算进 CI**：防止回归。
- **不记录敏感数据**；控制日志量与指标基数。

## 冲突与优先级

1. 正确性与安全性（脱敏、不泄露）。
2. 用户体验指标与 SLO。
3. 成本（日志量、指标基数、采样）。
4. 微优化与代码洁癖（无证据不改）。

## 交付前检查清单

- [ ] 已定义“working”标准、性能预算或 SLO。
- [ ] 关键路径有结构化日志、指标、追踪，且已验证可见。
- [ ] 告警基于症状、可操作，并有 runbook。
- [ ] 性能优化前有基线数据，优化后有对比结果。
- [ ] 无敏感数据进入日志/追踪标签；采样与基数合理。
- [ ] 已加回归防护（bundle/Lighthouse CI/基准测试）。
- [ ] 线上问题有明确排查路径（traceId → 日志 → 依赖 → 变更）。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/observability-and-instrumentation/SKILL.md` | 定义 working、信号选择、结构化日志、指标、追踪、告警、runbook、遥测验证 | 加埋点/告警或排查线上问题时 |
| `references/performance-optimization/SKILL.md` | Core Web Vitals、测量→定位→修复→验证→防回归、Lighthouse CI、N+1/查询优化 | 做性能优化或建性能门禁时 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录；其中相对路径以该子目录为基准解析。

## 相关主技能

- 后端架构与错误处理：`backend-architecture`
- 数据库索引/查询/缓存：`database-patterns`
- React/Next.js 性能规则：`react-nextjs-patterns`
- CI/CD 质量门禁：`deployment-devops`

## 来源与许可

本技能合并自：`observability-and-instrumentation`、`performance-optimization`（完整原文与许可文件见各 `references/<原名>/`）。
