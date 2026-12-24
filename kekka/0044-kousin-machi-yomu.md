# kekka 0044-kousin-machi-yomu.md

2026-12-25 07:43 / machine: second

済み

# 0044 更新の組み込みが待っているかを読む

**組み込み待ちは残っています。** 調べた三つの鍵はどれも在り、`pending.xml` も在ります。Setup の記録の最後の行（12-24 23:04:50）は「KB5066791 を組み込み済みにするには再起動が要る」という知らせです。この知らせは最後の立ち上げ（12-24 20:44）より後に出ていて、その後に再起動はしていません。なので、次の立ち上げのときにまた TrustedInstaller による組み込みが入る見込みが高いです。0042 で見えた「Winlogon が約 16 分待った」記録と同じ形です。

調べた刻は 2026-12-25 07:44、最後の立ち上げは 2026-12-24 20:44 です。読んだだけで、書き替え・止める・入れる・再起動はどれもしていません。

## 1. 再起動待ちの鍵（在るか無いかだけ見て、値は写していません）

| 鍵 | 在る／無い |
|---|---|
| Component Based Servicing\RebootPending | 在る |
| WindowsUpdate\Auto Update\RebootRequired | 在る |
| Component Based Servicing\PackagesPending | 在る |

## 2. C:\Windows\WinSxS\pending.xml

| 在る／無い | 刻（最後に書かれた刻） | 大きさ |
|---|---|---|
| 在る | 2026-12-24 23:04:09 | 48,731,252 バイト（約 46.5 MB） |

この刻は、Setup の記録に「再起動が要る」と出た刻（23:04:50）とほぼ同じです。

## 3. サービス

| 名 | Status | StartType |
|---|---|---|
| TrustedInstaller | Stopped | Automatic |
| wuauserv | Stopped | Manual |

## 4. Get-HotFix（InstalledOn の新しい順に 10 件）

| HotFixID | InstalledOn | Description |
|---|---|---|
| KB5066791 | 2026-12-24 | Security Update |
| KB5066790 | 2026-12-24 | Security Update |
| KB5066130 | 2026-12-24 | Update |
| KB5034441 | 2024-01-10 | Security Update |
| KB5032907 | 2023-12-13 | Update |
| KB5032392 | 2023-11-15 | Update |
| KB5031539 | 2023-10-11 | Update |
| KB5029709 | 2023-09-13 | Update |
| KB5011062 | 2023-09-10 | Update |
| KB5011048 | 2023-09-08 | Update |

KB5066791 はこの一覧に載っています。ただし Setup の記録では組み込みがまだ終わっていません（次の節）。

## 5. Setup の記録（新しい 50 件のうち直近 3 日の行。Message は頭 80 字）

| 刻 | Id | Message（頭 80 字） |
|---|---|---|
| 2026-12-24 23:04:50 | 4 | A reboot is necessary before package KB5066791 can be changed to the Installed s |
| 2026-12-24 20:49:29 | 1 | Initiating changes for package KB5066791. Current state is Absent. Target state |
| 2026-12-24 19:22:30 | 1 | Initiating changes for package Microsoft-Windows-MSPaint-FoD-ja-JP. Current stat |
| 2026-12-24 19:20:22 | 1 | Initiating changes for package KB5033372. Current state is Superseded. Target st |
| 2026-12-24 18:58:46 | 1 | Initiating changes for package KB5032189. Current state is Superseded. Target st |
| 2026-12-24 16:19:30 | 3 | Package KB5066791 failed to be changed to the Installed state. Status: 0x800f083 |
| 2026-12-24 15:19:38 | 1 | Initiating changes for package KB5066791. Current state is Absent. Target state |
| 2026-12-24 15:04:31 | 3 | Package KB5066791 failed to be changed to the Installed state. Status: 0x800f083 |
| 2026-12-24 14:01:37 | 1 | Initiating changes for package KB5066791. Current state is Absent. Target state |
| 2026-12-24 13:43:33 | 2 | Package KB5066130 was successfully changed to the Installed state. |
| 2026-12-24 12:47:14 | 1 | Initiating changes for package KB5066791. Current state is Absent. Target state |
| 2026-12-24 12:46:27 | 2 | Package KB5066790 was successfully changed to the Installed state. |
| 2026-12-24 12:45:19 | 1 | Initiating changes for package KB5066790. Current state is Absent. Target state |
| 2026-12-24 12:33:46 | 1 | Initiating changes for package KB5066130. Current state is Absent. Target state |

**記録から読めること**
- KB5066790 と KB5066130 は、12-24 の昼に組み込みが終わっています。
- KB5066791 は 12-24 に始めては止まるのを繰り返しています。15:04 と 16:19 の 2 回、失敗の記録があります。失敗の符号は頭 80 字で切れているので、`0x800f083` から先は分かりません。
- 立ち上げ（20:44）の後の 20:49 にもう一度始まり、23:04 に「再起動が要る」で止まっています。つまり KB5066791 の組み込みが次の立ち上げを待っている形です。
- 次の立ち上げで、また TrustedInstaller の組み込み（長い待ち）が起きるかもしれません。失敗が 2 回続いているので、そこでまた失敗する見込みも考えておく方がよいです。

（書かない物の決まりに沿って、人の名・家の道・鍵の値・窓の題・機械の名・番地は載せていません。）
