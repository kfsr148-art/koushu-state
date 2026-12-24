# kekka 0042-kidou-kuro-yomu.md

2026-12-25 07:23 / machine: second

済み

# 0042 立ち上げの後に画面が真っ黒のまま止まった時の手がかり（読むだけ）

読んだのは、この機械の System と Application の記録（それぞれ新しい方から 400 件）と、Win32_StartupCommand の一覧です。書き替えた物・止めた物・入れた物はありません。400 件で遡れたのは System が 12-24 08:31 まで、Application が 12-24 12:50 までです。

## 三回に共通して出ている行

1. **Service Control Manager 7000/7009**：Google Update サービス (gupdate) が 30 秒の時間切れで始まらない。三回とも、立ち上げの約 2〜6 分後に出ています。
2. **Kernel-PnP 219**：ACPI0008 と HID VID_0483&PID_91D1 の機器で、ドライバー WudfRd を読み込めない。三回とも立ち上げの直後に出ています。BTHUSB 34 も毎回一緒に出ています。
3. **Security-SPP 8198**：ライセンス認証 (slui.exe) が hr=0x8007139F で失敗する。三回ともログオンの直後に出ています（Application の記録）。

**一番の手がかり（3 回目、12-24 13:38 の立ち上げ）：** Winlogon が TrustedInstaller（Windows の更新を組み込む仕組み）の CreateSession を待っていて、207 秒、275 秒、490 秒と三度続けて止まりました。合わせて約 16 分です。ログオン（7001）の記録が付いたのは、立ち上げから約 27.5 分後の 14:05:39 でした。この回の直前には予期しない電源断（Kernel-Power 41 / EventLog 6008、前回の終了は 13:06:22）があります。「真っ黒のまま止まる」のは、この更新の組み込み待ちと重なっている見込みが高いです。

**1 回目の前（20:37:09）：** Explorer.EXE が ntdll.dll の例外 0xc0000374（ヒープ破損）で落ちました。20:39:13 にはシェルが再起動されています（Winlogon 1002）。

---

## 1. System の記録（Level 1〜3、立ち上げの前後 10 分）

**立ち上げ 1：2026-12-24 20:44:17**

