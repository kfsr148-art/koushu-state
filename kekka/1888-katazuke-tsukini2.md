# kekka 1888-katazuke-tsukini2.md

2026-12-30 15:31 / machine: second

済み

紙 1888 は途中で止まっています。作る物と作り値の試しは済みましたが、commit も push もできていません。

**止まった所**
- 打った命令：`git -C C:/Users/kokoa/Desktop/mahjong/koushu-handan add w1888-katazuke/... w1862-subtract/hataraki.js`
- 出た字：
  ```
  fatal: Unable to create 'C:/Users/kokoa/Desktop/mahjong/koushu-handan/.git/index.lock': File exists.
  Another git process seems to be running in this repository, or the lock file may be stale
  ```
- `.git/index.lock` は 15:10 にできた 0 バイトのファイルです。この紙が始まった 15:31 より前の物で、15:39 に見た時は git の働きは一つも走っていませんでした。ファイルを消すのは作法で禁じられているので、消さずに止めました。
- **してもらう事**：この `index.lock` を消してください。消えれば、下の書き物を add・commit して push-mine.ps1 で押せます。

**作った物（まだ commit していない）**
- `w1862-subtract/hataraki.js`：日ごとの回数と、記録の在る日を出すようにしました。前からの出力は変えていません。
- `w1888-katazuke/katazuke.js`：四つの使い方があります。
  - kazoe：記録を区切って数える。
  - matome：日ごとの数を表へ足す。日ごと名ごとに大きい方を残すので、記録が消されても数は減りません。
  - kime：前の 30 日（UTC の日）が全部揃った時だけ、0 回の物を `~/.claude/hazushi/<日>/` へ移す。
  - modosu：移した物を一行で戻す。
- 移すのは `~/.claude/agents` と `~/.claude/skills`（synced を除く）の物だけです。
  - 守る物（secret-gate・rules・uradori・deepdive・kiji-wake・yume・取り戻し用の写し）は移しません。
  - koushu-handan の中の下請け・技能、synced の技能、settings.json の見張り、MCP は、名と訳を並べるだけです。
- `w1888-katazuke/teiki/katazuke.md`：紙のひな型です。`{{HI}}` が日付に変わります。
- `w1888-katazuke/katazuke-oki.yml`：koushu-state の main に置く cron の下書きです。毎月 1 日と 15 日の 09:30（日本）に、nidaime の `shigoto/katazuke-<日>.md` を置きます。同じ日付の紙が在れば置きません。
- `w1888-katazuke/teiki/hataraki.tsv`：本物の記録 2028 本を数えた表です。日・名・回数だけで、12-23〜12-30 の 8 日分です。
- `w1888-katazuke/tameshi.js` と `README.md`：試しと、入れ方の説明です。

**する事 3（記録の残る日数）**
- settings.json に `cleanupPeriodDays` が無いので、既定の 30 日で古い記録は消されます。
- 30 日ちょうどでは足りないので、日ごとの回数だけを hataraki.tsv に足していく形にしました。settings.json は変えていません。

**試した事と結果**
- 門：`node --check` は katazuke.js・tameshi.js・hataraki.js の三つとも通りました。core.hooksPath は `.githooks` でした。
  - split-build と serifu-extract は、部品にも台詞にも触れていないので走らせていません。
  - pre-commit と push は、上の止まりのため走っていません。
- 作り値の試し（偽の家・本物の `~/.claude` は触らず）は 18 通り全部合いました。
  - 30 日揃った時に移ったのは、0 回の nemuri と imozuru の二つだけでした。守る物・synced・一代目と同じ置き場の物は残りました。
  - 戻し方の一行で戻すと、元と一字も同じになりました。
  - 7 日しか無い時と、一日欠けた時は、何も動きませんでした。
  - 表に会話の中身は入っていませんでした。
- 置く仕掛けは、偽の nidaime で試しました。紙が置かれ、同じ日付では置かず、変な日付は断りました。
- 本物の記録での決め（`--hi 2026-12-30`）は、30 日のうち 7 日で「足りない・外した物：無し」でした。
  - 見張りの数は、止めた時の跡だけです。例えば grep-gate は 0 と出ますが、黙って通った回は記録に残りません。見張りは並べるだけなので、外す決めには使いません。

**この機ではできない事（する事 1 と 4 の本物の通し）**
- 書いて押してよいのは koushu-handan の main だけです。そのため、koushu-state への yml とひな型の置き入れ、Actions を手で起こす事、二代目が取る所までの通しはしていません。
- 入れ方は README に書きました：yml を koushu-state の main へ、ひな型を nidaime の `teiki/` へ置き、`gh workflow run katazuke-oki.yml -f hi=<日>` で一回起こします。

**次に回る日と、初めて外せるようになる日**
- 次に回る日：2027-01-01。ただし yml が入っていれば、です。
- 初めて外せるようになる日：2027-02-01。01-01 と 01-15 の回しで表が 12-23 から続いて揃う事が条件です。

残り3件
1. `.git/index.lock` を消してもらう（人の手）。その後、add・commit・push-mine.ps1 で押す。
2. 一代目の窓で、yml とひな型を koushu-state に置く。
3. 手で一回起こし、二代目が取って「足りない・何も外さない」が返るのを見る。

MARK: TOCHUU
