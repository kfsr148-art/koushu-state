# 紙 w1313-ichimai-ire-wake-1：この台の ~/.claude/idle-wake.js の retsuToreru に、w1309 の mae と ato の違いの行だけを当てる（枠 1313）

- 見：koushu-handan の main の w1309-okosu-ichimai/mae/idle-wake.js と ato/idle-wake.js（eaba33395）の違いが、分けた紙を一枚ずつ見て、やれる紙が一枚でも在れば取れる直し
- 終：~/.claude/job-stack.json が在る台の ~/.claude/idle-wake.js の retsuToreru に違いの行が入り、node --check が通る。ほかの行（枠 1306 の WAKE_KIMARI など mae に無い行）は一行も消えていない
- 本人の言葉（1-2 11:25・声・ニンニク）：「ニンニクで。」
- 本人の言葉（1-2 08:13・声）：「2が余ってるのに使えてないっていう。」
- 決め：「余計なもん足すなよ」
- 条件：分けた紙は、やれる紙が一枚でも在れば取りに行く（本人に聞いた 11:25）
- 触る物：~/.claude/idle-wake.js（先に控え ~/.claude/idle-wake.js.w1309-mae・在れば上書きしない）と koushu-handan/w1313-ichimai-ire/ の下
- 細かい事：取った台が決める

## する事
1. 控え idle-wake.js.w1309-mae を写す
2. mae と ato の違いの行だけを retsuToreru に当てる。ほかの行はそのまま
3. node --check。通らなければ控えへ戻す
4. 入れた後の字と ato の違いを diff で返りに見せる

## 守る事
- settings・hook・許し・門・署名・stable タグに触らない。ファイルを消さない。二台で同じファイルを同時に触らない。kakari.js は読むだけ
