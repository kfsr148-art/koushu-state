# kekka 0068-yotei-yuusendo.md

2026-12-25 16:32 / machine: second

済み

**優先度 7 の時に下がる物**：CPU の優先度は「標準より下」（BELOW_NORMAL_PRIORITY_CLASS ／ THREAD_PRIORITY_BELOW_NORMAL）になります。入出力の優先度は IoPriorityLow、メモリの優先度は MEMORY_PRIORITY_LOW になり、三つとも下がります。ただし入出力とメモリが下がる事は、スキーマの頁の表一つにしか書いてありません（未確かめ）。 https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element

## 1. Priority（0〜10）の意味と既定の 7

- Priority の既定の値は 7 です。 https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-priority ／ https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element
- 7 は CPU の優先度では BELOW_NORMAL_PRIORITY_CLASS、スレッドの優先度では THREAD_PRIORITY_BELOW_NORMAL に当たります（上の二つの頁に同じ事が書いてあります）。 https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-priority
- 「7 と 8 は後ろで動く仕事（background）、4・5・6 は人の操作に応える仕事（interactive）に使う」と書いてあります（上の二つの頁に同じ事が書いてあります）。 https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-priority
- スキーマの頁の表では、7 は入出力が IoPriorityLow、メモリが MEMORY_PRIORITY_LOW です。8 はメモリが MEMORY_PRIORITY_VERY_LOW、4 は入出力が IoPriorityNormal、メモリが MEMORY_PRIORITY_NORMAL です。（未確かめ：入出力とメモリの列があるのはこの頁だけで、TaskSettings.Priority の頁には CPU とスレッドの列しかありません） https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element
- IoPriorityNormal は I/O 要求（IRP）の既定の段で、IoPriorityLow は「低い段」とだけ書いてあります。（未確かめ：これはドライバ向けの頁で、タスク スケジューラの事には触れていません） https://learn.microsoft.com/en-us/windows-hardware/drivers/ddi/wdm/ne-wdm-_io_priority_hint
- MEMORY_PRIORITY_NORMAL（5）はすべてのプロセスの既定で、LOW は 2 です。ほかの条件が同じなら、メモリの優先度が低いページから先に作業セットから外されます。（未確かめ） https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/ns-processthreadsapi-memory_priority_information

## 2. 優先度を 4〜6 に上げた時の効き目と、ほかを遅くするおそれ

- 表の上では、4 にすると CPU・入出力・メモリの三つとも「標準」に戻ります。（未確かめ：元はスキーマの頁の表だけです） https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element
- CPU の優先度を下げるだけでは後ろで動く仕事として足りず、CPU の優先度が最低（IDLE）のプロセスでもディスクとメモリを使うと、パソコン全体の応答を妨げる事がある、と書いてあります。（未確かめ） https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/nf-processthreadsapi-setpriorityclass
- 立ち上がりに 135〜434 秒かかる遅れが優先度を上げると縮む、とはどの頁にも書いてありませんでした（見つからず）。 https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-priority
- ほかを遅くするおそれとして書いてあるのは、4〜6 より上の段の事です。「標準より上」と「高」の段は、長く動くとほかのスレッドが CPU の時間をもらえなくなります。 https://learn.microsoft.com/en-us/windows/win32/procthread/scheduling-priorities
- 0（リアルタイム）は、マウス・キーボードの入力やディスクへの書き出しを受け持つシステムのスレッドを割り込んで止めるので、ほとんど使ってはいけない、と書いてあります。 https://learn.microsoft.com/en-us/windows/win32/procthread/scheduling-priorities ／ https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/nf-processthreadsapi-setpriorityclass
- 4〜6（標準）にした時に、ほかの働きが遅くなると書いた頁は見つかりませんでした（見つからず）。

## 3. 優先度を変える手と、管理者の手が要るか

- PowerShell では New-ScheduledTaskSettingsSet の -Priority に 0（いちばん高い）〜10（いちばん低い）の整数を渡します。説明文では既定は 7 ですが、同じ頁の引数の表では「既定 None」になっていて、頁の中で食い違っています。 https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasksettingsset
- Set-ScheduledTask にはタスクの定義を替える -Settings があります。ただ、-Settings を使う例は頁にありません。New-ScheduledTaskSettingsSet で作った設定を -Settings に渡すやり方は、引数の説明から推した物です（未確かめ）。 https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/set-scheduledtask
- 仕事が動いている最中でも定義は替えられますが、すでに動いている回には効きません（未確かめ）。 https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/set-scheduledtask
- XML で替える手は、schtasks /Create /XML で XML のファイルからタスクを作ります。/F は「同じ名のタスクがすでにあっても警告を出さずに作る」です（「上書き」という言葉は頁にありません。未確かめ）。 https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- PowerShell なら Register-ScheduledTask -Xml でも登録できます。-Force は「確かめを聞かずに行う」とだけ書いてあり、今あるタスクを置き換えるかどうかは書いてありません（未確かめ）。 https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/register-scheduledtask
- 管理者の手が要るかについて：既定では、タスクを作った人はそのタスクを読む・替える・消す・動かす事ができます。Users の組の人は、自分で作ったタスクだけを扱えます。管理者と SYSTEM はどのタスクでも扱えます。つまり、自分で作ったタスクなら管理者の手は要らない、と読めます（未確かめ）。 https://learn.microsoft.com/en-us/windows/win32/taskschd/security-contexts-for-running-tasks
- SYSTEM の権限で動くタスクを作れるのは管理者だけです（未確かめ）。 https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- タスクの「最上位の特権で実行する」の設定（RunLevel）は、タスクを動かす・消すのに要る権限を変えません（未確かめ）。 https://learn.microsoft.com/en-us/windows/win32/taskschd/security-contexts-for-running-tasks

## 4. 毎分起こす代わりに常駐させる時の勧め

- MultipleInstancesPolicy の既定は IgnoreNew で、「前の回がまだ動いていれば新しく起こさない」という決まりです。ほかに Parallel（並べて起こす）、Queue（前の回が終わってから起こす）、StopExisting（前の回を止めてから起こす）があります。 https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-multipleinstancespolicy-settingstype-element
- PowerShell の -MultipleInstances で選べるのは IgnoreNew・Parallel・Queue の三つだけで、StopExisting は載っていません。 https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasksettingsset
- 毎分起こすのをやめて常駐させる事そのものを Microsoft が勧めている頁は、読んだ範囲では見つかりませんでした（見つからず）。
- 常駐させる時に効いてきそうな ExecutionTimeLimit（一回あたりの動く時間の上限）は、今回は読んでいません（未確かめ）。

手元の物は何も書き替えておらず、ほかのファイルも置いていません。
