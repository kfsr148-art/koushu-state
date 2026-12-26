# kekka 0914-claude-code-interrupted-cause.md

2026-12-26 16:12 / machine: second

済み

触っていないのに止まる時の、見込みの高い訳を順に三つ：①別のプログラムが窓へ打ち込んだ字に Esc か Ctrl+C にあたる字が混ざって、本人が止めたのと同じ扱いになった（推し量り） ②Claude Code 自身の不具合で、何も押さなくても「止めた」と出る（報告が多数あり、版による） ③許しの問いが Esc や「否」で閉じられた時か、hook や許しの仕組みが止めた時

---

## 1. 「途中で止めた」と会話に残るのは、どの操作の時か

- **Esc のキー**：仕事中に押すと、今の返事か道具の実行が止まります。そこまでの仕事は残ります。後ろに並べた文があれば、止めたすぐ後にそれが送られます。字の入る所が空の時に二度押すと、前の時点へ戻す画面（rewind）が開きます。
  元：https://code.claude.com/docs/en/interactive-mode.md
- **Ctrl+C**：頁の言葉は「動いている操作を止める」です。何も動いていない時は、一度目で入力が消え、二度目で Claude Code が閉じます。仕事中の一度目と二度目の違いは書いてありません。
  元：同じ頁（元が一つ、未確かめ）
- **許しの問いを断った時**：許しの問いの画面で Esc を押すと、「No」を言葉なしで選んだのと同じになります。hook の Interrupt には、止めた訳を示す値として `permission_denied` が載っていました。ただしこれは読み手が抜き書きした要約で見た物で、頁の原文では読めていません。
  元：https://code.claude.com/docs/en/interactive-mode.md ・ https://code.claude.com/docs/en/hooks.md（Interrupt の所は要約経由、未確かめ）
- **遠隔の画面（Remote Control）の止める釦**：分からない（読めた範囲に、本筋の仕事を止める釦の書き込みが無い）。書いてあったのは「端末から下請けの仕事を止めると、機械の上のその仕事も止まる」と、「止めずに別の向きを試すなら Fork を使う」だけです。ただし hooks の頁の Interrupt には `via` の値として `client`（遠隔などの窓口）が載っていたので、遠隔からの止めも「止めた」として扱われると見られます。これも要約経由です。
  元：https://code.claude.com/docs/en/remote-control.md ・ https://code.claude.com/docs/en/hooks.md（未確かめ）
- **時間切れ**：分からない（時間切れで「使う人が止めた」と出る、という公式の書き込みは見つからない）。書いてあったのは別の事だけです。Bash は時間切れになると後ろへ回されることがあります。使用量の上限を待つ間は Esc で待ちを取り消せます。issue には「応答の時間切れが止めとして扱われるのでは」という推し量りがありますが、確かめた人はいません。
  元：https://code.claude.com/docs/en/interactive-mode.md ・ https://github.com/anthropics/claude-code/issues/36065

## 2. 仕事の最中に、別のプログラムが字や Enter を打ち込んだ時

- **ふつうの字と Enter**：後ろに並びます。公式の言葉は「止めずに文を並べ、送るまで会話に並べて見せる」です。並んだ文は、動いている道具が終わり次第、同じ回の中で Claude に渡されます。ただし `/` で始まる命令と `!` の命令は、その回が終わるまで待ちます。
  元：https://code.claude.com/docs/en/interactive-mode.md
- **すぐ送る操作（Ctrl+Enter、または Ctrl+X Ctrl+S）**：働きが二通りあります。Claude が命令や下請けを動かしている時は、それを後ろへ回して文を読みます。返事を書いているだけの時は、その回を止めてから文を送ります。v2.1.281 より前は、どちらの時も止めていました。字の入る所の画面で Ctrl+Enter が届くと、この「止める」が起こり得ます。
  元：同じ頁
- **打ち込まれた字に Esc（0x1B）や Ctrl+C（0x03）の字が混ざった時**：公式の書き込みは無く、分からない。推し量りでは、Claude Code はその字を人がキーを押したのと区別できないので、止めとして扱うと見られます。矢印キーなども頭に Esc の字が付いた並びで送られるため、送る側のプログラムが切れ切れに送ると、Esc 一つとして読まれることもあり得ます。どちらも確かめていません。

## 3. 記録（JSONL）や hook の値で、どの操作から来たかを見分ける手

