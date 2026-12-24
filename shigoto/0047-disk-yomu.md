<!-- yomu-dake -->
# 0047 この機械の円盤の空きと調子を読む（読むだけ・10 分まで・枠 1038）

立ち上げが遅い時の元の一つに、円盤の空き不足や調子の悪さがある。それを読むだけの調べ。何も書き替えない・何も消さない・何も止めない・何も入れない。

する事：
1. Get-PSDrive -PSProvider FileSystem の Name・Used・Free（GB に直して小数 1 桁）。
2. Get-PhysicalDisk の FriendlyName の頭 20 字・MediaType・HealthStatus・OperationalStatus・Size（GB）。
3. Get-WinEvent -FilterHashtable @{LogName='System'; ProviderName='disk','Ntfs','volmgr'} -MaxEvents 30 の行（刻・Id・Message の頭 80 字）。無ければ「無し」。
4. C:\Windows\SoftwareDistribution\Download と C:\Windows\Temp の大きさ（GB・小数 1 桁）。中のファイルの名は写さない。

書く形：1〜4 の節ごとに表。頭に、空きと調子についての一行（足りている／足りない・調子に印が有る／無い）。

書かない物：人の名・家の道・窓の題・機械の名・番地。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
