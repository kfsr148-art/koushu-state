<!-- yomu-dake -->
# 0054 この機械の版と、更新の下支え（サービス スタック）を読む（読むだけ・10 分まで・枠 1034）

0050 と 0052 で、更新 KB5066791 がしくじり、途中のまま残っていると分かった。その更新が前提にする版と下支えが、この機械で今どうなっているかを読むだけの調べ。何も書き替えない・何も止めない・何も入れない・更新を走らせない・探しに行かない・再起動しない。

する事：
1. Get-ItemProperty 'HKLM:\SOFTWARE\Microsoft\Windows NT\CurrentVersion' のうち ProductName・DisplayVersion・CurrentBuild・UBR・EditionID・InstallationType の六つだけ（ほかの値は写さない）。
2. Get-ChildItem 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing\Version' の値の名と値（下支えの版の並び）。読めなければ「読めない」。
3. Get-HotFix を InstalledOn の新しい順に全部（HotFixID・Description・InstalledOn）。そのうち Description が Update か Security Update の物の数と、いちばん新しい刻。
4. 3 の中に、KB5066791 より前の月の累積の更新（KB 番号）がどこまで入っているか。1 の UBR と並べて一行。

書く形：1〜4 の節ごとに表。見立ては三つまで、元の行と一緒に。見立てと記録は分けて書く。

書かない物：人の名・家の道・窓の題・機械の名・番地・製品の鍵や ID。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は nidaime.md の通り。
