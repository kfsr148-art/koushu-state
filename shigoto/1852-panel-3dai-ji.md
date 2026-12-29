# 紙 1852：監視の3台目の字を「契約切り替えボタン」にする（印：普通）

- 見：main:state.json の panelView.pub で、公開のパネルが v410 なのを見た。画面の3台目の行は「3台目：見張り」。
- 本人の頼み（12-30 06:50・声・ニンニク）：3台目の「見張り」の字を「契約切り替えボタン」にして、1台目・2台目と揃える。
- 動：yasumi3View
- 検：動かす物を見ている検査は 2 か所（panel-check.js の 1316・1317 行）。1317 行の V0・V1 が「3台目：見張り」と待っている所を「3台目：契約切り替えボタン」に替える。同じ字を画面の形で見る 1322 行と、1314 行の注も合わせる。1台目・2台目の試し、押しと送る字の試し、3232 行の「休ませ中」は変えない。

## する事
1. panel-core.js の yasumi3View（600 行）の、押していない時の字を「3台目：契約切り替えボタン」に替える。休ませ中・届いていない時の字、釦、送る字は変えない。
2. 版の番号を一つ上げる（`panel-ver.txt`・`PANEL_VER`・`verTag`・`panel-core.js` の `VER`・`panel-core.js?_v=` の五か所）。

## 確かめと押し
- 書く前に `.githooks/pre-commit` と `pre-push` の決まりを読む。`split-build.js build`／`check panel` を通す。監視を開いた形の 320px と 390px の溢れ 0 は、雲の panel-check で見る。
- `git-heavy.sh` で取り込んですぐ `push-mine.ps1` だけで押す。同じ作業木でほかの紙も動くので、自分の書いた物だけを名指しで add し、commit も道を名指しする。
- ぶつかったら自分で選ばず、字を書いて止まる。検査は緩めない。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。門に断られたら別の道で通さず、出た字を書いて `MARK: TOCHUU`。

公開の `panel-ver.txt` が新しい版になったのを見た時だけ `MARK: OWARI`。公開がまだなら、commit と走りの番号を書いて `MARK: TOCHUU`。
