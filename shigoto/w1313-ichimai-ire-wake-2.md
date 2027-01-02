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
