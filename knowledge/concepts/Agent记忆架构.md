---
concept: Agent记忆架构
aliases:
  - Agent Memory
  - Memory Architecture
---

# Agent记忆架构

## 定义
把当前上下文、长期事实、近期脉络和历史案例拆成不同层级，分别用匹配的存储与读取策略管理。

## 关键洞见
- （来源：[[2026-04-19-OpenClaw官方文档概览]])

## 代表条目
- [[2026-04-19-OpenClaw官方文档概览|OpenClaw 官方文档概览]]

## 相关概念
- [[concepts/上下文工程]]
- [[concepts/第二大脑]]
- [[concepts/OpenClaw与Agent编排]]

## 开放问题
- 哪些信息应继续结构化存储，哪些更适合摘要或语义检索？

## Dataview
```dataview
TABLE date, source, tags, confidence
FROM "knowledge"
WHERE file.folder = "knowledge" AND contains(concepts, this.file.link)
SORT date DESC
```
