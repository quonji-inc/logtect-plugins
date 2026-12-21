# Logtect for Claude Code

Use [Logtect](https://logtect.com/connect) to work on tasks and documents in Claude Code. Open a change in Logtect History to review the instruction and final reply that explain it.

**Before connecting** — When enabled and signed in, the plugin sends each prompt on submission and Claude’s final reply on completion to Logtect (株式会社クオンジ), even in unrelated chats. It includes the working directory path and identifiers. Recording starts on. Only you can read new logs by default. Turning off recording in Logtect stops storage. Disable the plugin to stop sending. [What gets sent, shared and deleted](plugins/logtect/README.md#conversation-log-and-privacy)

## Install or update

For a new installation, run these commands in a terminal.

```sh
claude plugin marketplace add quonji-inc/logtect-plugins
claude plugin install logtect@logtect
```

**Already installed?** Update both the marketplace and the plugin. Older versions use an address that cannot record conversations once the standalone MCP connection is separated.

```sh
claude plugin marketplace update logtect
claude plugin update logtect@logtect
```

Restart Claude Code and check for **Logtect 0.2.3**. In `/mcp`, select **plugin:logtect:logtect** at `https://app.logtect.com/api/mcp?plugin=claude-code-v1`. Sign in again if prompted. A connected manual entry named `logtect` alone does not confirm that the plugin is signed in. [Check a test change](plugins/logtect/README.md#verify-the-connection)

[Privacy](https://logtect.com/privacy) · [support@logtect.com](mailto:support@logtect.com)

## 日本語

Claude Code から [Logtect](https://logtect.com/connect?lang=ja) のタスクやドキュメントを更新できます。変更履歴で、その変更のもとになった指示と最終回答を確認できます。

**接続する前に**　プラグインが有効でサインインしている間は、Logtect と無関係な会話でも、指示を入力したときにその内容を、回答が完了したときに最終回答を Logtect（株式会社クオンジ）へ送ります。作業フォルダのパスと識別子も送ります。初期設定では記録はオンで、読めるのは本人だけです。Logtect で記録をオフにすると保存が止まります。送信も止めるにはプラグインを無効にしてください。[送信・共有・削除の詳細](plugins/logtect/README.md#会話の記録とプライバシー)

### インストールと更新

初めて使う場合は、ターミナルで次のコマンドを実行します。

```sh
claude plugin marketplace add quonji-inc/logtect-plugins
claude plugin install logtect@logtect
```

**すでにお使いの場合**　MCP 単体とプラグインの接続先を分けるため、旧版の接続先では会話を記録できなくなります。マーケットプレイスとプラグインを両方更新してください。

```sh
claude plugin marketplace update logtect
claude plugin update logtect@logtect
```

Claude Code を再起動し、**Logtect 0.2.3** を確認します。`/mcp` で接続先が `https://app.logtect.com/api/mcp?plugin=claude-code-v1` の **plugin:logtect:logtect** を選び、求められたらもう一度サインインしてください。手動で追加した `logtect` だけが接続済みでも、プラグインの認証が済んでいるとは限りません。[テスト用の変更で確認する](plugins/logtect/README.md#接続を確認する)

[プライバシーポリシー](https://logtect.com/privacy?lang=ja) · [support@logtect.com](mailto:support@logtect.com)

## License

[MIT](LICENSE)
