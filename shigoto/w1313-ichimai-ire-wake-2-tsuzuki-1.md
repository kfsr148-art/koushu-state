# 続き: w1313-ichimai-ire-wake-2.md

この紙は途中で返った仕事の続き。下の「元の紙」を、「前の答えの残り」を見て残りだけする。

## 前の答えの残り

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

## 元の紙

<!-- moto-kami -->
# 紙 w1313-ichimai-ire-wake-2：入れた後の idle-wake.js を写しの列で早回しし、12人同時を雲で二回回して数を返す（枠 1313）

- 見：w1313-ichimai-ire-wake-1 が ~/.claude/idle-wake.js の retsuToreru に w1309 の違いの行を入れた後に始める（wake-1 が済むまでは、やれない紙）
- 終：分けた紙が取れるのに残ったままにならない数と、同じ紙が二重に取られない数が、入れる前と後で同じ数え方で返りに在る
- 本人の言葉（1-2 08:13・声）：「2が余ってるのに使えてないっていう。」
- 決め：「測らないとダメだ」「余計なもん足すなよ」
- 条件：分けた紙は、やれる紙が一枚でも在れば取りに行く（本人に聞いた 11:25）
- 触る物：koushu-handan/w1313-ichimai-ire/ の下だけ（~/.claude/idle-wake.js は読むだけ・写しを使う）
- 細かい事：取った台が決める

## する事
1. 写しの列で 30分・1時間・2時間と刻を進めて早回し（w1309-okosu-ichimai/tameshi1309-1.js を流用し、ato の代わりにこの台の入れた後の idle-wake.js の写しを使う）。入れる前（控え idle-wake.js.w1309-mae）と後で、分けた紙が誰にも取られずに残った分・取り逃し・二重取りを数える
2. 12人同時で二回、雲で w1309-okosu-ichimai/kumo1309.js を回す（`gh workflow run job.yml -f only=w1309-B.js -f mark=w1309-kumo12`・起こす前に gh run list --workflow job.yml --limit 5）。同じ紙が二重に取られないのを見る

## 守る事
- 試しは写しだけ（本物の列・ntfy・push・claude -p を作り値から叩かない）。settings・hook・許し・門・署名・stable タグに触らない。ファイルを消さない
<!-- /moto-kami -->
