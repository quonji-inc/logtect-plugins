# Logtect plugins

Work on your [Logtect](https://logtect.com) tasks and documents from your AI app. Each app needs one plugin. **The plugins do not store or send your conversations.**

## Claude and Claude Code

1. In Claude, open [Plugins](https://claude.ai/customize/plugins) and choose **Add > Add marketplace**.
2. Enter `quonji-inc/logtect-plugins`, then add **Logtect**. Claude may ask you to connect a GitHub account. To do without one, add the connection by its address: see the [setup guide](https://logtect.com/connect?lang=en&app=claude).
3. Open the plugin and connect Logtect under **Connectors**.

Claude Code on the same account gets the plugin the next time you start it. It may ask you to sign in again: run `/mcp` and choose Logtect.

If you use Claude Code without a Claude account, install it in a terminal instead:

```sh
claude plugin marketplace add quonji-inc/logtect-plugins
claude plugin install logtect@logtect
```

## Codex

```sh
codex plugin marketplace add quonji-inc/logtect-plugins
codex plugin add logtect@logtect
```

## If you installed Logtect before

Versions 0.2.x sent prompts and final replies to Logtect. This version does not. Update it and restart Claude Code:

```sh
claude plugin marketplace update logtect
claude plugin update logtect@logtect
```

[Setup guide](https://logtect.com/connect?lang=en) · [Privacy](https://logtect.com/privacy?lang=en) · [Support](mailto:support@logtect.com)

## 日本語

お使いの AI アプリから [Logtect](https://logtect.com) のタスクやドキュメントを確認・更新できます。アプリごとに入れるプラグインは1つです。**プラグインは、会話を保存も送信もしません。**

### Claude と Claude Code

1. Claude で[プラグイン](https://claude.ai/customize/plugins)を開き、「追加」から「マーケットプレイスを追加」を選びます。
2. `quonji-inc/logtect-plugins` と入力し、**Logtect** を追加します。GitHub アカウントの連携を求められることがあります。連携せずに使う場合は、[接続ガイド](https://logtect.com/connect?lang=ja&app=claude)の手順で URL を追加してください。
3. 追加したプラグインを開き、「コネクタ」の Logtect に接続します。

同じアカウントの Claude Code でも、次に起動したときから使えます。もう一度サインインを求められたら、`/mcp` で Logtect を選んでください。

Claude のアカウントを使わずに Claude Code を利用している場合は、ターミナルで入れます。

```sh
claude plugin marketplace add quonji-inc/logtect-plugins
claude plugin install logtect@logtect
```

### Codex

```sh
codex plugin marketplace add quonji-inc/logtect-plugins
codex plugin add logtect@logtect
```

### 以前に Logtect のプラグインを入れた方へ

0.2 系の版は、指示と最終回答を Logtect に送っていました。この版は送りません。次のコマンドで更新し、Claude Code を再起動してください。

```sh
claude plugin marketplace update logtect
claude plugin update logtect@logtect
```

[接続ガイド](https://logtect.com/connect?lang=ja) · [プライバシーポリシー](https://logtect.com/privacy?lang=ja) · [お問い合わせ](mailto:support@logtect.com)

## License

[MIT](LICENSE)
