# kekka 1826-mimi-koe-tsuzuki.md

2026-12-30 04:02 / machine: second

済み

紙 1826 は途中までです。する事 1 は済み、2 は雲で回っている最中、3 と 4 はまだです。窓の中で待つのは見張りの決まり（作法38）で弾かれるので、ここで手番を閉じます。

## 済んだ事
1. **取り込みと押し（する事 1）**
   - 1 回目：`git-heavy.sh -- merge --no-edit origin/main` で a79068c90 まで取り込みました（054a29522）。a0035c70e が main に残っているのを見てから押しましたが、その間に origin が 0709ee7 に進んでいて pre-push が止めました。出た字は「遠くの commit（0709ee7）が手元に無く…git fetch してから押すこと」で、紙にある「origin が進んで止まった」場合です。
   - 2 回目：fetch して取り込み直し（92602ffed）、`push-mine.ps1` で押せました。出た字は `0709ee7e4..92602ffed  main -> main`、終わりのコードは 0 です。
   - これで a0035c70e（5 本の読みの直し）は origin/main に入りました。
2. **雲の声の流れを起こし直した（する事 2）**
   - `kumo-run.ps1` で voice-m4a.yml を kind=dial・印 m1826all で起こし、雲待ちにも載せました（走り 52592788868）。
   - 今は make (0)〜(9) の 10 の仕事が回っています。前の走りは約 15 分だったので、終わりの見込みは 04:30 ごろです。

## 自分では commit していません
今回の commit は取り込みの 2 つ（054a29522・92602ffed）だけで、自分のファイルの変更はありません。そのため `node --check`・`split-build check`・`serifu-extract --check` は当たる物が無く、回していません。版の番号は上げず、stable も触っていません。

## 回した門
- `core.hooksPath` は `.githooks` でした。
- `push-mine.ps1` は 2 回回しました。
  - 1 回目は止まりました。secret-gate は通り、構文検査は NG 0 件、部品の突き合わせは koushu-handan・panel とも一致、serifu.txt も一致でした。止めたのは pre-push で、訳は上の origin の進みです。
  - 2 回目は押せました。secret-gate は通り、構文検査は NG 0 件、部品は一致で、pre-push も通りました。

## 残り（走りが済んでから）
1. 1,743 本が読みの関門を通って倉に入ったかを見ます。関門が別の本を落としたら、その行の読みだけ直して一度だけ起こし直します。
2. `node w1825-mimi/daichou-ireru.js` → `node pack-site.js --make-manifest` → check.js の声の段（318〜344 行）を通します。
3. 全部の声を本数・無音・長さで見て、聞き取りは分けて掛けます。
4. 返りに本数・落ちて直した数・公開の荷の大きさを書きます。今は声が倉に入っていないので、どれもまだ数えていません。

`parts/panel/parts.json` の変更と、追跡していないファイル（w1801-mihari の記録など）は自分の物ではないので、add も stash もしていません。

MARK: TOCHUU
