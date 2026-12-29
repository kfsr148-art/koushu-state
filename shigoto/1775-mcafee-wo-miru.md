# 1775：二代目の McAfee を見る（読むだけ）

読むだけ。何も変えない。消さない・止めない・設定を変えない。許しの窓（UAC）が出る命令は使わない。この紙で見るのは二代目だけ。

本人が、二代目の McAfee を消すと決めた（12-29 12:37）。消し方を本人に正しく案内するために、今の様子を読んで返す。

1. 入っている物：アンインストールの登録（HKLM の Uninstall・WOW6432Node の同じ所・HKCU）から、発行元か名に McAfee がある物を全部。名・版・UninstallString を書く。Microsoft Store の形の物（Get-AppxPackage の名に McAfee）も書く。製品の鍵や利用者の番号が見えたら写さない。
2. 今の守り：root/SecurityCenter2 の AntiVirusProduct と FirewallProduct の名と productState。Get-MpComputerStatus の AMRunningMode・AntivirusEnabled・RealTimeProtectionEnabled・AntivirusSignatureLastUpdated。Get-Service の WinDefend・mpssvc の様子と起き方。
3. Defender を切る決め（HKLM:/SOFTWARE/Policies/Microsoft/Windows Defender の DisableAntiSpyware など）が在るか。
4. 12:20〜12:40 に、McAfee の何が許しの窓を出したか。動いている物の名と始まりの刻、予定の仕事の名、System と Application の記録から。分からなければ「分からない」。
5. 03:39 から 11:52 に止まっていた間に、McAfee の許しの窓が出ていた跡が在るか。無ければ「無い」。
6. 再起動の待ち（RebootRequired など）が在るか。

読めない物は、断られた字を書いて次へ進む。別の道で通さない。全部書けたら `MARK: OWARI`。
