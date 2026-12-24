<!-- yomu-dake -->
# 0031 二代目の予定の仕事の決めを読む（読むだけ・10 分まで・枠 1042）

紙その 5 は回の全部を 23 分で切る。予定の仕事の止め（25 分と見ている）と合っているかを、本物の設定で確かめる。予定の仕事を変えない・止めない・走らせない。

する事：
1. `Get-ScheduledTask` で、名に nidaime を含む仕事を全部（名だけ・道は書かない）。
2. それぞれについて：State、Settings.ExecutionTimeLimit、Settings.MultipleInstances、Triggers の種類と Repetition.Interval、Principal.LogonType と RunLevel。
3. `Get-ScheduledTaskInfo` で LastRunTime・LastTaskResult（数）・NextRunTime。
4. 動かす物（Actions の Execute）が powershell.exe か、包み（wscript など）か。引数は書かず、種類だけ。
5. 紙その 5 の「23 分で切る」と、ExecutionTimeLimit の差を一行で。

書かない物：人の名・家の道・鍵・引数の中身。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
