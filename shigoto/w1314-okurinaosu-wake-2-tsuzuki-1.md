# 続き: w1314-okurinaosu-wake-2.md

この紙は途中で返った仕事の続き。下の「元の紙」を、「前の答えの残り」を見て残りだけする。

## 前の答えの残り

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

## 元の紙

<!-- moto-kami -->
# 紙 w1314-okurinaosu の分け 2：同じ直しをもう一台へ入れる形で main に置き、12人同時二回を雲で回す（枠 1314）

元の紙：shigoto/w1314-okurinaosu.md（見・終・後・同・無駄・守る事は元の紙のまま）
前の紙：分け 1（この台の `~/.claude/push-mine.ps1` の直し）が済んでから。分け 1 の直した後の字（ato）を元にする

## する事
1. 分け 1 と同じ直しを、もう一台にも入れられる形で koushu-handan の main の `w1314-okurinaosu/ireru/` に置く：直す前（mae）と直した後（ato）の push-mine.ps1・入れる台本（その台の push-mine.ps1 が mae と違えば止まる・違いだけを当てる・前の字の控えを残す・構文の確かめ）。
2. 12人同時で二回、写しの置き場で、見張りが state.json と ntfy-latest.txt を書き換え続ける中で、押す・重なる・送り直す・済みにする、を回す。消えた変更が0、二重に押した物が0なのを見る。一代目では刻の遅れで落ちるので雲（job.yml）で回す（起こす前に `gh run list --workflow job.yml --limit 5` で走っている分を見る・待つループはしない）。
3. 合った数を返りに書く。

## 触る物
- koushu-handan の `w1314-okurinaosu/ireru/` と `w1314-okurinaosu/kumo/` の下（分け 1 の `tameshi/` と `~/.claude/push-mine.ps1` には触らない）
- 雲の走り（job.yml）

## 本人の言葉
- 「両方は両方だろうが。」（1-1 12:54）
- 「いや、こういうのやめてほしいんだよ。」（1-2 12:53・声）
- 決め：「余計なもん足すなよ」
- 決：「測らないとダメだ」

## 守る事
settings・hook・許し・門・署名・stable タグに触らない。秘密の字の検査と pre-push の検査は緩めない。--no-verify・--force・reset --hard は使わない。ファイルを消さない。二台で同じファイルを同時に触らない。
<!-- /moto-kami -->
