---
date: 2026-04-19
source: '@Karpathy via 抖音'
source_type: video
source_url: https://v.douyin.com/sHdlmb9Z8ZQ/
tags:
- AI知识库
- Karpathy
- Obsidian
- 知识管理
- 思维模型
concepts:
- '[[concepts/Obsidian知识管理]]'
related:
- '[[concepts/Obsidian知识管理]]'
- '[[2026-04-19-LLM-Wiki-Karpathy原版方案]]'
- '[[2026-04-19-OpenClaw使用案例分享沙龙笔记]]'
confidence: processed
---
# Karpathy 的 LLM Wiki 框架：三层结构 + 三个日常动作

## 核心观点

LLM Wiki 不是新技术，而是一套每个人今天就能开始用的思维模型。核心三层 + 三个日常动作，构成"收集→整理→检索→维护"的完整闭环。

> [!important] 最容易被忽视的一点
> 你让 AI 生成了一堆精美 Wiki，自己从不读、不用来决策——那再精致也只是"结构化垃圾场"。

---

## 三层结构

| 层级 | 说明 |
|------|------|
| **📁 Raw Source** | 你收集的原始资料（文章、视频、笔记） |
| **📝 The Wiki** | AI 帮你提炼的精华（结构化条目） |
| **⚙️ The Schema** | 你和 AI 的协作规则（workflow 和约束） |

---

## 三个日常动作

### 🔄 Ingest - 喂资料

将原始资料投喂给 AI，自动更新 10-15 个相关页面。资料进入 → AI 提炼 → 关联到已有知识网络。

### 💬 Query - 提问得答案

向知识库提问，好的答案直接回写成 Wiki 条目，沉淀进正式知识层。

### 🔍 Lint - 定期体检

定期检查知识库，找出：矛盾内容、过时条目、孤立页面（无任何关联的页面）。

---

## 与 Knowledge 模块的对应

| LLM Wiki 概念 | Knowledge 模块对应 |
|---------------|------------------|
| Raw Source | `inbox/manual/pending/` / `inbox/video/raw/` |
| The Wiki | `knowledge/YYYY-MM-DD-标题.md` |
| The Schema | `AGENTS.md` / `knowledge/AGENTS.md` |
| Ingest | `/knowledge-kb add` / `add-video` |
| Query | `/knowledge-kb find` |
| Lint | `knowledge_ops.py health` |

---

## 原始内容

> 5.69 R@K.jP Zzt:/ 04/27 跟Karpathy学搭建AI知识库-Obsidian实践
> Karpathy（OpenAI创始人之一、特斯拉前AI总监）最近发了个LLM Wiki框架，3天5000 star🔥
> 读完我发现：这不是什么新技术，而是一套每个人今天就能开始用的思维模型
> 核心就三层结构： 📁 Raw Source - 你收集的原始资料 📝 The Wiki - AI帮你提炼的精华 ⚙️ The Schema - 你和AI的协作规则
> 三个日常动作： 🔄 Ingest - 喂资料给AI，自动更新10-15个相关页面 💬 Query - 提问得答案，好答案直接回写成Wiki 🔍 Lint - 定期体检，找矛盾、过时内容、孤立页面
> 但最容易被忽视的是： 你让AI生成了一堆精美Wiki，自己从不读、不用来决策 那再精致也只是"结构化垃圾场"
> # 知识管理 # AI知识库 # Obsidian # 笔记方法 # Karpathy
> https://v.douyin.com/sHdlmb9Z8ZQ/

---

## 相关条目

- [[2026-04-19-knowledge模块接入说明]] - Knowledge 模块接入说明
