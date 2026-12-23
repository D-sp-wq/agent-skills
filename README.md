# Agent Skills Suite · 智能体工程技能合集

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Skills](https://img.shields.io/badge/skills-19-blue.svg)](#技能目录)

**GitHub**: https://github.com/D-sp-wq/agent-skills · **Gitee**: https://gitee.com/dao-an/agent-skills

**19 个面向 AI 编程智能体的主技能**：13 个合并能力域 + 6 个独立技能。每个能力域只有一个入口，统一工作流 + 完整 `references/` 原文，兼容 **TRAE、Codex、DeepSeek Harness、码道（CodeArts）、WorkBuddy、Claude Code** 以及任何支持 `SKILL.md` 的 Agent Skills 运行时。

> 19 main skills for AI coding agents — 13 consolidated capability domains + 6 standalone skills. One entry point per domain, with full upstream references preserved. Works with any agent that supports the `SKILL.md` format.

---

## 为什么是这套技能

- **一个能力域一个主技能**：把原本 60 个功能重叠的技能合并成 19 个主技能，避免同类技能互相竞争、自动选择时“时严时宽”。
- **统一入口 + 完整细节**：主 `SKILL.md` 负责定位、工作流、优先级、检查清单和路由；被合并技能的完整原目录（含 `scripts/`、`assets/`、数据、许可证）保留在 `references/<原名>/`，细节与脚本不丢。
- **跨平台可用**：遵循 Agent Skills 规范（`SKILL.md` + YAML frontmatter），目录名与 `name` 一致，`description` ≤ 1024 字符，兼容码道等平台校验规则。
- **可追溯**：每个主技能列出合并来源；仓库附 `THIRD_PARTY_NOTICES.md` 与完整许可证文本。

---

## 技能目录

### 合并能力域（13）

| 主技能 | 能力域 | 合并来源 |
|---|---|---|
| [`frontend-design`](skills/frontend-design/SKILL.md) | 前端设计：艺术指导、UI/UX、高端视觉、设计打磨与审查 | frontend-design、design-taste-frontend、ui-ux-pro-max、premium-frontend-ui、design-review、make-interfaces-feel-better |
| [`frontend-engineering`](skills/frontend-engineering/SKILL.md) | 前端工程：组件架构、设计系统、无障碍、浏览器验证、HTML artifact | frontend-ui-engineering、frontend-patterns、web-design-guidelines、accessibility-engineering、frontend-a11y、tailwind-design-system、browser-testing-with-devtools、web-artifacts-builder |
| [`react-nextjs-patterns`](skills/react-nextjs-patterns/SKILL.md) | React / Next.js：性能、组合模式、状态、App Router、Turbopack、View Transitions | vercel-react-best-practices、vercel-composition-patterns、react-state-management、nextjs-app-router-patterns、nextjs-turbopack、vercel-react-view-transitions |
| [`backend-api-design`](skills/backend-api-design/SKILL.md) | API 与接口契约：REST/GraphQL、状态码、分页、错误、版本、幂等 | api-design、api-design-principles、api-and-interface-design |
| [`backend-architecture`](skills/backend-architecture/SKILL.md) | 后端架构：分层/六边形、微服务、错误处理、FastAPI | backend-patterns、hexagonal-architecture、microservices-patterns、error-handling、fastapi-patterns |
| [`database-patterns`](skills/database-patterns/SKILL.md) | 数据库：PostgreSQL schema/索引/查询/迁移、Redis 缓存/锁/限流 | postgres-patterns、postgresql-table-design、database-migrations、redis-patterns |
| [`security-audit`](skills/security-audit/SKILL.md) | 安全：信任边界审计、代码加固、认证授权 | security-audit、security-and-hardening、auth-implementation-patterns |
| [`observability-performance`](skills/observability-performance/SKILL.md) | 可观测性与性能：日志/指标/追踪/告警/runbook + 测量驱动优化 | observability-and-instrumentation、performance-optimization |
| [`deployment-devops`](skills/deployment-devops/SKILL.md) | 部署运维：Docker/Compose、Kubernetes、CI/CD、灰度与回滚 | docker-patterns、kubernetes-patterns、ci-cd-and-automation、deployment-pipeline-design |
| [`agent-workflow`](skills/agent-workflow/SKILL.md) | 智能体工作流：技能路由、需求澄清、设计拷问、计划与执行 | using-superpowers、brainstorming、writing-plans、executing-plans、grill-with-docs |
| [`coding-guidelines`](skills/coding-guidelines/SKILL.md) | 编码准则：先想后写、eval-first、极简/YAGNI、手术式修改、成本意识 | agentic-engineering、karpathy-guidelines、ponytail |
| [`code-review`](skills/code-review/SKILL.md) | 代码审查：Spec/Standards 双轴 + 五维质量审查、独立审查 | code-review、requesting-code-review、code-review-and-quality |
| [`codebase-understanding`](skills/codebase-understanding/SKILL.md) | 代码库理解：持久化知识图谱、架构导览、增量更新 | graphify、understand |

### 独立主技能（6）

| 主技能 | 用途 |
|---|---|
| [`systematic-debugging`](skills/systematic-debugging/SKILL.md) | 系统化根因调试，避免猜测式修补 |
| [`test-driven-development`](skills/test-driven-development/SKILL.md) | 红-绿-重构的 TDD 流程 |
| [`archify`](skills/archify/SKILL.md) | 架构/流程/时序/ERD 等交互式图表与一页说明 |
| [`skill-creator`](skills/skill-creator/SKILL.md) | 创建、修改、评估和优化 skill |
| [`mcp-builder`](skills/mcp-builder/SKILL.md) | 构建高质量 MCP 服务器 |
| [`last30days`](skills/last30days/SKILL.md) | 近 30 天多源社交/社区研究 |

---

## 安装

### 方式一：一键脚本（推荐）

**Windows（PowerShell）**

```powershell
# 安装全部技能到 TRAE CN 用户目录
./scripts/install.ps1 -Platform trae

# 安装到 Codex
./scripts/install.ps1 -Platform codex

# 只装一个技能，并覆盖已有版本
./scripts/install.ps1 -Platform dsh -Skill frontend-design -Force

# 自定义目录
./scripts/install.ps1 -Target "$HOME\.dsh\skills"
```

**macOS / Linux（bash）**

```bash
./scripts/install.sh --platform trae
./scripts/install.sh --platform codex --skill code-review --force
./scripts/install.sh --target ~/.dsh/skills
```

支持的 `--platform`：

| 平台 | 用户级 skills 目录 |
|---|---|
| `trae` | `~/.trae-cn/skills/` |
| `codex` | `~/.codex/skills/` |
| `dsh` | `~/.dsh/skills/` |
| `workbuddy` | `~/.workbuddy/skills/` |
| `codeartsdoer` | `~/.codeartsdoer/skills/`（码道 IDE / CLI） |
| `codeartswork` | `~/.codeartswork/skills/`（码道 Agent Space / 桌面端） |
| `claude` | `~/.claude/skills/` |

### 方式二：GitHub CLI（`gh skill`）

```bash
gh skill install D-sp-wq/agent-skills frontend-design --agent codex --scope user
```

### 方式三：手动复制

把 `skills/<技能名>/` 整个目录复制到上表对应的目录即可。安装后**重启应用或新开会话**，新技能才会出现在技能列表里。

---

## 使用方式

技能会按 `description` 自动匹配任务；同类任务多时，**在话里点名技能最稳**：

```text
用 frontend-design 主技能，做一个有编辑感的 SaaS 落地页。
先用 agent-workflow 梳理需求并写计划，再按 coding-guidelines 实现，最后用 code-review 审查。
帮我优化这个 Next.js 页面的首屏性能，按 react-nextjs-patterns 的优先级来。
用 security-audit 对这次改动做一次信任边界审计。
```

常见路由：

- 做界面 / 视觉设计 → `frontend-design`
- 写生产级 UI / 无障碍 / 浏览器验证 → `frontend-engineering`
- React / Next.js 性能、状态、路由、过渡动画 → `react-nextjs-patterns`
- 设计 API / 接口契约 → `backend-api-design`
- 写后端服务 / 分层 / 错误处理 / FastAPI → `backend-architecture`
- 表结构 / 索引 / 迁移 / Redis → `database-patterns`
- 安全审计 / 加固 / 认证授权 → `security-audit`
- 日志、指标、追踪、性能优化 → `observability-performance`
- Docker / K8s / CI/CD / 发布回滚 → `deployment-devops`
- 需求澄清、计划、执行流程 → `agent-workflow`
- 编码行为与极简原则 → `coding-guidelines`
- 代码审查 / PR 评审 → `code-review`
- 代码库架构理解 / 知识图谱 → `codebase-understanding`
- 调试 → `systematic-debugging`；TDD → `test-driven-development`；图表 → `archify`；技能/MCP 开发 → `skill-creator` / `mcp-builder`；近 30 天研究 → `last30days`

---

## 仓库结构

```text
.
├── skills/
│   ├── frontend-design/
│   │   ├── SKILL.md              # 统一入口：定位/工作流/原则/清单/路由
│   │   └── references/           # 被合并技能的完整原文（含 scripts/assets/数据/许可证）
│   ├── ...                       # 其余 12 个合并主技能
│   └── systematic-debugging/ ... # 6 个独立技能
├── scripts/
│   ├── install.ps1               # Windows 安装脚本
│   └── install.sh                # macOS / Linux 安装脚本
├── licenses/
│   ├── MIT.txt
│   └── Apache-2.0.txt
├── THIRD_PARTY_NOTICES.md        # 上游仓库、许可证与技能对应表
├── LICENSE
└── README.md
```

> 约定：`references/<原名>/` 内保留原子技能完整目录，其中出现的相对路径（如 `scripts/...`、`references/...`）以该子目录为基准解析。

---

## 贡献

欢迎提交 Issue / PR：

1. 新增或修改技能时，保持 `SKILL.md` 顶部 YAML frontmatter 含 `name` 与 `description`，且目录名与 `name` 一致（小写字母、数字、连字符）。
2. 若合并了新的上游技能，请把完整原文放入对应 `references/<原名>/`，并在 `THIRD_PARTY_NOTICES.md` 补充来源与许可证。
3. 更新主技能时，同步更新其“参考技能索引”和相关主技能路由。

---

## 许可证与致谢

- 本仓库的**原创整合、结构、脚本与文档**采用 [MIT License](LICENSE)。
- 合并进来的上游技能原文保留各自许可证（MIT / Apache-2.0），详见 [`THIRD_PARTY_NOTICES.md`](THIRD_PARTY_NOTICES.md)；完整许可证文本见 [`licenses/`](licenses/)。
- 感谢所有上游作者的开源贡献。

## 免责声明

部分技能包含可执行脚本与提示词，使用前请自行审阅 `SKILL.md` 及 `scripts/` 内容；因使用本仓库内容产生的风险由使用者自行承担。
