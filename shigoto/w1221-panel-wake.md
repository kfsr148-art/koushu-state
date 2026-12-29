# 枠 1221 の画面の分：「鳴らし直す」の一覧の各行に、止まっている訳を一行出す（印：普通）

- 見：nidaime:kekka/w1219-panel-narabi.md で、panel v406 が main に押されたのを見た。こちらの写しで静かな検査を通して、落ちは 0。
- 動：narashiBox、paintNarashi、keshiCell、nr-bt
- 検：上の物を見ている検査は panel-check.js に 16 か所（main の v406 で数えた）。書く前に全部読み、訳の行が増えた形に合わせる。ほかの検査は緩めない。

## する事
1. 本人の頼み（12-29 21:53・声）：止まった仕事は一代目が自分で鳴らし、戻ってきた物は自分で調べて片付ける。片付かずに残る物には、訳が見える形にする。鳴らす・調べるのは一代目の分（枠 1221）で、この紙は見せる所だけ。
2. 材料は state.json の `panelView.stall.rows` の `why`（訳の一行・字）と `te`（本人の手が要るか・真偽）。一代目が枠 1221 で足す。まだ無い間は、今と同じ見え方のままにする。
3. `why` がある行は、枠の名の下に「訳：」と `why` を出す。`te` が真の行は、その頭に「手が要る」と付ける。長い字は折り返して全部見せる。
4. 「鳴らす」「消す」の釦の場所と働き、釦の件数の数え方は変えない。

## 確かめと押し
1. `panel-check.js` に試しを足す：`why` 無し＝今と同じ字／`why` あり／`te` が真／長い `why`／`why` に < や & が入る時も字のまま出る。
2. 320px と 390px で箱からはみ出さない。押して出る誤り（コンソールの赤い字）が 0。
3. 書く前に `.githooks/pre-commit` と `pre-push` の決まりを読む。版の番号を一つ上げ（`panel-ver.txt`・`PANEL_VER`・`verTag`・`panel-core.js` の `VER`・`panel-core.js?_v=`）、`split-build.js check panel` を見て、`git-heavy.sh` で取り込んですぐ `push-mine.ps1` だけで押す。

## 守る事
- ぶつかったら自分で選ばず、字を書いて止まる。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。門に断られたら別の道で通さず、出た字を書いて `MARK: TOCHUU`。

公開の `panel-ver.txt` が新しい版になったのを見た時だけ `MARK: OWARI`。走りの番号を書く。
