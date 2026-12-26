# kekka 1003-windows-restart-time.md

2026-12-26 22:25 / machine: second

済み

…予約の再起動（shutdown /g）から仕事が戻るまでの時間を、外の頁で調べた要約です（手元は何も変えていません。tsugi.md は手元で見つからなかったため、頼み書きにある決まりだけを守りました）。

## 1. shutdown /g の後、自動で入り直して裏で動き出すまでの時間

**答え**
- 仕組みはこうです。`shutdown -g -t 0` は ARSO（Winlogon automatic restart sign-on）を起こす方法の一つとして、Microsoft の文書に載っています。ARSO は再起動の前に、最後に使っていた人の資格情報を（そのものではなく、そこから作った形で）ディスクに残します。起動後はそれで自動でサインインし、すぐに画面を鍵掛けの状態にします。画面は鍵掛けのままですが、利用者の場は開いているので、裏の仕事は動き始めます。
- 入り直しが効く条件は二つです。
  - 設定の「サインイン情報を使用して、更新または再起動後にデバイスのセットアップを自動的に完了する」が入になっていること。
  - 方針の「Sign-in and lock last interactive user automatically after a restart」が無効にされていないこと。何も設定しなければ有効です。会社の機械では方針で止められていることがあり、その場合はサインイン画面で待ったままになります。
- 「再起動できるアプリを自動的に保存する」は、アプリを開き直すための別の設定です。上の入り直しとは関係がないと注意している頁があります。
- 掛かる時間の実例はこれだけです。
  - 起動の記録（出来事 100）に「Boot Duration: 165331ms」（約 2 分 45 秒）と出た報告が一つあります。電源が入ってから中に入れるまでの時間で、遅い例として出されたものです。
  - shutdown /g を打ってから裏の仕事が動き出すまでを測った公開の数字は、見つかりませんでした。
  - よって、時間の数字はどれも未確かめです。仕組みの説明は Microsoft の文書と第三者の頁の二つに載っているので確かめ済みです。

**元の URL**
- https://learn.microsoft.com/en-us/windows-server/security/windows-authentication/winlogon-automatic-restart-sign-on-arso
- https://technet.microsoft.com/library/dn535772.aspx
- https://learn.microsoft.com/windows/client-management/mdm/policy-csp-windowslogon
- https://www.elevenforum.com/t/enable-or-disable-auto-sign-in-and-lock-after-update-or-restart-in-windows-11.3324/
- https://pureinfotech.com/stop-restartable-apps-windows-11/
- https://learn.microsoft.com/en-us/archive/technet-wiki/11559.event-id-100-windows-diagnostics-performance （165331ms の例）

## 2. 更新の当て込みが重なった時の延び

**答え**
- 「更新プログラムを構成しています」の画面は、速い機械でおよそ 3 分、遅い機械で 10〜30 分という報告があります。途中で数字が止まって見えることや、再起動が 2 回入ることも普通だとされています。ただし、これは仮想の機械 1 台で更新 1 回を試しただけの結果です。
- 長く止まった例も報告されています。0% のまま 3 時間、20 分を過ぎて止まり電源を切って入れ直した、などです。
- 更新の後の再起動も ARSO の対象です。自動で入り直す流れは 1 と同じです。
- Microsoft は、更新の再起動を月に一回にまとめる方針を示しています（KB5121772）。
- 時間の数字は元が一つだけなので、未確かめです。

**元の URL**
- https://www.itechtics.com/windows-update-stuck/
- https://www.itechtics.com/working-on-updates-stuck/
- https://learn.microsoft.com/answers/a/8110145
- https://support.microsoft.com/en-us/help/5121772

## 3. 予約の仕事が起動の直後に走らない時の、よくある訳と直し方

**答え**
- **網がまだ繋がっていない。** これが一番多い訳です。「網に繋がった時だけ始める」の条件を付けても、本当に通じる前に始まってしまうことがあります。
  - 直し方：起動のきっかけの詳しい設定で「タスクを遅延する時間」を 20〜30 秒ほど入れると直った、という報告が二つの場所にあります。
