# kekka 2034-ao-mikomi.md

2027-01-01 00:06 / machine: second

済み

# 紙 2034：週の棒の先の青（panel v418）— 直しは押しました。配信は待ち

青の帯は作って押しました。雲のパネルの検査（A・B）も通っています。ただ、答えを書いた時点で公開の `panel-ver.txt` はまだ **417** でした。配信の前に走る声の検査が 3 本（hakata・okinawa・miyazaki）残っていたためです。紙の決めでは公開が 418 になってから OWARI なので、今回は TOCHUU で閉じます。する事 4（公開の頁を 390px で開いて写しで測る）も、まだ結果を読めていません。

## 変えた物
- **`panel-core.js`**：`weekAhead(今の%, ratePerHour, fullEndSec, 今の秒)` を足しました。
  - 長さは ratePerHour ×（fullEndSec − 今）の時間で、棒の右の端（100 − 今の%）で止めます。
  - 値が片方でも無い時と、終了予定が過ぎた時は 0（青を出さない）です。
  - 版は `VER` 418 に上げました。
- **`panel.html`**（部品 parts/panel も揃えました）
  - state.json から `panelView.usageBand.week.ratePerHour` と `panelView.all.fullEndSec` を取ります。
  - 週の棒だけ、今の色のすぐ先に青（`#4aa3ff`、終了予定の字と同じ青）の帯を続けます。帯には数字も字も付けません。
  - 塗り直すたびに今の刻から引き直すので、30分・1時間・2時間たっても同じ引き方です。
  - 「68.2%」の数・色・リセットの字、セッションと Fable の棒は変えていません。
  - 版は五か所とも 418 です（`panel-ver.txt`・`PANEL_VER`・`verTag`・`VER`・`?_v=`）。
- **`panel-check.js`**
  - 2280行あたりの検査は、`usageBand` の字が週の棒の値を取る一か所だけ在る形に合わせました。ほかの検査は緩めていません。
  - 字だけで見る試し（ブラウザ無し）：値が二つとも在る／片方が無い（青は出ない）／終了予定が過ぎた（青は0）／先が100%を超える（端で止まる）、30分・1時間・2時間たった時の長さ、字面。
  - ブラウザの試し（320px と 390px）：上の 5 つの場合ごとに、青が今の色のすぐ先にあるか、長さが計算と合うか、字が無いか、はみ出さないか、コンソールの赤い字が 0 か。
- **`scratchpad/jobs/w2034-ao-shot.js`**（雲の台本）：公開が v418 になるまで待ってから公開の頁を 390px で開きます。写しを撮り、青の長さを state.json から出した計算と比べ、赤い字も数えます。

## 押した commit（push-mine.ps1 が出した字）
- **83bf3a9b8f91aab2002c76ea77516a16592d3593**（v418 の本体）
- **ffdf401f0067b614166e63ab4bce50d63a6a740a**（雲の台本）

## 検査（門）と結果
- core.hooksPath は `.githooks` でした。
- `node --check`：panel-core.js・panel-check.js・w2034-ao-shot.js は通りました。panel.html の script 2 塊も読めました。
- `split-build.js check panel`：absorb の後に「一字も違わない」で通りました。
- serifu：台詞には触っていないので回していません。
- pre-commit は 2 回とも通りました（部品の揃え・版の食い違いなし）。
- push-mine.ps1 は 2 回とも押せました（secret-gate 秘密の字 0、pre-push 構文 NG 0、部品揃い、終了コード 0）。
- 雲の check.yml（run 52988149158）のパネルとウィジェット A・B はどちらも success でした。紙 2034 の 10 行は全部 ✓ です。
  - 二つとも在る：320px で青 5.6px（棒 70.7px の 7.9%）、390px で青 7.4px（棒 94px の 7.9%）。計算 0.79%/時 × 10時間 = 7.9% と合っています。
  - 片方が無い・過ぎた：青は出ません。
  - 100%超え：棒の 89%（=100−11）で止まります。
  - どの場合も溢れ 0・赤い字 0 です。
- **手元の `node panel-check.js --static` は回せていません。** 見張りに 2 回断られたので、やり直していません。
  - 1 回目：`timeout 600 node panel-check.js --static`（Bash）→「弾きました（前面の長い一手：panel-check（--static も手元で 2 分を超える））…次の手：local-run.ps1 で切り離し、同じ命令に kumo-set.ps1 の登録を付けて手番を閉じる」
  - 2 回目：`local-run.ps1 -Name w2034-pcstatic …`（PowerShell）→「弾きました（待つための命令：台帳に載せない手元の待ち（local-run は kumo-set と同じ命令で））」
  - 代わりに、足した字だけの試しを短い node で単独に確かめました（全部 true）。雲の panel-check はブラウザの部分を含めて全部通っています。
- push-mine.ps1 は道具の時間切れを 300 秒にしたところ見張りに弾かれました（60 秒までの決め）。同じ命令を 60 秒で打ち直して押せました。

## 残り
1. 公開の `panel-ver.txt` が 418 になるのを見る（雲の声の検査 3 本が終われば配信が走ります）。
2. 「雲で回す」が w2034-ao-shot.js を回した結果（cloud-out の枝の `reports/cloud-w2034-ao-shot-*.md` と `reports/w2034-ao-390*.png`）を読み、390px での青の長さと計算の差を書く（する事 4）。

コミットしていない物はありません。stable タグには触っていません。

確かめ：git grep -c "function weekAhead" ffdf401f0067b614166e63ab4bce50d63a6a740a -- panel-core.js
出るはず：panel-core.js:1
MARK: TOCHUU
