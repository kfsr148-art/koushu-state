# kekka 0977-task-scheduler-ignorenew-repeat.md

2026-12-26 20:07 / machine: second

済み

取り違えやすい所を一つ：**「繰り返しの長さ（RepetitionDuration）」は「いつまで新しく起こし続けるか」の長さで、走っている一回を止める長さではない。走っている一回を止めるのは「止めるまでの長さ（ExecutionTimeLimit、既定は72時間）」と、長さの終わりに止める印（StopAtDurationEnd）の二つ。**

---

## 1. 同じ仕事が既に走っている時の四つの決め

**答え**
| 決め（XML／PowerShell の名） | 数 | すること |
|---|---|---|
| IgnoreNew | 2 | 前の回が走っている間は、新しい回を始めない（その回は飛ばす） |
| Parallel | 0 | 前の回が走っていても、新しい回をすぐ並べて始める |
| Queue | 1 | 新しい回を待たせ、前の回が全部終わってから始める |
| StopExisting | 3 | 走っている前の回を止めてから、新しい回を始める |

- 公式の XML の頁には「IgnoreNew: Default.」とあり、何も決めなければ IgnoreNew になる。
- PowerShell の New-ScheduledTaskSettingsSet の頁は、受け付ける値を **Parallel・Queue・IgnoreNew の三つだけ**挙げていて、StopExisting は載っていない（4 を見る）。

**元の URL**
- https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-multipleinstances
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-multipleinstancespolicy-settingstype-element
- https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasksettingsset

---

## 2. 繰り返しの間隔と繰り返しの長さ

**答え**
- **間隔（Interval）**：仕事を起こし直すまでの間。最短1分、最長31日。書き方は `PT5M`・`PT1H` など。
- **長さ（Duration）**：繰り返しを続ける時間。最短1分。長さを入れる時は間隔も入れなければならない。
- **長さを入れない＝無期限**：公式に「長さを入れなければ、繰り返しはいつまでも続く」とある。
- **日数などを入れた時**：引き金が働いた時から数えて、その長さが過ぎると新しい回はもう起こさない。公式の例は「長さ60分・間隔25分」で、起こすのは引き金の時・25分後・50分後の三回。
- **長さが切れた時に走っている回**：StopAtDurationEnd で決まる。
  - true の時：最後の回が60分の時点でまだ走っていれば止める。
  - false の時：最後の回は長さに関わらず最後まで走る。
  - 何も決めない時の値は、読んだ頁には書いてなかった（**未確かめ**）。

**元の URL**
- https://learn.microsoft.com/en-us/windows/win32/taskschd/repetitionpattern-duration
- https://learn.microsoft.com/en-us/windows/win32/taskschd/repetitionpattern-interval
- https://learn.microsoft.com/en-us/windows/win32/taskschd/repeating-a-task
- https://learn.microsoft.com/en-us/windows/win32/taskschd/repetitionpattern-stopatdurationend
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-stopatdurationend-repetitiontype-element

---

## 3. ExecutionTimeLimit と繰り返しの長さの取り違え（よく書かれている落とし穴）

**答え**
- **落とし穴その一**：繰り返しを「無期限」にしても、一回ごとの仕事は ExecutionTimeLimit で止まる。既定は「走り出してから72時間（3日）で止める」。いつまでも止めたくない時は `PT0S` にする（公式に「PT0S ならいつまでも走れる」とある）。PowerShell の頁の例6でも、値を入れなければ既定の3日になると書いてある。
- **落とし穴その二**：止めるまでの長さは二つの所にある。
  - 設定の側（Settings の ExecutionTimeLimit）
  - 引き金の側（Trigger の ExecutionTimeLimit）：その引き金で起きた回の上限
  
  引き金の側の既定の値は、頁に書いてなかった（**未確かめ**）。
