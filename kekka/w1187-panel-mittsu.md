# kekka w1187-panel-mittsu.md

2026-12-29 18:30 / machine: second

済み

# 枠 1185・1186・1187 の報告（2台目）

三つの直しは一つの版 **panel v398** にまとめ、commit `dfe2889ad` で origin/main に押しました。ただ、公開の `panel-ver.txt` はまだ **396** のままで、新しい版になったのを見ていません。雲の「自動検査と配信」**#13975**（run 52492739246）は、私が最後に見た時まだ順番待ちでした。待とうとした `sleep` はフック block-wait.js に「作法38：窓の中で待たない」と断られました。そのため、この枠は「途中」で終えます。

## 直した事
**一 行の順（1187）**
- 表の並びを 1台目・2台目・テーブル・全部・3台目 にしました。直したのは `parts/panel/20-body.html` で、行の中身・四角・字は変えていません。

**二 猫と見出し（1185）**（`panel-core.js`）
- stat が「作業中」で名が無い時は、見出しに「作業中」と出します。
- 段が全部済んだ前の仕事の名は、作業中でも今の仕事として出しません。
- 「作業中」の字は仕事の名として数えません。`frameList`・`remainCount`・くわしくの並び・`kw5Lines` は、名の無い時と同じになります。猫の動きは変えていません。

**三 切断中（1186）**（`panel-core.js` の `daiView`）
- iki.at と hatarakiAt の新しい方が 600 秒以内なら、2台目の行の色・四角の時刻・監視の図の刻をその新しい方で決めます。遠隔の道（rc.url）が在れば「接続中」です。
- 二つとも 600 秒より古い時と、hatarakiAt が無い時は今まで通りです。止まりの赤・黄の決め方も変えていません。

**版**：`VER`・`PANEL_VER`・`verTag`・`?_v=`・`panel-ver.txt` をそろえて 398 にしました。

## 試し（`panel-check.js`）
- **足した試し**：
  - 行の順
  - 見出し三つ：作業中で名が在る＝名／作業中で名が無い＝「作業中」／待ち＝「待機中」
  - 「作業中」が frameList・remainCount・kw5Lines で名に数えられない事
  - iki 15 分前で hatarakiAt 3 分前＝接続中・白
  - 両方 15 分前＝切断中・黄
  - hatarakiAt が無い時と 0 の時＝今まで通り
  - iki 50 分前で hatarakiAt 15 分前＝今まで通り（赤）
- **合わせた試し**：枠 1183 の並びの試しを新しい順に合わせました。検査は緩めていません。
- **手元では全部を回していません**：`node panel-check.js --static` はフックに「--static も手元で 2 分を超える」と断られました。代わりに同じ中身を node で直に確かめ、結果は次の通りでした。
  - 見出し：`['枠 1185：猫と見出し','作業中','作業中','待機中','枠 20：古い']`
  - 2台目：iki 15 分前・hatarakiAt 3 分前で「接続中 ok 13:23」、両方 15 分前で「切断中 late 13:11」、hatarakiAt が無い時は「切断中 late 13:11」で今と同じ
- 全部の panel-check は雲の #13975 で回ります。その結果はまだ見ていません。

## 写し（横 320px と 390px・headless Edge・作り値の state）
- 両方の幅で、行は 1台目・2台目・テーブル・全部・3台目 の順でした。どの行も高さ 34px で、37px おきに縦がそろっています。
- 表の下の端は 515px、下の物は 546px から始まるので、かぶっていません。
- 見出しは「作業中」、2台目の四角は「接続中 13:23」（hatarakiAt の刻）と出ました。

## 門
| 門 | 結果 |
|---|---|
| `git config core.hooksPath` | `.githooks` |
| `node --check`（panel-core.js・panel-check.js） | 通過 |
| `node tools/split-build.js check panel` | `ok panel：部品 10 を繋いだ物は panel.html と一字も違わない` |
| `node serifu-extract.js --check` | 台詞に触れていないので回していない |
| pre-commit フック | 通過（koushu-handan・panel の部品とも ok） |
| `push-mine.ps1` | 押せた：secret-gate は秘密の字 0個、kakari の返事は `{"ok":true,"mita":["1185"],"tooru":[]}`、pre-push は構文 NG 0件・部品 ok、`397146664..dfe2889ad main -> main`、終了コード 0 |

## 残り
- 残り1件：雲の「自動検査と配信」#13975 が済み、公開の `panel-ver.txt` が 398 になるのを見る事。その時に試しの字（panel-check の結果）を書き足します。

MARK: TOCHUU
