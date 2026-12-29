# kekka w1170-panel-temachi.md

2026-12-29 12:08 / machine: second

済み

pre-push の検査が終わるのを待っています。終わったら知らせが来ます。

MARK: TOCHUU

直して押すところまで済みましたが、公開の `panel-ver.txt` はまだ 390 です（配信の走りが動いている途中）。391 になったのを見ていないので、紙の決まりどおり TOCHUU で返します。

## 変えた所（v391・枠 1170）
- **`#oitaBox` の出し方**（`parts/panel/90-js-state-usage-yoshi.js.part` の `paintOita`）：くわしくが閉じている時（`stepsOpen` が偽）は箱を外し、何も出しません。箱ごと無いので隙間も残りません。開いた時だけ、くわしくの五行（`#kwLines`）のすぐ後に出します。前は `#halfRow` の上に置いていましたが、そこには置かなくしました。
- **開け閉めですぐ変わるように**（`parts/panel/70-js-stateline-head-tick.js.part`）：くわしく／とじるの釦から呼ばれる `paintStateLine` の中で、`paintKw5` の次に `paintOita()` を呼びます。
- 行の字・「やって」の釦・送り方（`oita <id> <字>`）は変えていません。件数の印や新しい釦も足していません。
- **版を 391 に**：`panel-core.js` の `VER`、`panel-ver.txt`、`30-ver.html.part`（版の字・`?_v=`・`PANEL_VER` と注）を直し、`panel.html` を組み直しました。
- **`panel-check.js` の枠 1150 の検査**を今の形に合わせました。見る所は、`paintStateLine` からも呼ぶこと、`#kwLines` のすぐ後に置くこと、`#halfRow` の前には置かないこと、の三つです。作り値の三つの場合（閉＝出ない／開＝出る／閉じ直す＝消える）も足しました。今までの試し（釦 1・送った 1・行 3・貼る字が出ない・一度だけ送る・空なら外す）はそのまま残し、緩めていません。
- 改行：リポジトリの中は LF のままです（`git ls-files --eol` で `i/lf`）。手元のファイルは autocrlf で CRLF のままにしました。

## commit と push
- commit：`9d6080caf`「panel v391 本人の手待ちの一覧はくわしくを開いた時だけ出す（枠 1170）」。名指しの 7 ファイルだけです。
- push：`push-mine.ps1` だけで押しました。出た字は secret-gate「秘密の字 0個」→ pre-push の構文検査 NG 0件、組み立ての check ok → `e0dd59f88..9d6080caf main -> main`、終了コード 0。押した先の main は `9d6080caf` になっています。
- 雲の走り：自動検査と配信 **52439590890**（動いている途中）、雲で回す 52439590474（動いている途中）。
- 公開の `panel-ver.txt`：見た時は **390**（配信がまだ終わっていない）。

## 検査（ゲート）と結果
1. `core.hooksPath` は `.githooks` でした。`git fetch` と `merge --ff-only` で `e0dd59f88` まで進めました。写しの中で変わっていたファイルは 0 です。ただし、追跡していない `.claude/settings.local.json.vaio` が一つありました。触っていません。
2. `node --check`：`panel-check.js` と `panel-core.js` は ok。`.part` の二つは `split-build.js check panel` で見て ok（部品 10 が `panel.html` と一字も違わない）。台詞の行には触っていないので、`serifu-extract --check` は要りません。
3. 作り値の小さい台本：`w1150Checks` だけを切り出して回し、10 項目すべて ok でした（閉じている時は箱ごと出さない・開くと `#kwLines` のすぐ後に出る・「とじる」で消える、を含みます）。`panel-check.js` 全体は手元で 2 分を超えるので、見張りに止められて手元では回していません。全体の検査は雲の走り 52439590890 で回ります。
4. pre-commit：通りました（組み立ての check は二つとも ok）。
5. pre-push：通りました（上の push の字のとおり）。

## w848 の落ち（走り 52367897848・v390）
- 落ちた字：「The job was not acquired by Runner of type hosted even after multiple attempts」（macOS arm64 の走り手が空かず、15 分で打ち切り）。
- 元はこの一覧ではありません。走り手が取れなかったのが元なので、直していません。
- v391 の push で動いた w848（走り 52439590537）は 46 秒で成功しました。

MARK: TOCHUU
