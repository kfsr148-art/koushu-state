# kekka 0081-schtasks-priority.md

2026-12-25 20:53 / machine: second

済み

調べは終わったので、結果をまとめて書きます。

# 0081 予定表の仕事の Priority（既定 7）と立ち上がりの遅れ — 結果

**一番効きそうな一手：** 仕事の Priority を 7 から 4〜6 に上げます。XML の `<Settings><Priority>` を書き替えて入れ直すか、`New-ScheduledTaskSettingsSet -Priority 5`（または 4）を作って `Set-ScheduledTask -Settings` で当てます。これで CPU・入出力・メモリの三つの優先度がそろって「普通」に戻ります。その後、遅れが本当に縮んだかを履歴の開始時刻で見比べます。（この回は読むだけなので、手元では何も変えていません）

## 1. Priority（0〜10）と CPU・入出力・メモリの優先度の対応

- 公式の表の対応は次の通りです。0 は REALTIME で、入出力は Normal、メモリは NORMAL。1 は HIGH で、Normal と NORMAL。2〜3 は ABOVE_NORMAL で、Normal と NORMAL。https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element
- 4〜6 は NORMAL_PRIORITY_CLASS で、入出力は IoPriorityNormal です。メモリは 4 が NORMAL、5 が BELOW_NORMAL、6 が MEDIUM です。https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element
- 7 は BELOW_NORMAL_PRIORITY_CLASS です。スレッドは BELOW_NORMAL、入出力は IoPriorityLow、メモリは MEMORY_PRIORITY_LOW です。https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element
- 8 は 7 と同じで、メモリだけが VERY_LOW です。9〜10 は IDLE で、入出力は VeryLow、メモリは VERY_LOW です。https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element
- 既定は 7 です。7 と 8 は裏の仕事向け、4・5・6 は人が使う前面向けとされています。https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-priority
- **7 の時に下がる物：** CPU の割り当て（普通より下）、ディスクの入出力（Low）、メモリの頁の優先度（LOW）の三つ全部です。メモリが LOW だと、混んだ時に頁が先に追い出されやすくなります。https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element
- 低い Priority は CPU の時間を減らすだけでなく、ディスクの入出力とメモリの頁の優先度も下げるので、台本が目に見えて遅くなる、と書く頁があります。https://woshub.com/set-task-priority-windows-task-scheduler/
- 立てた powershell の仕事が 7 のままでは遅く、4 にしたら普通の時間で終わった、という報告があります。https://community.veeam.com/blogs-and-podcasts-57/windows-scheduled-tasks-get-problematic-slower-over-time-805
- 7 のせいで入出力が Low になり遅くなるので、5 を勧めるという手引きもあります。https://docs.netwrix.com/docs/kb/accessanalyzer/job-management-and-scheduling/access-analyzer-migrating-low-priority-scheduled-tasks-to-normal-priority-to-improve-job-performance
- 書き出した XML に Priority の要素が無いと、黙って 7 になる、という頁があります（未確かめ）。https://vielhuber.de/en/blog/priority-in-windows-task-scheduler
- 7 は「立ち上がりの遅れ」より「動き出してから遅い」方に効く、という点は今回の元のどれにも数で示されていません。分単位の立ち上がりの遅れが 7 だけで起きるかは未確かめです（ここは私の見立てです）。

## 2. 4〜6 に上げる手と、管理者が要るか

- XML では `<Settings>` の中に `<Priority>`（0〜10 の整数）を書きます。https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element
- 予定表の画面には Priority を変える所がありません。書き出して `<Priority>7</Priority>` を書き替え、元を消して読み込み直します。https://woshub.com/set-task-priority-windows-task-scheduler/
- 同じ書き出し・書き替え・読み込み直しの手を挙げて、「普通は 6 がよい」とする記事があります（未確かめ）。https://gis.utah.gov/blog/2015-04-06-windows-scheduler-get-your-priorities-straight/
- PowerShell の `New-ScheduledTaskSettingsSet` には `-Priority` があり、既定は 7 です。公式の例は `-Priority 5` を作って `Set-ScheduledTask` で当てる形です。https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasksettingsset
- 画面から設定を一つでも直すと、Priority は 7 に戻ります。PowerShell で入れた値は戻らない、とも書かれています。https://woshub.com/set-task-priority-windows-task-scheduler/
- woshub は「5 は Above Normal」と書いていますが、公式の表では 5 は Normal です。公式の表の方を取ります。https://woshub.com/set-task-priority-windows-task-scheduler/
- **管理者が要るか：** 自分で作った仕事を自分の手で直すのに管理者が要るかを、はっきり書いた公式の頁は見つかりませんでした（未確かめ）。分かった事は次の通りです。
  - 管理者でない人は、既定では仕事を作る・直す・消すことができない、という話があります。ただしこれは鯖の話です（未確かめ）。https://groups.google.com/g/ansible-devel/c/jmAJ8A_N8BU
  - 管理者と管理者でない人で、登録の時の確かめ方が違います。その決まりは公式の仕様にあります。https://learn.microsoft.com/en-us/openspecs/windows_protocols/ms-tsch/d90eccec-83e9-450c-b144-17633c47be9a
  - 4〜6 は REALTIME ではないので、優先度を上げる特権は要らないと見ています。ただし、これは私の推定で、元はありません。

