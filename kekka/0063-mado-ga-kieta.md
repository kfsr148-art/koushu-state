# kekka 0063-mado-ga-kieta.md

2026-12-25 15:22 / machine: second

済み

# 0063 窓が×で閉じられた・中の働きだけ落ちた時に、外から気づいて起こし直す公式の道（読むだけ）

手元の物は何も書き替えず、何も入れていません。読んだのは Microsoft Learn の頁 8 枚です。sc failure の頁は 404 で読めませんでした。

## 今の毎分の数えに足すと確かになる物（二つまで）
1. 毎分の仕事に「すでに動いている時は新しく起こさない」（IgnoreNew）を明示しておくと、数えと重なって二重に起きるのを防げます。この決まりは公式に書いてありますが、何も指定しない時にどれになるかは頁に書いてありませんでした。 https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-multipleinstances
2. 「失敗した時に再起動する」（RestartCount と RestartInterval）を足すと、毎分の起動そのものがしくじった時に、Task Scheduler が自分で起こし直します。ただし、中の道具が落ちて終わった時にもこれが効くのかは頁に書いてありません。なので、落ちたことに気づくのは今の毎分の数えに任せたままにしてください（未確かめ）。 https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-restartcount

## 1. タスク スケジューラ
- RestartCount は「Task Scheduler が仕事の起こし直しを試みる回数」です。上限の数は書いてありません。 https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-restartcount
- RestartInterval（起こし直しの間）は最短 1 分、最長 31 日で、書き方は「PT5M」のような形です。 https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-restartinterval
- RestartInterval を決めた時は、RestartCount も必ず決めなければなりません。 https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-restartinterval
- 中の働きが 0 以外の終わりの番号で終わった時に起こし直しが効くのか、起動にしくじった時だけなのかは、二つの頁のどちらにも書いてありません（未確かめ）。 https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-restartcount
- 二重起動の決まりは次の四つです。この中に、何も指定しない時の決まりは書いてありません。 https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-multipleinstances
  - Parallel：動いている物と並べて起こす
  - Queue：前の物が終わってから起こす
  - IgnoreNew：動いている物があれば新しく起こさない
  - StopExisting：今の物を止めてから起こす
- ログオンしたままの窓に出すには、ログオンの形を「対話のしるし」（TASK_LOGON_INTERACTIVE_TOKEN）にします。人がすでにログオンしていることが条件で、仕事は今ある対話の場でだけ動きます。 https://learn.microsoft.com/en-us/windows/win32/taskschd/principal-logontype
- 同じ頁には「知らせの箱は、対話のログオンの形の時に出る」とあります。黒い窓が目に見えて出るかどうかはどこにも書いてありません（未確かめ）。 https://learn.microsoft.com/en-us/windows/win32/taskschd/principal-logontype
- 仕事を動かす身分の頁には、目に見える窓の話はありませんでした。 https://learn.microsoft.com/en-us/windows/win32/taskschd/security-contexts-for-running-tasks

## 2. 窓が×で閉じられた時の知らせ（CTRL_CLOSE_EVENT）
- ×で閉じた時と、タスク マネージャーの「タスクの終了」で閉じた時は、その窓につながる働き全部に CTRL_CLOSE_EVENT が届きます。 https://learn.microsoft.com/en-us/windows/console/handlerroutine
- 猶予は SPI_GETHUNGAPPTIMEOUT の値で、5000ms（5 秒）です。CTRL+C と CTRL+BREAK には猶予の切れ目がありません。 https://learn.microsoft.com/en-us/windows/console/handlerroutine
- 受け手が TRUE を返しても FALSE を返しても、最後に働きは終わらされます。止めることはできず、片付けに使えるのは 5 秒の間だけです。 https://learn.microsoft.com/en-us/windows/console/handlerroutine
- この知らせは、窓を閉じた時のほかに、ログオフと電源を切る時にも出ます。 https://learn.microsoft.com/en-us/windows/console/setconsolectrlhandler
- 受け手の決まり（SetConsoleCtrlHandler）は、組み立てた道具か PowerShell から呼ぶ物です。cmd の台本には、この知らせを受けて何かする書き方が見当たりません。これは私の推しで、頁にはその事は書いてありません（未確かめ）。なので、5 秒の間に何かするより、外の見張りが「いなくなった」ことに気づく方が確かです。 https://learn.microsoft.com/en-us/windows/console/setconsolectrlhandler

## 3. 落ちたら起こし直す見張りの形（一つまで）
- 公式に書いてあるのは、互いに見張り合う形ではなく、Windows のサービスの「失敗時の動き」です。サービスが SERVICE_STOPPED を知らせずに終わると「失敗」と数えられ、N 回目の失敗では決めた並びの N 番目の動きをします。並びより回数が多くなると、最後の動きを繰り返します。失敗の数は dwResetPeriod の秒が過ぎると 0 に戻ります。ただし、サービスは対話の窓には出ないので、この黒い窓の道具には合いません。互いに見張り合う形そのものは公式の頁で見つけられませんでした（未確かめ）。 https://learn.microsoft.com/en-us/windows/win32/api/winsvc/ns-winsvc-service_failure_actionsa
- 「起こし直す」動きの名前（SC_ACTION）の頁と、sc failure の頁（404 で読めず）は読めていないので、名前は確かめていません（未確かめ）。 https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/sc-failure
