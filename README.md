# ai-agent-skills

渡劫 / AliDujie · 面向 **Qoder** 与 **QwenPaw（CoPaw）** 的 Agent 工程技能包。

从 2026 年 11 月 AI Agent 笔记主题（Harness · 记忆 · 办得成）与公开工程文献蒸馏：**7 个 skill，质量优先，加性安装**。

## Skills

| 目录 | 版本 | 用途 |
|---|---|---|
| [skills/harness-task-loop](skills/harness-task-loop/) | 0.2.0 | Agent = Model + Harness；常驻五原语；自改闸门 |
| [skills/agent-memory-rules](skills/agent-memory-rules/) | 0.2.0 | 规则+证据；dreaming；Memory Tax |
| [skills/rsi-diagnose-first](skills/rsi-diagnose-first/) | 0.2.0 | 先诊断的 RSI；状态继承；改动台账 |
| [skills/bancheng-delivery](skills/bancheng-delivery/) | 0.2.0 | 答得对→办得成；可执行本体 |
| [skills/mcp-tool-gateway](skills/mcp-tool-gateway/) | 0.2.0 | Tool Call ≠ 授权 |
| [skills/eval-decision-trace](skills/eval-decision-trace/) | 0.2.0 | 全绿 ≠ 做对 |
| [skills/dujie-research-handji](skills/dujie-research-handji/) | 0.2.0 | 研究手记去 AI 味 |

每个 skill 目录含：

- `SKILL.md` — Agent 可加载正文（YAML frontmatter：`name` / `description` / `version`）
- `USAGE.md` — 人读：触发语、分工、升级要点

## 快速安装

见 [INSTALL.md](INSTALL.md)。摘要：

```bash
git clone https://github.com/AliDujie/ai-agent-skills.git
cd ai-agent-skills
./scripts/install.sh   # 或按 INSTALL.md 手动复制到 ~/.qoder 与 ~/.copaw
```

## 设计原则

1. **加性**：不覆盖 SOUL / 既有无关 skill  
2. **宁缺毋滥**：能并入旧 skill 的信号不新建目录  
3. **可核对**：步骤可勾选；反模式写死  
4. **无密钥**：仓库不含任何 token / `.env`

## 文档

- [CHANGELOG.md](CHANGELOG.md)
- [INSTALL.md](INSTALL.md)

## License

MIT
