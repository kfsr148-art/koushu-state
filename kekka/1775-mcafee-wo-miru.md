# kekka 1775-mcafee-wo-miru.md

2026-12-29 12:39 / machine: second

済み

# 1775 二代目の McAfee を見る（読むだけ）の答え

二代目で、全部の項目を読み終えました。何も変えていません。消す・止める・設定を変える・許しの窓が出る命令は、どれも使っていません。読むだけの紙なので、koushu-handan への変更も、コミットも、push も、ゲートの実行もしていません（コミットの番号・版は無し）。

## 1. 入っている物
- **WOW6432Node の Uninstall**
  - 名：「マルチアクセス - PCセキュリティセンター」（鍵名 MSC）
    - 版：16.0 R53
    - 発行元：McAfee, LLC
    - UninstallString：`C:\Program Files\McAfee\MSC\mcuihost.exe /body:misp://MSCJsRes.dll::uninstall.html /id:uninstall`
  - 名：「マカフィーが提供するウェブアドバイザー」（鍵名 {35ED3F83-4BDC-4c44-8EC6-6A8301C7413A}）
    - 版：4.1.2.139
    - 発行元：McAfee, LLC
    - UninstallString：`C:\Program Files\McAfee\WebAdvisor\Uninstaller.exe`
- **HKLM の Uninstall（64bit 側）と HKCU**：McAfee の物は無い。
- **Microsoft Store の形（Get-AppxPackage）**：McAfee の物は無い。
- 製品の鍵や利用者の番号は写していません。

## 2. 今の守り
- **SecurityCenter2 の AntiVirusProduct**
  - Windows Defender：productState 397568（0x061100）
  - マカフィー ウイルススキャン：productState 458752（0x070000）
- **SecurityCenter2 の FirewallProduct**
  - マカフィー ファイアウォール：productState 458752（0x070000）
  - ただし、McAfee Firewall Core Service（mfefire）のサービス自体は今 Stopped（起き方は Manual）です。
- **Get-MpComputerStatus**
  - AMRunningMode = Normal
  - AntivirusEnabled = True
  - RealTimeProtectionEnabled = True
  - AntivirusSignatureLastUpdated = 2026/12/28 22:45:46
- **Get-Service**
  - WinDefend：Running、起き方は Automatic
  - mpssvc：Running、起き方は Automatic
- Defender は今、Normal の形で動いています。

## 3. Defender を切る決め
- `HKLM:\SOFTWARE\Policies\Microsoft\Windows Defender` の鍵は**在ります**。ただし中は読めませんでした。断られた字は `Requested registry access is not allowed.` です。別の道は使っていません。DisableAntiSpyware が在るかどうかは分かりません。
- `...\Windows Defender\Real-Time Protection` は無いです。
- 補足：2. で AMRunningMode = Normal、AntivirusEnabled = True なので、今 Defender が切られている様子はありません。

## 4. 12:20〜12:40 に McAfee の何が許しの窓を出したか
**分からない。**
- **動いている物**：12:15〜12:45 に始まった物の中に McAfee の物は無いです。McAfee の物はどれも、もっと前から動いています。
  - mcshield：03:42:51 から
  - ModuleCoreService：11:53:04 から
  - McUICnt：11:53:06 から
  - AlertViewer：11:54:04 から
  - ChromiumContainer\Delegate.exe ×3：11:54:07 から
  - MfeAVSvc・mfemms・mfevtps・mcapexe・McCSPServiceHost・McAMTaskAgent：始まりの刻は読めませんでした（字は空のまま返りました）。
- **予定の仕事**：McAfee の仕事は `\McAfeeLogon` の一つだけです。11:53:53 から Running のままで、結果は 267009（まだ動いている印）です。12:15〜12:45 に走った仕事の中に McAfee の物は無いです。
- **System と Application の記録**：11:50〜12:50 に McAfee の記録は一つも無いです。
- **許しの窓そのものの記録**
  - Security の記録は断られました。字は `Attempted to perform an unauthorized operation.` です。
  - Microsoft-Windows-UAC/Operational の新しい記録は 12/23 の物までで、今日の物は無いです。
- 開いたままの AlertViewer（McAfee の知らせの画面）か McUICnt が窓を出した見込みはあります。ただ、そう示す記録は見つかりませんでした。

## 5. 03:39〜11:52 に McAfee の許しの窓が出ていた跡
**無い。**
- 03:39:08 に shutdown.exe で再起動が始まり、03:40:47 に起動しました。
- McAfee のサービス（mfevtp・mfefire・mfeavsvc・mfecore など）は 03:41〜03:43 に「running」になっています。これは System の記録にある McAfee Service Controller の記録です。
- 利用者のログオンは 11:52:01（Winlogon 7001）です。McAfee の画面の物（McUICnt・AlertViewer）が始まったのは 11:53 より後です。
- この間の System（117 件）にも Application（68 件）にも、McAfee の窓や consent の跡は無いです。

## 6. 再起動の待ち
**無い。**
- `Component Based Servicing\RebootPending`：無い
- `WindowsUpdate\Auto Update\RebootRequired`：無い
- `Updates\UpdateExeVolatile`：無い
- PendingFileRenameOperations と PendingFileRenameOperations2：無い

## 消し方の案内に効く点
- 消す物は二つです。PCセキュリティセンターの本体（MSC）と、ウェブアドバイザーです。
- Defender は今、Normal で動いています。ただし Policies の鍵が在ることは、本人に一度見てもらうほうがよいです。

MARK: OWARI
