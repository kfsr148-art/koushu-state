# kekka w1183-panel-table-2.md

2026-12-29 18:03 / machine: second

済み

枠 1183 の続きは、まだ終わっていません。panel v396 の押し込みを始めましたが、終わる前にこの手番を閉じます。押せたかどうかも、公開に出たかどうかも、まだ見ていません。

**1. 前回の `panel-check --static` の結果**
- `local-done-w1183-pcstatic.txt` は `FAIL rc=1`、ログの終わりは「FAIL 2件」でした。
- ログ全体で ✗ はこの二つだけで、紙に書かれた二つと同じです。
  - `✗ 枠 1094：受け口の試し（期待 走る・実際 走らない ENOENT: no such file or directory, open 'C:\Users\kokoa\AppData\Local\Temp\koushu-w1094-BJp5am\imozuru-ask.jsonl'）`
  - `✗ 枠 1150：受け口に「やって」の受けがある（期待 oita を受ける・実際 無い（~/.claude へ写していない））`

**2. 二つとも panel のファイルを見ていない事**
`panel-check.js` の試しの字を読んで確かめました。
- 枠 1094 の試し（189 行目まわり）が読むのは、`~/.claude/yoshi-btn-recv.js`（受け口の写し）と、作り値を置く一時の場所だけです。panel.html・panel-view.js は開いていません。
- 枠 1150 の ✗（329 行目）は、受け口の写しの中に `'oita-btn-answered.tsv'` の字が無いと出るだけです。panel のファイルは見ていません。
- 同じ 1150 の中でも panel-view.js の `oitaView` を見る試しは、別の行で ✓ でした。
- 検査は緩めておらず、受け口の写しも作っていません。

**3. 押す前の様子**
- `core.hooksPath` は `.githooks` でした。
- origin/main は進んでいません（main が 1 つ先・遅れ 0）。HEAD は `548ce68f6`（panel v396）です。
- 新しい変更はしていないので、`node --check`・`split-build check`・`serifu-extract --check` は回していません。commit もしていません。
- 作業場所に `.claude/settings.local.json.vaio` という追跡されていないファイルがあります。私の物ではないので触っていません。

**4. 押した事**
- 前で `push-mine.ps1` を打つと、見張りのフックが「前面の一手は 60 秒まで」と断りました。
- そこで、決まった `push-mine.ps1` の一行だけを書いた台本を `local-run.ps1 -Name w1183-push2` で切り離して走らせ、`kumo-set.ps1 -State waiting -Mark w1183-push2`（Sha 548ce68f6・Eta 18:30）で待ちの台帳に載せました。
- 一度見た時のログ（`local-run-w1183-push2.log`）はここまででした。
  - `secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）`
  - `{"ok":true,"mita":["1183"],"tooru":[]}`（kakari.js oseru は通りました）
  - `押します（pre-push の検査は今までどおり走ります）`
- その後の pre-push と `git push` の結果は、まだ出ていません。終わりの印（`local-done-w1183-push2.txt`）もまだありません。
- 走りの番号はまだ分からず、公開の `panel-ver.txt` も見ていません。

起きた後の続き：`local-run-w1183-push2.log` を読みます。押せていれば「自動検査と配信」の走りの番号を書き、公開の `panel-ver.txt` が 396 以上かを見ます。

MARK: TOCHUU
