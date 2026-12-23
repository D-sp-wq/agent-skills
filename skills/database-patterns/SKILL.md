---
name: database-patterns
description: >-
  Unified database suite for PostgreSQL schema design, indexing, query
  optimization, safe migrations, and Redis caching. Use when designing or
  reviewing PostgreSQL tables/indexes/RLS, writing zero-downtime migrations or
  backfills, tuning slow queries, or adding Redis caching, locks, rate limits,
  or pub/sub. 中文：PostgreSQL 表结构/索引/查询优化/RLS、数据库迁移、Redis 缓存/
  分布式锁/限流/消息时使用。
version: "2.0.0"
metadata:
  domain: "database-patterns"
  merged-from: "postgres-patterns, postgresql-table-design, database-migrations, redis-patterns"
  upgraded-at: "2026-12-23"
---

# Database Patterns（数据库与缓存主技能）

## 定位

这是数据库能力域的唯一入口：覆盖 **PostgreSQL schema 与查询**、**安全迁移**、**Redis 缓存与协调**。目标是在正确性、性能与零停机演进之间取得平衡。

## 何时使用

- 设计/评审 PostgreSQL 表、类型、约束、索引、分区、RLS。
- 排查慢查询、N+1、连接池、索引失效。
- 编写 schema/data 迁移、回填、零停机重命名/删除列。
- 使用 Redis 做缓存、会话、限流、分布式锁、pub/sub、Streams。

## 统一工作流

### 1. Schema 设计（PostgreSQL）

1. 先明确实体、关系、访问模式与数据量级；再选类型、约束、主键/外键。
2. 类型：用最小合适类型；时间用 `timestamptz`；金额用 numeric；半结构化数据按需用 JSONB；避免滥用 varchar 无长度/枚举不一致。
3. 约束优先于应用层假设：NOT NULL、UNIQUE、CHECK、FK 按业务需要启用。
4. 大表提前规划分区/归档；评估索引写入成本。
5. 多租户/敏感数据：按需启用 RLS 与最小权限。

### 2. 索引与查询

1. 按查询模式建索引（复合索引列顺序、部分索引、表达式索引、覆盖索引）；避免冗余索引。
2. 用 `EXPLAIN (ANALYZE, BUFFERS)` 验证；关注顺序扫描、估算偏差、N+1。
3. 分页避免大 OFFSET（优先 keyset/cursor）；批量写入用批量语句/COPY。
4. 连接池与超时配置；慢查询日志与监控。

### 3. 安全迁移（生产零停机）

1. 原则：forward-only、可回滚/可恢复、小步、可观测；迁移与代码发布解耦。
2. 加列：先可空/带默认（注意大表默认值行为）；回填分批；再加约束。
3. 加索引：`CREATE INDEX CONCURRENTLY`（非事务内）；验证有效性。
4. 重命名/删除列：expand-contract（先双写/双读，再切流，最后清理）。
5. 大回填：分批、限速、可中断、可重入、有进度与校验。
6. 工具工作流：Prisma / Drizzle / Kysely / Django / golang-migrate 按各自约定生成与审查 SQL；生产变更先 review SQL。
7. 回滚计划：应用回滚与 schema 兼容（旧代码能读新 schema）。

### 4. Redis 模式

1. 数据结构选型：String/Hash/List/Set/ZSet/Stream 按访问模式选择。
2. 缓存：Cache-Aside 为主；写穿/失效策略明确；TTL + 抖动防雪崩；tag/集合实现批量失效；防穿透/击穿（空值缓存、互斥重建）。
3. 会话：TTL、续期、注销失效。
4. 限流：固定窗口简单；滑动窗口用 Lua 保证原子；返回剩余配额与重试时间。
5. 分布式锁：`SET NX PX` + 唯一 token + Lua 释放；长任务考虑续期/fencing token；明确锁失效风险。
6. 消息：Pub/Sub 不持久（可丢）；需要可靠投递用 Streams + consumer group + ack。
7. Key 命名：`namespace:resource:id` 或 `resource:id:field`；避免大 key/hot key；设置 TTL；连接复用与超时。

### 5. 验证

1. 迁移在类生产数据量上演练；检查锁等待、复制延迟、回滚路径。
2. 查询优化前后对比 `EXPLAIN` 与延迟；缓存验证命中率与一致性。
3. 运行项目测试与迁移校验。

## 核心原则（合并去重）

- **访问模式驱动 schema 与索引**，不是范式教条。
- **约束尽量下沉数据库**；应用层不能替代数据完整性。
- **生产迁移零停机**：expand-contract、CONCURRENTLY、分批回填、向后兼容。
- **先测量再优化**：EXPLAIN/延迟/命中率说话。
- **缓存有失效策略**：没有失效策略的缓存是 bug。
- **锁与消息明确语义**：原子性、幂等、重试、丢失风险写清楚。

## 冲突与优先级

1. 数据正确性、完整性与可恢复性。
2. 生产可用性（零停机、锁与复制影响）。
3. 查询/写入性能与成本。
4. 开发便利性与工具偏好。

## 交付前检查清单

- [ ] 表类型、约束、主键/外键、可空性符合业务语义。
- [ ] 关键查询有合适索引，并用 EXPLAIN 验证。
- [ ] 迁移可回滚/可恢复；大表操作使用 CONCURRENTLY / 分批。
- [ ] 新旧代码与 schema 在发布窗口内兼容。
- [ ] 缓存有 TTL、失效策略、防穿透/雪崩措施。
- [ ] 限流/锁使用原子操作；锁有 token 与释放保护。
- [ ] Redis key 命名规范、无大 key/hot key 风险。
- [ ] 迁移与查询已在类生产数据量验证。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/postgres-patterns/SKILL.md` | PostgreSQL 索引速查、类型、常见模式、反模式、配置模板、RLS | 日常 schema/查询速查时 |
| `references/postgresql-table-design/SKILL.md` | 表设计核心规则、类型陷阱、约束、索引、分区、示例 | 设计/评审新表时 |
| `references/database-migrations/SKILL.md` | 迁移原则、安全清单、PostgreSQL 零停机模式、各工具工作流 | 写迁移/回填时 |
| `references/redis-patterns/SKILL.md` | 数据结构、缓存模式、会话、限流、分布式锁、pub/sub、Streams、key 设计 | 使用 Redis 时 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录；其中相对路径以该子目录为基准解析。

## 相关主技能

- API 契约与接口设计：`backend-api-design`
- 后端分层、错误处理与 FastAPI：`backend-architecture`
- 可观测性与性能优化：`observability-performance`

## 来源与许可

本技能合并自：`postgres-patterns`、`postgresql-table-design`、`database-migrations`、`redis-patterns`（完整原文与许可文件见各 `references/<原名>/`）。
