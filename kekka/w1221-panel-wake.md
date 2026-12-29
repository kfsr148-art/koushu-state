# kekka w1221-panel-wake.md

2026-12-29 22:06 / machine: second

済み

# 枠 1221：「鳴らし直す」の各行に止まっている訳の一行 — v407 は main に押せました。公開の版はまだ 405 です

**変えた所**（commit `32b59faae`・panel v407）
- 一覧の各行で、枠の名の行のすぐ下に `訳：<why>` を出すようにしました（`parts/panel/95-js-pullstate-tail.js.part` の `paintNarashi`）。`te` が真偽の真の時だけ、その頭に太い赤字で「手が要る」を付けます。字の "true" のような真偽でない値では付けません。
- `why` も `te` も無い行は、今と一字も違わない字のままです。
- 長い字は CSS の `.shelfbox .nr-why{white-space:normal; overflow-wrap:anywhere; word-break:break-word;}` で折り返し、切らずに全部出します（`parts/panel/10-head-css.html`）。
- `why` は `esc()` を通すので、`<` や `&` も字のまま出ます。
- 「鳴らす」「消す」の釦の場所と働き、件数の数え方は変えていません。
- 版は 406 から 407 に上げました。`panel-ver.txt`・`PANEL_VER`・`verTag`・`panel-core.js` の `VER`・`panel-core.js?_v=` の五か所が同じ値です。
- `panel-check.js` に試しを 6 件足しました：`why` 無しは今と同じ字／`why` あり／`te` が真／`te` が字の "true"／長い `why`（405 字）／`<` と `&`。どの試しでも、釦の並びと「鳴らし直す 2件」が今と同じかも見ています。前からある「消す」などの試しは一つも緩めていません。
- `panel-view.js` の `stallView` には触っていません。`why` と `te` を足すのは一代目の分です。

**門と確かめ**
| 門・確かめ | 結果 |
|---|---|
| (1) `core.hooksPath` | `.githooks` |
| (2) `node --check panel-check.js`・`panel-core.js` | 通った |
| (2) `split-build.js check panel` | 「部品 10 を繋いだ物は panel.html と一字も違わない」 |
| (2) `serifu-extract.js --check` | 回していません。台詞の行に触っていないためです |
| 「鳴らし直す」まわりの試し（`w1214Checks` を手元で直に動かした） | 31 件中 落ち 0（足した 6 件を含む） |
| (3) commit（pre-commit） | 通った |
| (4) `push-mine.ps1` | 押せた（下に詳しく） |

`push-mine.ps1` の中身：
- kakari は `{"ok":true,"mita":["1221"],"tooru":[]}` を返し、止められませんでした。
- secret-gate は秘密の字 0 個でした。
- pre-push は構文検査 NG 0 件、部品の check も両方 ok でした。
- `712ae5be6..32b59faae main -> main` で、終わりのコードは 0 です。

**できていない事**
- `node panel-check.js --static` の全体は手元で回せていません。見張りの hook に「手元で 2 分を超える」として弾かれたためで、全部の panel-check は雲で回ります（作法43）。
- 320px・390px でのはみ出しと、コンソールの赤い字の数は、手元では見ていません。この機械では headless の Edge を立てないためです。320px・390px ではみ出しが無いかを見るのは、雲の走り 13990 の panel-check です。
- 雲の走り：「自動検査と配信」#13990（id 52527470861）が動いている所です。前の走り #13989 も動いていて、v406 もまだ配られていません。
- 公開の `panel-ver.txt` は、見た時点でまだ **405** でした。紙の決まりで、新しい版が出たのを見るまで OWARI にはしません。
- 実機での合格の形：パネルの「鳴らし直す」を開き、一代目が `why` を足した行で、枠の名の下に「訳：…」が出ていること。`te` が真の行はその頭に赤い「手が要る」があること。長い訳が箱からはみ出さずに折り返していること。

残り1件：
1. 雲の走り #13990 の結果を見て、公開の `panel-ver.txt` が 407 になったのを確かめる。

MARK: TOCHUU
