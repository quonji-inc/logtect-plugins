# Logtect

Use Claude to read and update your Logtect tasks and documents. The task, document and folder changes Claude makes for one instruction appear together in the project's history, where you can review them and undo them as a group.

**This plugin does not store or send your conversations.**

## Set up

1. In Claude, open [Plugins](https://claude.ai/customize/plugins), find **Logtect** and add it. If it is not listed, choose **Add > Add marketplace** and enter `quonji-inc/logtect-plugins` first. Claude may then ask you to connect a GitHub account.
2. Open the plugin and connect Logtect under **Connectors**. Claude Code on the same account gets the plugin the next time you start it, and may ask you to sign in again.
3. Ask Claude: “List my Logtect projects without changing anything.”

In Claude Code without a Claude account, run `/plugin install logtect --marketplace quonji-inc/logtect-plugins`.

If you added Logtect by hand as a regular connection, you can keep it. Both work, and no change is recorded twice.

**If you installed a Logtect plugin before**: versions 0.2.x sent your prompts and final replies. Run `claude plugin marketplace update logtect` and `claude plugin update logtect@logtect`, then restart Claude Code. This version takes their place and does not send them. Disable any other Logtect plugin in your list of installed plugins, because this one does not turn it off. [How to find older versions](https://logtect.com/help/conversation-log?lang=en)

## What it does

- The included connection sends the requests Claude makes to `https://app.logtect.com/api/mcp` and returns what your permissions allow.
- When you send a message, Claude runs a short script (`scripts/turn.sh`). It makes a new random id and tells Claude to put it on the Logtect changes the message leads to. History uses it to group them. Claude also passes the script the event with your message, which the script discards without reading. It stores nothing, sends nothing and never approves or stops a change.
- Where the script cannot run, changes still work. History then relies on Claude to say which changes belong together.

## What stays separate

- One instruction can appear as more than one entry: one for each project, and a new one after a pause of 15 minutes. It also depends on Claude using the id. If you send another instruction while Claude is still working, its changes can occasionally appear under the other instruction. Nothing is lost or made twice.
- Comments and attachments are not part of the history, so undoing changes leaves them. People delete them on the task or document.

[Help](https://logtect.com/help/using-agents?lang=en) · [Privacy](https://logtect.com/privacy?lang=en) · [Support](mailto:support@logtect.com)

## 日本語

Claude から Logtect のタスクやドキュメントを確認・更新できます。1つの指示で Claude が行ったタスク、ドキュメント、フォルダの変更は、プロジェクトの履歴にまとまり、まとめて確認や取り消しができます。

**このプラグインは、会話を保存も送信もしません。**

### 準備

1. Claude で[プラグイン](https://claude.ai/customize/plugins)を開き、**Logtect** を探して追加します。一覧にない場合は、先に「追加」→「マーケットプレイスを追加」で `quonji-inc/logtect-plugins` と入力します。このとき、GitHub アカウントの連携を求められることがあります。
2. 追加したプラグインを開き、「コネクタ」の Logtect に接続します。同じアカウントの Claude Code でも、次に起動したときから使えます。もう一度サインインを求められることがあります。
3. Claude に「Logtect で参加しているプロジェクトを一覧で見せて。変更はしないで」と送ります。

Claude のアカウントを使わない Claude Code では、`/plugin install logtect --marketplace quonji-inc/logtect-plugins` を実行します。

通常の接続として手動で追加した Logtect は、そのまま使えます。両方あっても、変更が二重に記録されることはありません。

**以前に Logtect のプラグインを導入した方へ**　0.2 系の版は、指示と最終回答を送っていました。`claude plugin marketplace update logtect` と `claude plugin update logtect@logtect` を実行し、Claude Code を再起動してください。この版に置き換わり、送信は止まります。インストール済みの一覧にほかの Logtect プラグインがあれば、自動では止まらないため、無効にしてください。[旧版の見分け方](https://logtect.com/help/conversation-log?lang=ja)

### 動作

- 同梱の接続は、Claude からの操作を `https://app.logtect.com/api/mcp` に送り、権限の範囲でデータを返します。
- メッセージを送ると、Claude が短いスクリプト（`scripts/turn.sh`）を動かします。スクリプトは新しい識別子を乱数で作り、そのメッセージによる Logtect の変更に付けるよう Claude に伝えます。履歴は、この識別子で変更をまとめます。Claude はメッセージを含むイベントもスクリプトに渡しますが、スクリプトは読まずに捨てます。何も保存や送信をせず、変更を代わりに承認したり止めたりすることもありません。
- スクリプトが動かない環境でも変更はできます。その場合のまとまりは、Claude が伝える作業の区切りに従います。

### まとまらないもの

- 1つの指示が2件以上に分かれることがあります。プロジェクトが違う場合や、15分以上あいた場合は別になります。Claude が識別子を使わなかった場合も同じです。Claude の作業中に次の指示を送ると、その変更が別の指示の分としてまとまることもまれにあります。変更が消えたり、重複したりすることはありません。
- コメントと添付ファイルは履歴に含まれず、変更を取り消しても残ります。削除は、人がタスクやドキュメントの画面で行います。

[ヘルプ](https://logtect.com/help/using-agents?lang=ja) · [プライバシーポリシー](https://logtect.com/privacy?lang=ja) · [お問い合わせ](mailto:support@logtect.com)
