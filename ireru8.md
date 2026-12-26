# 二代目へ入れる物 その8（枠 1111：紙を同時に何本も回す。その6・その7 がまだなら先に入れる）

この紙は、二代目の対話の窓（黒い窓か青い窓）の Claude が、枝 nidaime の根に置かれた `ireru8.md` を読んで、段 0 から順にする。`shigoto/` には置かない（訳は その3〜その7 と同じ：ClaudeNidaime の台本の最初の守りが「枝」「ref=」などの字で弾き、`kekka/` に「受けない」が先に立つ。また台本が自分の走っている台本を置き換える形になる）。この窓は、この紙のどの段でも自分の窓・claude・cmd を止めない・閉じない。本人が打つ物は無い。

書いた刻：2026-12-26（枠 1111）。この紙は二代目のパソコン（machine-role が second）だけの物。

**どの段も、合わなければ何も変えずに、訳を `kekka/ireru8.md` に書いて止める。**

## なぜ（直す所）

- 二代目は 12GB（8GB＋4GB）になった（`iki/iki.json` の空き 8483 MB・12-26 13:42）。けれど今の `nidaime-shigoto.ps1` は、10 分おきの一回で紙を一枚だけ取って終わる。
- 12-26 の 08:20 と 11:50 は、どちらも同じ形だった：前の回は 08:13:55・11:44:45 に終わっていて（一枚 1.5〜2.7 分）、次の回は 08:22・11:52。その間、紙は 3 枚・2〜3 枚待っていたのに、一本も走っていなかった（`iki/iki-log.tsv` の matsu と end 行）。
- 直し方：ClaudeNidaime の回（予定の仕事は変えない）が、自分では紙を取らずに、同じ台本を「働き手」として 2 本から立て、一本が終わるたびに次を立てて、回の時間（23 分）の中で待っている紙を続けて回す。何本まで同時に回すかは、空きのメモリと一枚の所要を見て、台本が 1〜4 本の中で自分で上げ下げする。

## 守る事

- その4〜その7 の「守る事」を全部そのまま守る（一代目の設定・受信箱・橋に触らない／止めた 4 本は止めたまま／許し・門・見張り・鉤・Defender・settings.json・予定の仕事を変えない／再起動しない・黒い窓を閉じない・claude-loop.cmd を直に走らせない／名・鍵・番地を出さない（Fuse を通す）／書くのは枝 nidaime の `kekka/` だけ／写しを取る・消さない／断られた命令はやり直さず書く／一つの命令は 1 分以内）。
- この紙で置き換えるのは、段 2・段 3 で その6・その7 の紙が置く物と、段 5 の `nidaime-shigoto.ps1` だけ（新しく置くのは段 10 の `nidaime-reboot.ps1` だけ）。`nidaime-mem.txt` は作らない・変えない。`nidaime-heiretsu.txt` は作らない（無ければ台本が 2 本から始める）。
- 新しい台本でも、紙の最初の守り（照合の字）・claude に渡す決まりの文・`--permission-mode auto`・役（second）の確かめは一字も変わっていない。
- 会話の番号（`session_…`・`cse_…`）と動画のリンクを、画面にも結果の紙にも写さない。
- するのは下の 0〜10 だけ。段 10（枠 1116）は段 2〜9 と別の事なので、段 7 の後か、途中の段で止めた時はその後に、段 8 の結果を書く前にする。予定の仕事を変えないの例外は、段 10 で新しい仕事 ClaudeNidaimeReboot を「無効のまま」一つ作る事だけ（ほかの仕事は一つも変えない）。

## 0 役の確かめと伏せ

その4 の段 0 と同じ（`second` でなければ、また `role.ps1` が無ければ、何もせず終わる。伏せは その3 の段 0-1 の `Fuse`。命令ごとに殻が新しくなる時は、Fuse を使う命令の頭に毎回その定義を付ける）。

