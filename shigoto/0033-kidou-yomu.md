<!-- yomu-dake -->
# 0033 二代目の起動の刻と、勝手に走る物の数を読む（読むだけ・10 分まで・枠 1036）

二代目がいつ起き直したかと、起動の時に勝手に走る物がいくつあるかを読むだけで確かめる。何も止めない・変えない・消さない。

する事：
1. `(Get-CimInstance Win32_OperatingSystem).LastBootUpTime` の刻。
2. `Get-WinEvent -FilterHashtable @{LogName='System'; Id=6005,6006,6008,41,1074} -MaxEvents 20` の刻と Id だけを新しい順に（メッセージの本文は書かない）。6008 と 41 は「思わぬ落ち」、1074 は「誰かが止めた」。
3. `Get-CimInstance Win32_StartupCommand` の数（名は書かない）。
4. `Get-ScheduledTask | Where-Object State -eq 'Ready'` の数と、そのうち TaskPath が `\Microsoft\` で始まらない物の数（名は書かない）。

書かない物：人の名・家の道・鍵・物の名（数と刻と Id だけ）。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
