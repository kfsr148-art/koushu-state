# kekka w1262-kyoutsuu-no-retsu.md

2027-01-01 09:58 / machine: second

済み

紙は途中までです。直しと commit は済みましたが、main へはまだ入っていません。押しの `push-mine.ps1` が pre-push の検査の途中で時間切れになり、押されずに終わったので、決めどおりそこで止めました。

## 直した所（panel v424・まだ押していない）
- **字**：表の一番下の行の名を「全部」から「共通の列」に変えました（`parts/panel/20-body.html` の `zenLine` と、塗り直す側 `parts/panel/95-js-pullstate-tail.js.part` の `paintDai`）。数・色・右の四角はそのままです。
- **4 字が切れないように**：`parts/panel/10-head-css.html` に `#zenLine .dai-n{overflow:visible;}` を足しました。「テーブル」と同じく、名の欄（3.4em）から手元の欄へはみ出して出します。
- **版**：`panel-ver.txt`・`verTag`・`panel-core.js?_v=`・`PANEL_VER`・`panel-core.js` の `VER` の五か所を 423 から 424 にしました。`panel.html` は部品から組み直しました。
- **panel-check.js**：
  - 「全部」の字を見ていた試し 4 か所（1341・1348・1389・1392 行）と、1330〜1400 行の落ちた時の字 11 か所を「共通の列」に合わせました。
  - 320px と 390px で「共通の列」の切れ・折れ・隣の手元の字（「－」）との重なり・行と画面からのはみ出しを、字そのものの幅で測る試し（紙 w1262）を足しました。
- commit は手元だけにあります（`392ca3eea`）。押すと取り込み直しで番号が変わるので、main の番号はまだありません。

## 門の結果
1. `core.hooksPath` は `.githooks` で合っていました。
2. `node --check panel-check.js` と `node --check panel-core.js` は通りました。`node tools/split-build.js check panel` も通りました（一字も違わない）。台詞には触っていないので `serifu-extract.js --check` は対象外です。
3. pre-commit の見張りが走り、commit は通りました。
4. 押しで止まりました。打った命令と出た字です。
   - 命令：`timeout 50 powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\wt\7"`
   - 出た字：
     ```
     作業場（C:\Users\kokoa\Desktop\mahjong\wt\7）から押す：fetch してから origin/main を取り込み、HEAD:main へ押す
     secret-gate: 7 … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
     {"ok":true,"mita":["1262"],"tooru":[{"waku":"1262"}]}
     押します（pre-push の検査は今までどおり走ります）
     ```
   - 終わりの番号は 124（時間切れ）でした。秘密の検査と `kakari.js oseru` は通っていて、pre-push の検査の途中で切れています。
   - 後で `git ls-remote` で見ると、origin/main は前のまま（`0a7093847`）でした。押しの途中の git は残っていませんでした。
   - `timeout 50` は私が付けたものです。付けないと見張りに弾かれ（遅い命令には頭に `timeout` が要る）、道具の時間切れは 60 秒までなので、これより長く待てませんでした。pre-push の検査はその時間では終わりませんでした。

## できていない事
- **手元の字面の検査**：`node panel-check.js --static` は「手元で 2 分を超える」と見張りに弾かれ、回していません。
- **320px・390px の実測**：試しは足しましたが、雲の panel-check がまだ走っていないので、切れ 0・重なり 0・はみ出し 0 の数はまだありません。
- **押し・雲の検査・公開**：押せていないので、雲の検査の結果（落ちた数）も、公開の頁の `panel-ver.txt` が 424 になったかも見ていません。

次にすることは、時間の長い一手を流せる所（見張りが言う `local-run.ps1` で切り離す形）で `push-mine.ps1` を流し、その後で雲の panel-check の結果と公開の版を見る事です。別の押し方になるので、この紙では試していません。

残り3件
1. main へ押す（`push-mine.ps1` が時間内に終わる形で）
2. 雲の panel-check が通るのを見て、320px・390px の数と落ちた数を書く
3. 公開の頁の `panel-ver.txt` が 424 になったのを見る

確かめ：git grep 共通の列 392ca3eea -- parts/panel/20-body.html
出るはず：共通の列
MARK: TOCHUU
