---
date: 2026-04-19
source: 内部配置
source_type: note
source_url: ''
tags:
- 系统配置
- knowledge模块
concepts: []
related: []
confidence: processed
---
# knowledge 模块接入说明

## 核心观点

本 workspace 已完成 knowledge 模块接入，建立了外部知识的收录、索引、检索和视频/音频素材处理机制。模块遵循"先索引后全文"的检索原则，每条知识必须同时保留摘要和原始内容。

## 我的思考

knowledge 模块是本 AI Agent 工作空间的必要扩展，用于系统化管理外部学习资料、研究笔记和视频内容。接入过程保持了对现有 AGENTS.md 体系的最大克制，未做任何重构。

## 原始内容

## 模块结构

- `knowledge/AGENTS.md` — 模块路由与规则说明
- `knowledge/_index.md` — 检索入口索引
- `knowledge/inbox/manual/` — 手动文档待处理流水线
- `knowledge/inbox/video/` — 视频/音频素材处理流水线
- `knowledge/YYYY-MM-DD-*.md` — 正式知识条目

## 配套 skill

`knowledge-kb`（安装于 `~/.openclaw/workspace/skills/knowledge-kb/`）提供三个命令：
- `/knowledge-kb add [内容或URL]` — 收录新知识
- `/knowledge-kb find [查询]` — 检索已有知识
- `/knowledge-kb add-video [文件或目录]` — 处理视频/音频素材
