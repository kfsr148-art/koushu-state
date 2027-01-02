# 続き: w1309-okosu-ichimai-wake-1-tsuzuki-2.md

この紙は途中で返った仕事の続き。下の「元の紙」を、「前の答えの残り」を見て残りだけする。

## 前の答えの残り

**残り1件**
1. 一代目の台がこの紙を取って、次の三つを順にする。本人の手は要りません。
   - 控え `~/.claude/idle-wake.js.w1309-mae` を取る。
   - `w1309-okosu-ichimai/ato/idle-wake.js` の `retsuToreru` の2行を、一代目の `~/.claude/idle-wake.js` へ入れる。
   - `node --check` を通す。

**門**
- 12:25 に `git config core.hooksPath` を見て、答えは `.githooks` でした（決まりどおり）。
- ほかの門（`node --check`・pre-commit・push-mine.ps1）は、変えた物が無いのでまだ走らせていません。commit は無く、版も変えていません。

止まり：
- 何：`retsuToreru` の2行を、一代目の常駐 `~/.claude/idle-wake.js` へ入れる所
- 出た字：「`grep -n "retsuToreru\|RETSU\|w1278\|w1300" idle-wake.js` → 277:  process.env.HEIRETSU_HOME = …（`retsuToreru` は0件）」
- 試した道：この台の `idle-wake.js` を探す ×2（打ち直していない）
- 次：一代目の台がこの紙を取って入れる
- 足りない：一代目の台の手（本人の手は要りません）

確かめ：git grep -n "function retsuToreru" origin/main -- w1309-okosu-ichimai/ato/idle-wake.js
出るはず：174:function retsuToreru() {

## 元の紙

<!-- moto-kami -->
# 分け 1：idle-wake.js の retsuToreru で、分けた枠は紙を一枚ずつ見て、やれる紙が一枚でも在れば「取れる」に数える（枠 1309）

- 元の紙：shigoto/w1309-okosu-ichimai.md（する事の 1 と 2・「後」と「無駄」）
- 見：nidaime:narabi/narabi.json で、枠 1307 は 10:23 に2枚に分けて列に戻した後、11:19 まで誰も取っていない。main:state.json では、その間に手伝いが0本の時が在る。koushu-handan の main の w1306-okoshi-kotoba/ato/idle-wake.js の retsuToreru は、分けた枠も yareruMiru に紙の名を渡さずに見るので、済んでいない紙の全部の道が揃わないと、枠ごと「取れない」になる。kakari.js の toru は一枚ずつ見ていて、形が違う
- 終：本人の手は0回。分けた紙のうち、やれる紙が一枚でも在れば、手の空いた台が取って動く
- 本人の言葉（1-2 07:46・声・ニンニク）：「ニンニクで。」（「大きい仕事を取った台が、最初の一手で小さい紙にわけて列に戻して、空いた人がそれぞれ取る形だね。」への答え）
- 本人の言葉（1-2 08:13・声）：「2が余ってるのに使えてないっていう。」
- 本人の言葉（1-1 12:54）：「両方は両方だろうが。」
- 決め：「余計なもん足すなよ」
- 自分の判断：無し
- 細かい事：取った台が決める
- 声の案：無し
- 訊いた事：やれない紙が一枚まざると、残りの紙も取りに行かないのを直す。ニンニク入れますか → 本人「ニンニクで。」（1-2 11:25・声）
- 条件：分けた紙は、やれる紙が一枚でも在れば取りに行く（本人に聞いた 11:25）
- 後：30分・1時間・2時間と刻を進めて写しで早回しし、分けた紙が取れるのに残ったままにならないのを見る
- 同：12人同時で二回、写しの列で、やれない紙を一枚混ぜて、分ける・取る・済みにする、を回す。同じ紙が二重に取られないのを見る。一代目ではこの試しが刻の遅れで落ちるので、雲で回す
- 無駄：直す前と後で、分けた紙が誰にも取られずに残った分を、同じ数え方で返りに書く
- 見立て：~/.claude/idle-wake.js の retsuToreru（174 行目あたり）は、分けた枠（x.wake）も `K.yareruMiru(st, cache, x, who, '')` と紙の名を渡さずに見る。yareruMiru は名が無いと済んでいない紙の全部の字を合わせて yareruOf に掛けるので、一枚でもこの台で揃わない道が在ると枠ごと ok=false になる。kakari.js の toru は一枚ずつ見ている。

## する事
1. 先に控えを、~/.claude/idle-wake.js の隣に idle-wake.js.w1309-mae の名で写す。（決：「測らないとダメだ」）
2. retsuToreru の中で、x.wake の枠だけ、`K.wakeAki(x)`（誰も走らせていない紙の名）を一枚ずつ `K.yareruMiru(st, cache, x, who, <紙の名>)` で見て、一枚でも ok なら取れる枠に数える。分けていない枠は今のまま。ほかは足さない（「余計なもん足すなよ」）。（言：「2が余ってるのに使えてないっていう。」）
3. `node --check ~/.claude/idle-wake.js` を通す。通らなければ控えへ戻す。（決：「測らないとダメだ」）
4. 写しの列（KAKARI_STORE に写しの置き場・IW_RETSU は使わない・本物の列・ntfy・push・claude -p を作り値から叩かない）で、分けた枠に「この台でやれない紙」を一枚と「やれる紙」を一枚以上混ぜ、30分・1時間・2時間と刻を進めて早回しする。直す前（控え）と後で、分けた紙が取れるのに誰にも取られずに残った分を同じ数え方で数え、koushu-handan の w1309-okosu-ichimai/ に試しの台本と結果（kekka-1.md）を置く。（決：「測らないとダメだ」）

## 触る物
- ~/.claude/idle-wake.js（常駐が今読んでいる）と控え idle-wake.js.w1309-mae
- koushu-handan/w1309-okosu-ichimai/ の下（写し・試しの台本・kekka-1.md）

## 守る事
- settings・hook・許し・門・署名・stable タグ・再起動の台本（jibun-saiki まわり）に触らない。ファイルを消さない。git の add・commit・push をしない。
<!-- /moto-kami -->
