# 紙 w1327 分け 2：働き手への頼み書きを「必ず16枚・均一」に合わせる（二台とも・枠 1327）

- 元の紙：w1327-juuroku-wake.md
- 触る物：`C:\Users\kokoa\.claude\nidaime-shigoto.ps1` だけ（この紙だけが触る）。直す前に写し `nidaime-shigoto.ps1.bak-w1327` を取る
- 本人の言葉：「必ず仕事を16に分ける。」／「仕事量を、仕事量を均一に割ったものを16に分けて必ずやることって、それだけでいいじゃん。」／「均一に入れないと、また抜け道でやられるだろうが。」／決め「余計なもん足すなよ」／条件：必ず16。小さい仕事も同じ

## する事
1. `$rulesWake` の字（「split the paper into two or more smaller papers」の所・2271 行あたり）を、「仕事量を均一に割って必ず16枚に分ける。各紙に割った量の一行（量：<分>分）を書く。空の紙・同じ中身の紙で数を合わせない」に変える。
2. 取った時の「Only when it truly can not be split: ... wakenai ...」の逃げ口を外す（取った時は wakenai を使えない）。30分の残りの所は分け 1 の kakari.js の形に合わせる（分け 1 の札を読む）。
3. PowerShell の構文を確かめる（`powershell -NoProfile -Command "$null = [scriptblock]::Create((Get-Content -Raw 'C:/Users/kokoa/.claude/nidaime-shigoto.ps1'))"` が通る）。

## 守る事
- 字を変えるだけ。ほかの所は触らない。settings・hook・許し・予定表に触らない。ファイルを消さない。