## 1 今の台本を確かめる（読むだけ）

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'nidaime-shigoto.ps1','nidaime-iki.ps1','revive-claude.ps1') { "$n " + (Get-FileHash "$c\$n" -Algorithm SHA256).Hash }
'ps ' + $PSVersionTable.PSVersion.ToString()
Add-Type -AssemblyName Microsoft.VisualBasic; $ci = New-Object Microsoft.VisualBasic.Devices.ComputerInfo
'mem total MB ' + [int]($ci.TotalPhysicalMemory / 1MB) + ', free MB ' + [int]($ci.AvailablePhysicalMemory / 1MB)
```

PowerShell の版が 5.1 でなければ止める。メモリの全体（11000 MB より多いはず）と空きは控えるだけ。

下の表で、どこから始めるかを決める。表に無い値が一つでもあれば、ここで止め、出た値の頭 16 字を `kekka/ireru8.md` に書いて終わる。

| nidaime-iki.ps1 | revive-claude.ps1 | する段 |
|---|---|---|
| `4BB6A284DE5381CA…`（その5 の物） | `81EC978BC0576D91…`（その4 の物） | 段 2（その6）→ 段 3（その7）→ 段 4〜 |
| `A3BCEC844B3A34C9…`（その6 の物） | `81EC978BC0576D91…` | 段 3（その7）→ 段 4〜 |
| `4DB2DE40931812CB…`（その7 の物） | `6ED701C1C89D5EE3…`（その7 の物） | 段 4〜 |

`nidaime-shigoto.ps1` は、`4F432A62B8A58C15C42D2508B0E0117189C749E8B356DB89FB2EF3091DE340F1`（gh の切りを 240 秒にした物・kekka/gh-cut-240.md）か、`4611AE562E9F5A67CADCC126772C3860B8BD4997743DAF636185FD31D2CC2B2A`（枝 nidaime の根の今の物）のどちらかのはず。どちらでもなければ止める。

## 2 その6 を入れる（段 1 の表で要る時だけ）

枝 nidaime の根の `ireru6.md` を読み、その段 0〜6 をその通りにする。結果は その6 の紙の言う通り `kekka/ireru6.md` に書く。その6 のどこかで止まったら、この紙もここで止め、`kekka/ireru8.md` に「段 2 で止めた・訳は kekka/ireru6.md」と書いて終わる。

## 3 その7 を入れる（段 1 の表で要る時だけ）

枝 nidaime の根の `ireru7.md` を読み、その段 0〜6 をその通りにする。結果は `kekka/ireru7.md`。その7 のどこかで止まったら、この紙もここで止め、`kekka/ireru8.md` に「段 3 で止めた・訳は kekka/ireru7.md」と書いて終わる。その7 の段 6 で戻した時も、ここで止める。

## 4 写しを取る

ClaudeNidaime が Running でなく、`nidaime-shigoto.lock` が無いのを見る（1 分おき・25 分まで。待ちが弾かれたら写さずに止める）。25 分のうちにそうならなければ、何もせず、その訳を結果に書いて止める。そうなったら写す（既に在れば上書きしない）：

```
$c = "$env:USERPROFILE\.claude"
$p = Join-Path $c 'nidaime-shigoto.ps1'
if ((Test-Path $p) -and -not (Test-Path "$p.before-w1111")) { Copy-Item $p "$p.before-w1111" }
Get-ChildItem "$p.before-w1111" | Select Name,Length
(Get-FileHash "$p.before-w1111" -Algorithm SHA256).Hash
```

写しの SHA256 が段 1 の shigoto の二つのどちらでもなければ、置かずに止める。

## 5 枝から新しい台本を取って置く

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| nidaime-shigoto.ps1 | `nidaime-shigoto-w1111.ps1` | `B10C78E4E66FD6FFA0C900DB9F1167DF09FB28CCF2AC321634F10226CE51F4E0` |

1. `.new` の名で下ろす（PowerShell の `>` は使わない。中身は ASCII だけで BOM 無し）：

```
$c = "$env:USERPROFILE\.claude"
$b = gh api "repos/kfsr148-art/koushu-state/contents/nidaime-shigoto-w1111.ps1`?ref=nidaime" --jq .content
if ($LASTEXITCODE -ne 0) { throw 'get failed' }
[IO.File]::WriteAllBytes("$c\nidaime-shigoto.ps1.new", [Convert]::FromBase64String((($b -join '') -replace '\s','')))
(Get-FileHash "$c\nidaime-shigoto.ps1.new" -Algorithm SHA256).Hash
```

   出た値が表と違えば置かない。頭 16 字を結果に書いて止める（`.new` は残す・消さない）。大きさが 1MB を超えて contents の口で `.content` が空になった時も、ここで止める（この台本は約 97KB なので、ふつうは起きない）。

2. 構文を見る。何も出さずに通る事。通らなければ置かずに止める（`.new` は残す）。

```
$c = "$env:USERPROFILE\.claude"
$null = [scriptblock]::Create((Get-Content -Raw "$c\nidaime-shigoto.ps1.new")); 'ok'
```

3. 段 4 の二つ（Running でない・錠が無い）をもう一度見てから置く（名を替えるだけ）。Running でなく錠も無い時だけ置き、そうでなければ `not now` と出して何も置かない。`not now` が出たら段 4 の待ちへ戻る（25 分の残りまで）。置いた刻を控える。

```
$c = "$env:USERPROFILE\.claude"
if ((Get-ScheduledTask -TaskName ClaudeNidaime).State -ne 'Running' -and -not (Test-Path "$c\nidaime-shigoto.lock")) {
  Move-Item -Force "$c\nidaime-shigoto.ps1.new" "$c\nidaime-shigoto.ps1"
  'nidaime-shigoto.ps1 ' + (Get-FileHash "$c\nidaime-shigoto.ps1" -Algorithm SHA256).Hash
  Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
} else { 'not now' }
```

   置いた後の SHA256 が表と違えば、頭 16 字を結果に書き、段 6・段 7 を飛ばして段 9 で戻す。

新しい台本でする事が変わる所（ほかは今の物と同じ）：

- ClaudeNidaime の回は、紙の一覧を一度読み、自分では紙を取らずに、同じ台本を `-Slot 1`〜`-Slot 4` の働き手として立てる。一本が終わるたびに、回の時間（23 分）が 8 分半より多く残っていれば次を立てる。待っている紙が無くなるか、時間が残り少なくなったら、新しい働き手を立てずに、走っている物が終わるのを待って終わる。
- 何本まで同時か：`nidaime-heiretsu.txt`（一行 `n=2`）。無ければ 2。回の終わりに、台本が次の回の数を書く。上げる（1 つ・4 まで）のは、どの働き手も時間切れ・回の切り・休み・落ちが無く、全部の働き手が走っている間も紙が待っていて、その回の一番少ない空きが「門 600 MB ＋ 1000 MB × 本数」を越え、紙の所要の中ほどが 8 分以下の時だけ。下げる（1 つ・1 まで）のは、時間切れ・回の切り・休み・働き手の落ちが一つでもあった時か、空きが門（600 MB）を割った時。一回ごとに `nidaime-heiretsu.tsv` に一行。
- 二本目から先は、空きが「600 MB ＋ 1000 MB × 走っている本数」より多い時だけ立てる。二本以上走っている間に空きが 600 MB を割ったら、その回はもう立てない。
- 同じ紙を二度取らない：`nidaime-run\<名>.txt` を一つの働き手だけが作れる形で作ってから取る（中身は働き手の番号と立った刻）。働き手が落ちて残った印は、その働き手がもう居ない事を見て、今まで通りの「取り直し（一度だけ）」に回す。`nidaime-fin.txt` は、この機械が kekka を載せた紙の名。
- 時間切れ・止まりの切り・回の切り・外の落ち・使用の上限・`partial.md`・取り直しは、今まで通り一本の働き手ごとに効く。働き手ごとに錠（`nidaime-slot-<k>.lock`）・gh の出た字（`nidaime-gh-<k>.out/.err`）・終わりの一行（`nidaime-slot-<k>.out`）を持つ。
- 二本が同時に枝へ載せてぶつかった時（409）は、少し待って 3 回まで載せ直す。

## 6 置いた後の一回目を読んで返す

置いた刻より後の ClaudeNidaime の回が終わるのを待つ（その6 の段 4 と同じ形・35 分まで。終わっていなければ、走っている途中として分からんと書く。一つの命令は 1 分以内で、見るのを繰り返す）。待っている紙が無い回は、働き手を立てずにすぐ終わるので、紙が一枚も無ければ「紙が無く、働き手は立たなかった」と書いてよい。その後、次を読む（字を写す物は Fuse を通す）：

```
$c = "$env:USERPROFILE\.claude"
Get-Content "$c\nidaime-shigoto.log" -Tail 40
if (Test-Path "$c\nidaime-heiretsu.txt") { 'heiretsu: ' + (Get-Content -Raw "$c\nidaime-heiretsu.txt") }
if (Test-Path "$c\nidaime-heiretsu.tsv") { Get-Content "$c\nidaime-heiretsu.tsv" -Tail 3 }
foreach ($k in 1..4) { $f = "$c\nidaime-slot-$k.out"; if (Test-Path $f) { "slot $k : " + (Get-Content -Raw $f) } }
'marks left: ' + @(Get-ChildItem "$c\nidaime-run" -File -ErrorAction SilentlyContinue).Count
Add-Type -AssemblyName Microsoft.VisualBasic; 'free MB: ' + [int]((New-Object Microsoft.VisualBasic.Devices.ComputerInfo).AvailablePhysicalMemory / 1MB)
Get-ScheduledTaskInfo -TaskName ClaudeNidaime | Select LastRunTime,LastTaskResult,NextRunTime,NumberOfMissedRuns
```

見る所：`pool:` の行（働き手を何本立て、何本同時に走ったか・次の回の数とその訳）、`[s1]`〜`[s4]` の `take`・`sumi`、`claim lost`（同じ紙を取り合って片方が退いた印・在ってよい）、`marks left`（走っている物が無ければ 0）、`LastTaskResult`。

## 7 二回目まで見る

次の ClaudeNidaime の回（10 分後・前の回が長ければその後）も同じ様に一度読む。二回とも `LastTaskResult` が 0 か 3 で（3 は回の切り。`pool: done` の行が在れば正常）、同じ紙の名が `take` に二度出ていない事（取り直しの `retake` は別）を見る。

## 8 結果を書く

段 0〜10 それぞれ「済み／まだ／分からん」、段 10 の台本の SHA が合ったか・仕事の State（Disabled のはず）・引き金の刻と繰り返し、段 1 の三つの SHA（頭 16 字）と PowerShell の版、段 2・段 3 をしたか、段 4 の写しの大きさと SHA（頭 16 字）、段 5 の SHA が合ったか、置いた刻、段 6・段 7 で読んだ物（Fuse 通し）、残りを `kekka/ireru8.md` に書いて載せる（在れば前の行を全部残して足す）。権限の見張りに断られた命令・管理者が要ると出た命令があれば、その命令の名と出た字（Fuse 通し）も書く。

## 9 戻す（次のどれかの時だけ）

- 段 5 の 3 で、置いた後の SHA256 が表と違った。
- 段 6 か段 7 で、`LastTaskResult` が 0 でなく、`nidaime-shigoto.log` に置いた刻より後の行が一つも無い。
- 段 6 か段 7 で、同じ紙の名が `take` に二度出た（`retake` は別）。

戻す前に、ClaudeNidaime が Running でなく、`nidaime-shigoto.lock` が無く、`nidaime-slot-1.lock`〜`nidaime-slot-4.lock` のどれも、中の番号の手順が生きていない事を見る（25 分まで待つ）。戻す命令（消さない・写しから戻すだけ）：

```
$c = "$env:USERPROFILE\.claude"
Copy-Item -Force "$c\nidaime-shigoto.ps1.before-w1111" "$c\nidaime-shigoto.ps1"
'nidaime-shigoto.ps1 ' + (Get-FileHash "$c\nidaime-shigoto.ps1" -Algorithm SHA256).Hash
```

段 4 の写しの SHA に戻った事を見る。`nidaime-heiretsu.txt`・`.tsv`・`nidaime-fin.txt`・`nidaime-run\` は消さない（前の台本は読まないので害は無い）。戻した刻を `kekka/ireru8.md` の末尾に足す。

## 10 毎朝 03:30 の再起動の仕事を「無効のまま」作る（枠 1116）

**有効にするのは本人。** この窓は作った仕事を有効にしない・走らせない（`Enable-ScheduledTask`・`Start-ScheduledTask`・`schtasks /run` を打たない）。訳：本人 12-26 16:30「2代目は、自動で再起動後にサインインするようにはできてない」。本人が自動のサインインを整えてから、自分で有効にする。

- 合言葉・パスワード・サインインの設定には一切触れない・書かない・訊かない（`-Password`・`-User` に合言葉を付けない、`Winlogon` の鍵・`netplwiz`・`control userpasswords2` を開かない・読まない）。仕事は今サインインしている本人の名で、LogonType は Interactive（サインインしている間だけ走る・合言葉を預けない）。
- 形は一代目の ClaudeDailyReboot と同じ：毎日一回の引き金・30 分おきに 1 時間 30 分繰り返す（03:30・04:00・04:30・05:00）・IgnoreNew・StartWhenAvailable・電池でも止めない・RunLevel Limited・包みは `run-hidden.vbs`（在る時だけ。無ければ powershell を直に起こす）。
- 台本 `nidaime-reboot.ps1` がする事：その日に一度だけ落とす（`reboot-done-nidaime-<日>.txt`）／03:25〜05:15 の外では落とさない（後から走っても昼に落ちない）／ClaudeNidaime が Running の時と、60 分より新しい `nidaime-shigoto.lock`・`nidaime-slot-<k>.lock` がある時は落とさず次の 30 分の回で見直す／05:00 の回でも残っていればその日は落とさない／毎回 `nidaime-reboot.log` に一行／落とす時は `shutdown /r /t 60`。

1. 同じ名の仕事がもう在れば、何も変えずに State だけ控えて段 10 を終える（作り直さない・消さない）：

```
Get-ScheduledTask -TaskName ClaudeNidaimeReboot -ErrorAction SilentlyContinue | Select TaskName,State
```

2. 枝から台本を `.new` の名で下ろし、SHA を見る（中身は ASCII だけで BOM 無し）。表と違えば置かず、頭 16 字を結果に書いて段 10 を止める（`.new` は残す）：

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| nidaime-reboot.ps1 | `nidaime-reboot-w1116.ps1` | `41299AC0E9D4252F4DD5F5933E802E552A94BCA0D388804855F5E5686E05A0CF` |

```
$c = "$env:USERPROFILE\.claude"
$b = gh api "repos/kfsr148-art/koushu-state/contents/nidaime-reboot-w1116.ps1`?ref=nidaime" --jq .content
if ($LASTEXITCODE -ne 0) { throw 'get failed' }
[IO.File]::WriteAllBytes("$c\nidaime-reboot.ps1.new", [Convert]::FromBase64String((($b -join '') -replace '\s','')))
(Get-FileHash "$c\nidaime-reboot.ps1.new" -Algorithm SHA256).Hash
$null = [scriptblock]::Create((Get-Content -Raw "$c\nidaime-reboot.ps1.new")); 'syntax ok'
```

3. 合えば置く（`nidaime-reboot.ps1` が既に在れば上書きせず止める）：

```
$c = "$env:USERPROFILE\.claude"
if (-not (Test-Path "$c\nidaime-reboot.ps1")) { Move-Item "$c\nidaime-reboot.ps1.new" "$c\nidaime-reboot.ps1"; 'placed' } else { 'already there: not placed' }
```

4. 仕事を無効のまま作る（PowerShell 5.1 の形。`-Disable` で作るので、一瞬も有効にならない）：

```
$c = "$env:USERPROFILE\.claude"
$ps = "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe"
$arg = '-NoProfile -ExecutionPolicy Bypass -File "' + "$c\nidaime-reboot.ps1" + '"'
if (Test-Path "$c\run-hidden.vbs") {
  $act = New-ScheduledTaskAction -Execute "$env:SystemRoot\System32\wscript.exe" -Argument ('//B //Nologo "' + "$c\run-hidden.vbs" + '" "' + $ps + '" ' + $arg)
} else {
  $act = New-ScheduledTaskAction -Execute $ps -Argument $arg
}
$tr = New-ScheduledTaskTrigger -Daily -At '03:30'
$tr.Repetition = (New-ScheduledTaskTrigger -Once -At '03:30' -RepetitionInterval (New-TimeSpan -Minutes 30) -RepetitionDuration (New-TimeSpan -Minutes 90)).Repetition
$set = New-ScheduledTaskSettingsSet -MultipleInstances IgnoreNew -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Hours 72) -Disable
$pr = New-ScheduledTaskPrincipal -UserId ([Security.Principal.WindowsIdentity]::GetCurrent().Name) -LogonType Interactive -RunLevel Limited
Register-ScheduledTask -TaskName ClaudeNidaimeReboot -Action $act -Trigger $tr -Settings $set -Principal $pr -Description 'w1116: daily reboot of the second machine at 03:30. Made disabled; only the owner enables it.' | Out-Null
$t = Get-ScheduledTask -TaskName ClaudeNidaimeReboot
'State ' + $t.State
'Start ' + $t.Triggers[0].StartBoundary + ' every ' + $t.Triggers[0].Repetition.Interval + ' for ' + $t.Triggers[0].Repetition.Duration
'Logon ' + $t.Principal.LogonType + ' / ' + $t.Principal.RunLevel
```

   `State` が `Disabled` でなければ、`Disable-ScheduledTask -TaskName ClaudeNidaimeReboot` を一度だけ打ち、もう一度 State を見る。それでも Disabled でなければ、そう書いて止める（消さない）。管理者が要ると出たら、やり直さず、出た字（Fuse 通し）を結果に書いて止める。

5. 結果（`kekka/ireru8.md`）に段 10 の行として、SHA が合ったか・置いたか・State・引き金・LogonType・包み（run-hidden.vbs 越しか直か）と、「有効にするのは本人（自動のサインインを整えた後）」の一行を書く。
