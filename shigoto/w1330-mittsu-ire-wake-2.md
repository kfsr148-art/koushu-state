# 紙 w1330-mittsu-ire 分け 2：16人・二回の試しの道具を使う決めを一代目の頼み書きの雛形に入れる（枠 1330）

- 量：20分
- 分け 1 が済んでから
- 見：koushu-handan の main の w1326-juurokunin/ireru/ateru.md（差分 nidaime-shigoto.ps1.patch＝$rulesOnaji の後に $rulesDoji を一文）。一代目には ~/.claude の nidaime-shigoto.ps1 が無いので、ateru.md の「--check が落ちたら、その台の雛形の字を見て手で足す」に従い、一代目で働き手への頼み書きを作る雛形を探して同じ一文を足す
- 本人の言葉（1-2 19:47・声・ニンニク）：「ニンニクで。」（同時の試しの道具を一つにし、いつも16人で二回、への答え）
- 決め：「余計なもん足すなよ」。台本の直しには承認を足さない

## する事
1. （`~/.claude/job-stack.json` が在る台でする）一代目の頼み書きの雛形（どのファイルかを元の場所付きで返りに書く）に $rulesDoji と同じ字の一文を足す。写し <名>.mae-w1330 を取り、構文検査、通らなければ戻す
2. 同（16人同時で二回・w1326-juurokunin/juurokunin.js で写しの列）は一代目では刻の遅れで落ちるので手元で回さず雲へ。回す台本の置き場を返しに書く（gh workflow run は窓）

## 触る物
- 一代目の働き手への頼み書きの雛形ファイル一つ（とその写し）。kakari.js・kimari.json・turn-mark.js・idle-wake.js は触らない
- 読むだけ：koushu-handan の main の w1326-juurokunin/

## 守る事
- settings.json・hook・許し・門・署名・stable タグに触らない。秘密の字の検査と pre-push の検査は緩めない。--no-verify・--force・reset --hard は使わない。ファイルを消さない。二台で同じファイルを同時に触らない。前の字は控えを残す。公開の置き場に本人の言葉そのもの・鍵・会話の番号を書かない
