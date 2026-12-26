# kekka 0149-windows-task-scheduler-last-result-codes.md

2026-12-26 11:42 / machine: second

済み

**入れ替えの後に、新しい台本が本当に走れたかを結果の番号で見る一番手堅い形：** 手で一回起こし、`LastRunTime` が起こした時刻より新しくなったことと `LastTaskResult` を両方見る。その上で、操作ログ（TaskScheduler/Operational）に 100（始まり）と 201（終わり、終わりの番号つき）が組で出ているかを確かめる。番号だけを見ると、前の回の値が残っているのか、今回の値なのかを見分けられない。

手元では何も変えず、何も走らせていません。網の頁を読んだだけです。

---

## 1. LastTaskResult のよく出る値

| 値 | 答え | 元 |
|---|---|---|
| 0 | 成功。台本の終わりの番号が 0 だったという意味（下の 2 を参照）。定数の表に「0 は成功」という独立の行は無い | 公式の PowerShell の頁（下の 2 の URL） |
| 0x41301 | SCHED_S_TASK_RUNNING「The task is currently running.」今走っている最中 | https://learn.microsoft.com/en-us/windows/win32/taskschd/task-scheduler-error-and-success-constants |
| 0x41303 | SCHED_S_TASK_HAS_NOT_RUN「The task has not yet run.」登録の後に一度も走っていない | 同上 |
| 0x8004131F | SCHED_E_ALREADY_RUNNING「An instance of this task is already running.」既に一つ走っている | 同上 |
| 0x800710E0 | Win32 の 4320 ERROR_REQUEST_REFUSED「The operator or administrator has refused the request.」予定表の定数の表には載っていない。広く読まれている頁では、権限・電池や眠り・前の回がまだ走っている時に出る、と書かれている。ただし予定表の場面でどう使われるかについて、公式の説明は無い | https://learn.microsoft.com/en-us/windows/win32/debug/system-error-codes--4000-5999- ／ https://learn.microsoft.com/en-us/answers/questions/2634371/task-scheduler-the-operator-or-administrator-has-r ／ https://appuals.com/fix-operator-administrator-refused-request-error-0x800710e0/ ／ https://windows-hexerror.linestarve.com/q/so36281197-the-operator-or-administrator-has-refused-the-request-task-scheduler |
| 0xC000013A | NTSTATUS の STATUS_CONTROL_C_EXIT「The application terminated as a result of a CTRL+C.」Ctrl+C か、それに当たる止め方で終わった。予定表の定数の表には載っていない。予定表の場面で何が起きるとこの値になるかは**未確かめ**（元が一つだけ） | https://learn.microsoft.com/en-us/openspecs/windows_protocols/ms-erref/596a1078-e883-4972-9bbc-49e60bebca55 |

関わりのある値：
- 0x41306 SCHED_S_TASK_TERMINATED「The last run of the task was terminated by the user.」（定数の頁）
- 0x41325 SCHED_S_TASK_QUEUED「The Task Scheduler service has asked the task to run.」（定数の頁）

## 2. `exit 3` で終わると LastTaskResult が 3 になるか、-File で番号が届く条件

- **-File で起こした時（powershell.exe 5.1・pwsh 7 とも）：** 公式の頁にはこう書かれている。「When the script file terminates with an `exit` command, the process exit code is set to the numeric argument used with the `exit` command.」普通に終われば 0、台本を止める誤り（throw など）なら 1 になる。**Ctrl+C で途中で止めた時は、-File では 0 になる**。
  - 5.1: https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_powershell_exe?view=powershell-5.1
  - 7: https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_pwsh?view=powershell-7.6
- **-Command で起こした時：** 終わりの番号は 0 か 1 だけになる。`exit 3` も 1 に変わる。番号を残したい時は、公式の頁の通り `exit $LASTEXITCODE` を足す（同じ頁）。
- **予定表まで届くか：** LastTaskResult は「the results that were returned the last time the registered task was run」（https://learn.microsoft.com/en-us/windows/win32/taskschd/registeredtask-lasttaskresult ）。
  - 動きの「プログラム」が powershell.exe そのもので、引数が -File の時は、`exit 3` が 3（0x3）として出る、というのが広く読まれている頁の報告。
  - 終わりの番号 1 が 0x1 と出る例と、ログ 201 に 2147942401（= 0x80070001）と出る例が報告されている（https://learn.microsoft.com/en-us/answers/questions/1143663/getting-powershell-return-code-2147942401 ）。
  - 別の古い版では、一覧に 0x80070001 の形で出た、という報告もある（https://www.zabbix.com/forum/zabbix-help/355522-return-code-of-scheduled-task-prefixed-with-0x8007000-in-list-view ）。
  - 「3 がそのまま 3 で出る」と書いた公式の頁は見つからなかったので、**未確かめ**。
  - 間に cmd /c などを挟んだ時に番号がどう変わるかは、**分からない**（その形を書いた頁を読んでいない）。

