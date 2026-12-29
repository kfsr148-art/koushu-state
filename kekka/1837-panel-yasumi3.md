# kekka 1837-panel-yasumi3.md

2026-12-30 05:56 / machine: second

済み

# 紙 1837 の答え：3台目の休ませる釦（panel v410）

3台目の釦は作って commit し、push まで済みました。ただし公開の `panel-ver.txt` はまだ **409** で、雲の panel の検査も順番待ち（queued）です。新しい版を見届けていないので、今回は途中で止めています。

## 変えた事（commit `818200525`・panel v410）
- **panel-core.js**：3台目の一行を返す `yasumi3View` を足しました。1台目・2台目の物は一字も変えていません。
  - 印 `panelView.sandaime.yasumi` が無い時と on が false の時：字「3台目：見張り」、釦「休ませる」、送る字『yasumi3 on』
  - on が true の時：字「3台目：休ませ中（HH:MM から）」（刻は日本時間。at が無ければ「3台目：休ませ中」）、釦「起こす」、送る字『yasumi3 off』
  - `panelView.sandaime` が無い時：字「3台目：様子がまだ届いていない」、釦無し
- **panel.html**（部品 `parts/panel/95` で直して組み直しました）：
  - `yasumiHtml` で、2台目の行のすぐ下に3台目の行を同じ形で出します。
  - `yasumiSend` は『yasumi3 on』『yasumi3 off』も通します。
  - `ysSent` に `'3'` を足しました。二度押し・送った後の60秒・鍵が無い時の字は2台目と同じで、ほかの台の釦には響きません。
  - 図・ます目・「公開 —MB」・並びは触っていません。
- **版を 409 から 410 に**：`panel-ver.txt`・`PANEL_VER`・`verTag`・`panel-core.js` の `VER`・`panel-core.js?_v=` の五か所です。
- **parts/panel/parts.json**：始める前から、誰かの未 commit の直しが作業場に残っていました。中身は部品の行の範囲を今の panel.html に合わせ直しただけで、ほかの字の変わりはありません。組み直すとどのみち書き換わるので、この commit に一緒に入れました。
- **panel-check.js**：
  - 1310〜1311 行：「3台目の行は無い・行の数は 2」を「3台目の行が2台目のすぐ下に一つ（釦無し）・行の数は 3」に替えました。釦の数（2・1）はそのままです。
  - 688 行の一覧に `'yasumi3 '` を足し、溢れの試し（3217 行のあたり）を三行の形に替えました。ここで見る3台目は「休ませ中」と「見張り」の両方です。
  - 新しい試しを足しました：印が無い／off／on（刻あり・刻無し）／届いていない の字と送る字、2台目を一度押した後に3台目を一度押しても送られない事、3台目の二度目で『yasumi3 on <秒>』が送られてほかの台の釦は変わらない事、鍵が無い時は送られない事。
  - 本物の受け口へは送っていません。送る所は作り物で見ています。

## 門と確かめ
- `core.hooksPath` は `.githooks` でした。
- 書く前に `.githooks/pre-commit` と `pre-push` の決まりを読みました。
- `node --check` は panel-core.js と panel-check.js の両方が通りました。
- `node tools/split-build.js check panel` は ok（一字も違わない）でした。
- `serifu-extract.js --check` は回していません。台詞には触れていないからです。
- pre-commit は通りました（koushu-handan と panel の部品の check がともに ok）。
- 取り込みは `git-heavy.sh` で行い、Already up to date でした。
- push は `push-mine.ps1` だけで行い、成功しました（`7be5b8004..818200525 main -> main`・終了コード 0）。
  - 秘密の見張り（secret-gate）：0 個
  - oseru：ok
  - pre-push の構文検査：NG 0 件
- `node panel-check.js --static` は手元では回せていません。前面で 2 分を超えるとして見張りに断られ、local-run.ps1 で切り離す手も「待つなら kumo-set で登録して手番を閉じる」と断られました。別の道は取っていません。
  - 代わりに、足した試しの塊（panel-check.js 1287〜1326 行）だけを今の panel-core.js と panel.html で直に動かしました。結果は NG 0 です。
  - わざと字を変えた形では NG 1、3台目の押しの様子を2台目と同じにした形では NG 2 が出ました。壊れれば試しが拾う事も確かめています。
- 320px と 390px の溢れ・誤りの実測は雲の panel-check が回します。

## 残り2件
1. 雲の検査「自動検査と配信」（run 52612993023）の panel の検査（A・B）の結果。後から押された紙 1838 の run で、私の commit も含んでいます。320px と 390px で溢れ 0・誤り 0 かはこの結果で決まります。
2. 公開の `panel-ver.txt` が 410 になった事の確かめ。今は 409 です。

走りの番号：52612993023

MARK: TOCHUU
