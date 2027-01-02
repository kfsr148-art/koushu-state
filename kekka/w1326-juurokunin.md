# kekka w1326-juurokunin.md

2027-01-02 19:51 / machine: second

済み

紙 w1326-juurokunin は、この台ではまだ直していません。列の上で二つの小さい紙に分けたところで止めています。

- **分けの結果**：`kakari.js mite 1326` を回すと「分ける・始め」（suru wakeru、hajime true）と返ったので、決まりどおり分けました。続く `kakari.js wakeru 1326 --moto w1326-juurokunin.md` は通り、返りは `{"waketa":"1326", "kami":["w1326-juurokunin-wake-1.md","w1326-juurokunin-wake-2.md"], "aki":2, "shu":"toru"}` です。二つの分けは列で空いた台が取るのを待っています。両方が済めば枠 1326 は済みです。
- **直した所**：ありません。写し（clone）には手を入れていないので、commit・push・版・門はどれも回していません。
- **hooksPath**：`.githooks` になっているのを見ました。

**分けた紙**（どちらも写しの外の `C:\Users\kokoa\.claude\nidaime-jobs\w1326-juurokunin\` に置きました）
1. **w1326-juurokunin-wake-1.md**：同時の試しを、どの仕事でも使える道具一つにまとめます。
   - 置き場は main の `w1326-juurokunin/juurokunin.js` です。
   - 人数は16人（一代目4・二代目12）、回数は二回に固定し、減らす口は作りません。人数・回数・結果は道具が自分で書きます。
   - 写しの列で、取る・済み・戻す を16人同時・二回回し、二重取りが0なのを見ます。
   - 刻を30分・1時間・2時間と早回しして見ます。一代目の形は雲で回します。
   - 直す前の tameshi1325.js と、試し一回の秒・重さで落ちた回数を同じ数え方で比べます。
   - 前の台本は消さずに控えとして残します。
   - 本人の言葉は「まどろっこしい…シンプルな」「それでいい」「ニンニクで」を載せました。
2. **w1326-juurokunin-wake-2.md**：台が読む決めの紙と台本で、同時の試しを書いている所を、この道具で回す形に直します。
   - 直す前の字は `w1326-juurokunin/ireru/mae/` に控えます。
   - もう一台へ当てる違いと当て方を `w1326-juurokunin/ireru/` に置きます。
   - 写しの列で通しを一回回し、合った数を書きます。
   - 分け一の道具が main に入ってから押します。
   - 本人の言葉は「ニンニクで」「両方は両方だろうが」を載せました。
   - 二つの分けは触るファイルが重ならないように切ってあります。

残り2件
1. w1326-juurokunin-wake-1（列で空いた台を待っています）
2. w1326-juurokunin-wake-2（wake-1 の道具が main に入ってから押します）

止まり：
- 何：枠 1326 の本の紙は分けたので、この台ではこれ以上進めません。分けた二枚が列で台を待っています。
- 出た字：「{"waketa":"1326","kami":["w1326-juurokunin-wake-1.md","w1326-juurokunin-wake-2.md"],"moto":["w1326-juurokunin.md"],"aki":2,"shu":"toru"}」
- 試した道：kakari.js mite ×1／kakari.js wakeru ×1（打ち直していない）
- 次：空いた台が wake-1・wake-2 を取ったらそこで進みます（刻は決まっていません）。
- 足りない：本人の手は要りません。空いた台の手だけです。

確かめ：git ls-tree -r --name-only origin/main -- w1325-kimari-ichimai
出るはず：w1325-kimari-ichimai/tameshi1325.js

MARK: TOCHUU
