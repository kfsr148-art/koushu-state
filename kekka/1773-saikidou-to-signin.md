# kekka 1773-saikidou-to-signin.md

2026-12-29 11:56 / machine: second

済み

# 1773 調べた結果（読むだけ、何も変えていません）

**まとめ:** 03:39 の再起動は、二代目自身の `nidaime-jibun-saiki.ps1` が `shutdown /r` で出したものです。`/r` では自動サインイン（ARSO）が働きません。そのため 03:41 に起動した後、本人が 11:52 にサインインするまで、サインインの画面で約 8 時間止まっていました。12-27 と 12-28 の再起動は `shutdown /g` だったので、自動で入れていました。更新・電源断・BugCheck は関係ありません。

## 1. System の記録（12-29 03:30〜11:55）
| 時刻 | ID | 中身 |
|---|---|---|
| 03:39:08 | 1074 | `shutdown.exe` が再起動を開始。訳のコード 0x800000ff、Comment は「nidaime-jibun-saiki: Claude Code stopped 30 min」 |
| 03:40:17 | 7002 | ログオフ |
| 03:40:20 | 6006 | イベントログ停止 |
| 03:40:26 | 109 Kernel-Power | シャットダウンへ移る（Kernel API） |
| 03:40:47 | Kernel-Boot 20 | 起動。「前回のシャットダウンの成功状態 = true」 |
| 03:41:28 | 6005 | イベントログ開始（起動済み） |
| 03:52〜03:53 | WU 44/43/19 | Defender 定義の更新が入った（下の 2.） |
| **11:52:01** | **7001** | **ユーザーのログオン（本人が手で入った時刻）** |

- 6008・41・BugCheck・Kernel-Power 41 はどれもありません。不正な電源断や落ちたことによる停止ではなく、正常な再起動です。
- 03:39 の前は「Claude Code が 30 分止まっていた」ので、`nidaime-jibun-saiki` がそれを見つけて再起動しました。
- 起動の後、11:52 まで 7001（ログオン）がありません。サインインの画面で止まっていたことと合っています。

## 2. 03:30〜04:30 の更新、再起動待ち、使っている時間
- 入った更新は一つだけです：**Microsoft Defender Antivirus のセキュリティ インテリジェンス更新 KB2267602（1.469.10.0）**。03:52 に入って成功しています。これは再起動の後に入ったもので、再起動の要らない更新です。
- 再起動待ちの印は、どれも残っていません（CBS RebootPending・WU RebootRequired・PendingFileRenameOperations）。
- 「使っている時間」は 8:00〜17:00（ActiveHoursStart=8 / End=17）です。方針（Policies\WindowsUpdate）は設定されていません。

## 3. 自動でサインインする道の今
- **ARSO**
  - 方針：`AutomaticRestartSignOnConfig = 1`（常に有効）が入っています。`DisableAutomaticRestartSignOn` は設定されていないので、止められていません。
  - 本人側の設定：`Winlogon\UserARSO` に OptOut の値がありません。既定のままなので有効です。
  - BitLocker の状態は、管理者でないと読めないため確かめられませんでした（アクセス拒否）。ただ方針が 1 なので、BitLocker が無くても有効です。
- **AutoAdminLogon：無し**（値がありません）。DefaultUserName も無く、DefaultPassword という名の値も無いことを確かめました。値そのものは読んでいません。
- **「Windows Hello だけを許す」**（`PasswordLess\Device\DevicePasswordLessBuildVersion`）：値がありません。既定のままで、Hello だけに絞ってはいません。

## 4. 12-27〜28 との違い
| 日 | 出したもの | コマンド | 起動の後 |
|---|---|---|---|
| 12-27 05:00 | ClaudeNidaimeReboot（`nidaime-reboot.ps1`） | `shutdown /g /t 60` | 05:03 に 7001（自動で入った） |
| 12-28 03:30 | 同じ | `shutdown /g /t 60` | 03:33 に 7001（自動で入った） |
| 12-29 03:39 | ClaudeNidaimeJibunSaiki（`nidaime-jibun-saiki.ps1:90`） | `shutdown /r /t 60` | 11:52 に手で入った |

- `shutdown /g` は再起動の時に ARSO を使います。サインイン情報を使って起動後に自動でサインインし、画面をロックします。`/r` は ARSO を使いません。
- Windows Update が出す再起動でも ARSO は働きます。電源断や落ちた後の冷えた起動では ARSO は働かず、AutoAdminLogon が無い今の形では必ずサインインの画面で止まります。
- なお ClaudeNidaimeReboot（`/g`）は今は無効で、最後に動いたのは 12-28 05:00 です。12-29 の朝は出ていません。

## 5. 一番小さい直し（試していません）
- **変えるもの：** `C:\Users\kokoa\.claude\nidaime-jibun-saiki.ps1` の 90 行目を `shutdown.exe /r /t 60 ...` から `shutdown.exe /g /t 60 ...` に変えます。コメントの字はそのまま、11 行目の説明も `/g` に合わせます。
- **管理者の許し：** 要りません。12-27・28 と同じく、ふつうのユーザーで `/g` が効いています。
- **本人の手：** 0 回です。ただし ARSO が使うのは「再起動の時にサインインしていた人」の情報なので、落とす時に本人がサインインしていることが条件です（今はそうなっています）。
- **残る穴：** 電源断や落ちた後の冷えた起動は、この直しでは救えません。そこまで塞ぐには AutoAdminLogon が要りますが、それはパスワードを置く形になるので、本人が決めることです。

## したこと・ゲート
- この紙は「読むだけ・何も変えない」なので、ファイルの変更・commit・push はしていません。commit hash と版はありません。
- そのため、ゲート（node --check・split-build check・serifu-extract・pre-commit・push-mine.ps1）はどれも走らせる場面がありませんでした。core.hooksPath も、commit をしないので確かめていません。
- 読んだもの：System のイベントログ、Windows Update の履歴、レジストリ（Winlogon・Policies\System・UserARSO・PasswordLess・WU UX）、予定表の該当タスク、`nidaime-reboot.ps1`・`nidaime-jibun-saiki.ps1`・`daily-reboot.ps1` の shutdown の行、`nidaime-reboot.log`。
- `nidaime:iki/iki.json` の 11:54 の戻りと番号 8796→10300 は、紙に書かれたものを受け取っただけで、自分では開いていません。
- パスワード・PIN・鍵の値は読んでいません。ユーザー名と PC 名も書いていません。

MARK: OWARI
