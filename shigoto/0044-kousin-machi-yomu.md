<!-- yomu-dake -->
# 0044 更新の組み込みが待っているかを読む（読むだけ・10 分まで・枠 1038）

0042 で、立ち上げの後に Winlogon が TrustedInstaller を約 16 分待った記録が出た。今もこの機械に、組み込み待ちの更新が残っているかを読むだけの調べ。何も書き替えない・何も止めない・何も入れない・再起動しない。

する事：
1. 次の三つの鍵が在るか無いかだけ（Test-Path）。中の値は写さない。
   - HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\RebootPending
   - HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\WindowsUpdate\Auto Update\RebootRequired
   - HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\PackagesPending
2. C:\Windows\WinSxS\pending.xml が在るか無いかと、在ればその刻と大きさ（Get-Item）。
3. Get-Service TrustedInstaller・wuauserv の Status と StartType。
4. Get-HotFix を InstalledOn の新しい順に 10 件（HotFixID・InstalledOn・Description）。
5. Get-WinEvent -LogName Setup -MaxEvents 50 のうち、直近 3 日の行（刻・Id・Message の頭 80 字）。

書く形：1〜5 の節ごとに表。頭に、組み込み待ちが残っているかの一行（残っている／残っていない／分からない）と、その訳。

書かない物：人の名・家の道・鍵の値・窓の題・機械の名・番地。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
