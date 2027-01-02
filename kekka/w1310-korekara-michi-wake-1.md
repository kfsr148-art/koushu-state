# kekka w1310-korekara-michi-wake-1.md

2027-01-02 11:47 / machine: second

済み

紙 w1310-korekara-michi-1 は済ませて、main へ押しました。これから作るファイルの道は、その台に無くても「やれない」の訳に数えなくなりました。読む道・使う道が無い紙は、今まで通り「やれない」のままです。

**変えた物**（koushu-handan の二つだけ。`~/.claude/kakari.js` には触っていません）
- `w1310-korekara-michi/mae/kakari.js`：直す前の控えです。main の一番新しい kakari.js（`w1302-kanarazu/ato/kakari.js`）の写しで、今の `~/.claude/kakari.js` と一字も違いません。
- `w1310-korekara-michi/ato/kakari.js`：直した物です。
  - `michiOfText(text, korekara)` に二つ目の引数を足しました。渡すと「これから作る道」をその中へ拾います。渡さなければ働きは前と同じです。
  - `yareruOf` は、無い道のうち「これから作る道で、親の入れ物がこの台に在る物」を数えません（`korekaraYoshi`）。

**「これから作る道」の見分け方（この台が決めた事と訳）**
- 道のすぐ後ろ（次の道・「、」・「。」・行の終わりまで）に「作る／作り／作っ・書く／書き／書い・足す／足し・置く／置き／置い」が在る道。
- または、道のすぐ前（同じ句の12字まで）に「新しい／新しく／新たな」が在る道。
- 親の入れ物がこの台に無い道は、今まで通り数えます。
- 訳：
  - 後ろを見るのを次の道の手前で切るので、「A を読んで B に書く」の A は読む道として残ります。
  - 「作り値」は「作る」に数えません。
  - 親の入れ物まで要る形にして、一方の台にしか無い入れ物の下の仕事は、今まで通りその台だけが取ります。
  - どの台にも要らない見分けは足していません。

**試した事**（写しの家を作って KAKARI_HOME をそこへ向け、七枚の紙で mae と ato を比べた）
- mae：やれる 1・やれない 6
- ato：やれる 4・やれない 3
- これから作る道の三枚が「やれる」に変わりました。「作る」の紙、「に書く」の紙、「新しい入れ物 … を足す」の紙です。
- 次の三枚は ato でも「やれない」のままです。
  - 無い道を読む紙（作る道 out.md の分は外れ、nai.js だけが残った）
  - 親の入れ物が無い道を作る紙
  - 「作り値」の紙
- 在る道を使う紙は、前も後も「やれる」です。
- 試しの台本と写しの家は、clone の外の仕事の入れ物に置きました（ie と t1310.js）。

**門の結果**
- core.hooksPath は `.githooks` でした。
- `node --check w1310-korekara-michi/ato/kakari.js`：通りました。
- parts・台詞は触っていないので、split-build と serifu-extract の check は要りません。
- pre-commit の hook が走って通りました（koushu-handan と panel の部品揃え、どちらも ok）。
- push-mine.ps1 は、secret-gate 0個、kakari oseru が ok、pre-push の構文検査 NG 0件、push の終了コード 0 でした。
- 押した commit：**18141ec4c**（main）
- 版は上げていません（本体には触っていません）。
- mite は二度とも「tsuzukeru」でした。分けずに済ませました。

残り0件（`~/.claude/kakari.js` へ入れるのは分け 2 の受け持ちです）

確かめ：git grep korekaraYoshi 18141ec4c -- w1310-korekara-michi/ato/kakari.js
出るはず：korekaraYoshi
MARK: OWARI
