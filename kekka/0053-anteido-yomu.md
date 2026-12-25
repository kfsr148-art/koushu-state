# kekka 0053-anteido-yomu.md

2026-12-25 09:13 / machine: second

済み

# 0053 安定度の記録（落ちた・止まった）を読む：結果

- **調べた範囲：** 2026-12-11 から 2026-12-25 08 時まで（直近 14 日）。
- **確かめた方法：** `Get-CimInstance` で `Win32_ReliabilityRecords` と `Win32_ReliabilityStabilityMetrics` を読みました。何も書き替えず、何も止めず、何も入れていません。
- **伏せ字：** Message の頭 100 字に人の名・道・機械の名・番地は出てきませんでした。替えた所はありません。

## 1. 直近 14 日の行（67 行）

12/23 21 時より前の行はありません。12/23 の WindowsUpdateClient 19 は、同じ形の行を「…」でまとめました。

| TimeGenerated | SourceName | EventIdentifier | Message（頭 100 字・略あり） |
|---|---|---|---|
| 2026-12-23 21:17 | EventLog | 6008 | 以前のシステム シャットダウン ( 2024/02/05 20:35:49) は予期されていませんでした。 |
| 2026-12-23 21:31 | Application Hang | 1002 | プログラム GameBar.exe バージョン 6.124.1221.0 は、Windows との対話を停止し、終了しました。… |
| 2026-12-23 21:55 | WindowsUpdateClient | 19 | インストールの成功: … Microsoft Defender Antivirus のセキュリティ インテリジェンス更新プログラム - KB226760… |
| 2026-12-23 22:17〜23:32 | WindowsUpdateClient | 19 ×32 | インストールの成功: ストアのアプリ更新（MSPaint, VCLibs, Messaging, UI.Xaml.2.8, OneNote, XboxIdentityProvider, Calculator, 3DViewer, WebMediaExtensions, communicationsapps, ZuneVideo, WindowsAppRuntime.1.7/1.8/2, GetHelp, Solitaire, WebpImageExtension, XboxGamingOverlay, 日本語の言語パック, CandyCrushFriends, Camera, DesktopAppInstaller, Photos, HEIF, FeedbackHub, FarmHeroesSaga, VP9, StorePurchaseApp, Alarms, BingWeather, ZuneMusic） |
| 2026-12-23 22:18 | WindowsUpdateClient | 20 | インストールの失敗: エラー 0x80073D02 で次の更新プログラムのインストールに失敗しました: 9WZDNCRFJ364-MICROSOFT.SKYPEAPP。 |
| 2026-12-24 00:22 | MsiInstaller | 1033 | 製品がインストールされました。製品名: Node.js、製品バージョン: 26.15.1 … |
| 2026-12-24 00:28 | MsiInstaller | 1033 | 製品名: GitHub CLI、製品バージョン: 2.108.0 … |
| 2026-12-24 08:24 | Application Error | 1000 | 障害が発生しているアプリケーション名: PhoneExperienceHost.exe、バージョン: 1.23112.87.0 … |
| 2026-12-24 08:31 | Application Error | 1000 | 障害が発生しているアプリケーション名: Explorer.EXE、バージョン: 10.0.19041.3758 … 障害が発生しているモジュール名: ntdll. |
| 2026-12-24 08:40 | WindowsUpdateClient | 19 | インストールの成功: Microsoft Defender Antivirus マルウェア対策プラットフォームの更新プログラム - KB405262… |
| 2026-12-24 08:50〜08:52 | MsiInstaller | 1033 ×10 | Python 3.14.11 の各部（Core, Executables, Dev Libraries, Std Library, Test Suite, Documentation, Tcl/Tk, Launcher, pip Bootstrap, Add to Path） |
| 2026-12-24 08:52 | WindowsUpdateClient | 19 | Defender セキュリティ インテリジェンス更新 KB226760… |
| 2026-12-24 09:31 | MsiInstaller | 1033 | 製品名: Chrome Remote Desktop Host、製品バージョン: 159.0.8154.7 … |
| 2026-12-24 10:42 | WindowsUpdateClient | 19 | Defender セキュリティ インテリジェンス更新 KB226760… |
| 2026-12-24 12:33 | MsiInstaller | 1033 | 製品名: Update for Windows 10 for x64-based Systems (KB5001716) … |
| 2026-12-24 12:33 | WindowsUpdateClient | 19 | 2024-05 x64 ベース システム用 Windows 10 Version 22H2 更新プログラム (KB500171… |
| 2026-12-24 12:44 | WindowsUpdateClient | 19 | 悪意のあるソフトウェアの削除ツール x64 - v5.148 (KB890830) |
| 2026-12-24 13:38 | EventLog | 6008 | 以前のシステム シャットダウン ( 2026/12/24 13:06:22) は予期されていませんでした。 |
| 2026-12-24 14:00 | WindowsUpdateClient | 19 | 2025-10 x64 (KB5066747) 向け Windows 10 Version 22H2 用 .NET Frame… |
| 2026-12-24 14:40 | Application Error | 1000 | アプリケーション名: copilotapphost.exe、バージョン: 159.0.69.0 … モジュール名: KERNE… |
| 2026-12-24 15:59 | WindowsUpdateClient | 19 | Defender セキュリティ インテリジェンス更新 KB226760… |
| 2026-12-24 16:21 | WindowsUpdateClient | 20 | インストールの失敗: エラー 0x800F0835 … 2025-10 x64 ベース システム用 Windows 10 Version 22H2 の累… |
| 2026-12-24 16:21 | Application Error | 1000 | アプリケーション名: wuauclt.exe、バージョン: 10.0.19041.3693 … モジュール名: ntdll.d… |
| 2026-12-24 18:42 | Application Error | 1000 | copilotapphost.exe 159.0.69.0 … KERNE… |
| 2026-12-24 20:37 | Application Error | 1000 | Explorer.EXE 10.0.19041.3758 … ntdll. |
| 2026-12-24 21:18 | WindowsUpdateClient | 19 | Defender セキュリティ インテリジェンス更新 KB226760… |
| 2026-12-25 01:12 | Application Error | 1000 | copilotapphost.exe 159.0.69.0 … KERNE… |

（表の WindowsUpdateClient は Microsoft-Windows-WindowsUpdateClient のことです。）

## 2. SourceName ごとの数

| SourceName | 数 | 内訳 |
|---|---|---|
| Microsoft-Windows-WindowsUpdateClient | 43 | 成功（19）41・失敗（20）2 |
| MsiInstaller | 14 | Node.js・GitHub CLI・Python 3.14.11 ×10・Chrome Remote Desktop Host・KB5001716 |
| Application Error | 7 | copilotapphost.exe 3・Explorer.EXE 2・PhoneExperienceHost.exe 1・wuauclt.exe 1 |
| EventLog（6008 予期しない停止） | 2 | 12/23・12/24 |
| Application Hang | 1 | GameBar.exe |
| **計** | **67** | |

## 3. 日ごとの SystemStabilityIndex

日ごとに一つ、その日の最後の値（12/25 は 08:00 の値）を載せ、その日のいちばん低い値も並べました。

| 日 | 最後の値 | その日のいちばん低い値 |
|---|---|---|
| 12/11〜12/22（毎日） | 10 | 10 |
| 12/23 | 6.758 | 6.719（21:00） |
| 12/24 | 2.655 | 2.541（20:00） |
| 12/25 | 2.662 | 2.394（01:00） |

## 4. いちばん下がった日：2026-12-24

前の日の 6.758 から 2.655 へ、4.10 下がりました。

| 時刻 | 値 | 同じ時間の 1 の行 |
|---|---|---|
| 07:00→08:00 | 6.911→4.756 | 08:24 PhoneExperienceHost.exe 1000、08:31 Explorer.EXE 1000 |
| 12:00→13:00 | 4.868→4.187 | 13:38 EventLog 6008（13:06:22 の予期しない停止） |
| 13:00→14:00 | 4.187→3.625 | 14:40 copilotapphost.exe 1000 |
| 15:00→16:00 | 3.659→3.19 | 16:21 更新の失敗 0x800F0835（20）、16:21 wuauclt.exe 1000 |
| 17:00→18:00 | 3.225→2.833 | 18:42 copilotapphost.exe 1000 |
| 19:00→20:00 | 2.87→2.541 | 20:37 Explorer.EXE 1000 |

この日のほかの行（下げの元ではない、入れた記録）は次の通りです。
- MsiInstaller 14：Node.js・GitHub CLI・Python 3.14.11 ×10・Chrome Remote Desktop Host・KB5001716
- WindowsUpdateClient の成功 8

見立て（一行）：下がった元は 12/24 の落ちた行（Application Error 1000 が 6・13:06 の予期しない停止 6008・累積更新の失敗 0x800F0835）で、入れた記録は下げの元ではなく、12/23 21 時より前は記録が無いため 10 のまま（元の行：「2026-12-24 13:38 EventLog 6008 以前のシステム シャットダウン ( 2026/12/24 13:06:22) は予期されていませんでした。」）。
