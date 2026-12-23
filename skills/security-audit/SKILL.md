---
name: security-audit
description: >-
  Unified defensive security suite: trust-boundary audits, code hardening, and
  authentication/authorization patterns. Use for security reviews, vulnerability
  audits, diff/PR security checks, threat modeling, input/auth/secrets/SSRF/
  injection hardening, or implementing sessions, JWT, OAuth2/OIDC, and RBAC.
  中文：安全审计、漏洞审查、威胁建模、代码安全加固、认证授权（会话/JWT/OAuth2/RBAC）时使用。
version: "2.0.0"
metadata:
  domain: "security-audit"
  merged-from: "security-audit, security-and-hardening, auth-implementation-patterns"
  upgraded-at: "2026-12-23"
---

# Security Audit & Hardening（安全审计与加固主技能）

## 定位

这是安全能力域的唯一入口：以**真实信任边界**为核心，完成从威胁建模、代码/差异审计、加固到认证授权的防御性安全流程。目标是给出**可验证证据、明确优先级和最小有效修复**，而不是堆砌泛泛的安全建议。

## 何时使用

- 安全审计、渗透测试式审查（需授权）、PR/diff/分支/MR 的安全评审。
- 构建接受外部输入、认证、授权、文件上传、外部请求、支付或敏感数据的功能。
- 设计或排查登录、会话、JWT、OAuth2/OIDC、RBAC/ABAC。
- 审查密钥、依赖、供应链、隐私与 AI/LLM 功能安全。

## 统一工作流

### 1. 先建边界与威胁模型

1. 画出资产、入口、信任边界与攻击面；明确谁可以访问什么。
2. 采用三层边界规则：
   - **Always Do**：输入校验、参数化查询、输出编码、最小权限、密钥不进代码。
   - **Ask First**：涉及生产数据、权限变更、破坏性测试、外部扫描。
   - **Never Do**：无授权攻击真实系统、泄露密钥/个人数据、绕过安全控制。
3. 遵循项目既有威胁模型与安全约定；没有时先补最小威胁模型。

### 2. 选择审计模式

1. **单变更审查**：聚焦 diff/分支/PR，检查新引入的信任边界问题。
2. **定向审查**：围绕认证、上传、模板、SQL、SSRF、反序列化等主题。
3. **完整六阶段审计**：规划 → 覆盖 → 证据收集 → 验证 → 分级 → 报告。
4. 每个确认发现必须包含：受影响的 principal、resource、security outcome 与具体证据；没有具体影响的候选不算确认。
5. 区分**优先级**与**确定性**；使用有界本地证据；不做无授权的破坏性利用。

### 3. 代码加固清单

1. 注入与访问控制：参数化查询、ORM 绑定、输出编码、服务端鉴权（不信任前端）。
2. 认证与会话：安全 cookie（HttpOnly/Secure/SameSite）、会话固定/续期/注销、MFA 按需。
3. 响应头与 CORS：CSP、HSTS、X-Content-Type-Options、严格的 CORS 白名单。
4. 输入与上传：类型/大小/内容校验、存储隔离、随机文件名、防路径穿越。
5. 服务端请求（SSRF）：URL 白名单、禁内网/元数据地址、重定向校验、超时。
6. 派生路径操作：规范化后校验前缀，防目录穿越。
7. 限流与滥用防护：登录、验证码、敏感接口、按用户/IP/租户限流。
8. 密钥：环境变量/密钥管理服务、不进日志/镜像/仓库、可轮换。
9. 依赖与供应链：锁文件、漏洞扫描、最小依赖、来源校验。
10. 隐私与 AI/LLM：最小化个人数据、日志脱敏、提示注入与工具权限边界。

### 4. 认证与授权模式

1. 区分 Authentication（你是谁）与 Authorization（你能做什么）。
2. 策略选择：服务端会话（浏览器优先）、JWT（短时效 + 刷新/轮换 + 撤销策略）、OAuth2/OIDC（委托登录）。
3. 授权：RBAC 为主，复杂场景 ABAC/策略引擎；默认拒绝，最小权限。
4. 常见陷阱：JWT 不校验算法/受众、token 存 localStorage、会话不轮换、权限只在 UI 校验、越权 IDOR。

### 5. 报告与修复

1. 报告结构：标题、严重级别、受影响位置、证据/复现（安全范围内）、影响、最小有效修复、验证方法。
2. 修复优先选择**最小有效源码修复**；补回归测试；确认修复不引入新边界问题。
3. 无法确认的项标注为“待验证”，不要夸大。

## 核心原则（合并去重）

- **防御性、源码优先、证据驱动**：每个结论有代码/运行时证据。
- **真实信任边界优先**：只报告违反真实边界的问题，不堆风格建议。
- **最小有效修复**：小改动解决根因，并补测试。
- **默认拒绝、最小权限、纵深防御**。
- **密钥与个人数据神圣**：不进代码、日志、镜像。
- **授权边界**：只在授权范围内测试，避免破坏性操作。

## 冲突与优先级

1. 用户授权范围与法律/合规约束。
2. 真实可利用性与影响（信任边界）。
3. 修复的最小性与可验证性。
4. 安全扫描器的告警数量/风格偏好。

## 交付前检查清单

- [ ] 明确信任边界、入口、资产与授权范围。
- [ ] 每个发现都有具体受影响对象与证据。
- [ ] 覆盖注入、鉴权/越权、会话、上传、SSRF、密钥、依赖、隐私。
- [ ] 认证/授权策略（会话/JWT/OAuth2/RBAC）与陷阱已核查。
- [ ] 修复为最小有效变更，并附验证/回归测试。
- [ ] 报告区分优先级与确定性，未确认项明确标注。

## 参考技能索引（完整原文）

| 参考目录 | 覆盖内容 | 何时打开 |
|---|---|---|
| `references/security-audit/SKILL.md` | 六阶段审计、运行模式、证据规则、优先级、报告、反模式、脚本/工具 | 做完整审计或安全评审时 |
| `references/security-and-hardening/SKILL.md` | 三层边界、加固控制清单、OWASP Top Ten、审查清单、验证 | 写/审业务代码安全时 |
| `references/auth-implementation-patterns/SKILL.md` | 认证 vs 授权、会话/JWT/OAuth2、RBAC、最佳实践与陷阱 | 实现或排查认证授权时 |

> 约定：每个 `references/<原名>/` 保留原子技能完整目录（含脚本/参考数据）；其中相对路径以该子目录为基准解析。

## 相关主技能

- API 契约与错误语义：`backend-api-design`
- 后端分层与错误处理：`backend-architecture`
- 可观测性与性能：`observability-performance`
- 部署与环境安全：`deployment-devops`

## 来源与许可

本技能合并自：`security-audit`、`security-and-hardening`、`auth-implementation-patterns`（完整原文与许可文件见各 `references/<原名>/`）。
