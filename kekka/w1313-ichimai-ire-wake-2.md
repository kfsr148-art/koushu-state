# kekka w1313-ichimai-ire-wake-2.md

2027-01-02 12:40 / machine: second

済み

この紙はまだ始められないので、何も直さず、commit も push もしていません。紙の「見」に「wake-1 が済むまでは、やれない紙」とあり、wake-1 はまだ済んでいません。

**調べて分かった事（読むだけ）**
- 最初の `kakari.js mite 1313 --kami w1313-ichimai-ire-wake-2.md` は `suru: tsuzukeru`（hajime false・sanjuppun false）で、分ける指示は出ていません。
- 列の `narabi/narabi.json`（koushu-state の nidaime 枝）の枠 1313 では、wake-1 を一代目（ichidai）が取ってまだ走っています（kamiSumi に入っているのは元の紙だけ）。kekka/ にも wake-1 の返りはありません。
- この台の `~/.claude/idle-wake.js`（295行）には `retsuToreru` が一つも無く、控え `idle-wake.js.w1309-mae` もありません。w1309 の `ato/idle-wake.js`（601行・retsuToreru 3か所）とも `mae/idle-wake.js` とも中身が違います。
- 「入れた後の idle-wake.js の写し」はまだどこにも無いので、する事1（入れる前と後の早回し）は比べる片方がありません。
- する事2（12人同時で雲を二回）は、入れた後の数と並べて返す決めなので、これも今は回していません。雲は起こしていないし、作り値から本物の列も叩いていません。

**気を付ける点**
wake-1 は一代目の台で `~/.claude/idle-wake.js` に入れるはずです。この二代目の `~/.claude/idle-wake.js` は別の古い物なので、この紙は入れた後の写しが見られる台で取る方が合います。

**門**
commit も push もしていないので、どの門も回していません（pre-commit・secret-gate・pre-push）。`core.hooksPath` は `.githooks` のままなのを確かめました。

残り1件：
1. wake-1 が済んだら、入れた後の `idle-wake.js` の写しで早回し（30分・1時間・2時間）と、12人同時の雲を二回回し、入れる前と後の数を返す。

止まり：
- 何：この紙の前にやる wake-1（入れた後の idle-wake.js を作る紙）がまだ済んでおらず、早回しで比べる「入れた後」の写しがありません。
- 出た字：列の枠 1313 の hashiru に「`{"kami": "w1313-ichimai-ire-wake-1.md", "by": "ichidai", "at": 1798861126}`」があり、kamiSumi は「`["w1313-ichimai-ire.md"]`」だけでした。`grep -c retsuToreru ~/.claude/idle-wake.js` は「0」です。
- 試した道：列の narabi.json を読む ×1／kekka/・shigoto/ を一覧で見る ×2／この台の idle-wake.js を mae・ato と比べる ×1。どれも読むだけで、同じ事を打ち直していません。
- 次：wake-1 の返りが kekka/ に出て、入れた後の idle-wake.js の写しが見られる台で、この紙を取り直す。
- 足りない：一代目の wake-1 が済むこと（人の手・許しは要りません）。

確かめ：git rev-parse HEAD
出るはず：b35380d11
MARK: TOCHUU
