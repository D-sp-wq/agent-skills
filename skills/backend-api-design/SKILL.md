---
name: backend-api-design
description: >-
  Unified API and interface design suite for REST, GraphQL, and module
  boundaries. Use when designing or reviewing endpoints, resource models, status
  codes, pagination, filtering, error envelopes, versioning, idempotency, or
  TypeScript interfaces and contracts between modules or frontend and backend.
  中文：REST/GraphQL API 设计、接口契约、资源命名、状态码、分页、错误格式、
  版本管理与模块边界设计时使用。
version: "2.0.0"
metadata:
  domain: "backend-api-design"
  merged-from: "api-design, api-design-principles, api-and-interface-design"
  upgraded-at: "2026-12-23"
---

# Backend API Design（API 与接口设计主技能）

## 定位

这是 API / 接口设计能力域的唯一入口：设计**稳定、直观、难以误用**的契约，覆盖 REST、GraphQL、模块边界、组件 props 与 TypeScript 类型接口。

## 何时使用

- 设计新 API 或评审现有 API 规范、OpenAPI/GraphQL schema。
- 定义前后端、服务间或模块间的类型契约与边界。
- 需要确定资源命名、状态码、分页/过滤/排序、错误响应、幂等、版本策略。
- 不适用：具体服务端架构实现（用 `backend-architecture`）、数据库建模（用 `database-patterns`）。

## 统一工作流

### 1. Contract First（先契约后实现）

1. 先写清资源、操作、输入/输出类型、错误模型、版本与兼容策略，再写实现。
2. 明确调用方与使用场景；接口要让“正确的用法容易，错误的用法困难”。
3. 优先复用项目现有风格；没有时按本技能约定建立统一规范。

### 2. REST 设计

1. 资源：名词、复数、小写 kebab-case；用子资源表达关系；动作少用动词。
2. 方法语义：GET/POST/PUT/PATCH/DELETE 各司其职；创建返回 201 + Location；删除返回 204/200。
3. 状态码：语义准确；验证错误 400/422 + 字段级 details；未认证 401；无权限 403；不存在 404；冲突 409；限流 429；服务端 5xx 不泄露内部细节。
4. 集合：分页（cursor 优先或 page/size）、过滤、排序、字段选择；返回一致的集合结构。
5. 部分更新：PATCH 语义清晰；区分“未提供”和“显式置空”。
6. 错误格式：统一 envelope（code、message、details、requestId/traceId）；不要 200 包一切。
7. 幂等：写操作支持 Idempotency-Key（尤其支付/下单/重试场景）。
8. 版本与演进：优先加法演进；破坏性变更走版本或迁移期；遵循 Hyrum's Law 与 One-Version Rule；提供弃用策略。
9. 限流与配额：明确响应头与 429 行为。

### 3. GraphQL 设计

1. Schema 以客户端使用场景建模；字段可空性表达真实语义。
2. 分页用 Connection/Edge 模式；避免无界列表。
3. 用 DataLoader/批处理避免 N+1；错误放在 errors 或显式联合类型中。
4. 演进：只增不删、字段弃用、输入/输出类型分离。

### 4. TypeScript 接口与模块边界

1. 输入/输出类型分离；用 discriminated union 表达变体；用 branded type 表达 ID。
2. 在边界处校验（运行时 schema），内部信任已校验类型。
3. 模块对外暴露窄接口；内部实现可替换；避免泄露内部数据结构。

### 5. 评审与验证

1. 按“是否可预测、是否一致、是否易误用、是否可演进”评审。
2. 写清示例请求/响应与错误案例；更新 OpenAPI/文档/契约测试。
3. 检查兼容性：新增字段是否可选、默认值是否改变、状态码是否变化。

## 核心原则（合并去重）

- **Contract First**：契约先于实现，文档与代码同步。
- **一致性**：命名、状态码、错误格式、分页结构全 API 统一。
- **边界校验**：所有外部输入在边界验证；内部信任类型。
- **加法优先**：优先新增而非修改；破坏性变更必须显式版本化。
- **幂等与可重试**：网络不可靠，写操作要能安全重试。
- **难以误用**：清晰命名、明确可空性、最小惊讶原则。

## 冲突与优先级

1. 现有调用方兼容性与业务约束。
2. 安全与权限边界。
3. 一致性与可演进性。
4. 风格偏好（REST vs GraphQL、分页风格等）。

## 交付前检查清单

- [ ] 资源命名、方法、状态码语义正确且全 API 一致。
- [ ] 错误响应结构统一，含字段级信息与 traceId，不泄露内部细节。
- [ ] 分页/过滤/排序/字段选择有明确约定与上限。
- [ ] 写操作幂等策略明确；限流行为明确。
- [ ] 版本/兼容/弃用策略清晰；无隐式破坏性变更。
- [ ] 类型契约输入输出分离，边界有运行时校验。
- [ ] 有请求/响应示例与契约测试或 schema 校验。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/api-design/SKILL.md` | REST 资源、URL、方法、状态码、分页、错误格式、版本、限流完整参考 | 设计/评审 REST 端点时 |
| `references/api-design-principles/SKILL.md` | REST + GraphQL 设计原则、版本策略、常见陷阱 | 需要 GraphQL 或建立团队 API 标准时 |
| `references/api-and-interface-design/SKILL.md` | Contract First、错误语义、边界校验、幂等、TypeScript 接口模式 | 设计跨模块/前后端契约时 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录；其中相对路径以该子目录为基准解析。

## 相关主技能

- 后端分层、错误处理、微服务与 FastAPI：`backend-architecture`
- 数据库 schema、索引、迁移与缓存：`database-patterns`
- 认证授权与安全加固：`security-audit`

## 来源与许可

本技能合并自：`api-design`、`api-design-principles`、`api-and-interface-design`（完整原文与许可文件见各 `references/<原名>/`）。
