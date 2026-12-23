---
name: backend-architecture
description: >-
  Unified backend architecture and implementation suite: layered patterns,
  hexagonal ports and adapters, microservices, error handling, and FastAPI
  practices. Use when building or reviewing server-side services, designing
  layers and boundaries, handling errors/retries/circuit breakers, or writing
  FastAPI apps. 中文：后端架构、分层与六边形架构、微服务、错误处理/重试、
  FastAPI 项目结构与实现时使用。
version: "2.0.0"
metadata:
  domain: "backend-architecture"
  merged-from: "backend-patterns, hexagonal-architecture, microservices-patterns, error-handling, fastapi-patterns"
  upgraded-at: "2026-12-23"
---

# Backend Architecture（后端架构与实现主技能）

## 定位

这是后端架构与实现能力域的唯一入口：从**架构选型与边界**、**分层实现**、**错误与韧性**到 **FastAPI 落地**，帮助构建可测试、可维护、可演进的服务端系统。

## 何时使用

- 新建或重构后端服务、模块分层、领域边界。
- 实现 repository / service / middleware / 事务 / 队列 / 缓存等后端模式。
- 设计错误类型、API 错误映射、重试、熔断、用户可见错误。
- 编写或评审 FastAPI（Pydantic v2、依赖注入、async、测试）。
- 评估是否需要微服务、如何拆分与通信。

## 统一工作流

### 1. 先选架构，不先堆模式

1. 默认从**模块化单体**开始；只有边界清晰、团队/部署确实需要时才拆微服务。
2. 领域逻辑复杂、I/O 多、需要可测试性时，采用六边形（Ports & Adapters）：核心用例依赖抽象端口，适配器在边缘实现。
3. 明确用例边界（输入/输出/副作用），再定模块与文件布局。

### 2. 分层实现

1. 路由/Handler 保持薄：只做解析、校验、调用用例、映射响应。
2. Service/Use-case 层编排业务；Repository/端口负责持久化与外部调用。
3. 在 composition root 组装依赖；避免在业务代码里直接 new 客户端/读环境变量。
4. 常见模式按需使用：Repository、Service Layer、Middleware、事务边界、后台队列、缓存（Cache-Aside）、结构化日志。

### 3. 数据访问与性能

1. 防 N+1：批量查询、join、DataLoader 或预加载。
2. 事务边界清晰；避免在事务里做网络调用/长耗时操作。
3. 连接池、索引、分页与超时；查询优化交给 `database-patterns`。

### 4. 错误处理与韧性

1. 类型化错误：TypeScript 自定义 Error/Result、Python 异常层级、Go sentinel error + wrapping。
2. API 边界统一映射错误（状态码 + 稳定错误码 + 字段详情），不泄露堆栈/内部信息。
3. 外部依赖：超时、重试（指数退避 + 抖动）、熔断、降级、幂等。
4. 禁止静默吞错；日志保留上下文与 traceId；用户错误信息可操作但不泄露敏感信息。
5. React/前端错误边界不在本域处理，但 API 错误契约需与 `backend-api-design` 对齐。

### 5. FastAPI 落地（Python 项目）

1. 结构：app factory + lifespan、`config.py`（pydantic-settings）、schemas、dependencies、routers、services、tests。
2. Pydantic v2 schema 输入/输出分离；依赖注入复用鉴权/DB/配置。
3. async 路由中不要阻塞事件循环（同步 DB/IO 用线程池或改 async）。
4. 事务放在 service 层；路由不写业务逻辑。
5. 测试：httpx + pytest，覆盖成功/校验失败/权限/异常路径。

### 6. 微服务（确有必要时）

1. 按业务能力/团队边界拆分；每个服务独立数据所有权。
2. 通信：同步 API 用于查询，异步事件用于解耦；契约版本化。
3. 分布式事务用 Saga/Outbox 等模式；幂等与补偿。
4. 韧性：超时、重试、熔断、限流、可观测性；避免分布式单体。

### 7. 测试与验证

1. 用例层纯单元测试；适配器做集成测试；关键路径做端到端/契约测试。
2. 验证错误路径、重试、事务回滚、并发/幂等。
3. 运行项目既有 lint/type/test/build。

## 核心原则（合并去重）

- **边界优先**：先定义用例与端口，再选框架与存储。
- **简单优先**：模块化单体 > 微服务；能不加的抽象不加。
- **薄入口、厚用例**：路由/控制器不承载业务逻辑。
- **错误显式**：类型化、可映射、可重试、可观测。
- **外部依赖不可信**：超时、重试、熔断、幂等是默认。
- **测试按边界**：领域逻辑不依赖真实数据库即可测试。

## 冲突与优先级

1. 业务正确性、数据一致性与安全边界。
2. 现有系统架构与团队约定。
3. 可测试性与可维护性。
4. 模式纯度与个人偏好（不要为了“六边形”而过度分层）。

## 交付前检查清单

- [ ] 用例边界清晰；路由/Handler 足够薄。
- [ ] 领域逻辑不直接依赖框架/DB/外部 SDK（或已明确例外）。
- [ ] 事务边界正确；无事务内网络调用；无 N+1。
- [ ] 错误类型化并在 API 边界统一映射；无静默吞错。
- [ ] 外部调用有超时/重试/熔断/幂等策略。
- [ ] FastAPI：schema/DI/async/测试符合约定。
- [ ] 微服务拆分有清晰边界与数据所有权（如适用）。
- [ ] lint / typecheck / test 通过。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/backend-patterns/SKILL.md` | Node/Express/Next API 模式：Repository、Service、中间件、事务、缓存、队列、日志 | 实现 Node 后端或评审路由/数据访问时 |
| `references/hexagonal-architecture/SKILL.md` | Ports & Adapters 六步法、模块布局、TS 示例、多语言映射、迁移手册 | 设计/重构领域边界时 |
| `references/microservices-patterns/SKILL.md` | 服务拆分、通信、数据管理、韧性模式 | 评估/设计微服务时 |
| `references/error-handling/SKILL.md` | TS/Python/Go 错误模式、重试退避、熔断、用户错误信息、清单 | 设计错误体系或排查级联失败时 |
| `references/fastapi-patterns/SKILL.md` | FastAPI 项目结构、Pydantic v2、DI、async、鉴权、事务、测试、反模式 | 编写/评审 FastAPI 时 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录；其中相对路径以该子目录为基准解析。

## 相关主技能

- API 契约与接口设计：`backend-api-design`
- 数据库建模、迁移与 Redis：`database-patterns`
- 认证授权与安全加固：`security-audit`
- 日志/指标/追踪与性能：`observability-performance`
- 容器、K8s 与 CI/CD：`deployment-devops`

## 来源与许可

本技能合并自：`backend-patterns`、`hexagonal-architecture`、`microservices-patterns`、`error-handling`、`fastapi-patterns`（完整原文与许可文件见各 `references/<原名>/`）。
