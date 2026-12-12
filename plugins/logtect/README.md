# logtect for Claude Code

Connects Claude Code to [logtect](https://logtect.com), so Claude can read and change your projects' tasks and docs over MCP — with your permissions, recorded as made by AI.

## What it does

- **Connects logtect's MCP server** (`https://logtect.com/api/mcp`). No terminal commands needed.
- **One history entry per instruction.** Before each logtect write, a hook tells logtect which of your instructions (prompts) the call belongs to. All changes Claude makes for one instruction appear as one entry in logtect's change history, and a person can revert them together.

The hook sends only ids: the Claude Code session id, the prompt id and the tool call id. It sends no prompt text, no replies and no file contents.

## Setup

1. Install the plugin (see the marketplace below).
2. Run `/mcp`, choose **plugin:logtect:logtect** and sign in to logtect in the browser.

That's all. Ask Claude something like "List my logtect projects".

## Install

In Claude Code, open `/plugins` → **Marketplaces** → add `quonji-inc/logtect-plugins`, then install **logtect** from **Plugins**. From a terminal:

```
claude plugin marketplace add quonji-inc/logtect-plugins
claude plugin install logtect@logtect
```

## 日本語

Claude Code を [logtect](https://logtect.com) につなぐプラグインです。Claude があなたの権限でタスクやドキュメントを読み書きでき、変更は「AI による変更」として記録されます。

- logtect の MCP サーバーへの接続を追加します（ターミナル操作は不要）。
- logtect に書き込む直前に、その操作がどの指示（プロンプト）によるものかを logtect に伝えます。1 回の指示で行われた変更は変更履歴の 1 件にまとまり、まとめて元に戻せます。
- 送るのは ID（セッション ID・プロンプト ID・ツール呼び出し ID）だけです。プロンプトの本文、返答、ファイルの内容は送りません。

インストール後に `/mcp` で **plugin:logtect:logtect** を選び、ブラウザで logtect にサインインしてください。

## Privacy

The hook sends only the three ids listed above. Claude's MCP calls send what Claude reads from or writes to logtect, as with any MCP connection. Help: https://logtect.com/help/connect
