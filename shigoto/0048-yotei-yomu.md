<!-- yomu-dake -->
# 0048 黒い窓を起こす予定の様子を読む（読むだけ・10 分まで・枠 1038）

黒い窓が閉じた後に新しい窓を起こす予定が、今どうなっているかを読むだけの調べ。何も書き替えない・何も走らせない・何も止めない・予定を足さない。

する事：
1. 次の二つの予定の State・LastRunTime・LastTaskResult・NextRunTime（Get-ScheduledTask と Get-ScheduledTaskInfo）。予定が無ければ「無し」。
   - ClaudeCodeAtLogon
   - ClaudeRevive
2. 同じ二つの予定の Triggers の種類（ログオン時・決まった刻・繰り返しの間）と Settings の MultipleInstances・ExecutionTimeLimit・RestartCount。中の命令の字（Actions）は写さない。
3. Get-WinEvent -LogName 'Microsoft-Windows-TaskScheduler/Operational' -MaxEvents 200 のうち、二つの予定の名を含む直近 2 日の行（刻・Id・Message の頭 80 字）。読めなければ「読めない」と書く。

書く形：1〜3 の節ごとに表。頭に「窓が閉じた後に新しい窓が起きる形になっているか」の一行と訳。

書かない物：人の名・家の道・窓の題・機械の名・番地・命令の字。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
