# kekka w1314-okurinaosu-wake-2.md

2027-01-02 13:25 / machine: second

済み

この紙（分け 2）は半分まで済みました。もう一台へ違いだけを当てる入れる台本は main に押しました。残りは分け 1 が済まないと始められないので、この紙は列に返します。

**押した commit**：`b24424e460a8`（push-mine.ps1 の出力「押した commit b24424e460a881d9b50b199480460c594eca6dc7（main へ）」）。版は上げていません（本体には触っていません）。

## 済んだ事
- **作った物**：`w1314-okurinaosu/ireru/ireru1314.js`。main の `w1314-okurinaosu/ireru/mae/push-mine.ps1` と `ato/push-mine.ps1` を読み、その台の `~/.claude/push-mine.ps1` に違いだけを当てます。
  - 直す所ごとに、直す前の字を前後3行つきで探します。一か所だけ見つからなければ、何も変えずに STOP で止まります（その台の字が mae と違う時）。
  - その台にしか無い行は残ります。
  - 直す前の字は `push-mine.ps1.w1314-mae` に写しを残します（もう在れば上書きしません）。
  - 書く前と書いた後に PowerShell の構文を確かめ、通らなければ前の字へ戻します。
  - `--dry` を付けると、確かめるだけで何も書きません。
- **写しの試し**（%TEMP%\w1314-fx。mae は本物の push-mine.ps1 の写し、ato は3か所変えた物）：
  - DRY：3か所とも見つかり、何も書かない
  - PUT：この台にしか無い2行を残したまま3か所が入り、控えもできた。mae と同じ字の台に当てると、ato と一字も違わない
  - 二回目を回すと ALREADY
  - 直す所の近くが違う台は STOP で、何も変わらない
  - 壊れた ato では構文の確かめで FAIL になり、字は変わらない
  - 5つとも思った通りでした。
  - 本物の main にはまだ mae・ato が無いので、今 `--dry` を回すと STOP になります。これも思った通りです。
- **通した門**：
  - core.hooksPath は `.githooks`
  - `node --check ireru1314.js` は通った
  - 部品と台詞には触っていないので、split-build と serifu-extract は要りません
  - pre-commit の部品の揃えは ok
  - push-mine.ps1 の中の門は全部通りました：secret-gate は秘密の字 0個、kakari oseru は ok、pre-push の構文検査は NG 0件、push の終わりの番号は 0
- `~/.claude/push-mine.ps1`、分け 1 の `tameshi/`、settings、hook、stable タグには触っていません。

## 残り（分け 1 待ち）
1. `ireru/mae/` と `ireru/ato/` に push-mine.ps1 を置く事。紙に「分け 1 の直した後の字を元にする」と在りますが、分け 1（`w1314-okurinaosu-wake-1.md`）はまだ済んでいません。列の kamiSumi に無く、走っている手もありません。分け 1 は `job-stack.json` が在る台の仕事で、この台には無いので、ここでは代わりにできません。
2. 12人同時で二回の試しを雲（job.yml）で回し、消えた変更と二重に押した物を数える事。押しの台本の ato が無いと回せません。
3. その数を返りに書く事。

この紙はまた列に戻るので、分け 1 が済む前に拾われると、同じ所でまた止まります。

止まり：
- 何：mae・ato を置く事と12人同時二回の雲が、分け 1 の直した後の push-mine.ps1 が無くて始められない
- 出た字：「STOP: git show w1314-okurinaosu/ireru/mae/push-mine.ps1: fatal: path 'w1314-okurinaosu/ireru/mae/push-mine.ps1' does not exist in 'origin/main'」
- 試した道：打ち直していない ×0
- 次：分け 1 の紙（`w1314-okurinaosu-wake-1.md`）が列の kamiSumi に入った後に、その ato を `ireru/ato/` に、一代目の控え `push-mine.ps1.w1314-mae` を `ireru/mae/` に置き、`node w1314-okurinaosu/ireru/ireru1314.js --dry` を回す
- 足りない：分け 1 の済み（一代目＝`job-stack.json` が在る台の手）

確かめ：git grep "pieces of the after text are there" b24424e46 -- w1314-okurinaosu/ireru/ireru1314.js
出るはず：pieces of the after text are there
MARK: TOCHUU