## 3. IgnoreNew で飛ばした回が結果に残るか

- **IgnoreNew の働き：** 「Does not start a new instance if an existing instance of the task is running.」（既定の設定）
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-multipleinstances
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-multipleinstancespolicytype-simpletype
- **飛ばした回はログに残る：** ログ 322 NEW_INSTANCE_IGNORED「Task Scheduler did not launch task "%1" because instance "%2" of the same task is already running.」原因の一つとして「configured to ignore or queue a new task instance」が挙がっている（https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-R2-and-2008/dd315618(v=ws.10) ）。
- **LastTaskResult が書き換わるか：** **分からない**。公式の頁には書いていない。322 と 0x800710E0 を一緒に挙げた質問は一つあるが、答えは付いておらず、その質問の設定は IgnoreNew ではなく StopExisting だった（https://learn.microsoft.com/en-us/answers/questions/1329194/launch-request-ignored-instance-already-running-wi ）。

## 4. 番号だけで「走ったが失敗」と「走らなかった」を見分ける、よく使われる手

- **番号の形で分ける（広く読まれている頁の慣習で、公式の見分け方の表は無い）：**
  - 0x4130x・0x8004xxxx の型は予定表そのものの状態や誤り。走らなかった側に寄る。
  - 0x8007xxxx の型は Win32 の誤り。走らせる前の失敗（権限や場所など）が多い。
  - 小さな数（0x1・0x3 など）は、台本の終わりの番号。走ったが失敗した側。
- **番号だけでは足りない：** 公式の手引きは「Status 欄と History 欄を見よ」としている（https://learn.microsoft.com/en-us/troubleshoot/windows-server/system-management-components/troubleshoot-scheduled-tasks-not-running ）。よく使われる組み合わせは次の通り。
  - LastRunTime が新しくなったか。新しくなっていなければ走っていない。
  - ログ 100（JOB_START）と 200（ACTION_START）があれば走った。201・102 は終わり。322 なら飛ばされた（ログの番号の一覧は https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-R2-and-2008/dd315533(v=ws.10) ）。
  - 公式の頁では 201 の文に終わりの番号は含まれていない。ただ質問の頁では、実機で「with return code …」と出た例が報告されている。
  - 一覧の値とログの値が食い違った、という報告もある（上の zabbix の頁）。
- **ログ 103 の意味：** **分からない**。頁を見つけられなかった。

Sources:
- [Task Scheduler Error and Success Constants](https://learn.microsoft.com/en-us/windows/win32/taskschd/task-scheduler-error-and-success-constants)
- [System Error Codes 4000-5999](https://learn.microsoft.com/en-us/windows/win32/debug/system-error-codes--4000-5999-)
- [NTSTATUS Values](https://learn.microsoft.com/en-us/openspecs/windows_protocols/ms-erref/596a1078-e883-4972-9bbc-49e60bebca55)
- [about_PowerShell_exe (5.1)](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_powershell_exe?view=powershell-5.1)
- [about_Pwsh (7)](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_pwsh?view=powershell-7.6)
- [TaskSettings.MultipleInstances](https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-multipleinstances)
- [MultipleInstancesPolicyType](https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-multipleinstancespolicytype-simpletype)
- [RegisteredTask.LastTaskResult](https://learn.microsoft.com/en-us/windows/win32/taskschd/registeredtask-lasttaskresult)
- [Event ID 322](https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-R2-and-2008/dd315618(v=ws.10))
- [Task Scheduler events index](https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-R2-and-2008/dd315533(v=ws.10))
- [Troubleshoot scheduled tasks not running](https://learn.microsoft.com/en-us/troubleshoot/windows-server/system-management-components/troubleshoot-scheduled-tasks-not-running)
- [Q&A 1329194](https://learn.microsoft.com/en-us/answers/questions/1329194/launch-request-ignored-instance-already-running-wi)
- [Q&A 1143663](https://learn.microsoft.com/en-us/answers/questions/1143663/getting-powershell-return-code-2147942401)
- [Q&A 2634371](https://learn.microsoft.com/en-us/answers/questions/2634371/task-scheduler-the-operator-or-administrator-has-r)
- [appuals 0x800710E0](https://appuals.com/fix-operator-administrator-refused-request-error-0x800710e0/)
- [linestarve 0x800710E0](https://windows-hexerror.linestarve.com/q/so36281197-the-operator-or-administrator-has-refused-the-request-task-scheduler)
- [zabbix forum](https://www.zabbix.com/forum/zabbix-help/355522-return-code-of-scheduled-task-prefixed-with-0x8007000-in-list-view)
