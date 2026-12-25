# kekka 0106-task-missed-start.md

2026-12-26 03:23 / machine: second

済み

# 0106 Windows の予定表で、起こし損ねた予定と重なった予定の扱い（結果）

learn.microsoft.com の頁を 15 枚読みました。命令は何も走らせておらず、書き込みもしていません。答えの元にした頁は番号ごとに下に並べます。網の向こうの頁は、手伝いの読み手に読ませて英語の原文を引かせました。

## 1. 「予定の開始を逃した時はすぐに走らせる」（StartWhenAvailable）
- **答え**: 予定の時刻を過ぎた後でも、いつでも走らせてよいという設定です。既定は False（切）です。遅れて始まる回は予定表の待ち行列に入り、少し待ってから走ります。この待ちの既定は 10 分です。この設定が効くのは、時刻で起こす予定のうち「終わりの日時がある物」か「限りなく繰り返す物」だけです。
- **逃した回を何回まとめて走らせるか**: 分からない（どの頁にも、1回だけか逃した回の全部かは書いてありません）。
- **眠り・止まっていた時との関係**: 分からない（この設定の頁は、眠りにも電源断にも触れていません）。近い設定として WakeToRun があり、「走らせる時刻に機械を起こす」設定です。起こした時に画面は消えたままのことがある、とも書いてあります。
- 元:
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-startwhenavailable
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-startwhenavailable-settingstype-element
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-waketorun
- 意味・既定 False・10 分の待ちは、二つ以上の頁で確かめました。WakeToRun の画面の話は元が一つなので未確かめです。

## 2. 前の回がまだ走っている時の四つの決め（MultipleInstances）
- **答え**:
  - **IgnoreNew**（既定）: 前の回が走っていれば、新しい回は始めません。
  - **Queue**: 前の回が全部終わってから、新しい回を始めます。
  - **Parallel**: 前の回が走っていても、新しい回を並べて始めます。
  - **StopExisting**: 前の回を止めてから、新しい回を始めます。
- 元:
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-multipleinstances
  - https://learn.microsoft.com/en-us/windows/win32/api/taskschd/ne-taskschd-task_instances_policy
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-multipleinstancespolicy-settingstype-element
- 四つの意味は二つ以上の頁で確かめました。「既定は IgnoreNew」は最後の頁にしか書いていないので、ここだけ未確かめです。

## 3. 「繰り返しの間隔」と「繰り返す長さ」を付けた予定が、眠りから戻った時
- **分かった事**:
  - 間隔（Interval）は「次に走らせるまでの間」で、1 分から 31 日まで付けられます。
  - 長さ（Duration）は「繰り返しを続ける長さ」で、付けなければ限りなく繰り返します。
  - StopAtDurationEnd は、長さが尽きた時に走っている回を止めるかどうかの設定です。
  - schtasks の /k を付けると、/et か /du の時刻にその手続きを止めます。付けなければ、その時刻の後は新しく始めませんが、走っている物も止めません。
- **眠りから戻った時に繰り返しがどう続くか**: 分からない（どの頁にも書いてありません。続くのか、逃した回を飛ばすのか、1回だけ走るのか、どれも書かれていません）。
- 元:
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/repetitionpattern-interval
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/repetitionpattern-duration
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/repetitionpattern-stopatdurationend
  - https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- 間隔・長さ・StopAtDurationEnd・/k は、どれも元が一つなので未確かめです。

## 4. 走らせる時間の上限（ExecutionTimeLimit）
- **既定の値**: 72 時間です。走り始めてから 72 時間で止められます。PT0S にすると、限りなく走らせられます。
- **上限に達した時に子の手続きまで止まるか**: 分からない（どの頁にも書いてありません）。止め方として書いてあるのは AllowHardTerminate だけで、「TerminateProcess で止めてよい」とあるだけです。子の手続きには触れていません。
- 元:
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-executiontimelimit
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-executiontimelimit-settingstype-element
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-settings-tasktype-element
- 72 時間は二つの頁で確かめました。PT0S も二つの頁で確かめました。AllowHardTerminate の話は元が一つなので未確かめです。

## 5. 「ユーザーがログオンしているかどうかにかかわらず実行する」にした時、画面に窓が出るか
- **分かった事**:
  - 「ログオンしている時だけ」（InteractiveToken）は、その人がもうログオンしている時に、その場の画面で走ります。
  - S4U について、一つの頁には「対話できない机（non-interactive desktop）で走る」とあります。ところが別の頁には「今ある対話の札を使う」とあり、二つの頁の書き方が食い違っています。
  - 知らせの窓（メッセージボックス）は、対話するログオンの種類の時に出る、と書いてあります。
  - schtasks の /np は「パスワードを残さず、対話なしでその人として走る」です。System で走らせた物は、人から見えず触れない、とあります。
- **「かかわらず実行する」（パスワードで走らせる）にした時に窓が出ないか**: 分からない（パスワードのログオンの頁は「パスワードは登録の時に渡す」とだけあり、窓が出るかどうかも、session 0 で走るかどうかも書いてありません）。
- 元:
  - https://learn.microsoft.com/en-us/windows/win32/api/taskschd/ne-taskschd-task_logon_type
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/principal-logontype
  - https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/security-contexts-for-running-tasks
- InteractiveToken の書き方は二つの頁で確かめました。S4U の「対話できない机」・知らせの窓・/np・System の話は、どれも元が一つなので未確かめです。

## まとめ
- 公式の頁ではっきりしたのは、StartWhenAvailable の意味（既定は切・遅れた回は 10 分待ってから走る）、重なった時の四つの決めと既定の IgnoreNew、走らせる時間の上限の既定 72 時間です。
- 公式の頁に書いていなかったのは、次の四つです。
  - 逃した回を何回走らせるか
  - 眠りから戻った後に繰り返しがどう続くか
  - 子の手続きまで止まるか
  - 「かかわらず実行する」にした時に窓が出るか
- 書いていない四つを確かめるには、この機械で試すしかありません。ただ、この紙は読むだけの紙なので試していません。
