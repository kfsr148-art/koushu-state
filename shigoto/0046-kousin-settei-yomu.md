<!-- yomu-dake -->
# 0046 更新の決め（いつ入れていつ立ち上げ直すか）を読む（読むだけ・10 分まで・枠 1038）

0042 で、立ち上げの後に更新の組み込みを約 16 分待った記録が出た。この機械の更新の決めがどうなっているかを読むだけの調べ。何も書き替えない・何も止めない・何も入れない・再起動しない。

する事：
1. 次の鍵が在れば、値の名と値（数か短い字だけ）。無ければ「無し」。
   - HKLM:\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings の ActiveHoursStart・ActiveHoursEnd・IsExpedited
   - HKLM:\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate\AU の AUOptions・NoAutoRebootWithLoggedOnUsers・ScheduledInstallDay・ScheduledInstallTime
2. Get-ScheduledTask -TaskPath '\Microsoft\Windows\UpdateOrchestrator\' の TaskName と State（中身の命令は写さない）。
3. (New-Object -ComObject Microsoft.Update.SystemInfo).RebootRequired の真偽。
4. Get-WinEvent -LogName 'Microsoft-Windows-WindowsUpdateClient/Operational' -MaxEvents 40 のうち直近 3 日の行（刻・Id・Message の頭 80 字）。

書く形：1〜4 の節ごとに表。頭に「立ち上げの直後に組み込みが走りやすい決めか」の一行と訳。

書かない物：人の名・家の道・窓の題・機械の名・番地。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
