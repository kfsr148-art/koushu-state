# kekka 0136-ps2-scheduled-task-state-read.md

2026-12-26 09:32 / machine: second

済み

**PowerShell 2.0 で一番手堅い読み方：** COM の `Schedule.Service` を開き、`Connect()` → `GetFolder("\")` → `GetTask("名")` とたどって、`.State` の数（4 なら走っている）を読みます。文字ではなく数を比べるので、Windows の言葉に左右されません。

---

## 1. PowerShell 2.0 には Get-ScheduledTask が無いこと、schtasks で読む形

**答え：**
- Get-ScheduledTask は ScheduledTasks という部品に入っています。この部品は PowerShell 3.0 以上で、しかも Windows 8 / Server 2012 以降にしか付いていません。Windows 7 では PowerShell を 4 に上げても使えません（「認識されない」と出ます）。代わりの手として、広く読まれている頁は schtasks.exe か COM の `Schedule.Service` を勧めています。
  - なお Microsoft の Get-ScheduledTask の頁そのものには、OS の条件は書かれていませんでした。この条件は Microsoft の外の頁で確かめたものです。
- `schtasks /query /tn 名 /fo csv /v` の形は公式の頁で確かめました。`/fo` は TABLE・LIST・CSV が選べます。`/v` は細かい項目を足すもので、LIST か CSV と一緒に使います。`/nh` は見出しの行を消すもので、TABLE か CSV と一緒に使います。
- 気をつける点：
  - 古い頁に、無効にした仕事で「状態」の値が別の列にずれて出た例があります。
  - Vista / 2008 以降では、仕事の入れ物（フォルダ）ごとに見出しの行が何度も出ます。
- **列の見出しが言葉で変わること（英語は「Status」、日本語は「状態」、値も「Running」と「実行中」、「Ready」と「準備完了」）：未確かめ。** 公式の頁には列の名も言葉の違いも書かれていません。はっきり書いた頁も見つかりませんでした。英語の見出しを決め打ちで比べる例の頁（netwrix）はあるので、壊れやすいのは確かだと思いますが、これは私の推しはかりです。

**元の URL：**
- https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-query
- https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/get-scheduledtask
- https://petri.com/manage-scheduled-tasks-windows-8-windows-server-2012-powershell-part-1/
- https://devblogs.microsoft.com/scripting/windows-8-1-and-the-land-of-forgotten-modules-part-5/
- https://kiwix.lema.org/stackoverflow.com_en_all_2023-11/questions/26658249/powershell-4-get-scheduledtask-and-windows
- https://itprotoday.com/powershell/how-to-use-powershell-to-report-on-scheduled-tasks
- https://preferisco.blogspot.com/2012/01/
- https://netwrix.com/en/resources/guides/how-to-get-list-of-scheduled-tasks-on-windows/

## 2. COM の Schedule.Service で State を読む形と、0〜4 の意味

**答え：**
- 形は次の通りです（書き方を並べるだけで、走らせてはいません）。
  ```powershell
  $s = New-Object -ComObject Schedule.Service
  $s.Connect()
  $t = $s.GetFolder("\").GetTask("名")
  $t.State
  ```
