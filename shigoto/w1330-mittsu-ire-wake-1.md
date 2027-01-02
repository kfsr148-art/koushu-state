# 紙 w1330-mittsu-ire 分け 1：決まりの紙と読む口を一代目の ~/.claude に置き、kakari.js 以外の台本に読む形を当てる（枠 1330）

- 量：40分
- 見：koushu-handan の main の w1325-kimari-ichimai/README.md の「一代目に当てる」。紙は kimari-ichidai.json、読む口は ato/kimari-yomu.js、差分は ateru/<台本>.diff
- 本人の言葉（1-2 19:19・声・ニンニク）：「ああ、じゃあ、ニンニクで」（ばらけた決まりを二台ぶん探して一枚の紙に集め、台本がその紙を読んで動くように書きかえる、への答え）
- 決め：「余計なもん足すなよ」。決まりの値は今の値のまま移す。台本の直しには承認を足さない

## する事
1. `~/.claude/job-stack.json` が在る台（一代目）の ~/.claude に、ato/kimari-yomu.js を置き、kimari-ichidai.json を一代目の台本の今の値と突き合わせてから ~/.claude の kimari.json に置く。今の値と違う物は変えずに並べて返す
2. ateru/turn-mark.js.diff・ateru/idle-wake.js.diff を当てる（当たらない所は同じ所を同じ形で手で：字の値を kimari('<鍵>', <今の値>) で包むだけ）。kakari.js はここでは触らない（分け 3 で一緒に当てる）。一代目に無い台本（nidaime-shigoto.ps1・hataraki-dai.ps1）は当てない
3. 鍵の三つのファイルを ~/.claude の kimari-kagi/ に置き、その試しを回して止まった数と通った数を返りに書く
4. 直す前に写し <名>.bak-w1330、直した後 node --check、通らなければ戻す

## 触る物
- ~/.claude の kimari.json（新）・~/.claude の kimari-yomu.js（新）・~/.claude の kimari-kagi/（新・三つ）・~/.claude/turn-mark.js・~/.claude/idle-wake.js（とその写し .bak-w1330）
- 読むだけ：koushu-handan の main の w1325-kimari-ichimai/

## 守る事
- settings.json・hook・許し・門・署名・stable タグに触らない。秘密の字の検査と pre-push の検査は緩めない。--no-verify・--force・reset --hard は使わない。ファイルを消さない。二台で同じファイルを同時に触らない。前の字は控えを残す。公開の置き場に本人の言葉そのもの・鍵・会話の番号を書かない
