---
date: 2026-04-19
source: 京东云开发者社区
source_type: article
source_url: https://developer.jdcloud.com/article/4475
author: jd***
tags:
- OpenClaw
- Agent架构
- Skill机制
- 子Agent
- 多渠道
- 技术深度
concepts:
- '[[concepts/上下文工程]]'
- '[[concepts/Claude Code Skills]]'
- '[[concepts/OpenClaw与Agent编排]]'
related:
- '[[concepts/上下文工程]]'
- '[[concepts/Claude Code Skills]]'
- '[[concepts/OpenClaw与Agent编排]]'
- '[[2026-04-19-OpenClaw官方文档概览]]'
- '[[2026-04-19-OpenClaw使用案例分享沙龙笔记]]'
confidence: processed
---
# OpenClaw Agent 与 Skill 架构详解

## 核心观点

OpenClaw 同时存在两种互补架构：**Skill（知识注入）** 和 **Subagent（并行执行）**。Skill 通过 SKILL.md 为 Agent 注入领域知识，Subagent 通过独立 session 实现并行和上下文隔离。两者不是替代，而是互补。

---

## OpenClaw 与其他框架的对比

| 维度 | 传统 Chatbot | LangChain/LlamaIndex | AutoGPT | OpenClaw |
|------|-------------|----------------------|---------|----------|
| 核心定位 | 意图匹配 | LLM 编排链/索引 | 自主目标分解 | 生产级多渠道 Agent 平台 |
| 运行模式 | 请求-响应 | 请求-响应/链式 | 自主循环 | Gateway 常驻 + 多 session |
| 渠道支持 | 单一 | 无内建 | Web UI | 10+ 内建渠道 |
| 知识扩展 | 硬编码 | RAG/工具注册 | 插件市场 | Skill 按需加载 |
| 并行执行 | 不支持 | 有限 | 有限 | 子 Agent 原生并行 |
| 容错能力 | 基本重试 | 有限 | 有限 | 多层容错（Auth轮换+模型回退+上下文压缩）|

---

## Agent 核心架构

### ReAct 循环

Agent 执行引擎在 `src/agents/pi-embedded-runner/run.ts` 中实现，基于 ReAct 范式：

```
Reasoning → Acting → Observation → 重复直到完成
```

### 执行流程

1. 准备 workspace 目录
2. 加载 Skill entries（复用 snapshot 或重新加载）
3. 构建 System Prompt（注入 Skill 菜单、工具说明、身份信息）
4. 创建工具集（文件操作、命令执行、消息发送、子 Agent 管理等）
5. 调用 pi-coding-agent 完成一次 LLM 对话
6. 处理工具调用结果、流式输出、上下文压缩

---

## Skill 机制详解

### 6 层加载优先级

| 优先级 | 来源 | 目录 |
|--------|------|------|
| 1 | openclaw-extra | 插件目录 |
| 2 | openclaw-bundled | 内置 `skills/` |
| 3 | openclaw-managed | `~/.openclaw/skills` |
| 4 | agents-skills-personal | `~/.agents/skills` |
| 5 | agents-skills-project | `<workspace>/.agents/skills` |
| 6 | openclaw-workspace | `<workspace>/skills` |

高优先级覆盖低优先级同名 Skill。

### Skill 过滤机制

`shouldIncludeSkill()` 执行多层过滤：
- 配置禁用 → 排除
- 内置白名单 → 需在 allowBundled 列表中
- 运行时资格 → 检查 OS、工具、环境变量

### 菜单注入

Skill 摘要（name/description/location）注入 System Prompt，**不包含完整内容**，控制 Token 消耗。Agent 自主选择，**never read more than one skill up front**。

---

## 子 Agent（Subagent）架构

### 适用场景

| 场景 | 问题 | 子 Agent 方案 |
|------|------|--------------|
| 并行任务 | 串行执行耗时过长 | 多个子 Agent 并行处理 |
| 长时间任务 | 阻塞主 Agent | 子 Agent 后台执行 |
| 上下文隔离 | 不同任务互相污染 | 每个子 Agent 独立 session |
| 资源密集型 | 大规模搜索消耗大量 Token | 子 Agent 可用更便宜的模型 |

### sessions_spawn 参数

```typescript
{
  task: string;           // 必需：任务描述
  label?: string;        // 可选：标签
  agentId?: string;      // 可选：指定 Agent 配置
  model?: string;        // 可选：模型覆盖
  runTimeoutSeconds?: number;
  mode?: "run" | "session";  // 一次性 or 持久会话
  cleanup?: "delete" | "keep";  // 结束后清理策略
}
```

### 生命周期事件

- `subagent-complete` — 正常完成
- `subagent-error` — 执行出错
- `subagent-killed` — 被主动终止
- `subagent-session-reset` — session 被重置
- `subagent-session-delete` — session 被删除

### 推送式结果返回

子 Agent 完成后**逐个推送**而非统一返回，优势：提前处理、提前终止、渐进反馈、部分失败不影响其他。

### steer（重定向）— 核心容错机制

当子 Agent 偏离时，主 Agent 可以重新指挥：
1. 中断当前工作
2. 清空队列
3. 确认停止
4. 发送新指令
5. 子 Agent 以新指令继续

---

## Skill 与子 Agent 的协作

| 维度 | Skill | 子 Agent |
|------|-------|---------|
| 本质 | 知识文档（SKILL.md） | 独立进程/会话 |
| 执行方式 | 注入当前 Agent 上下文 | 独立 session 运行 |
| 状态 | 共享父 session | 完全独立 |
| 并发 | 不能并行 | 可以并行 |
| Token 消耗 | 共享当前 session | 独立消耗 |
| 通信方式 | 通过共享上下文 | 完成后 announce 回父 Agent |

**实际使用：** Agent 读取 Skill 获得知识 → 创建多个子 Agent 并行执行 → 子 Agent 自身也可使用 Skill。

---

## 原始内容

（详见 https://developer.jdcloud.com/article/4475）
