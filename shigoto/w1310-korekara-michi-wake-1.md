# 紙 w1310-korekara-michi-1：koushu-handan の kakari.js で、これから作るファイルの道を「やれない」理由に数えない（枠 1310 の分け 1／する事 1）

- 見：koushu-handan の main の w1302-kanarazu/ato/kakari.js では、michiOfText が紙の全体から道を拾い、yareruOf でその台に無い道が一つでも在ると「やれない」と返す。枠 1307 の一枚目（これから作るファイルの道が書いてあった）は 10:23 に列に戻った後、11:01 に字を直して外すまで誰も取れなかった（nidaime:narabi/narabi.json）
- 本人の言葉（1-2 11:43・字）：「数えないでいい」
- 本人の言葉（1-1 12:54）：「両方は両方だろうが。」
- 決め：「余計なもん足すなよ」
- 条件：これから作るファイルがまだ無いことは、やれない理由に数えない（本人に聞いた 11:43）
- 細かい事：取った台が決める（「これから作るファイル」の見分け方＝例えば紙の中で「作る」「書く」「足す」「置く」と並ぶ道・親の入れ物はこの台に在る道・など。どれにするかは取った台が決め、訳を返りに書く）

## する事
1. koushu-handan に新しい入れ物 w1310-korekara-michi/ を sparse-checkout add し、直す前の kakari.js を w1310-korekara-michi/mae/kakari.js に控え、直した物を w1310-korekara-michi/ato/kakari.js に置く（元は main の一番新しい kakari.js の写し）
2. michiOfText／yareruOf で、分けた紙に書いてある「これから作るファイルの道」がその台に無くても、やれない理由に数えないようにする（言：「数えないでいい」）。前から在るはずの道（読む・使う道）が無い時に「やれない」と返す今の働きは残す
3. node --check を通し、この台の写し（KAKARI_HOME を写しの家に向ける）で、これから作るファイルの道が在る紙が「やれる」、在るはずの道が無い紙は今まで通り「やれない」になるのを見て、返りに数を書く
4. commit と push（push-mine.ps1 で）

## 触る物
- koushu-handan の w1310-korekara-michi/mae/kakari.js・w1310-korekara-michi/ato/kakari.js だけ（~/.claude/kakari.js には触らない＝分け 2 の受け持ち）

## 守る事
- settings・hook・許し・門・署名・stable タグに触らない。ファイルを消さない。二台で同じファイルを同時に触らない
