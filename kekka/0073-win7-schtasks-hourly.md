# kekka 0073-win7-schtasks-hourly.md

2026-12-25 19:23 / machine: second

済み

Windows 7 で一番落ちやすい所：schtasks の旗では「電池の時」と「走り損ねた回」の設定を変えられません。そのまま作ると電池の時に始まらない既定（DisallowStartIfOnBatteries＝true）が残り、一時間ごとの回が何も言わずに飛ばされます。これを変えるには XML か COM を使うしかありません。 https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-settingstype-complextype

## 1. 一時間おきの作り方と旗の決まり
- `/sc hourly` の `/mo` は 1〜23（時間）で、既定は 1 です。 https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- `/sc minute` の `/mo` は 1〜1439（分）です。`/mo 60` なら一時間おきの数として受け付けられます。 https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- `/sc hourly` と `/sc minute /mo 60` の動きが違うと書いた頁は見つかりませんでした。どちらも一時間に一度走ると読めます。公式の例は `/sc hourly` だけです。（未確かめ・比べた元なし） https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- `/ri`（繰り返しの間）は MINUTE と HOURLY には使えません。`/du`・`/et`・`/k` は MINUTE と HOURLY だけで使えます。`/du` を付けなければ終わりの時間はありません。 https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- `/rl` に書けるのは LIMITED か HIGHEST で、既定は LIMITED です。 https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-change
- `/ru SYSTEM` は合言葉が要らず、`/rp` は書きません。ただし SYSTEM は画面に出る形で入る権利を持ちません。 https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- `/f` は同じ名の予定が既にあっても、警告を出さずに作り直します。 https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- 公式の頁には、`/rl`・`/xml`・`/it` などが Windows のどの版から使えるかの注記がありません。版の注記は「Vista より前の形の `/v1` は `/xml` と一緒に使えない」だけです。Windows 7 で `/rl` が使えることは、手元の `schtasks /create /?` で見るしかありません。（未確かめ） https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- Windows 7 の PowerShell 2.0 には `Register-ScheduledTask`（ScheduledTasks の組）がありません。これは Windows 8／PowerShell 3.0 からで、Windows 7 には戻して入れられていません。代わりは schtasks の `/xml` か Schedule.Service（COM）です。 https://woshub.com/how-to-create-scheduled-task-using-powershell/ ・ https://learn.microsoft.com/powershell/module/scheduledtasks

## 2. 眠りの後に走らなかった回を走らせる（StartWhenAvailable）
- schtasks の create にも change にも StartWhenAvailable の旗はありません。 https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-change
- StartWhenAvailable は「決めた時刻を過ぎた後、いつでも始めてよい」という意味の真偽の値です。既定は false で、時刻で決めた予定にだけ効きます。 https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-startwhenavailable-settingstype-element
- XML では `<Settings>` の中に `<StartWhenAvailable>true</StartWhenAvailable>` と書きます。 https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-startwhenavailable-settingstype-element
- `<Settings>` の中の要素は xs:all で決められていて、並びの順は問われません。 https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-settingstype-complextype
- Windows 7 での入れ方は次の通りです。まず `schtasks /query /tn 名 /xml` で XML を書き出します。`<Settings>` を書き足します。最後に `schtasks /create /tn 名 /xml ファイル /f` で入れ直します。 https://woshub.com/how-to-create-scheduled-task-using-powershell/ ・ https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- 書き出した XML は UTF-16 で、その形のまま戻す方が安全という話があります。公式の元は見つかっていません。（未確かめ） https://woshub.com/how-to-create-scheduled-task-using-powershell/
- 走り損ねた回は、既定では 10 分待ってから始まります。 https://technet.microsoft.com/en-us/library/cc722178
- 逆の不具合もあります。Windows 7 SP1 では、この設定を外していても眠りから戻った後に走ってしまうことがあり、修正の差分が出ています。 https://support.microsoft.com/kb/2698800
- 機械が止まっていて走り損ねた回が、起動した後に走らない不具合の記事もあります。 https://learn.microsoft.com/en-us/troubleshoot/windows-server/system-management-components/scheduled-task-not-run-upon-reboot-machine-off

## 3. `-WindowStyle Hidden` でも窓が一瞬出る話と、出さない手
- `-WindowStyle Hidden` は PowerShell が立ち上がった後に効きます。そのため窓は一度できてから消え、一瞬見えます。 https://learn.microsoft.com/en-us/answers/questions/1655199/powershell-exe-windowstyle-hidden-seems-to-be-brok ・ https://github.com/PowerShell/PowerShell/issues/3028
- 「`-WindowStyle Hidden` を最初の引数にすると、ましになる」という言い分があります。ただし一瞬出るのは残ったと書かれています。（未確かめ・掲示板一つ） https://techcommunity.microsoft.com/discussions/windowspowershell/scheduled-task/1734390
- wscript で包み、`WScript.Shell` の `Run(…, 0)` で powershell を見えない形で呼べば窓は出ない、という言い分が広く書かれています。 https://weblogs.asp.net/sweinstein/scheduling-powershell-tasks-without-a-console-window ・ https://techcommunity.microsoft.com/discussions/windowspowershell/scheduled-task/1734390
- 「ログオンしているかどうかにかかわらず実行」や SYSTEM で走らせる予定は、セッション 0（画面と分かれた場所）で走ります。そのため窓は利用者の画面に出ません。 https://learn.microsoft.com/en-nz/archive/blogs/supportingwindows/help-my-scheduled-task-does-not-run
- 「SYSTEM で走らせると本当に見えない。ただし機械全体に効く仕事でなければ SYSTEM は避けるべき」という返事があります。（未確かめ・掲示板一つ） https://techcommunity.microsoft.com/discussions/windowspowershell/scheduled-task/1734390/replies/1743970
- セッション 0 で走らせると、割り当てた網の道（ドライブの字）が使えないことがあります。UNC の形で書くよう勧められています。 https://learn.microsoft.com/en-nz/archive/blogs/supportingwindows/help-my-scheduled-task-does-not-run

## 4. 電池の時に止まる既定と、外す書き方
- DisallowStartIfOnBatteries は、電池で動いている時に始めさせない設定で、既定は true です。 https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-settingstype-complextype ・ https://learn.microsoft.com/en-ca/Windows/Win32/taskschd/taskschedulerschema-disallowstartifonbatteries-settingstype-element
- StopIfGoingOnBatteries の既定は、公式の頁の中で食い違っています。書式の欄は true、説明の欄は「今は False で、前の版から変わった」です。Windows 7 では true として扱う方が安全です。（未確かめ・同じ頁の中の食い違い） https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-stopifgoingonbatteries-settingstype-element
- この二つも schtasks の旗では変えられず、XML か COM で変えるしかありません。 https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-change
- 外す書き方：`<Settings>` の中に `<DisallowStartIfOnBatteries>false</DisallowStartIfOnBatteries>` と `<StopIfGoingOnBatteries>false</StopIfGoingOnBatteries>` を書きます。2 の StartWhenAvailable と同じ XML に並べて書けます。 https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-settingstype-complextype
- MultipleInstancesPolicy の既定は IgnoreNew です。前の回が終わっていなければ、次の回は始まらずに飛ばされます。 https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-settingstype-complextype

読むだけの紙なので、手元の物は何も書き替えておらず、何も入れていません。予定表で試してもいません。調べたのは公式の頁・掲示板・解説の頁です。
