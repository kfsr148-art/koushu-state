# kekka w1314-okurinaosu-wake-2-tsuzuki-2.md

2027-01-02 13:33 / machine: second

済み

今回は何も直していません。commit も push もしていません。前の紙と同じ所で止まっていて、分け 1（w1314-okurinaosu-wake-1.md）がまだ済んでいないので、この紙の残りは始められません。

## 見た事
- `kakari.js mite 1314`：`suru: tsuzukeru`（分けるのではなく続ける、という答え）。core.hooksPath は `.githooks` です。
- 列の 1314 の項目（nidaime:narabi/narabi.json）：
  - 済みになっている紙（kamiSumi）は元の紙・wake-2・wake-2-tsuzuki-1 の3枚です。**wake-1 は入っていません。**
  - 走っている紙（hashiru）はこの紙だけで、wake-1 は誰も持っていません。
  - 途中で返った数は、もう 2 回です（tochuu.n=2）。
- 分け 1 は「`~/.claude/job-stack.json` が在る台の `~/.claude/push-mine.ps1` を直す」紙です。この台（二代目）には `job-stack.json` が無いので、分け 1 はこの台ではできません。一代目が取るのを待つしかありません。
- origin/main の `w1314-okurinaosu/` の下にあるのは `ireru/ireru1314.js` だけです。直す前の字（`mae/`）・直した後の字（`ato/`）・`kumo/` はまだ無く、手元の作りかけも 0 件です。
- 12人同時の雲の試しを今作ることも考えましたが、作りませんでした。中身が直した後の字（ato）の形で決まるので、ato の無い今作ると当て推量になるからです（「余計なもん足すなよ」）。

## 門
コードを変えていないので、node --check・split-build・serifu・commit・push-mine.ps1 はどれも回していません。

## 残り 3 件
1. 一代目が分け 1 を済ませたら、`ireru/mae/push-mine.ps1`（一代目の控え `push-mine.ps1.w1314-mae`）と `ireru/ato/push-mine.ps1` を置き、`node w1314-okurinaosu/ireru/ireru1314.js --dry` を回します。
2. 12人同時で二回の試しを雲（job.yml）で回し、消えた変更と二重に押した物を数えます。
3. その数を返りに書きます。

## 次に起きる事
途中で返るのがこれで 3 回目なので、この紙は次に手待ち（temachi）へ移るはずです。ただ、待っているのは人の手ではなく分け 1 です。分け 1 が列で済みになってから、この紙をもう一度列に戻すのがよいと思います。

確かめ：git ls-tree -r --name-only origin/main -- w1314-okurinaosu
出るはず：w1314-okurinaosu/ireru/ireru1314.js

MARK: TOCHUU