- **hook の Interrupt**：本筋の会話の回が止めで終わった時に起こります（ここは原文で確かめました）。合わせる値（matcher）は、誰が止めたかを示す `user`・`session`・`system` の三つです。要約によると、それぞれの意味は次の通りです。
  - `user`：人が止めた時。誰が送ったか分からない止め（Agent SDK の `interrupt()` など）もここに入る。
  - `session`：別の窓の Claude が止めた時。
  - `system`：hook・plugin・許しの確かめ・サービスが止めた時。
  渡される値には次の三つがあると書かれていました（要約経由）。Esc の時の例は `{"source":"user","reason":"stop","via":"terminal"}` です。
  - `source`：上の三つのどれか。
  - `reason`：`stop`・`permission_denied`・`rewind`・`other` のどれか。
  - `via`：`terminal`（窓のキー）か `client`（遠隔などの窓口）か。
  この hook の出力と終わりの番号は、`terminalSequence` の他は使われません。つまり記録を取るためだけの hook です。
  元：https://code.claude.com/docs/en/hooks.md（Interrupt の細かい所は要約経由、未確かめ）
- **Stop の hook**：使う人が止めた時は動かないと書かれていて、その時は Interrupt を使うように言っています（要約経由、未確かめ）。
- **PostToolUseFailure の `is_interrupt`**：失敗が、道具の出したエラーとしてではなく中止として届いた時に true になります（ここは原文で確かめました）。ただし動いている道具を取り消した時は、この hook は動きません。その時は道具の結果に止めの文が入ります。許しを断られて道具が動かなかった時も、この hook は動きません。
  元：https://code.claude.com/docs/en/hooks.md（元が一つ、未確かめ）
- **JSONL の文言**：記録に残る「Request interrupted by user」と「…for tool use」の違いについては、分からない（公式の頁にも、読んだ issue にも説明が無い）。issue の一つには、Esc を一度押した後、道具の呼び出しから結果までが数ミリ秒しかない中止が続いた、という読み方が載っています。道具が動く前に止められた印と見られています。
  元：https://github.com/anthropics/claude-code/issues/23350（元が一つ、未確かめ）
- **記録の遅れ**：hook に渡される記録の場所（transcript_path）の記録は、後から書かれるので会話より遅れることがある、と書かれていました（要約経由、未確かめ）。

## 4. 同じ困り事の報告（公式の置き場の issue）と、その答え

どれも閉じられて鍵が掛かっています。原因が確かめられて直ったと言える物は一つも無く、作る側が答えたのは #7261 だけです。

- **#7261**：何を打っても、すぐ「Interrupted by user」と出る（mac）。作る側の人が「中身の大きい MCP の server での後戻り（regression）」と答え、次の日に「最新版で直ったはず」と書きました。直した変更へのつなぎはありません。報告した人は、設定の大きなファイル（`~/.claude.json`）を約 4.5MB から小さくすると直ったと言っています。一方で、しばらくして戻ったと言う人もいます。
  https://github.com/anthropics/claude-code/issues/7261
- **#36065**：何をしても勝手に止まる（2.1.79 前後）。答えはありません。古い版（2.1.76・2.1.62）に戻すと直ったという声がありますが、2.1.80・2.1.81 でも起きるという声もあります。自動の係が古くなったとして閉じました。
  https://github.com/anthropics/claude-code/issues/36065
- **#36676**：長く考えている最中に、何も触らなくても止まる。答えは無く、#36065 と同じ物の見込みとされています。
  https://github.com/anthropics/claude-code/issues/36676
- **#36229**：Bash が終わった直後に止まり、止まったままになる。答えは無く、同じ物として閉じられました。
  https://github.com/anthropics/claude-code/issues/36229
- **#21477**：Windows と Windows Terminal で、ふつうに使っているのに何度も「Request interrupted by user」と出る。Ctrl+C を押していないこと、窓を閉じていないことは確かめてあります。答えは無く、#14229 と同じ物として閉じられました。
  https://github.com/anthropics/claude-code/issues/21477
- **#14229**：Windows で、止めたと言いながら後ろで動き続ける。「Stream closed」というエラーが出ています。答えはありません。
  https://github.com/anthropics/claude-code/issues/14229
- **#21505**：web 版で、何も触らずに 25〜30 回止まった。答えは無く、似た物として、通信が途中で切れる issue（#21306）が挙げられています。
  https://github.com/anthropics/claude-code/issues/21505
- **#23350**：Esc を一度押した後、15〜20 分ほど道具が勝手に中止され続け、新しい会話にすると直った。答えはありません。
  https://github.com/anthropics/claude-code/issues/23350
- **#36326**：説明の頁には「Enter で止められる」とあったのに、実際は後ろに並ぶだけだった。今の公式の頁は「並ぶ」と書いてあり、こちらに合っています。
  https://github.com/anthropics/claude-code/issues/36326

「別のプログラムが窓へ打ち込んだ字が止めの元」と書いた issue は、見つけた中には一つもありません。そのため、頭の ① は公式の書き込みからの推し量りです。

---
今回したのは調べることだけです。手元では何も変えておらず、足しのファイルも載せていません。hooks の頁は長く、Interrupt・Stop の細かい所は読み手が抜き書きした要約で読んだので、そこに「未確かめ」と付けました。
