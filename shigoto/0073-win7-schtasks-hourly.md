<!-- yomu-dake -->
# 0073 古い Windows 7 で、一時間に一度 PowerShell の台本を窓を出さずに走らせる予定の作り方と、落ちやすい所を調べる（読むだけ・20 分まで・枠 1087）

古い Windows 7（PowerShell 2.0）で、予定表（タスク スケジューラ）から一時間に一度、台本を走らせたい。眠り・ふた閉じ・電源の切り替えの後も続くか、窓が一瞬出ないか、を公式の頁と広く読まれている頁で調べる。手元の物は何も書き替えない。何も入れない。

する事：
1. schtasks /create で一時間おき（/sc hourly か /sc minute /mo 60）に作る時の違いと、Windows 7 の schtasks で使える旗（/rl highest・/ru SYSTEM・/f）の決まり。
2. 眠りから戻った後に走らなかった回を後から走らせる設定（「スケジュールされた時刻にタスクを開始できなかった場合、すぐに実行する」・StartWhenAvailable）を Windows 7 で入れる手（XML で入れる時の書き方を含む）。
3. powershell.exe -WindowStyle Hidden でも窓が一瞬出る話と、出さない手（SYSTEM で走らせる・wscript の包み）の言い分。
4. 電池で動いている時に止まる既定（DisallowStartIfOnBatteries・StopIfGoingOnBatteries）と、それを外す書き方。

書く形：言い分ごとに一行、末尾に元の URL。頭に「Windows 7 で一番落ちやすい所」を一行。元が一つしか無い物は「未確かめ」と書く。

書かない物：人の名・家の道・鍵・窓の題・機械の名・置き場の名。調べの言葉にもそれらを入れない。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