- `Connect()` に使う人を指定しないと、今の人の資格で繋がります。
- `GetFolder` に渡す一番上の場所は `\` です。「今いる場所」を `.` で指すことはできません。
- `RegisteredTask.State` は、登録された仕事の今の状態を数で返します。数の意味は次の通りです。

| 数 | 名 | 意味 |
|---|---|---|
| 0 | TASK_STATE_UNKNOWN | 状態が分からない |
| 1 | TASK_STATE_DISABLED | 無効にされていて、待っている物も走っている物も無い |
| 2 | TASK_STATE_QUEUED | 走るのを待っている物がある |
| 3 | TASK_STATE_READY | いつでも走れるが、待っている物も走っている物も無い |
| 4 | TASK_STATE_RUNNING | 一つ以上が走っている |

- 別の手として `GetRunningTasks(0)` もあります。0 だと隠した仕事を除いて、今走っている物を集めて返します。1 を渡すと隠した仕事も含みます。ただし返すのは、今の人の資格と同じかそれより低い資格で走っている物だけです。

**元の URL：**
- https://learn.microsoft.com/en-us/windows/win32/api/taskschd/ne-taskschd-task_state
- https://learn.microsoft.com/en-us/windows/win32/taskschd/registeredtask-state
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskfolder-gettask
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskservice-connect
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskservice-getrunningtasks

## 3. 言葉の違いに左右されず、管理者でなくても読めるのはどちらか

**答え：**
- **言葉の違いに強いのは 2（COM）です。** State は数で返るので、どの言葉の Windows でも同じ比べ方で済みます。1 は見出しと値が文字で出るので、言葉によって変わる恐れがあります（1 に書いた通り未確かめです）。
- **管理者でなくても読めるかは、1 と 2 のどちらが上ということはありません。** どちらも同じ予定表の仕組みに尋ねるので、読めるかどうかは仕事ごとの錠の決まり（セキュリティ記述子）で決まる、と私は考えています（推しはかりです）。
  - Microsoft の頁には「普通の人は、別の人が作った仕事を見たり扱ったりできない」「仕事を作った人は、読む・直す・消す・走らせるができる」とあります。
  - つまり、自分で作った仕事なら管理者でなくても読める見込みが高いです。システムの仕事や別の人の仕事は、読めずに断られることがあります。
  - 断られた時は `Connect` の段で 0x80070005（アクセス拒否）が出る、という報告が掲示板にあります。公式の Connect の頁にも、この数は「繋ぐのを断られた」として載っています。
  - 「初めの決まりでは、管理者は何でもでき、仕事の持ち主は読める」という話は、Python のメーリングリストの一つの返事だけが元なので未確かめです。
- まとめると、2 の方が手堅いです。管理者でなくても読めるかは、どちらの手を使っても仕事の持ち主しだいです。

**元の URL：**
- https://learn.microsoft.com/en-us/windows/win32/TaskSchd/security-contexts-for-running-tasks
- https://learn.microsoft.com/en-us/troubleshoot/windows-server/system-management-components/troubleshooting-task-scheduler-access-denied-error
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskservice-connect
- https://www.python.org/pipermail/python-win32/2021-January/014446.html （未確かめ・一つだけ）

## 4. 「走っていない」と読んだ直後に別の物が走り出す隙を狭める手

**答え：** 「読んでから動く」の間はどうしても空くので、よく使われるのは「錠を取れた方だけが動く」という形です。どれか一つ、できれば a か b を使うのが確かです。
- **a. 予定表そのものの決まり：** 仕事の設定 `MultipleInstances` を `2`（TASK_INSTANCES_IGNORE_NEW）にすると、すでに走っている時は新しく走り出しません。ほかの値は、0 が並べて走らせる、1 が前のが終わってから走らせる、3 が前のを止めてから走らせる、です。これは予定表から起こした時だけに効きます。手で直に走らせた物は止められません。また設定を変えることになるので、この紙では「こういう手がある」と書くだけにします。
- **b. 名前付きミューテックス：** .NET の `System.Threading.Mutex` に名前を付けて作り、取れた物だけが動きます。名前付きの物は OS 全体から見えて、ほかのプロセスとの順番合わせに使えます。名前の頭に `Global\` を付けると、ログインしている全ての人の間で効きます。付けないと `Local\` 扱いになります。プロセスが落ちると錠は自然に外れるので、錠が残りっぱなしになりません。
- **c. 錠のファイル：** `[System.IO.File]::Open(パス, 'CreateNew')` で錠のファイルを作ります。`CreateNew` は、ファイルがすでにあれば IOException を出して失敗するので、作れた物だけが動くようにできます。`FileShare.None` で開いたままにしておく形もありますが、こちらは元の頁で確かめていません。弱いところは、落ちた時に古い錠のファイルが残ることです。日時を見て古い物を片付ける手を足すのが普通ですが、これは確かめた元がありません。
- 「State を読んでから錠を取る」順ではなく、「錠を取ってから State を確かめる（または State を見ずに錠だけで決める）」順にすると、隙が無くなります。これは私の考えで、元の頁はありません。

**元の URL：**
- https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-multipleinstances
- https://learn.microsoft.com/en-us/dotnet/api/system.threading.mutex
- https://learn.microsoft.com/en-us/dotnet/api/system.io.filemode

---

## 分からない物
- **schtasks の CSV の列の名と値の文字が、言葉ごとに何になるか：** 分かりません。公式にも、読んだ広い頁にも一覧が無く、手元で走らせることもしない決まりのためです。
- **管理者でない人が読める仕事の範囲の公式の一覧：** 分かりません。Microsoft の「Task Security」の頁は 404 で開けませんでした。

この紙は読むだけの紙なので、手元では何も変えず、何も走らせず、ほかのファイルも置いていません。
