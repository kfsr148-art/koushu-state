# kekka w1262-kyoutsuu-no-retsu-tsuzuki-1.md

2027-01-01 10:11 / machine: second

済み

v424（「全部」の字を「共通の列」に変える直し）は main に押せました。雲の panel-check はまだ走っていて、公開の頁も確かめていないので、この紙はまだ終わっていません。

**した事**
- 前の答えの commit 392ca3eea は、別の枝 `nidaime/ww1262-kyoutsuu-no-retsu` にだけ在って main に入っていませんでした。それを今の origin/main（f93fbf8bd）の上にそのまま載せ直し、前と同じ題で commit しました。食い違いは出ませんでした。
- 中身は前の答えのまま、次の 8 つのファイルです：panel-check.js・panel-core.js・panel-ver.txt・panel.html・parts/panel の 10-head-css.html・20-body.html・30-ver.html.part・95-js-pullstate-tail.js.part。
  - 表の一番下の行の名を「全部」から「共通の列」に変えました（20-body.html）。
  - 4 字が切れないよう `#zenLine .dai-n{overflow:visible;}` を足しました。
  - panel-check には、320px と 390px で切れ・折れ・隣の字との重なり・はみ出しを測る試し「紙 w1262」を足してあります。
- 版は panel **v424**（panel-ver.txt も panel.html の `PANEL_VER` も 424）。

**押した commit：8a1a5bf58**（`8a1a5bf582f200e90b545ef49445ab78b861f038`、push-mine.ps1 が出した物）

**門**
- (1) `core.hooksPath` は `.githooks`：通る
- (2) panel-check.js と panel-core.js の `node --check`：通る。`node tools/split-build.js check panel` は「一字も違わない」と出て通る。台詞には触れていないので、serifu-extract は当たりません。
- (3) pre-commit は koushu-handan・panel とも「一字も違わない」と出て通る。
- (4) push-mine.ps1 は次のとおり出して押しました：
  - secret-gate：秘密の字 0 個
  - kakari.js oseru：`{"ok":true,"tooru":[{"waku":"1262"}]}`
  - pre-push：構文の NG 0 件
  - 押し：`f93fbf8bd..8a1a5bf58 HEAD -> main`、終わりの番号 0

**まだの所**
- 雲の「自動検査と配信」（run 53067644173）は、01:14:25Z に始まってまだ走っています。
  - 終わった物：`check（種類:panel）` が success。
  - まだ走っている物：`パネルとウィジェット（A）・（B）` と `声の漏れ` の各組。
  - 前の panel の走りは 11 分ほど掛かっていました。
- 走りの終わりを待つ `gh run watch` は、見張り（block-wait.js）に「作法38：窓の中で待たない」で止められました。別の道で待つ事はしていません。
- 見張りは kumo-set.ps1 で雲待ちに登録するよう勧めました。でも、それは一台目の窓が使う待ちの台帳に書く物で、紙に書かれていないので使っていません。

**残り2件**
1. 雲の run 53067644173 が通るのを見て、「紙 w1262」の試しの 320px・390px の数と、落ちた数を書く
2. 公開の頁の `panel-ver.txt` が 424 になったのを見る（配りは検査が通った後に走ります）

確かめ：git grep 共通の列 8a1a5bf58 -- parts/panel/20-body.html
出るはず：共通の列
MARK: TOCHUU
