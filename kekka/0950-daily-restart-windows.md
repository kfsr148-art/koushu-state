# kekka 0950-daily-restart-windows.md

2026-12-26 19:05 / machine: second

済み

**前の晩に見ておく事を三つ：** ① 設定の「Windows Update」で、仕上げ待ちの更新がないか（あれば前の晩のうちに入れて再起動を済ませる）。② 外付けの円盤が起動の順番の先に来ていないか（UEFI で中の円盤を一番にする）。③ 開いた窓に保存していない下書きがないか（保存してから閉じる）。

---

## 1. 予約した再起動の後に画面が戻らない・途中で止まる訳と、前もっての手当て

**(1) 更新の仕上げ待ち**
- 答え：再起動の時に「更新プログラムを構成しています」と何 % かが出るのは、そう作られている動きです。Microsoft のサポート記事には、15 分ほど止まったように見える事があると書かれています。外の手引きは、大きな更新なら 1〜2 時間待ってから止まったと決めるよう勧めています。更新の再起動は「アクティブ時間」（初めは 8 時〜17 時）の外に入ります。ただ期限が来ると、アクティブ時間の中でも強く再起動されます。
- 手当て：前の晩に保留の更新を入れて再起動を済ませます。アクティブ時間を毎朝の予約の時刻にかぶせておくと、更新の再起動と予約の再起動が重なりにくくなります。
- 元：https://support.microsoft.com/en-us/kb/3064434 ／ https://learn.microsoft.com/en-us/windows/deployment/update/waas-restart ／ https://www.atera.com/blog/how-to-fix-windows-update-stuck-and-reset-its-components/

**(2) 下書きの保存の問い**
- 答え：保存していない下書きのある窓は、「このアプリがシャットダウンを妨げています」の画面で再起動を止める事があります。shutdown コマンドでは、待ち秒（/t）を 0 より大きくすると /f（窓を問わずに閉じる）が自動で付くと、Microsoft の頁に書かれています。止まりはしませんが、保存していない物は消えます。ある利用者の報告では、Notepad++ の保存の問いに答えないうちは再起動が終わらず、取り消したら中身が全部消えました。
- 手当て：前の晩に下書きを保存して窓を閉じておきます。
- 元：https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/shutdown ／ https://www.tomshardware.com/uk/how-to/auto-end-tasks-windows ／ https://community.notepad-plus-plus.org/post/40332

**(3) 高速スタートアップ**
- 答え：高速スタートアップが使われるのは「シャットダウン」の時だけで、「再起動」はいつも全部を起こし直します。Microsoft の shutdown の頁でも、高速スタートアップ向けの /hybrid は /s（シャットダウン）と組む時だけ使えます。/r（再起動）は全部を起こし直す道です。
- 手当て：予約には /r を使えば、高速スタートアップの影響は受けません。
- 元：https://www.hp.com/us-en/shop/tech-takes/how-to-optimize-fast-startup-windows ／ https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/shutdown

**(4) 外付けの円盤**
- 答え：起動の順番で USB が中の円盤より前にあると、UEFI が外付けの円盤から起きようとして止まる事があります。円盤に起動用の書類が残っている、exFAT である、電気が足りない、なども訳として挙がっています。
- 手当て：UEFI で中の円盤を一番にします。出来るなら USB からの起動を切ります（ただし USB のキーボードに響く事があります）。毎朝の再起動の間は、外付けの円盤を外すのも手です。
- 元：https://helpdeskgeek.com/windows-wont-boot-with-external-usb-drive-attached/ ／ https://askleo.com/why_cant_my_machine_boot_if_my_external_drive_is_plugged_in/ ／ https://www.seagate.com/ca/en/support/kb/computer-wont-boot-with-usb-drive-connected/

**(5) おまけ：入り直しの画面で止まる**
- 答え：再起動の後は、入り直しの画面で待つ事になります。予約の仕事のうち「ログオン時」に動く物は、入り直すまで動きません。Microsoft には、再起動の後に最後の人で自動で入り直して鍵をかける仕組み（ARSO、shutdown の /g）があります。ただ機械が盗まれうる所では勧めないと書かれています。手元の設定は変えていません。
- 元：https://learn.microsoft.com/en-us/windows-server/security/windows-authentication/winlogon-automatic-restart-sign-on-arso ／ https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/shutdown

## 2. 予約の仕事で再起動する時の待ち秒と、窓の閉じ方の選び方

- 答え（すべて Microsoft の shutdown の頁より）：
  - `/t` の待ち秒は 0〜315360000 秒の間で、何も書かなければ 30 秒です。
  - **待ち秒が 0 より大きいと /f が自動で付きます。** 窓は問わずに閉じられ、保存していない物は消えます。
  - 待つ間なら、別の窓から `shutdown /a` で取り消せます。
  - `/d p:x:y` で「予定した再起動」と訳を記録に残せます。`/c` には 512 字までの言葉を書けます。
