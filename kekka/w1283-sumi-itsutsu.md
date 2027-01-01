# kekka w1283-sumi-itsutsu.md

2027-01-01 19:57 / machine: second

済み

5件に済みの印を付け、temachi を外しました。本物の列を読み直して、5件とも sumi に刻が入ったのを確かめています。

**変えた物**
- `narabi/narabi.json` の中の 1262・1265・1269・1271・1272 です（koushu-state の nidaime 枝）。
  - 付けた物：`sumi={at:1798801083}`。
  - 外した物：`temachi`、残っていた `hashiru`。
  - 直した物：`tochuu.n` を 0 にしました。
  - 足した物：`kiroku` に `ji:'sumi'` を5行。
- 書き込みは kakari.js の `kawaru` で、写しで一度試してから本物に一度だけです。kakari.js は `kawaru` を外へ出していないので、小さな台本 `C:\Users\kokoa\.claude\nidaime-jobs\w1283-sumi-itsutsu\sumi-itsutsu.js` を作りました。kakari.js の元を読み込む時だけ `kawaru`・`kirokuKaku` を出して使うので、kakari.js 本体は一字も変えていません。
- 写しの試し（`KAKARI_STORE` に置いた写し）では、5件に印が付き、済んでいない枠が 10→5 になりました。
- 本物の返りは `{"tsuketa":["1262","1265","1269","1271","1272"],"mae":10,"ato":5}` です。
- 5件の仕事そのものはやり直していません。

**測った事**
- 済んでいない枠の数は、印を付ける前が **10件**、後が **5件**です。
- 読み直した時の5件の刻：
  - 1262：sumi 1798801083、temachi 無し
  - 1265：sumi 1798801083、temachi 無し
  - 1269：sumi 1798801083、temachi 無し
  - 1271：sumi 1798801083、temachi 無し
  - 1272：sumi 1798801083、temachi 無し
- 残る済んでいない枠は 1177・1178・1281・1283・1284 です。
- パネルの「共通の列」は済んでいない物だけを載せる作りです（`panel-view.js:722` の `!x.sumi`）。なので、表は次に様子が届いた時から5件になります。パネルの画面そのものは見ていません。

**commit・版・門**
- clone（wt/1）は触っていないので、commit・push・版上げは無しです。紙が求めていたのは列の書き換えだけなので、push-mine.ps1 も走らせていません。
- 走らせた門：
  - `core.hooksPath` は `.githooks` で、合っていました。
  - 作った台本の `node --check` は通りました。
  - split-build・serifu・commit・push の門は、書いた物が無いので走らせていません。
- settings・hook・許し・stable タグは触っていません。消したファイルもありません。

残り0件

確かめ：node --check C:/Users/kokoa/.claude/nidaime-jobs/w1283-sumi-itsutsu/sumi-itsutsu.js
出るはず：通る
MARK: OWARI
