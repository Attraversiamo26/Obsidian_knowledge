---
date: 2026-04-19
source: Karpathy Gist
source_type: article
source_url: https://gist.github.com/karpathy/442a6bf555914893e9891c11519de94f
author: Andrej Karpathy
tags:
- LLM-Wiki
- Karpathy
- 知识管理
- 第二大脑
- Obsidian
- 思维模型
concepts:
- '[[concepts/第二大脑]]'
- '[[concepts/Obsidian知识管理]]'
related:
- '[[concepts/第二大脑]]'
- '[[concepts/Obsidian知识管理]]'
- '[[2026-04-19-Karpathy-LLM-Wiki框架]]'
- '[[2026-04-19-OpenClaw使用案例分享沙龙笔记]]'
confidence: processed
---
# LLM Wiki — Karpathy 原版方案

## 核心观点

LLM Wiki 的核心区别是：**wiki 是一个持久的、复合的产物**。知识编译一次，然后保持最新，不需要每次查询时重新推导。交叉引用已经在那里，矛盾已经被标记，综合内容已经反映了你的所有阅读内容。随着添加的来源和问题的增加，wiki 不断丰富。

> [!quote] 核心理念
> "你从来不（或很少）自己写 wiki——LLM 写和维护所有内容。你负责 sourcing、exploration 和问正确的问题。LLM 做所有的苦力活——总结、交叉引用、归档和 bookkeeping。"

---

## 三层架构

| 层级 | 说明 | 归属 |
|------|------|------|
| **Raw Sources** | 原始资料（文章、论文、图片、数据文件） | 不可变，你的真相来源 |
| **The Wiki** | LLM 生成的 markdown 文件（摘要页、实体页、概念页、比较页） | LLM 全权拥有和维护 |
| **The Schema** | 文档（CLAUDE.md / AGENTS.md），告诉 LLM wiki 结构、约定和工作流 | 你和 LLM 共同演进 |

---

## 三个日常操作

### 🔄 Ingest（入库）

将新来源放入 raw 集合 → 让 LLM 处理。LLM 会：
- 读取来源
- 与你讨论要点
- 在 wiki 中写摘要页
- 更新索引
- 更新相关实体页和概念页（单条来源可能影响 10-15 个 wiki 页面）
- 追加日志

### 💬 Query（查询）

向 wiki 提问 → LLM 搜索相关页面 → 综合答案并引用来源。

**关键洞察：** 好的答案可以直接沉淀回 wiki 成为新页面。你的探索结果和来源一样复合进知识库。

答案可以有不同的形式：markdown 页面、比较表、幻灯片（Marp）、图表（matplotlib）、画布（Canvas）。

### 🔍 Lint（体检）

定期让 LLM 做健康检查：
- 查找页面间的矛盾
- 标记被新来源取代的老旧内容
- 找出没有入站链接的孤立页面
- 标记提及但没有独立页面的重要概念
- 补充缺失的交叉引用
- 发现可通过网络搜索填补的数据空白

LLM 善于建议新问题和寻找新来源。

---

## 两个特殊文件

### index.md（内容导向）

内容目录，每个页面有链接、一句话摘要和元数据。按类别组织（实体、概念、来源等）。LLM 每次入库时更新。回答查询时，LLM 先读 index 找到相关页面，再深入阅读。

**在小中规模（~100来源，~数百页面）效果出奇好，不需要 embedding-based RAG 基础设施。**

### log.md（时间导向）

按时间顺序的追加记录——入库、查询、lint 通过。每次操作有统一前缀（如 `## [2026-04-02] ingest | Article Title`），方便 unix 工具解析：`grep "^## \[" log.md | tail -5` 查最近5条。

---

## 最佳实践

| 工具 | 用途 |
|------|------|
| **Obsidian Web Clipper** | 浏览器扩展，将网页转 markdown，快速抓取来源 |
| **下载图片到本地** | Obsidian 设置 → Files and links → 固定附件目录；绑定热键 `Ctrl+Shift+D` 下载所有图片 |
| **Obsidian 图谱视图** | 查看 wiki 的形状——什么连接什么，哪些是中心页，哪些是孤儿页 |
| **Marp** | markdown 幻灯片格式，Obsidian 有插件，可直接从 wiki 内容生成演示 |
| **Dataview** | Obsidian 插件，查询页面 frontmatter，生成动态表格和列表 |
| **Git** | wiki 就是一个 git 仓库的 markdown 文件，版本历史、分支、协作免费获得 |

---

## 为什么它有效

维护知识库最繁琐的不是阅读或思考——而是 bookkeeping。更新交叉引用、保持摘要最新、标记新数据与旧数据的矛盾、维护数十页的一致性。人类放弃 wiki 是因为维护负担增长快于价值。

**LLM 不会厌倦，不会忘记更新交叉引用，一次可以触及 15 个文件。维护成本接近零。**

---

## 人的工作 vs LLM 的工作

| 人的工作 | LLM 的工作 |
|----------|-----------|
| 策划来源 | 所有其他工作 |
| 引导分析 | 总结 |
| 问好问题 | 交叉引用 |
| 思考这意味着什么 | 归档和 bookkeeping |

---

## 与 Knowledge 模块的对应

| LLM Wiki 概念 | Knowledge 模块对应 |
|---------------|------------------|
| Raw Sources | `inbox/manual/pending/` + `inbox/video/raw/` |
| The Wiki | `knowledge/YYYY-MM-DD-标题.md` |
| The Schema | `knowledge/AGENTS.md` |
| Ingest | `/knowledge-kb add` / `add-video` |
| Query | `/knowledge-kb find` |
| Lint | `knowledge_ops.py health` |
| index.md | `knowledge/_index.md` |
| log.md | 待实现 |

---

## 相关条目

- [[2026-04-19-Karpathy-LLM-Wiki框架]] - 抖音视频总结版
- [[2026-04-19-OpenClaw-Agent与Skill架构详解]] - OpenClaw 的 Agent/Skill 架构
- [[2026-04-19-knowledge模块接入说明]] - Knowledge 模块接入说明
