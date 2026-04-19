---
concept: Obsidian知识管理
aliases:
  - Obsidian PKM
  - Vault Workflow
---

# Obsidian知识管理

## 定义
以 Obsidian 作为本地优先的知识底座，用链接、属性和视图把静态 Markdown 组织成可导航的知识网络。

## 关键洞见
- （来源：[[2026-04-19-OpenClaw使用案例分享沙龙笔记]])
- （来源：[[2026-04-19-LLM-Wiki-Karpathy原版方案]])
- （来源：[[2026-04-19-Karpathy-LLM-Wiki框架]])

## 代表条目
- [[2026-04-19-OpenClaw使用案例分享沙龙笔记|OpenClaw 使用案例分享沙龙笔记]]
- [[2026-04-19-LLM-Wiki-Karpathy原版方案|LLM Wiki — Karpathy 原版方案]]
- [[2026-04-19-Karpathy-LLM-Wiki框架|Karpathy 的 LLM Wiki 框架：三层结构 + 三个日常动作]]

## 相关概念
- [[concepts/第二大脑]]
- [[concepts/上下文工程]]
- [[concepts/Claude协作工作流]]

## 开放问题
- 除了 concepts/ 之外，哪些导航层最值得补成 Bases 或 Dataview 视图？

## Dataview
```dataview
TABLE date, source, tags, confidence
FROM "knowledge"
WHERE file.folder = "knowledge" AND contains(concepts, this.file.link)
SORT date DESC
```
