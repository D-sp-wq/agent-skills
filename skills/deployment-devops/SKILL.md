---
name: deployment-devops
description: >-
  Unified DevOps suite: Docker/Compose, Kubernetes workloads, CI quality gates,
  and multi-stage deployment pipelines with progressive delivery. Use when
  writing Dockerfiles or Compose services, Kubernetes manifests, CI workflows,
  or designing canary/rollback and environment promotion pipelines. 中文：Docker/
  Compose、Kubernetes 清单、CI/CD 流水线、灰度发布、回滚与环境晋级时使用。
version: "2.0.0"
metadata:
  domain: "deployment-devops"
  merged-from: "docker-patterns, kubernetes-patterns, ci-cd-and-automation, deployment-pipeline-design"
  upgraded-at: "2026-12-23"
---

# Deployment & DevOps（部署与运维主技能）

## 定位

这是部署运维能力域的唯一入口：从**容器化**、**Kubernetes 编排**、**CI 质量门禁**到**多阶段部署与渐进式发布**，确保变更安全、可重复、可回滚。

## 何时使用

- 编写/审查 Dockerfile、docker-compose、容器安全与本地开发环境。
- 编写/审查 Kubernetes Deployment/Service/Ingress/Probe/RBAC/HPA/Job 等清单。
- 搭建或修改 CI 工作流、质量门禁、测试/构建流水线。
- 设计多环境部署、审批门、预览环境、灰度/金丝雀、回滚与迁移兼容。

## 统一工作流

### 1. 容器化

1. 多阶段 Dockerfile：dependencies → dev → build → production（最小运行时镜像）。
2. 安全：固定具体 tag（禁 `:latest`）、非 root、drop capabilities、只读根文件系统（可行时）、不把密钥打进镜像层。
3. 本地开发：Compose 多服务 + `docker-compose.override.yml`（dev）；生产用显式 prod 配置。
4. 网络与卷：自定义网络、仅暴露必要端口、明确的卷策略与数据持久化。

### 2. CI 质量门禁

1. 基本流水线：install → lint → typecheck → unit test → build → security scan。
2. 按需加数据库集成测试、E2E、契约测试；依赖缓存与并行加速。
3. 失败信息要可被 agent/人直接定位；保护主分支，禁止绕过门禁。
4. 依赖更新自动化（Dependabot/Renovate）与 PR 检查。

### 3. 部署流水线与渐进式发布

1. 阶段划分：build → test → staging → approval → production；环境配置与密钥分离。
2. 策略：预览环境、feature flag、金丝雀/分批发布、健康检查与自动/手动回滚。
3. 回滚计划：应用回滚与数据库迁移兼容（expand-contract；保留 undo/forward 策略）。
4. 可观测性接入：发布前后看错误率/延迟/饱和度；发布失败自动停止晋级。

### 4. Kubernetes 生产模式

1. Deployment 骨架：副本、滚动策略、资源 requests/limits、安全上下文。
2. 探针：startupProbe 覆盖慢启动，readiness/liveness 接管；不要只靠 initialDelaySeconds。
3. 配置与密钥：ConfigMap/Secret；RBAC 最小权限 + 独立 ServiceAccount。
4. 弹性：HPA、PDB、命名空间 ResourceQuota；Job/CronJob 用于迁移与定时任务。
5. 调试：kubectl describe/logs/events、探针失败、OOM/驱逐、调度与网络排查；避免反模式（`:latest`、无 limits、无 requests）。

### 5. 验证

1. 本地构建镜像并运行关键路径；Compose/K8s 清单做 schema/干跑校验（如 `kubectl apply --dry-run=server`）。
2. CI 全绿；部署后健康检查、冒烟测试、回滚演练。
3. 记录发布清单与回滚步骤。

## 核心原则（合并去重）

- **一切可重复**：镜像固定版本、配置声明式、环境一致。
- **质量门禁强制**：没有通过 lint/type/test/build 的变更不进生产。
- **最小权限与最小镜像**：非 root、无密钥、少端口、少能力。
- **渐进式发布 + 可回滚**：金丝雀/feature flag/审批门；数据库迁移向后兼容。
- **可观测性驱动发布**：发布看指标，异常自动/快速回滚。
- **不把密钥写进镜像/仓库**。

## 冲突与优先级

1. 生产安全与可回滚性。
2. 变更速度与流水线耗时。
3. 成本（镜像大小、资源预留、构建缓存）。
4. 工具/平台偏好。

## 交付前检查清单

- [ ] Dockerfile 多阶段、固定 tag、非 root、无密钥。
- [ ] Compose 本地可启动；生产配置显式且安全。
- [ ] CI 覆盖 lint/type/test/build/安全扫描；主分支受保护。
- [ ] 部署有审批门/预览/灰度/回滚方案；数据库迁移兼容旧版本。
- [ ] K8s：startup/readiness/liveness 探针、requests/limits、RBAC、Secret 正确。
- [ ] 发布后健康检查/冒烟测试通过，指标正常。
- [ ] 回滚步骤已记录并可执行。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/docker-patterns/SKILL.md` | Compose 本地栈、多阶段 Dockerfile、网络/卷、容器安全、安装器测试 | 写 Docker/Compose 时 |
| `references/kubernetes-patterns/SKILL.md` | Deployment 骨架、探针、Service/Ingress、ConfigMap/Secret、RBAC、HPA/PDB、Job、调试、反模式 | 写/调 K8s 清单时 |
| `references/ci-cd-and-automation/SKILL.md` | 质量门禁、GitHub Actions、数据库/E2E、部署策略、环境管理、依赖自动化 | 搭 CI/CD 时 |
| `references/deployment-pipeline-design/SKILL.md` | 多阶段流水线、审批门、金丝雀、环境晋级、故障排查、迁移回滚 | 设计发布流水线时 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录；其中相对路径以该子目录为基准解析。

## 相关主技能

- 安全审计与加固：`security-audit`
- 可观测性与性能：`observability-performance`
- 数据库迁移：`database-patterns`

## 来源与许可

本技能合并自：`docker-patterns`、`kubernetes-patterns`、`ci-cd-and-automation`、`deployment-pipeline-design`（完整原文与许可文件见各 `references/<原名>/`）。
