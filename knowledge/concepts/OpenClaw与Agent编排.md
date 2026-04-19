---
concept: OpenClaw与Agent编排
aliases:
  - OpenClaw
  - Agent Orchestration
---

# OpenClaw与Agent编排

## 定义
围绕多 Agent 的连接、调度和执行，把上下文、工具和外部系统编排成可持续运转的自动化流程。

## 关键洞见
- （来源：[[2026-04-19-OpenClaw官方文档概览]])
- （来源：[[2026-04-19-OpenClaw使用案例分享沙龙笔记]])
- （来源：[[2026-04-19-OpenClaw-Agent与Skill架构详解]])

## 代表条目
- [[2026-04-19-OpenClaw官方文档概览|OpenClaw 官方文档概览]]
- [[2026-04-19-OpenClaw使用案例分享沙龙笔记|OpenClaw 使用案例分享沙龙笔记]]
- [[2026-04-19-OpenClaw-Agent与Skill架构详解|OpenClaw Agent 与 Skill 架构详解]]

## 相关概念
- [[concepts/Agent记忆架构]]
- [[concepts/个人AI操作系统]]
- [[concepts/Claude Code Skills]]

## 开放问题
- 哪些 OpenClaw 经验已经上升为通用编排原则，值得抽象到概念层？

## Dataview
```dataview
TABLE date, source, tags, confidence
FROM "knowledge"
WHERE file.folder = "knowledge" AND contains(concepts, this.file.link)
SORT date DESC
```
