# reports 查询与健康报告

本目录存放每次 `find` 查询和 `health` 检查生成的结构化报告。

## 报告类型

### 查询报告（find）
由 `knowledge_ops.py find` 生成：
- 路径格式：`YYYY-MM-DD-{查询主题}.md`
- 内容：命中概念、命中条目、关键观点、建议延伸阅读

### 健康报告（health）
由 `knowledge_ops.py health` 或 `upgrade` 生成：
- 路径格式：`YYYY-MM-DD-knowledge-health.md`
- 内容：孤立条目、概念空白、过时条目、查询回流检查

## 使用方式

```bash
# 编译概念层 + 重建索引
python3 .openclaw/skills/knowledge-kb/scripts/knowledge_ops.py compile

# 查询并沉淀报告
python3 .openclaw/skills/knowledge-kb/scripts/knowledge_ops.py find "你的主题"

# 健康检查
python3 .openclaw/skills/knowledge-kb/scripts/knowledge_ops.py health

# 一键升级（repair + compile + health）
python3 .openclaw/skills/knowledge-kb/scripts/knowledge_ops.py upgrade
```

## 设计原则

- 报告由脚本**自动生成**，不建议手动编辑文件名（会破坏追溯链路）
- 同一天同一查询重复执行会覆盖旧报告（以最新为准）
- 报告里的人类可读结论可复制到对应条目的 `## 我的思考` 中长期沉淀
