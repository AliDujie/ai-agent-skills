# 发布到 GitHub AliDujie（本机需执行）

Cloud 环境：Cursor 已识别账号 **AliDujie**，但 **`gh` CLI 未登录**，无 `GH_TOKEN`，无法在此直接 `gh repo create` / push。

在已登录 AliDujie 的机器上执行：

```bash
# 1) 进入本目录（或先把 internal/github-publish/ai-agent-skills 拷到本地）
cd /path/to/ai-agent-skills

# 2) 创建仓库（若尚不存在）
gh repo create AliDujie/ai-agent-skills --public --source=. --remote=origin \
  --description "Qoder/QwenPaw agent skills: harness, memory, RSI, delivery" \
  --push

# 若仓库已用网页创建：
git init
git add .
git commit -m "feat: ai-agent-skills v0.2.0 (Nov 2026 iteration)"
git branch -M main
git remote add origin git@github.com:AliDujie/ai-agent-skills.git
git push -u origin main
```

预期 URL：https://github.com/AliDujie/ai-agent-skills

不要提交任何 `.env` / token。