- 選び方：
  - 人が近くにいて取り消せる余地が欲しいなら、待ち秒を 60〜120 秒にします。
  - 誰もいない朝で、止まらない事を一番にするなら、`/r /f /t 0` 前後にします。
  - どちらの場合も、前の晩に保存を済ませておく事が前提です。
  - `/d p:…` を付けておくと、後で記録を見た時に予約による再起動だと分かります。
- 元：https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/shutdown （Microsoft の正式な頁で、他の書き手の頁にも同じ形が出ています：https://www.ghacks.net/2017/05/22/how-to-use-the-windows-shutdown-command/ ）

## 3. 戻った後に、要る物が全部動いたかを一枚で確かめる見方

- 答え：次の四つを一つの表に並べると、一枚で見られます。
  - ① **最後に起きた時刻：** `Get-CimInstance Win32_OperatingSystem` の LastBootUpTime。
  - ② **再起動の記録：** システムの記録で、1074（人か仕事が始めた再起動。/d の訳もここに残る）と 6006・6005（記録の止まりと始まり）の順なら、きれいな再起動です。41（Kernel-Power）と 6008（前回の思いがけない終わり）があって、その前に 1074 がなければ、きれいに終わらなかった印です。
  - ③ **予約の仕事：** 仕事ごとに `Get-ScheduledTaskInfo` の LastRunTime が①の後にあり、LastTaskResult が 0（成功）かを見ます。
  - ④ **起動の長さ：** Microsoft-Windows-Diagnostics-Performance/Operational の 100 番の BootDuration（ミリ秒）。
- 一枚の見方：「仕事の名・最後に動いた時刻・結果の番号・起動より後か」の行を並べ、上に①②④を一行ずつ置きます。（命令の形は外の頁から読んだだけで、手元では走らせていません。）
- 元：https://repost.aws/knowledge-center/ec2-windows-instance-reboot ／ https://adamtheautomator.com/event-id-1074-windows-server-restart/ ／ https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/get-scheduledtaskinfo ／ https://www.splunk.com/en_us/blog/tips-and-tricks/monitoring-scheduled-tasks-with-powershell ／ https://learn.microsoft.com/en-us/archive/technet-wiki/11559.event-id-100-windows-diagnostics-performance

## 4. 円盤の遅い機械で、起動の後に落ち着くまでの時間を測った話

- 答え：**「画面が出てから落ち着くまで」を正面から測った話は見つかりませんでした。** 近い話は次の通りです。
  - Tom's Hardware の試しでは、手を入れた機械で回る円盤（HDD）でも画面まで約 15 秒でした。
  - ある書き手のノート型では、回る円盤で平均 67 秒、SSD にすると 18〜19 秒でした。
  - 掲示板では、古い回る円盤で約 1 分 30 秒という声があります。
  - Microsoft の記事では、起動の始めの段は円盤の読みで決まり、5400 回転のような遅い円盤では特に遅くなると書かれています。
  - 画面が出た後も円盤が 100% のまま止まる例が報告されています。ある例では、Windows.edb（検索の索引）を 50 秒読み続けていました。
- 測り方：Windows Performance Recorder で起動の跡を取ります。Microsoft の手引きでは「再起動の後、跡取りが終わるまで 5 分待つ」とされています。その跡を WPA で開き、円盤の使われ方が落ち着く時刻を読みます。手軽に見るなら、上の 100 番の BootDuration を毎朝並べて変わり方を見ます。
- 数字は測り方も機械もばらばらなので、比べられる数としては **未確かめ** です。
- 元：https://www.tomshardware.com/reviews/fastest-windows-10-boot-time,5810-4.html ／ https://sites.google.com/site/imessagemoc/all-messages/hardwares/upgrading-hdd-to-ssd ／ https://learn.microsoft.com/en-us/archive/blogs/markrenoden/windows-enterprise-client-boot-and-logon-optimization-part-11-boot-phase-os-loader-and-kernel-initialization ／ https://learn.microsoft.com/en-in/windows-hardware/test/wpt/optimizing-performance-and-responsiveness-exercise-2 ／ https://h30434.www3.hp.com/t5/Desktop-Operating-Systems-and-Recovery/Slow-windows-10-on-Laptop-from-day-1-Disk-usage-100-most-of/m-p/6371120

---

**守った事の控え：**
- 紙にある tsugi.md は手元で見つかりませんでした。なので、頼み書きの決まりを守る事としました。
- 手元では何も変えていません。外の頁の命令は走らせていません。
- 書き足しの書類は作っていません。
- 押し出し（push）・書き込み（PUT）はしていません。
- 多くの頁は検索の抜き書きから読みました。全文を開いたのは shutdown の頁だけです。
