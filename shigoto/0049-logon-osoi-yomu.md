<!-- yomu-dake -->
# 0049 ログオンが遅れた時に何を待っていたかを読む（読むだけ・10 分まで・枠 1038）

0042 で、12-24 13:38 の立ち上げではログオンが約 27 分遅れた。ログオンの前後で何を待っていたかを、この機械の記録から読むだけの調べ。何も書き替えない・何も止めない・何も入れない。

する事：
1. Get-WinEvent -LogName 'Microsoft-Windows-Winlogon/Operational' -MaxEvents 200 のうち直近 3 回の立ち上げの行（刻・Id・Message の頭 80 字）。読めなければ「読めない」。
2. Get-WinEvent -LogName 'Microsoft-Windows-User Profile Service/Operational' -MaxEvents 100 の直近 3 日の行（刻・Id・Message の頭 80 字）。
3. Get-WinEvent -LogName 'Microsoft-Windows-GroupPolicy/Operational' -MaxEvents 100 のうち Id 8001・8002（掛かった刻が出る行）の直近 3 日。
4. Get-WinEvent -LogName 'Microsoft-Windows-Diagnostics-Performance/Operational' -MaxEvents 50 のうち Id 100・101・102・103 の直近 7 日（立ち上げに掛かった刻と遅らせた物の名）。読めなければ「読めない」。

書く形：1〜4 の節ごとに表。頭に「ログオンを遅らせた物」の見立てを三つまで、それぞれの元の行と一緒に。

書かない物：人の名・家の道・窓の題・機械の名・番地。Message に人の名や道が入っていたら「（名）」「（道）」に替える。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
