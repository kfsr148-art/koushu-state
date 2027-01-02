# kekka w1327-juuroku-wake.md

2027-01-02 19:53 / machine: second

済み

この紙は、仕事に掛かる前に分ける所で止めてあります。最初の mite が「分ける」（取ってすぐ）と返したので、紙を4枚に分けて列に戻しました。kakari.js にも頼み書きにも、まだ手を入れていません。commit も push もしていないので、示す hash はありません。

**分けた紙**（wakeru は通りました。列では w1327-juuroku-wake-wake-1〜4.md の名で入っています。元の字は `~/.claude/nidaime-jobs/w1327-juuroku-wake/wake/` に置いてあります）
1. **wake-1（p1-kakari.md）**：`~/.claude/kakari.js` だけを直します。
   - wakeru は、ちょうど16枚でないと断るようにします。
   - 紙に割った量の行が無い、中身が空、ほかと同じ中身、量がほかと大きくずれる、のどれかなら、列に戻す所で断ります。
   - 取った時の wakenai も断ります。
   - 分けた紙がまた分けられて増え続けないようにします。
   - 直す前の写し `kakari.js.bak-w1327` を取り、写しの列で試します。
2. **wake-2（p2-prompt.md）**：`~/.claude/nidaime-shigoto.ps1` の頼み書きの字を直します。「二枚以上」を「均一に割って必ず16枚」にし、取った時の wakenai の逃げ口を外します。
3. **wake-3（p3-shiken.md）**：写しの列で通しで回して測ります。
   - 刻を30分・1時間・2時間と進めて早回しします。
   - 16人同時で二回、雲で回します。
   - 直す前と後で、かかった分と、一番長い紙と一番短い紙を比べます。
   - 置き場は koushu-handan の `w1327-juuroku-wake/shiken/` です。
   - 1 と 2 が済むまで、どの台も取れません。
4. **wake-4（p4-oku.md）**：もう一台へ当てられる差分と当て方の一枚を、koushu-handan main の `w1327-juuroku-wake/` に置きます。これも 1 と 2 が済むまで取れません。

1 と 2 は触るファイルが別なので、同時に回せます。この紙を分けた時点の kakari.js はまだ「二枚以上」の決まりなので、4枚で通しました。

**門**
- core.hooksPath は `.githooks` でした。
- commit をしていないので、node --check・split-build・serifu-extract・pre-commit・push-mine.ps1 はどれも回していません。

残り4件：上の分け 1〜4。列で空いた台が取るのを待っています。

止まり：
- 何：枠 1327 の元の紙。取ってすぐ分ける決まりで4枚に分けて列に戻したので、この台はここで手を止めています。
- 出た字：「{"waku":"1327","kami":"w1327-juuroku-wake.md","motsuFun":0,"suru":"wakeru","hajime":true,"sanjuppun":false,...}」と「{"waketa":"1327","kami":["w1327-juuroku-wake-wake-1.md","w1327-juuroku-wake-wake-2.md","w1327-juuroku-wake-wake-3.md","w1327-juuroku-wake-wake-4.md"],...,"aki":2,"shu":"toru"}」
- 試した道：打ち直していない ×0
- 次：列で空いた台が分け 1・2 を取ります。3・4 は 1・2 が済むと取れるようになります。
- 足りない：本人の手は要りません。空いた働き手が取るのを待つだけです。

確かめ：git ls-files CLAUDE.md
出るはず：CLAUDE.md
（この clone には今回の変更がありません。分けた結果は列の narabi.json に在り、上の二行では確かめられません。上の二行が確かめるのは、この clone があって読める事だけです）

MARK: TOCHUU
