# knowledge 模块 — 路由与规则

## 检索入口
- **默认检索** → 先读 `knowledge/_index.md`，通过标签/摘要定位候选条目
- **需要细节时** → 再打开对应条目全文 `knowledge/YYYY-MM-DD-标题.md`
- **禁止** 默认全量扫描 `knowledge/*.md`

## 条目命名
- 格式：`YYYY-MM-DD-简短描述.md`
- 日期为收录日期，非源内容日期

## 条目结构
每条知识必须同时包含摘要和原文，不允许只存其一：
```markdown
---
date: 2026-04-19
source: X/@someone
source_type: article
source_url: "https://..."
tags:
  - AI学习
  - Agent
confidence: processed
---
# 标题
## 核心观点
[1-3句摘要]
## 我的思考
[与当前工作的关联，可选]
## 原始内容
[保留全量正文/全量转写]
```

## inbox 流转规则
| 状态 | 路径 | 说明 |
|------|------|------|
| 待处理 | `inbox/manual/pending/` | 手动收集的文档，待入库 |
| 已入库 | `inbox/manual/processed/` | 原文档已入库，备查 |
| 待审核 | `inbox/manual/review/` | 疑似重复/冲突/无法确认 |
| 视频素材 | `inbox/video/raw/` | 原始视频/音频，投喂目录 |

流转：
- 确认入库 → 生成正式条目 → 更新 `_index.md` → 原文移入 `processed/`
- 无法判断 → 移入 `review/`
- 视频/音频 → 转写后入库

## 视频/音频处理
使用 `knowledge-kb` skill 的 `add-video` 命令：
```
/knowledge-kb add-video [视频文件或目录]
```
详细见 skill 说明。

## 每次新增条目后
必须同步更新 `knowledge/_index.md`（标签索引 + 最近收录 + 条目数）

## 概念层与编译

`compile` 是系统维护的核心操作，每次新增条目后建议执行：
```bash
python3 .openclaw/skills/knowledge-kb/scripts/knowledge_ops.py compile
```

compile 会：
1. 扫描所有条目，检测关联概念（基于标签 + 关键词）
2. 生成 `knowledge/concepts/{概念名}.md`
3. 更新条目的 `concepts` 和 `related` frontmatter
4. 重建 `_index.md`

## 健康检查

定期执行 health 和 tidy：
```bash
# 健康报告（孤立条目 / 概念空白 / 过时条目）
python3 .openclaw/skills/knowledge-kb/scripts/knowledge_ops.py health

# 整理标签 + 重建概念层（一键修复）
python3 .openclaw/skills/knowledge-kb/scripts/knowledge_ops.py tidy

# 一键升级（repair + compile + health）
python3 .openclaw/skills/knowledge-kb/scripts/knowledge_ops.py upgrade
```

## 查询与报告

find 支持把主题检索整理进 `knowledge/reports/`，形成可追溯的知识积累：
```bash
python3 .openclaw/skills/knowledge-kb/scripts/knowledge_ops.py find "你的主题关键词"
```

## skill
`knowledge-kb`（已安装）负责 add / find / add-video / compile / health / tidy 六个命令
