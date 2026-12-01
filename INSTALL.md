# 安装指南（Qoder / QwenPaw）

## 前置

- Qoder：`~/.qoder/skills/`
- QwenPaw / CoPaw：`~/.copaw/workspaces/<workspace>/skills/` 与可选 `~/.copaw/skills/`
- 不修改既有 `SOUL.md`

## 方式 A：脚本

```bash
chmod +x scripts/install.sh
./scripts/install.sh
```

脚本将每个 `skills/*/SKILL.md` 复制到：

- `~/.qoder/skills/<name>/`
- `~/.copaw/skills/<name>/`
- 若存在：`~/.copaw/workspaces/dujie-Agent/skills/<name>/`
- 若存在：`~/.copaw/workspaces/default/skills/<name>/`

并尝试在工作区 `skill.json` 中加性注册（已存在则跳过）。

## 方式 B：手动

对每个 skill 名：

```bash
NAME=harness-task-loop
mkdir -p ~/.qoder/skills/$NAME
cp skills/$NAME/SKILL.md ~/.qoder/skills/$NAME/
```

QwenPaw 同理复制到对应 `skills/`，并在该工作区 `skill.json` 增加：

```json
{ "name": "harness-task-loop", "enabled": true }
```

（字段名以你本地既有 `skill.json` 为准，保持加性。）

## 调用

会话中点名 skill 名或说场景关键词（Harness / 长期记忆 / RSI / 办得成 / MCP 授权 / eval 全绿 / 去 AI 味）。

## Mac 离线说明

若本机未同步本仓库，可先从 Project store 的 `internal/ai-agent-skills-pack/` 复制同等 `SKILL.md`。
