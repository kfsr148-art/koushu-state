# 続き: w1326-juurokunin-wake-2-tsuzuki-3.md

この紙は途中で返った仕事の続き。下の「元の紙」を、「前の答えの残り」を見て残りだけする。

## 前の答えの残り

## 残り：2件
1. 作業場の枝 `nidaime/ww1326-juurokunin-wake-2-tsuzuki-3` の頭の commit を、push-mine.ps1 でもう一度押す（GitHub につながる時に）。
2. 押した後、`ateru.md` の一行で本物の `~/.claude/nidaime-shigoto.ps1` に当てる（一代目・二代目とも）。これは clone の外なので、その書き替えを許された窓がします。

確かめ：git show --stat nidaime/ww1326-juurokunin-wake-2-tsuzuki-3
出るはず：kekka-wake2-tooshi-20270102-110946.md

- 送りの誤り（GitHub のつながり）は一時の物なので、もう一度同じ push-mine.ps1 で押してよい。残り2の、本物の `~/.claude/nidaime-shigoto.ps1` へ当てるのは、見張り（settings・hook）に触らない台本なので、写し→当てる→構文の確かめ、の順でこの台が自分で入れてよい。前の字と違って当たらない時は、今の字から違いを作り直す

## 元の紙

<!-- moto-kami -->
# 紙 w1326-juurokunin-wake-2：台が読む決めの紙と台本を「同時の試しは一つの道具で16人・二回」に直し、もう一台へ入れる形で置く（枠 1326 の分け・その二）

- 見：同時の試しは枠ごとの台本で人数もまちまち（tameshi1325.js 12人・doji4.js・doji12.js・toriai16.js）。列は一代目4人と二代目12人が両方取るので合わせて16人
- 本人の言葉（1-2 19:47）：「ニンニクで。」（試しの道具をいつも16人で二回にする形への答え）。小さい仕事の試しも同じ
- 本人の言葉（1-1 12:54）：「両方は両方だろうが。」
- 決め：「余計なもん足すなよ」／「測らないとダメだ」
- 先に要る物：分け・その一（w1326-juurokunin-wake-1）が main に置く道具 `w1326-juurokunin/juurokunin.js`。まだ main に無ければ、その道の名で指す直しだけ作り、その一が入ったのを確かめてから押す（無いまま押さない）
- 触る物：台が読む決めの紙と台本のうち「同時の試し」を書いている所（働き手への頼み書きの雛形・~/.claude/kimari.json・nidaime-shigoto.ps1・hataraki-dai.ps1・/mawashi など、grep で拾った所だけ）と、koushu-handan の main の `w1326-juurokunin/ireru/`（もう一台へ当てる違いと当て方）。分け・その一の `juurokunin.js` には触らない

## する事
1. 台が読む決めの紙・台本で、同時の試しの人数・回し方を書いている所を全部拾う（元の場所付き）
2. そこを「同時の試しは `node w1326-juurokunin/juurokunin.js` で回す（いつも16人・二回、人数を変える口は無い）」に直す。直す前の字は写し（控え）を `w1326-juurokunin/ireru/mae/` に残す。知らせの要を直す時は 写し→直す→構文検査→通らなければ戻す
3. もう一台にも同じ違いを当てて入れられるよう、違い（patch）と当て方の一行を `w1326-juurokunin/ireru/` に置く
4. 写しの列で、直した決めの紙を読んだ台が実際にこの道具を呼ぶのを通しで一回回し、合った数を返りに書く
5. 二台で同じファイルを同時に触らない

## 守る事
- settings・hook・許し・門・署名・stable タグに触らない。秘密の字の検査と pre-push の検査は緩めない。--no-verify・--force・reset --hard を使わない。ファイルを消さない。公開の置き場に本人の言葉そのもの・鍵・会話の番号を書かない
<!-- /moto-kami -->
