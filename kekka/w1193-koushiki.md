# kekka w1193-koushiki.md

2026-12-29 22:50 / machine: second

済み

# 枠 1193：錠の書き方を公式の頁で確かめた結果

三つとも公式どおりでした（**合う**）。ただし 2 の Stop の錠には、`onFailure` が効かないという注意が一つあります。

## 1. PreToolUse の錠の `"onFailure": "block"` — **合う**

- **頁**：Hooks reference（https://code.claude.com/docs/en/hooks）
- **引き**：「`onFailure` | no | Whether the action that triggered the hook goes ahead when the hook fails: `"continue"` or `"block"`. … Requires Claude Code v2.1.295 or later」
- **書く場所**：hooks の一つ一つの項の中でよいです。頁の例も `"type":"command","command":"node","args":[…],"onFailure":"block"` を PreToolUse（matcher `"Bash"`）の下に書いています。
- **落ちた時・時間切れの時**：既定では止まりません。`block` と書いた錠だけが道具の呼びを止めます。
  - 引き：「On `PreToolUse`, a timed-out `command`, `http`, or `mcp_tool` hook doesn't block the tool call, except for hooks [whose failure blocks the action].」
- **要る版**：2.1.295 以上。一代目の見立てどおりです。mcp_tool 形だけは 2.1.328 以上です。

## 2. Stop の錠で終了コード 2 を返す形 — **合う**（注意が一つあります）

- **頁**：Hooks reference（https://code.claude.com/docs/en/hooks）
- **引き**：「| `Stop` | Yes | Prevents Claude from stopping, continues the conversation |」
- **標準エラーの字**：Claude に「続ける理由」として渡ります。
  - 引き：「A hook that blocks by exiting 2 routes the same way as `reason`: Claude receives the stderr message as the explanation for why it should continue.」
- **書き方**：`"command":"node","args":[…]` の形は公式にあります。
  - 引き：「`args` | no | Argument list. When present, `command` is resolved as an executable and spawned directly…」
  - `timeout` は秒です（引き：「Seconds before canceling.」）。10 と書けば 10 秒です。
- **注意（`onFailure` は Stop では効きません）**：
  - 引き：「The field has no effect on these hooks: `Stop`, `SubagentStop`, `TaskCompleted`, and `TeammateIdle` hooks」
  - zenken-stop.js が落ちた時に「黙って通さない」ようにしたいなら、台本の中で失敗を拾って exit 2 で返すしかありません。
- **もう一つ**：差し戻しは 8 回続くとそこで終わります。
  - 引き：「after stop hooks have continued the turn eight times in a row, Claude Code overrides the next block and ends the turn.」

## 3. `permissions.denyInsteadOfPrompting` — **合う**

- **頁**：Configure permissions（https://code.claude.com/docs/en/permissions）
- **引き**：「set `permissions.denyInsteadOfPrompting` to `true` in your user or managed settings.」
- **要る版**：2.1.319 以上。一代目の見立てどおりです。
  - 頁：Settings files and precedence（https://code.claude.com/docs/en/settings）
  - 引き：「Requires Claude Code v2.1.319 or later」
- **auto mode と並べて使えるか**：使えます。
  - 引き（Configure permissions）：「`dontAsk` is a permission mode of its own, while this key works with the permission mode you're in.」
  - 頁の要約では、All settings（https://code.claude.com/docs/en/settings-reference）に `"defaultMode":"auto"` と並べた例があり、断りが 20 回続くとそのターンが止まるとありました。この二点は原文で確かめていません。
- **書く所**：ユーザーの設定か管理の設定に書きます。リポジトリの設定では効かないと要約にありましたが、これも原文では確かめていません。

## 変えた物・commit・ゲート

- 読むだけの枠なので、ファイル・設定・台本は何も変えていません。commit と push はしておらず、commit hash も版もありません。kekka/w1193-koushiki.md は台本が置きます。
- ゲート (1)〜(4) は、変えた物と commit が無いので流していません。push-mine.ps1 も呼んでいません。
- 頁は web-fetch の下請けで読みました。引きはどれも下請けが原文から写した字です。上で「原文で確かめていません」と書いた点だけは要約です。

MARK: OWARI
