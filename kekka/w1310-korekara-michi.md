# kekka w1310-korekara-michi.md

2027-01-02 11:45 / machine: second

済み

枠 1310 の紙は2枚に分けて列へ戻しました。この台ではまだ直しを入れていないので、commit も push もしていません。

**何をしたか**
- 始めに `kakari.js mite 1310` を回すと、`suru: wakeru`・`hajime: true`（分けよ）と返りました。
- `core.hooksPath` は `.githooks` で合っていました。
- 紙を2枚に分け、`kakari.js wakeru 1310 --moto w1310-korekara-michi.md --kami …-1.md --kami …-2.md` で列へ戻しました。返りは `{"waketa":"1310","kami":["w1310-korekara-michi-wake-1.md","w1310-korekara-michi-wake-2.md"],"aki":2,"shu":"toru"}` です。
- 分ける前に、今の働きを確かめました。`~/.claude/kakari.js` では、`michiOfText`（240行）が紙の全体から道を拾います。`yareruOf`（259行）は、その台に無い道が一つでも在ると「やれない」と返します。紙に書いてあるとおりでした。

**分けた紙**（2枚とも「本人の言葉」と「守る事」を写してあります）
1. **w1310-korekara-michi-wake-1**（する事 1）：koushu-handan の `w1310-korekara-michi/mae/kakari.js` に直す前を控え、直した物を `ato/kakari.js` に置きます。`michiOfText`／`yareruOf` で、これから作るファイルの道を「やれない」理由に数えないようにします。前から在るはずの道が無い時に「やれない」と返す今の働きは残します。写しで確かめてから push します。
2. **w1310-korekara-michi-wake-2**（する事 2・3）：二台の `~/.claude/kakari.js` に同じ直しを入れます。写し `kakari.js.w1310-mae` を控えてから直します。写しの列で、30分・1時間・2時間の早回しと、雲で12人同時を二回回します。直す前と後で、誰にも取られずに残った分けた紙を同じ数え方で数えます。
   - 1枚目と触るファイルが重ならないように分けました。試しの台本と結果は `w1310-korekara-michi/` の下に、1枚目とは別の名で置きます。

**門**
- hooksPath が `.githooks` か：通りました。
- `node --check`・split-build・serifu-extract・pre-commit・push-mine.ps1：ファイルを変えていないので、どれも回していません。

**残り2件**
1. 分け 1 の直しと push（空いた台が取ります）
2. 分け 2 の直し・試し・数（空いた台が取ります）

止まり：
- 何：枠 1310 の本体の直しは、この台では止めています（紙の決まりどおり、初めに分けたため）。2枚の分けた紙が、列で空いた台を待っています。
- 出た字：「{"waku":"1310","kami":"w1310-korekara-michi.md","motsuFun":0,"suru":"wakeru","hajime":true,"sanjuppun":false,…}」
- 試した道：kakari.js mite ×1／kakari.js wakeru ×1（打ち直していない）
- 次：空いた台が分け 1（w1310-korekara-michi-wake-1.md）と分け 2（w1310-korekara-michi-wake-2.md）を取ります
- 足りない：本人の手・許し・答えは要りません。要るのは列の空いた台だけです。

確かめ：git grep -n "function michiOfText" origin/main -- w1302-kanarazu/ato/kakari.js
出るはず：function michiOfText(text)
MARK: TOCHUU
