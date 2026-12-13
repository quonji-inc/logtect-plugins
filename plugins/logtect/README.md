# logtect for Claude Code

Connects Claude Code to [logtect](https://logtect.com), so Claude can read and change your projects' tasks and docs over MCP — with your permissions, recorded as made by AI.

## What it does

- **Connects logtect's MCP server** (`https://app.logtect.com/api/mcp`). No terminal commands needed.
- **One history entry per instruction.** Before each logtect write, a hook tells logtect which of your instructions (prompts) the call belongs to: it sends only the session id, the prompt id and the tool call id. All changes Claude makes for one instruction appear as one entry in logtect's change history, and a person can revert them together.
- **Conversation log.** Hooks send each of your prompts and Claude's final reply of the turn, so people can read why a change was made. logtect keeps only sessions that changed logtect (the whole session, with the changes marked); other sessions are shown to no one, you included, and deleted within a day. Tool output, file contents and thinking are never sent; obvious secrets are masked before saving. It is on by default: turn it off, or choose what project members see, in logtect under **Settings → Connect AI agents (MCP) → Conversation log**.

## Setup

1. Install the plugin (see below).
2. Run `/mcp`, choose **plugin:logtect:logtect** and sign in to logtect in the browser.

That's all. Ask Claude something like "List my logtect projects".

If you also added logtect by hand (`claude mcp add … logtect https://app.logtect.com/api/mcp`), remove that server (`claude mcp remove logtect`): Claude Code then uses the hand-added one instead of the plugin's, and the conversation log needs the plugin's own server.

## Install

In Claude Code, open `/plugins` → **Marketplaces** → add `quonji-inc/logtect-plugins`, then install **logtect** from **Plugins**. From a terminal:

```
claude plugin marketplace add quonji-inc/logtect-plugins
claude plugin install logtect@logtect
```

## 日本語

Claude Code を [logtect](https://logtect.com) につなぐプラグインです。Claude があなたの権限でタスクやドキュメントを読み書きでき、変更は「AI による変更」として記録されます。

- logtect の MCP サーバーへの接続を追加します（ターミナル操作は不要）。
- logtect に書き込む直前に、その操作がどの指示（プロンプト）によるものかを logtect に伝えます（送るのはセッション ID・プロンプト ID・ツール呼び出し ID だけ）。1 回の指示で行われた変更は変更履歴の 1 件にまとまり、まとめて元に戻せます。
- **会話ログ**：あなたの指示と、Claude の最後の返答を送ります。残るのは logtect を変更したセッションだけで（セッション全体が残り、変更には印が付きます）、それ以外は誰にも表示されず 1 日以内に削除されます。ツールの出力、ファイルの中身、思考過程は送りません。明らかな秘密情報は保存前に伏せ字にします。最初からオンで、logtect の「設定 → AIエージェントを接続（MCP）→ 会話ログ」でオフにしたり、プロジェクトのメンバーへの表示を選んだりできます。

インストール後に `/mcp` で **plugin:logtect:logtect** を選び、ブラウザで logtect にサインインしてください。logtect を手動でも追加している場合は、その接続を削除してください（`claude mcp remove logtect`）。会話ログにはプラグインの接続が必要です。

## Privacy

Hooks send the ids listed above and, for the conversation log, your prompts and Claude's final replies. Claude's MCP calls send what Claude reads from or writes to logtect, as with any MCP connection. Help: https://logtect.com/help/conversation-log