| 刻 | ProviderName | Id | Message の頭 |
|---|---|---|---|
| 20:42:57 | Service Control Manager | 7011 | FontCache3.0.0.0 サービスからのトランザクション応答を待機中にタイムアウト (30000 ミリ秒) |
| 20:42:57 | Service Control Manager | 7011 | mccspsvc サービスからの応答を待機中にタイムアウト (30000 ミリ秒) |
| 20:42:57 | Service Control Manager | 7011 | ModuleCoreService サービスからの応答を待機中にタイムアウト |
| 20:42:57 | Service Control Manager | 7011 | mfemms サービスからの応答を待機中にタイムアウト |
| 20:43:27 | Service Control Manager | 7011 | mfevtp サービスからの応答を待機中にタイムアウト |
| 20:44:38 | Kernel-PnP | 219 | デバイス ACPI\ACPI0008\… のドライバー \Driver\WudfRd を読み込めませんでした |
| 20:44:43 | Kernel-PnP | 219 | デバイス HID\VID_0483&PID_91D1&Col01\… のドライバー \Driver\WudfRd を読み込めません |
| 20:44:43 | BTHUSB | 34 | ローカル アダプターは、周辺モードをサポートするための重要な低エネルギー コントローラー状態を… |
| 20:45:43 | DistributedCOM | 10016 | アプリケーション固有のアクセス許可の設定では、CLSID {6B3B8D23-…} および APPID {…（×4） |
| 20:46:10 | Service Control Manager | 7000 | Windows Presentation Foundation Font Cache 3.0.0.0 サービスを開始できませんでした |
| 20:46:10 | Service Control Manager | 7009 | WPF Font Cache 3.0.0.0 サービスの接続を待機中にタイムアウト (30000 ミリ秒) |
| 20:48:20 | Service Control Manager | 7000 | Google Update サービス (gupdate) を開始できませんでした: The service did not resp… |
| 20:48:20 | Service Control Manager | 7009 | gupdate サービスの接続を待機中にタイムアウト (30000 ミリ秒) |
| 20:52:00 | DistributedCOM | 10016 | CLSID Windows.SecurityCenter.WscDataProtection / WscBrokerManager / SecurityAppBroker（×3） |

**立ち上げ 2：2026-12-24 15:06:02**

| 刻 | ProviderName | Id | Message の頭 |
|---|---|---|---|
| 15:04:33 | Service Control Manager | 7023 | （本文を読めない） |
| 15:05:11 | Service Control Manager | 7011 | mfemms / mccspsvc / ModuleCoreService の応答待ちでタイムアウト（×3） |
| 15:06:14 | Kernel-PnP | 219 | ACPI\ACPI0008 で WudfRd を読み込めない |
| 15:06:27 | Kernel-PnP | 219 | HID\VID_0483&PID_91D1 で WudfRd を読み込めない |
| 15:06:27 | BTHUSB | 34 | 低エネルギー コントローラー状態をサポートしていない |
| 15:08:04 | DistributedCOM | 10016 | CLSID {6B3B8D23-…}（×4） |
| 15:08:27 | Service Control Manager | 7000 / 7009 | WPF Font Cache 3.0.0.0 を開始できない・タイムアウト |
| 15:11:22 | Service Control Manager | 7022 | Delivery Optimization サービスは開始時にハングしました |
| 15:11:47 | Service Control Manager | 7000 / 7009 | gupdate を開始できない・タイムアウト |
| 15:13:55 | Service Control Manager | 7022 | Downloaded Maps Manager サービスは開始時にハングしました |
| 15:15:18 | DistributedCOM | 10016 | SecurityCenter.SecurityAppBroker / WscBrokerManager（×2） |

**立ち上げ 3：2026-12-24 13:38:00**

| 刻 | ProviderName | Id | Message の頭 |
|---|---|---|---|
| 13:38:29 | Kernel-Power | 41（重大） | システムは正常にシャットダウンする前に再起動しました。応答の停止、クラッシュ、または予期しない電源の遮断… |
| 13:38:30 | Kernel-PnP | 219 | ACPI\ACPI0008 で WudfRd を読み込めない |
| 13:38:32 | BTHUSB | 34 | 低エネルギー コントローラー状態をサポートしていない |
| 13:38:39 | Kernel-PnP | 219 | HID\VID_0483&PID_91D1 で WudfRd を読み込めない |
| 13:38:56 | EventLog | 6008 | 以前のシステム シャットダウン (2026/12/24 13:06:22) は予期されていませんでした |
| 13:39:16 | Service Control Manager | 7023 | NcbService サービスは次のエラーで終了しました: A device attached to the system is not functionin… |
| 13:39:21 | WLAN-AutoConfig | 4003 | WLAN AutoConfig は制限された接続を検出し、自動回復を試みています |
| 13:42:32 | Service Control Manager | 7000 / 7009 | gupdate を開始できない・タイムアウト |

## 2. Application の記録（同じ刻の幅、Level 1〜3）

| 回 | 刻 | ProviderName | Id | Message の頭 |
|---|---|---|---|---|
| 1 | 20:37:09 | Application Error | 1000 | 障害が発生しているアプリケーション名: Explorer.EXE、10.0.19041.3758（モジュールは ntdll.dll、例外 0xc0000374） |
| 1 | 20:42:30 | VSS | 8193 | ボリューム シャドウ コピー サービス エラー: CoCreateInstance の呼び出し中に予期しないエラー |
| 1 | 20:42:30 | VSS | 13 | CLSID {4e14fba2-…} および名前 CEvent… |
| 1 | 20:45:37 | Security-SPP | 8198 | ライセンス認証 (slui.exe) が失敗しました。hr=0x8007139F |
| 1 | 20:46:01 | Security-SPP | 8198 | ライセンス認証 (slui.exe) が失敗しました。hr=0xC0EA000A |
| 1 | 20:51:15 | .NET Runtime | 1000 | Category: UndockedHost.PlatformServices.Telemetry… |
| 2 | 15:04:43 | VSS | 8193 / 13 | 1 回目と同じ |
| 2 | 15:07:49 | Security-SPP | 8198 | hr=0x8007139F |
| 2 | 15:08:21 | Security-SPP | 8198 | hr=0xC0EA000A |
| 2 | 15:13:49 | .NET Runtime | 1000 | 1 回目と同じ |
| 3 | 13:41:13 | Winlogon | 6005 | 通知サブスクライバー \<TrustedInstaller\> による通知イベント (CreateSession) の処理に長い時間がかかっています |
| 3 | 13:41:24 | Security-SPP | 8198 | hr=0x8007139F |
| 3 | 13:43:40 | Winlogon | 6006 | \<TrustedInstaller\> で通知イベント (CreateSession) の処理に 207 秒かかりました |
| 3 | 13:44:40 | Winlogon | 6005 | \<TrustedInstaller\> の処理に長い時間がかかっています |

10 分の幅の外ですが、3 回目はこの後も続きます。13:48:16 に 275 秒、13:58:31 に 490 秒（Winlogon 6006）。14:05:40 には SessionEnv を使用できない（Winlogon 6003）という行が出ています。

## 3. 立ち上げの時に動く物（Win32_StartupCommand）

| Name | Location |
|---|---|
| OneDrive | HKU\（利用者）\SOFTWARE\Microsoft\Windows\CurrentVersion\Run |
| MicrosoftEdgeAutoLaunch_… | HKU\（利用者）\SOFTWARE\Microsoft\Windows\CurrentVersion\Run |
| SecurityHealth | HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run |
| RtHDVCpl | HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run |
| RtHDVBg_Dolby | HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Run |

利用者を示す番号（SID）は伏せました。Command の中身は写していません。

## 4. ログオンまでに掛かった刻

7001 はログオンの記録、7002 はログオフの記録です（どちらも Winlogon が出す行）。

| 回 | 立ち上げ（Id 12） | その前のログオフ（7002） | ログオン（7001） | 立ち上げから 7001 まで |
|---|---|---|---|---|
| 1 | 20:44:17 | 20:42:14 | 20:45:01 | 約 44 秒 |
| 2 | 15:06:02 | 14:57:44 | 15:07:33 | 約 1 分 31 秒 |
| 3 | 13:38:00 | （無い：電源断の後） | **14:05:39** | **約 27 分 39 秒**。間に TrustedInstaller 待ちが計 972 秒 |

- 1 回目と 2 回目は、ログオン（7001）の直後に Winlogon 6003（SessionEnv を使用できない）が出ています。
- 「ログオンからデスクトップが出るまで」を直に測る記録（Diagnostics-Performance の Id 100）は、この機械には残っていませんでした。なので、ここでは立ち上げからログオンの記録（7001）までの刻で代わりにしています。

## まとめ

- 長く真っ黒になったのは 3 回目だけで、その刻は TrustedInstaller の CreateSession 待ち（約 16 分）と重なっています。Windows の更新の組み込みが途中で止まったか、電源断の後にやり直していた見込みが高いです。
- 三回とも、立ち上げの頃に McAfee 系のサービス（mfemms・mfevtp・mccspsvc・ModuleCoreService）と、Font Cache・gupdate の時間切れが重なっています。立ち上げが重くなる元の候補です。
- 1 回目の前に Explorer のヒープ破損（0xc0000374）の落ちがあります。シェルが立ち上がらないことによる黒い画面の候補として、別に見ておく値打ちがあります。