## 3. 上げた時に、ほかの仕事が遅くなる心配

- 4〜6 は前面向けの段だと公式が言っています。上げても「普通の窓と同じ」になるだけです。https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-priority
- 前面の窓の持ち主は、裏の物と同じかそれより上に持ち上げられる、と公式にあります。なので 4〜6 なら前面に勝つことはない、と私は見ています（推定）。https://learn.microsoft.com/windows/win32/api/processthreadsapi/nf-processthreadsapi-setpriorityclass
- 優先度を上げると、ほかの物や常駐の働きを止めることがあり得る、という注意が公式にあります。ただし Windows 2000 の頃の手引きです。https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-2000-server/cc938611(v=technet.10)
- HIGH の物は CPU のほとんど全部を使い得る、と公式にあります。なので 0〜3 は避けます。https://learn.microsoft.com/windows/win32/api/processthreadsapi/nf-processthreadsapi-setpriorityclass
- 裏の仕事は、CPU を上げるより「裏の型」で入出力やメモリの優先度を下げるのがよい、というのが公式の考え方です。毎分動く物を 4 にすると、その分ほかの常駐と同じ列に並びます。https://learn.microsoft.com/windows/win32/api/processthreadsapi/nf-processthreadsapi-setpriorityclass
- 毎分の短い powershell を 4〜6 にして前面が目に見えて遅くなった、という報告は見つかりませんでした（未確かめ）。

## 4. 立ち上がりが分単位で遅れる、ほかによく言われる訳

- **Defender の調べ：** 署名の無い実行物が立ち上がると、その場で調べが走ります。除外を足しても、振る舞いの見張りなどで遅れは残り得ます。https://learn.microsoft.com/defender-endpoint/troubleshoot-performance-issues
- 調べの道具のせいで powershell の立ち上がりが 22 秒かかった、という報告があります。別の会社の道具で、元は一つです（未確かめ）。https://forum.kaspersky.com/topic/slow-22-seconds-to-open-powershell-24941
- 起動の後の数分や更新の間は Defender が忙しいのが普通で、15 分ほどで落ち着けば直す物は無い、と書く記事があります（未確かめ）。https://www.itechtics.com/antimalware-service-executable/
- → Defender の除外・設定は**触りません**。遅れた回の時刻と、Defender が忙しかった時刻が重なるかを、見て比べるだけにします。
- **証明書の失効の確かめ：** 失効の一覧を取りに行って時間切れを待つと、powershell の立ち上がりが遅くなります。`-NonInteractive` で速ければ、これが怪しいです。https://learn.microsoft.com/en-us/powershell/scripting/dev-cross-plat/performance/startup-performance
- 網が届かない時に一回ごとに時間切れまで待ち、台本一つで約 50 秒増えることがある、という話があります（未確かめ）。https://www.opswat.com/docs/mdss/knowledge-base/slow--mdss-ps1--commands-on-windows
- **立ち上げの仕掛けの重さ：** 重い `$PROFILE` や多くの組み込み物でも遅くなります。手当ての案は、仕事の引数に `-NoProfile -NonInteractive` を付けることです。https://woshub.com/powershell-slow-startup/
- **電源の設定：** 「AC 電源の時だけ」の条件は、引き金の時に確かめられます。電池の時は走らないか、待つことになります。https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-r2-and-2008/cc721902(v=ws.10)
- 待ち（スリープ）の間に外した回は、「予定の開始を外したらすぐ走らせる」が無いと次の引き金まで走りません。あると、起きた時にまとめて走ります。https://learn.microsoft.com/en-us/answers/questions/5657944/scheduled-task-not-waking-computer
- 新しい待ちの型（モダン スタンバイ）では、予定や起こしの時計が効かない、という報告があります（未確かめ）。https://www.dell.com/community/Latitude/Wake-Timers-and-Task-Schedules-do-not-trigger-in-S0-Power-State/m-p/8310145
- **空き待ちの条件：** 空きの見張りは 15 分ごとで、空き待ちの設定があると引き金から待ちます。https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-r2-and-2008/cc721902(v=ws.10)
- **起動直後の混み：** 起動の直後や更新の間は、Defender などの裏の働きが重なります（上の記事と同じ一つの元で、未確かめ）。https://www.itechtics.com/antimalware-service-executable/
- 起動直後は 7 の仕事が入出力 Low・メモリ LOW のまま混みに並ぶので、遅れが膨らみやすいと見ています。ここは推定で、元はありません。

## 確かめ方の案（手元では何も変えていません）

1. 予定表の履歴で、引き金の時刻と実際の開始時刻、powershell が終わった時刻を比べます。遅いのが引き金から開始までか、開始から後かを分けます。
2. 遅れた回が、起動・待ちからの戻り・更新の直後に集まっているかを見ます。
3. ほかの手を試すなら、Priority の変更と `-NoProfile -NonInteractive` を一つずつ入れて比べます。Defender・電源の設定・予定表の手直しは、別の紙で許しが出てからにします。
