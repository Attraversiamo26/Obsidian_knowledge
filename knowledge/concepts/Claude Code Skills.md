---
concept: Claude Code Skills
aliases:
  - Skills
  - Agent Skills
---

# Claude Code Skills

## 定义
把可复用工作流封装成目录化技能，连同脚本、素材和约束一起交给 Agent 按需执行。

## 关键洞见
- （来源：[[2026-04-19-OpenClaw官方文档概览]])
- （来源：[[2026-04-19-OpenClaw使用案例分享沙龙笔记]])
- （来源：[[2026-04-19-OpenClaw-Agent与Skill架构详解]])

## 代表条目
- [[2026-04-19-OpenClaw官方文档概览|OpenClaw 官方文档概览]]
- [[2026-04-19-OpenClaw使用案例分享沙龙笔记|OpenClaw 使用案例分享沙龙笔记]]
- [[2026-04-19-OpenClaw-Agent与Skill架构详解|OpenClaw Agent 与 Skill 架构详解]]

## 相关概念
- [[concepts/Claude协作工作流]]
- [[concepts/上下文工程]]
- [[concepts/第二大脑]]

## 开放问题
- 哪些重复出现的知识整理动作应该继续沉淀成新 skill，而不是留在临时对话里？

## Dataview
```dataview
TABLE date, source, tags, confidence
FROM "knowledge"
WHERE file.folder = "knowledge" AND contains(concepts, this.file.link)
SORT date DESC
```