- **条件や停止でそもそも走らない。** 仕事の条件が合わない、仕事が無効になっている、関わる仕組みが止まっている、などです。
  - 直し方：条件と有効かどうかを見直します。
- **原因が分からない。**
  - 直し方：予約の画面で仕事の履歴を有効にすると、失敗の訳が記録に残ります。
- **同じ物を二重に起こしている。** スタートアップの置き場、Run のレジストリ、予約の仕事の三か所に同じ物が入っていて、ぶつかることがあります。
- **予約の仕組みそのものが立ち上がっていない。** 再起動で直った例があります。
- **手で動かせば走るのに、起動では走らない。** 2023 年と、24H2 の更新の後の 2025 年 12 月に報告がありますが、決まった直し方はまだ出ていません。
- 遅延の直し方は元が複数なので確かめ済みです。それ以外の訳は、案内の頁や掲示板が主な元です。

**元の URL**
- https://forum.syncthing.net/t/wont-start-automatically-with-task-scheduler-method-on-windows-11-22h2-solved/19405
- https://www.elevenforum.com/t/windows-taks-scheduler-problem-with-network-on-startup-only.44545/latest
- https://www.needsomefun.net/windows-11-startup-apps-not-launching-properly/
- https://learn.microsoft.com/en-gb/answers/questions/1180993/scheduled-tasks-with-startup-trigger-not-firing
- https://learn.microsoft.com/en-gb/answers/questions/1289347/windows-11-desktop-scheduler-stop-after-reboot
- https://learn.microsoft.com/en-in/answers/questions/5669661/windows-11-24h2-automatic-functions-via-task-sched

## 4. 起動に掛かった時間を後から見る記録の場所（出来事の番号）

**答え**
- **Microsoft-Windows-Diagnostics-Performance/Operational の出来事 100**
  - 起動に掛かった全体の時間がミリ秒で残ります。
  - ただし、毎回は残りません。前より遅くなった時だけ残る、高速スタートアップでも変わる、20H2 からは重い時だけになった、という報告があります。
- **同じ記録の出来事 101**
  - 起動を遅らせたアプリや部品が出ます（例：Performance Drop Time）。
- **System 記録**
  - Kernel-General の 12：OS が起動した時刻。時計がずれていると時刻もずれることがあります。
  - Kernel-Boot の 27：起動の種類（0x0 は再起動や冷えた起動、0x1 は高速スタートアップ、0x2 は休止からの復帰）。
  - EventLog の 6005：記録の仕組みが始まった時刻。
  - EventLog の 6006：正しく電源を切った印。
  - EventLog の 6013：動き続けた時間（起動時刻そのものではない）。
- **まとめて見る道具**
  - NirSoft の BootPerformanceView は、上の Diagnostics-Performance の記録から起動の履歴を並べて見せます。
- **予約の仕事が走った時刻**
  - Microsoft-Windows-TaskScheduler/Operational の記録に残るはずです。100 が仕事の開始、200 が動作の開始、という番号は覚えから書いたもので、今回の調べでは元が見つかりませんでした。よって未確かめです。
- 出来事 100・101 と System の各番号は、元が複数あるので確かめ済みです。

**元の URL**
- https://learn.microsoft.com/en-us/archive/technet-wiki/11559.event-id-100-windows-diagnostics-performance
- https://thewindowsclub.com/make-windows-boot-faster-using-windows-boot-performance-diagnostics
- https://extrememanual.net/60270
- https://www.deskmodder.de/blog/?p=199741
- https://www.nirsoft.net/utils/boot_performance_view.html
- https://atmarkit.itmedia.co.jp/ait/articles/1904/02/news007.html
- https://www.elevenforum.com/t/check-if-last-boot-was-from-fast-startup-hibernate-restart-or-shutdown-in-windows-11.45563/latest
- https://techcommunity.microsoft.com/discussions/windowsserver/windows-server-event-ids-for-finding-boot-time-and-relevant-information/3648676