- **落とし穴その三**：繰り返しの長さを日数で入れて StopAtDurationEnd を true にすると、長く走る回は止めるまでの長さより前に、繰り返しの長さの終わりで切られる。
- **落とし穴その四（三つ目と同じ元からの言い伝え）**：設定は4時間なのに約10分で止まるという報告がある。原因ははっきりしないまま終わっていて、決まった答えはない。この件は元が一つだけなので**未確かめ**。

**元の URL**
- https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-executiontimelimit
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-executiontimelimit-settingstype-element
- https://learn.microsoft.com/en-us/windows/win32/taskschd/trigger-executiontimelimit
- https://learn.microsoft.com/en-us/windows/win32/taskschd/repeating-a-task
- https://learn.microsoft.com/en-us/answers/questions/694655/windows-server-2016-scheduled-task-run-time-limita.html （その四の元・一つだけ）

---

## 4. PowerShell で書く時の名前と値の対応（Windows 10）

**答え**
| したい事 | PowerShell | タスクの XML |
|---|---|---|
| 間隔 | `New-ScheduledTaskTrigger -Once -At <時刻> -RepetitionInterval (New-TimeSpan -Minutes 5)` | `Repetition/Interval` = `PT5M` |
| 繰り返しの長さ（日数） | `-RepetitionDuration (New-TimeSpan -Days 1)` | `Repetition/Duration` = `P1D` |
| 繰り返しの長さ（無期限） | 下の注を見る | Duration を書かない |
| 走っている時の決め | `New-ScheduledTaskSettingsSet -MultipleInstances IgnoreNew`（ほかに `Parallel`・`Queue`） | `MultipleInstancesPolicy` |
| 止めるまでの長さ | `New-ScheduledTaskSettingsSet -ExecutionTimeLimit (New-TimeSpan -Hours 2)` | `ExecutionTimeLimit` = `PT2H` |

- **繰り返しを書ける引き金**：公式の頁の書き方の表では、-RepetitionInterval と -RepetitionDuration は **-Once の組だけ**にある。-Daily と -Weekly では、そのままでは書けない。
- **無期限の注**：`-RepetitionDuration ([TimeSpan]::MaxValue)` は XML で `P99999999DT23H59M59S` になる。Windows Server 2016 では「値の形が違うか範囲の外」という誤りになったという報告がある。
  - Windows 10 も同じ Server 2016 の頃の作りなので同じになりうるが、Windows 10 の上で同じ誤りを確かめた元は無い（**未確かめ**）。
  - 同じ頁の書き込みでは、XML の日数は4桁までなので `(Get-Date).AddDays(9999)` までの長さにする回り道が出ていて、「Windows 10 と Server 2019 で動いた」とある（元が一つだけなので**未確かめ**）。
  - 古い Server 2012 では、-RepetitionDuration を抜くと「間隔と長さは一緒に書くこと」という誤りになる、とも書かれている。
- **StopExisting**：New-ScheduledTaskSettingsSet の値の並びに無く、そのままでは渡せない。
  - DSC の作り手の課題にも「元の値の並びに無いので別の扱いが要る」と書かれている。
  - よく出る回り道は、作った後のタスクの値を 3 に書き換えてから登録し直す、またはタスクの XML に `StopExisting` と書いて取り込む、というもの。ただし手順まで書いた元は見つからなかった（**未確かめ**）。
- **止めるまでの長さを無しにする**：`[TimeSpan]::Zero` を渡すと `PT0S` になる、という対応を書いた元は開けなかった（その頁は名前が引けず読めなかった）。**未確かめ**。

**元の URL**
- https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasktrigger
- https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasksettingsset
- https://learn.microsoft.com/en-us/answers/questions/145419/powershell-new-scheduledtasktrigger-cmdlet-with-in
- https://github.com/dsccommunity/ComputerManagementDsc/issues/339

---

その他：
- tsugi.md は仕事の所には見つからず、中身は読めていない。そのため、紙に書かれた決まりの範囲で進めた。
- 手元では何も変えていない。命令は一つも走らせず、増やしたファイルも無い。
- forums.powershell.org の二つの頁は名前が引けず、読めなかった。
