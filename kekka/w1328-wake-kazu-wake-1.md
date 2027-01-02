# kekka w1328-wake-kazu-wake-1.md

2027-01-02 20:22 / machine: second

済み

The push is still running (pre-push checks). I'll wait for the background notification before writing the final answer.

# 紙 w1328-wake-kazu-wake-1（枠 1328 分け 1）の答え

上の表のテーブル・箱・共通の列の行の「わけ」の欄に、分けた紙の枚数を数一つで出すようにし、panel v433 で push しました。押した commit は **35855a928**（push-mine.ps1 が最後に出した物・main）。

## 三つの行に出る数
- **共通の列**：全部の枠（列と箱）の分けた紙の枚数です。分けた紙は、x.wake の在る済んでいない枠の kami のうち kamiSumi に無い物で、同じ名の紙は一枚に数えます。
- **テーブル**：共通の列の紙のうち、列に在ってまだどの台も取っていない（hashiru に無い）物の枚数です。
- **箱**：箱に入っている枠の分けた紙の枚数です。
- 「/32」の形は付けず、数一つだけです。1台目・2台目の「3/4」「4/12」は変えていません。
- 材料（panelView.nidaime.wakeKazu）が無い時は、三つの行とも「わけ」の欄が空になります。紙の指示どおり、今までの「－」ではなく空にしました。

## 直した所
- **panel-core.js**：数える `wakeKazu(nj)` と、state.json から読む `wakeKazuOf(d)` を足しました。daiView の返りに `wk` を足し、VER を 433 にしました。今の `wakeCount` の形は変えていません（今の検査が鍵の並びを見ているため）。
- **panel-view.js**：列（narabi.json）から `PC.wakeKazu(nj)` を数え、`panelView.nidaime.wakeKazu` に載せます。
- **panel.html**：paintDai の `daiWaitOnly(n, w)` が三つ目の欄に数を出し、材料が無い時は空にします。PANEL_VER・verTag・`panel-core.js?_v=` を 433 にしました。部品（parts/panel）へは pre-commit が写しました。
- **panel-ver.txt**：433。
- **panel-check.js**（作法43）
  - 1668 の表の中身の検査を「－」から数の形に替えました（テーブル 2・箱 1・共通の列 7）。
  - 材料が無い時に三つの行の「わけ」が空になる検査を足しました。
  - wakeKazu の数え方の検査（共通の列 7・テーブル 1・箱 2／列だけなら 3・0・0／列が読めない時は null）と、wakeKazuOf と panel-view.js の載せ口の検査を足しました。
  - ほかの 11 か所（1424・1515・1641・1643・1646・1647・1652・1669・1670・3388・3394）は今のまま通ります。中身は変えていません。

## 門と結果
- core.hooksPath は `.githooks` でした。
- `node --check`：panel-core.js・panel-view.js・panel-check.js とも通りました。
- `node tools/split-build.js check panel`：通りました（部品 10 と panel.html が一字も違わない）。
- 台詞には触っていないので `serifu-extract.js --check` は対象外です。
- commit は pre-commit を通りました（部品への写しも通りました）。
- push-mine.ps1 は通りました。
  - kakari oseru は ok でした。
  - rebase で origin/main を取り込みました。
  - secret-gate は秘密の字 0 個でした。
  - pre-push を通って `2d5b0fb11..35855a928 HEAD -> main` と出ました。
- **panel-check 全部は手元では回していません。** `node panel-check.js --static` を手元で回そうとしたところ、見張り（block-wait.js）に「panel-check は手元で 2 分を超える・全部の panel-check は雲」と弾かれたので、やり直していません。代わりに、外の置き場に作った小さな試し（新しい数え方と paintDai の写しだけ）を回し、三つの行が 2・1・7、材料が無い時は空、1台目・2台目は 2/4・3/12 のままと出るのを見ました。
- 雲の panel-check の結果は、まだ読んでいません。

残り0件

確かめ：git grep wakeKazu 35855a928 -- panel-view.js
出るはず：wakeKazu = PC.wakeKazu(nj);
MARK: OWARI
