---
name: codebase-understanding
description: >-
  Unified codebase understanding suite: build and query persistent knowledge
  graphs of code, docs, papers, and media, with architecture dashboards,
  guided tours, community detection, and incremental updates. Use for codebase
  architecture questions, onboarding, impact analysis, or when graphify-out/ or
  .ua/ knowledge graphs exist and should answer before raw file search. 中文：
  代码库理解、架构知识图谱、代码导览、依赖/影响分析、增量更新图谱时使用。
version: "2.0.0"
metadata:
  domain: "codebase-understanding"
  merged-from: "graphify, understand"
  upgraded-at: "2026-12-23"
---

# Codebase Understanding（代码库理解主技能）

## 定位

这是代码库理解能力域的唯一入口：把代码、文档、论文、图片、视频等输入转成**持久化知识图谱**，用于架构理解、新人导览、影响分析与问答。核心原则：**已有图谱先查图谱，再查原始文件**。

## 何时使用

- 回答“这个代码库怎么架构/模块怎么连/改这里会影响什么/从哪读起”。
- 新项目上手、生成架构报告/交互式导览、做代码审查前的上下文建立。
- 已有 `graphify-out/`、`.ua/` 或 `.understand-anything/` 图谱目录时（优先增量查询/更新）。
- 需要把大量文档/论文/媒体整理成可查询知识图谱。

## 统一工作流

### 1. 先探测已有图谱

1. 检查项目根目录是否存在 `graphify-out/`、`.ua/` 或旧版 `.understand-anything/`。
2. 存在则优先读取/查询已有图谱与报告，避免重复全量扫描。
3. 图谱过期（代码已变）时走增量更新路径，而不是直接重扫。

### 2. 选择流水线

**A. Graphify 流水线（通用多模态知识图谱）**

1. 确认 `graphify` 已安装并定位正确的 Python 解释器（uv tool / pipx / venv / 系统安装）。
2. 检测输入文件：代码走 AST 结构化抽取；文档/论文/图片/音视频走语义抽取（视频先转写）。
3. 实体与关系抽取后做社区检测；输出三件套：交互式 HTML、GraphRAG-ready JSON、`GRAPH_REPORT.md`。
4. 缓存与分块要可重入：清理过期缓存/中断残留，避免合并脏数据。
5. 多路径/GitHub 仓库合并时先做多源合并再构图。

**B. Understand 流水线（代码库专用交互图谱）**

1. Pre-flight 检查环境与忽略配置（`.gitignore`/忽略规则）。
2. SCAN → BATCH → ANALYZE：全量或增量分析代码结构与关系。
3. ASSEMBLE REVIEW → ARCHITECTURE → 命名容器 → TOUR（逐文件讲解）→ REVIEW → SAVE。
4. 产物：`.ua/knowledge-graph.json`（或旧目录）驱动交互式 Dashboard；按需生成 `knowledge-graph.json` 与导览。
5. 增量更新走确定性保存门，避免全量重算。

### 3. 查询与回答

1. 架构/依赖/调用链问题先查图谱节点与边，引用具体文件/符号作为证据。
2. 图谱缺少细节时再回退到原始文件搜索，并把新发现补充进图谱（如需要）。
3. 回答时区分“图谱确认的事实”与“推断”；给出关键文件与阅读路径。

### 4. 维护

1. 代码变更后更新图谱；定期清理过期缓存与残留分块。
2. 把 `graphify-out/` / `.ua/` 是否入库按团队约定处理（通常不入库或按需生成）。
3. 大仓库先限定范围/子目录，避免一次性全量分析成本过高。

## 核心原则（合并去重）

- **图谱优先**：已有图谱先查，减少重复扫描与上下文浪费。
- **证据可追溯**：节点/边/结论能对应到源文件与符号。
- **增量优于全量**：变更后增量更新，避免重算。
- **可重入与可恢复**：缓存、分块、保存门要能处理中断。
- **范围可控**：大仓库先限定范围，分阶段构建。
- **不把生成物当源码**：图谱是辅助理解产物，按团队约定管理。

## 冲突与优先级

1. 已有图谱与项目约定。
2. 源文件真实内容（图谱与源码冲突时以源码为准并更新图谱）。
3. 分析成本与范围。
4. 可视化形式偏好（HTML/Dashboard/报告）。

## 交付前检查清单

- [ ] 已检查并优先使用已有图谱。
- [ ] 输入范围、忽略规则与分析模式（全量/增量）明确。
- [ ] 产物完整：图谱 JSON + 报告/可视化 + 可追溯证据。
- [ ] 缓存/分块/中断恢复处理正确。
- [ ] 回答引用具体节点/边/文件，区分事实与推断。
- [ ] 大仓库范围受控，成本可接受。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/graphify/SKILL.md` | 多模态知识图谱完整流水线、安装/解释器检测、AST+语义抽取、社区检测、缓存与分块、输出格式 | 需要构建/更新通用知识图谱时 |
| `references/understand/SKILL.md` | 代码库交互图谱：Pre-flight、忽略配置、SCAN/BATCH/ANALYZE、架构、导览、保存门、Schema | 需要代码库架构导览/图谱查询时 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录（含脚本/模板/参考数据）；其中相对路径以该子目录为基准解析。两个上游技能的 CLI/脚本安装与参数以各自原文为准。

## 相关主技能

- 架构图/流程图可视化：`archify`
- 智能体工作流：`agent-workflow`
- 代码审查：`code-review`

## 来源与许可

本技能合并自：`graphify`、`understand`（完整原文与许可文件见各 `references/<原名>/`）。
