# Logtect for Claude Code

Claude Code reads and updates tasks and documents with your Logtect permissions. Open an AI change in Logtect History to see what you asked for and how Claude responded.

## Conversation log and privacy

**Recording starts on. Only you can read new logs by default.** While the plugin is enabled and signed in, its hooks send data to Logtect (株式会社クオンジ) at `https://app.logtect.com/api/mcp?plugin=claude-code-v1`, even in unrelated chats.

| When | What the plugin sends | Why |
| --- | --- | --- |
| When you submit a prompt | Prompt, session and prompt IDs, working directory path | Keep the instruction and identify the working folder |
| Before a supported write | Session, prompt and tool call IDs | Group related changes and link them to the right instruction |
| When Claude finishes responding | Final reply, session and prompt IDs, working directory path | Show the outcome alongside the instruction |

The write hook sends no tool arguments. MCP sends the data needed for the operation separately. Prompts can include automated messages, such as subagent reports. Messages can contain file contents or tool output. Logtect keeps only the last folder name from the path. Masking before storage can miss secrets.

- Logtect holds messages privately until a change is linked. Sessions without a linked change are hidden from everyone and scheduled for deletion after 24 hours.
- A saved session can include unrelated exchanges before and after a change. If you share it, members of any project it changed can read the entire recorded conversation. Start a fresh session to keep topics separate.
- In **Settings → AI integrations → Conversation log**, turn off storage, change sharing for new conversations or manage existing ones. Turning off storage leaves existing logs intact. **Disable the plugin to stop sending messages.** You can use standalone MCP for tasks and documents without recording conversations.

## Install or update

Use Claude Code 2.1.328 or later for the plugin’s instruction to continue if a hook fails. For a new installation, run these commands in a terminal.

```sh
claude plugin marketplace add quonji-inc/logtect-plugins
claude plugin install logtect@logtect
```

If you already use this plugin, update the marketplace and the plugin.

```sh
claude plugin marketplace update logtect
claude plugin update logtect@logtect
```

## Verify the connection

1. Restart Claude Code. Check that **Logtect 0.2.3** is installed. Open `/mcp` and select **plugin:logtect:logtect** at `https://app.logtect.com/api/mcp?plugin=claude-code-v1`. Sign in again if prompted.
2. Check the full address. Version 0.2.1 uses `https://app.logtect.com/api/mcp`, now reserved for standalone MCP. A working manual connection to that address does not confirm the plugin is signed in. You can keep the manual connection.
3. Ask Claude to list your Logtect projects. To verify recording, turn it on, start a fresh chat and ask Claude to create one test task in a test project. After the final reply, open the change in Logtect History and check the prompt and reply.

**If the conversation is missing**, check the plugin sign-in and recording settings. Do not repeat a successful change. Use the plugin connection for recorded edits. A manual connection named exactly `logtect` can also link supported writes if both connections use the same account and the tool call ID arrives. All hooks still use **plugin:logtect:logtect**. Writes on other names such as `my-logtect` are outside this version’s matching rules.

[Connection guide](https://logtect.com/connect) · [Privacy](https://logtect.com/privacy) · [support@logtect.com](mailto:support@logtect.com)

## 日本語

Claude Code から、あなたの権限で Logtect のタスクやドキュメントを読み書きできます。変更履歴で AI による変更を開くと、そのもとになった指示と Claude の最終回答を確認できます。

### 会話の記録とプライバシー

**初期設定では記録はオンで、新しい会話を読めるのは本人だけです。** プラグインが有効でサインインしている間は、Logtect と無関係な会話でも、次の情報を Logtect（株式会社クオンジ）の `https://app.logtect.com/api/mcp?plugin=claude-code-v1` に送ります。

| タイミング | 送る情報 | 目的 |
| --- | --- | --- |
| 指示を送信したとき | 指示の本文、セッション ID、指示 ID、作業フォルダのパス | 指示の内容と作業フォルダを記録する |
| 対象の書き込みの直前 | セッション ID、指示 ID、ツール呼び出し ID | 同じ指示による変更をまとめ、指示と結び付ける |
| Claude が回答を終えたとき | 最終回答、セッション ID、指示 ID、作業フォルダのパス | 指示に対する結果を確認できるようにする |

書き込み直前の記録用の処理で送るのは 3 つの ID だけです。操作に必要なデータは別途 MCP で送ります。サブエージェントの報告などの自動メッセージも指示に含まれることがあります。会話にはファイルの内容やツールの出力が含まれる場合があります。パスのうち保存するのは末尾のフォルダ名だけです。保存前の伏せ字処理では秘密情報を見逃すことがあります。

- Logtect は変更と結び付くまで会話を一時保管します。変更と結び付かなかった会話は誰にも表示されず、24 時間後に削除対象になります。
- 記録には変更前後の別の話題も含まれます。共有すると、その会話で変更したいずれかのプロジェクトのメンバーが、記録された会話全体を読めます。話題を分けたいときは新しい会話を始めてください。
- 「設定 → AIエージェント連携 → 会話ログ」で保存の停止、新しい会話の共有範囲の変更、保存済みの会話の管理ができます。記録をオフにしても保存済みの会話は残ります。**送信も止めるにはプラグインを無効にしてください。** MCP 単体でタスクやドキュメントを扱う場合、会話は記録されません。

### インストールと更新

記録処理に失敗しても作業を続ける設定を使うため、Claude Code 2.1.328 以降をお使いください。初めて使う場合は、ターミナルで次のコマンドを実行します。

```sh
claude plugin marketplace add quonji-inc/logtect-plugins
claude plugin install logtect@logtect
```

すでにお使いの場合は、マーケットプレイスとプラグインを更新してください。

```sh
claude plugin marketplace update logtect
claude plugin update logtect@logtect
```

### 接続を確認する

1. Claude Code を再起動し、**Logtect 0.2.3** を確認します。`/mcp` で接続先が `https://app.logtect.com/api/mcp?plugin=claude-code-v1` の **plugin:logtect:logtect** を選び、求められたらもう一度サインインします。
2. 接続先は `?` 以降まで確認してください。旧版 0.2.1 の接続先 `https://app.logtect.com/api/mcp` は MCP 単体用です。手動接続で更新できても、プラグインの認証が済んでいるとは限りません。手動接続はそのまま残せます。
3. Claude に「Logtect のプロジェクトを一覧にして」と頼みます。記録も確かめるには、記録をオンにして新しい会話を始め、検証用プロジェクトにテスト用のタスクを 1 件作るよう頼みます。最終回答の後、Logtect の変更履歴を開き、指示と最終回答を確認してください。

**会話が見つからない場合**は、プラグインの認証と会話ログの設定を確認します。成功した変更を繰り返す必要はありません。会話を残す作業にはプラグインの接続を使ってください。手動接続名が `logtect` と完全に一致し、両方の接続で同じアカウントを使い、ツール呼び出し ID が届いた場合も、対象の変更と会話を結び付けられます。この場合も記録用の送信はすべて **plugin:logtect:logtect** が行います。`my-logtect` など別名の接続での変更は、この版の紐付け対象外です。

[接続ガイド](https://logtect.com/connect?lang=ja) · [プライバシーポリシー](https://logtect.com/privacy?lang=ja) · [support@logtect.com](mailto:support@logtect.com)
