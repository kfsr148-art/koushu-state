# 紙 1810：監視の「休ませる」の釦を、2台目にも付ける（印：普通）

- 見：main:state.json の panelView.nidaime に、休みの印がまだ載っていない（一度も押していないので、無いのが正しい）のを見た。
- 本人の頼み（12-29 19:21・声）：監視の下の「休ませる」が1台目にしか無いので、2台目にも付ける。ニンニク。
- 受ける側はもう出来ている：受け口（yoshi-btn-recv.js）が『yasumi2 on <秒>』『yasumi2 off <秒>』を受け、panel-view.js が `panelView.nidaime.yasumi`（{ on, at }）に載せる（枠 1200）。二代目は今の紙を仕上げて、次の紙を取らない（紙 1794）。無いのは画面だけ。
- 動：yasumiView、yasumi on、契約切り替えボタン、ys-go
- 検：上の物を見ている検査は panel-check.js に 2 か所（origin/main で数えた）。1台目の字と送る字はそのまま守り、2台目の分の試しを足す。ほかの検査は緩めない。

## する事
1. panel-core.js に、2台目の一行を返す物を足す（1台目の yasumiView は一字も変えない）。
   - 休みの印が無い・on が false：字「2台目：契約切り替えボタン」・釦「休ませる」・送る字「yasumi2 on」
   - on が true：字「2台目：休み（HH:MM から）」（刻は at を日本時間で。at が無ければ「2台目：休み」）・釦「起こす」・送る字「yasumi2 off」
   - 二代目の様子が届いていない（panelView.nidaime が無い）：字「2台目：様子がまだ届いていない」・釦無し
2. 95-js-pullstate-tail.js.part の yasumiHtml：1台目の行のすぐ下に、2台目の行を同じ形で一つ足す。
3. yasumiSend：『yasumi2 on』『yasumi2 off』も通す。二度押し（5秒）・送った後の60秒・鍵が無い時の字は1台目と同じ。押した後の様子（ysSent）は台ごとに分け、片方を押している間、もう片方の釦の字も働きも変わらない形にする。
4. 三台目の行は足さない。箱の字・図・ます目・「公開 —MB」・並びは変えない。

## 確かめと押し
1. panel-check.js に試しを足す：印が無い／on／off／届いていない の四つの字と送る字、1台目の一度目を押した後に2台目を一度押しても送られない、送る字が受け口の決まり（枠 1200）と合う。
2. 監視を開いた形で 320px と 390px、溢れ 0・誤り 0。
3. 書く前に `.githooks/pre-commit` と `pre-push` の決まりを読む。版の番号を一つ上げ（`panel-ver.txt`・`PANEL_VER`・`verTag`・`panel-core.js` の `VER`・`panel-core.js?_v=`）、`split-build.js check panel` を見て、`git-heavy.sh` で取り込んですぐ `push-mine.ps1` だけで押す。
4. 本物の受け口へは送らない（二代目が休んでしまう）。送る所は作り物で見る。

## 守る事
- ぶつかったら自分で選ばず、字を書いて止まる。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。門に断られたら別の道で通さず、出た字を書いて `MARK: TOCHUU`。

公開の `panel-ver.txt` が新しい版になったのを見た時だけ `MARK: OWARI`。走りの番号を書く。
