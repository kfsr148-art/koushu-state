<!-- yomu-dake -->
# 0034 二代目の空きメモリを 10 分見て、一番細かった刻を読む（読むだけ・12 分まで・枠 1042）

紙その 5 を入れる前の、ふだんの空きメモリの揺れを知るための読み。何も止めない・変えない・消さない。

する事：
1. 30 秒おきに 20 回（10 分）、`(Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory`（KB）を MB にして刻と並べる。
2. 20 回の一番少ない値・一番多い値・真ん中の値（MB）。
3. 一番少なかった刻に、`Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 5` の WorkingSet64（MB）だけを並べる（名は ProcessName だけ書いてよい。窓の題・道・引数は書かない）。

書かない物：人の名・家の道・鍵・窓の題・ファイルの名。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
