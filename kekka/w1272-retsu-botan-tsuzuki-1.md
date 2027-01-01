# kekka w1272-retsu-botan-tsuzuki-1.md

2027-01-01 14:18 / machine: second

済み

1272 の続きを、1271 の後の main に繋ぎ直して v427 で押しました。押せた commit は **a2a8aa5dd**（push-mine.ps1 が最後に出した hash）です。ただし一代目に台本がまだ入っていないので、紙の「本人の手は0回」は満たしていません。終わりの印は「途中」にします。

## 変えた事
- **ぶつかった所**：1272 は v426 で作りましたが、先に 1271 が v426 を使っていました。1271 は四段目の「箱」の段を外し、箱を「箱」（`#btnNarashi`）の中へ移しています。ぶつかった 5 つのファイル（部品 3 つ・`panel.html`・`panel-check.js`）は 1271 の後の形に合わせて直しました。
  - `20-body.html`：入れたのは `#retsuBox` だけで、`#hakoBox` は戻していません。
  - `95-js-pullstate-tail.js.part`：`paintHako` と `#btnHako` の押しは入れていません。共通の列の材料は新しい変数 `lastNidaimeRetsu`（`panelView.nidaime`）から取ります。1271 で `lastNidaimeHako` が無くなったためです。
  - `panel-check.js`：段は三つのまま、二段目の四つ目を `btnRetsu` にしました。並べ直しの控えにある `btnPoint` は `btnRetsu` と読みます。共通の列の試しに差し込む名も `lastNidaimeRetsu` に合わせました。
- **版 v427**：`panel-ver.txt`・`PANEL_VER`・`verTag`・`panel-core.js` の `VER`・`?_v=` を揃えて上げました。
- `panel.html` は部品から組み直し、`parts.json` の行の番号は `split-build.js absorb` で直しました。
- `w1272-retsu-botan/README.md` に二つ書き足しました。v427 に変えた訳と、一代目では `ireru1272.js` を `ireru1271.js` より先に流すことです。1271 の台本は 1272 を入れた後の `kakari.js` を元に作ってあります。

## 通した門と結果
- (1) `core.hooksPath` は `.githooks` でした。
- (2) 変えた .js（`panel-check.js`・`panel-core.js`・`panel-view.js`・`w1272-retsu-botan/` の .js）は `node --check` が全部通りました。`split-build.js check panel` も通りました（部品 10 と `panel.html` が一字も違わない）。台詞には触っていないので `serifu-extract` は要りません。
- (3) pre-commit のフックで止まらずに commit できました。
- (4) push-mine.ps1 の流れはすべて通りました。
  - secret-gate：秘密の字は 0 個
  - kakari.js oseru：`ok:true`（1272 は押せる）
  - pre-push：構文検査 NG 0 件、部品の揃い ok
  - 結果：`ddf8f6899..a2a8aa5dd HEAD -> main`、終了コード 0
- `panel-check.js --static` は手元で回すと 2 分を超えるとして見張りに止められたので、回していません。代わりに共通の列の所だけを作り値で回しました。箱が開く・段の高い順に並ぶ・段の釦で `dan 1268 -1` を一度だけ送る・`#btnPoint` が無い、の四つを確かめました。全体の検査は押した後に雲が回します。

## 残り
1. 一代目の `~/.claude`（受け手と kakari.js）に dan を入れる事。この台からは入れられません。一代目の PowerShell で README の一行（`ireru1272.js`）を一度流してもらう必要があります。それまでは公開のパネルで段の釦を押しても、受け手が「形が違う」で捨て、列の段は替わりません。
2. 320px と 390px で崩れないかは手元では見ていません。画面の検査は押した後に雲が回します。
3. 段を替えた数と、効くまでの秒は次の日に数えます（数え方は README）。

確かめ：git grep -c "var PANEL_VER = '427'" a2a8aa5dd -- panel.html
出るはず：a2a8aa5dd:panel.html:1
MARK: TOCHUU
