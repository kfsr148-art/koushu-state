# kekka 0102-stop-hook-loop.md

2026-12-26 02:42 / machine: second

済み

# 0102 Claude Code の Stop の鉤で止まりを差し戻す時の決まり（結果）

公式の頁を二つ読みました。hooks の頁（https://code.claude.com/docs/en/hooks ）と hooks guide の頁（https://code.claude.com/docs/en/hooks-guide ）です。読んだのは 2026-12-26 です。何も書き換えておらず、追加のファイルも置いていません。

## 1. 二つの差し戻し方の違いと、Claude に字が届くか

**答え：** どちらの形でも、字は Claude に「止まらずに続ける訳」として届きます。

- **終了コード 2 と標準エラー：** 標準エラーに出した字が差し戻しの訳になります。頁には「exit 2 で止めた場合も `reason` と同じように扱われ、Claude は stderr の字を続ける訳として受け取る」とあります。
- **終了コード 0 と JSON の `"decision": "block"`・`reason`：** `reason` は「Claude に続ける訳を伝える」物です。guide は「exit 2 と stderr、または exit 0 と JSON。一つの鉤ではどちらか一つにする」と勧めています。
- **両方を出した時：** 終了コード 2 でも、正しい形の JSON は読まれます。その JSON にも差し戻しがあれば、stderr ではなく JSON の `reason` が使われます。また `continue: false` は終了コード 2 より強く効きます。
- **気を付ける事：** stdout が JSON と見なされるのは、JSON の塊一つだけで、周りが空白だけの時です。
- **人の画面に出るか：** 差し戻しの訳が人の画面にも出るかは、頁に書いてありません。人の画面に出ると書かれているのは別の物で、次の二つです。
  - `additionalContext` は画面に「Stop hook says: …」と出る。
  - `continue: false` の時の `stopReason` は人に見せる字。

**元：** hooks の頁と hooks guide の頁

## 2. `stop_hook_active` と、続けて差し戻せる回数

**答え：**

- **意味：** 「Stop の鉤のせいで Claude が既に続けている時に `true` になる」と書かれています。つまり、一度差し戻された後の止まりでは `true` になります。頁は、この値か会話の記録を見て、いつまでも解けない条件で差し戻し続けないよう勧めています。
- **回数の上限：** あります。差し戻しが 8 回続くと、次の差し戻しは無視されて、その回は終わります。
  - この数は、Claude が道具を一回使うたびに 0 に戻ります。
  - 上限は `CLAUDE_CODE_STOP_HOOK_BLOCK_CAP` で上げられます。
- **分からない事：** この 8 回を鉤ごとに数えるのか、全部の鉤を合わせて数えるのかは書いてありません。`additionalContext` で続けた回を数に入れるかも書いてありません。

**元：** https://code.claude.com/docs/en/hooks （上限の文はこの頁にしか見当たりませんでした）

## 3. 一つの止まりに Stop の鉤が二つ以上ある時

**答え：** 二つの問いのどちらも「分からない（頁に書いてない）」です。

- **書いてある事：**
  - 合う鉤は並んで同時に走る（両方の頁）。
  - 同じ鉤を二つの設定ファイルに書いても、走るのは一回（hooks の頁）。
- **どちらかが差し戻せば差し戻しになるか：** 分からない。
  - 訳：Stop について決まりが書いてありません。複数の鉤の決定をまとめる決まり（`deny` > `defer` > `ask` > `allow`、一番厳しい物が勝つ）は PreToolUse の物だけです。
- **二つの `reason` が両方とも Claude に届くか：** 分からない。
  - 訳：「両方渡す」「つなげる」といった文がありません。
  - 似た決まりとして「`additionalContext` は全部の値が Claude に届く」とあります。ただしこれは追加の字の決まりで、差し戻しの訳の決まりではありません。
  - hooks の頁の終わりのあたりは、要約でしか読めていません。ただ、Stop の話は頁の前の方にあるので、そこに決まりがある見込みは低いと思います。

**元：** 二つの頁（「並んで走る」の文は両方にあります）

## 4. Notification の鉤（idle_prompt など）

**答え：** 止まりを差し戻すことはできません。

- 頁には「Notification の鉤は通知を止めることも変えることもできない。`systemMessage` と `continue` は捨てられ、`terminalSequence` だけは出す」とあります。
- 終了コード 2 の働きを事件ごとに並べた表では、次のようになっています。
  - Notification：止められない。「Exit code and stderr are ignored（終了コードも stderr も無視）」
  - Stop：止められる。「Claude を止まらせず、会話を続ける」
- `idle_prompt` は「Claude が返事を終えて約 60 秒たち、その後、人が何も打っていない時」に起きます（guide の頁）。
- **出した字の行き先：** 終了コード 2 と stderr は無視されます。`systemMessage` も捨てられるので、人の画面にも出ません。
- **分からない事：** 普通の stdout が記録や debug の記録に残るかは、Notification については書いてありません。一般の文として「終了コード 0 の鉤の stderr は Claude には見えない。読みたい時は debug の記録をつける」とだけあります。

**元：** hooks の頁（鉤が止められない事と表）と hooks guide の頁（idle_prompt の説明）
