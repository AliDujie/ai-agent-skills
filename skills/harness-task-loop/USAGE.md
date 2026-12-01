# harness-task-loop · 用法说明

## 解决什么

把「能聊天的 Demo」收成「能连续干活的 Agent」：先补 Harness（手脚、状态、校验、编排、交付），再谈 Skills/MCP/多 Agent。

## 典型触发语

- 「同样的模型，为什么别人做出 Agent」
- 「装了很多 MCP 还是不稳」
- 「常驻 Agent / always-on / Durable」
- 「Harness 要不要自己改自己」

## 最小检查清单（5 分钟）

1. 写完成判据（可勾选）。  
2. 指出哪一层空（五层表）。  
3. 标一处独立校验。  
4. 若跨天：五原语哪几个缺。  
5. 若要自改：本轮只动哪一块 + 用什么 held-out。

## 与其它 skill 分工

| 场景 | 用谁 |
|---|---|
| 外壳/常驻/自改 | **本 skill** |
| 长期记忆写入纪律 | `agent-memory-rules` |
| 宣称 RSI | `rsi-diagnose-first` |
| 工具授权 | `mcp-tool-gateway` |
| 全绿仍办错 | `eval-decision-trace` |

## 11 月升级要点（0.2.0）

对齐 Anthropic always-on 五原语、OpenAI「地图非手册」、自进化 harness 的模块化闸门。
