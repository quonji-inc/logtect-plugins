# logtect plugins

Plugins that connect AI coding agents to [logtect](https://logtect.com), a project management service where people and AI agents work on the same tasks and docs.

| Plugin | For | What it does |
| --- | --- | --- |
| [logtect](plugins/logtect) | Claude Code | Connects logtect's MCP server; groups each instruction's changes into one history entry; keeps the conversation behind them (conversation log) |

## Add this marketplace

Claude Code: `/plugins` → **Marketplaces** → add `quonji-inc/logtect-plugins` → **Plugins** → install **logtect**.

Or from a terminal:

```
claude plugin marketplace add quonji-inc/logtect-plugins
claude plugin install logtect@logtect
```

Then run `/mcp`, choose **plugin:logtect:logtect** and sign in.

## 日本語

AI エージェントを [logtect](https://logtect.com) につなぐプラグインのマーケットプレイスです。Claude Code の `/plugins` → **Marketplaces** で `quonji-inc/logtect-plugins` を追加し、**Plugins** から **logtect** をインストールしてください。そのあと `/mcp` で **plugin:logtect:logtect** を選んでサインインします。

## License

MIT
