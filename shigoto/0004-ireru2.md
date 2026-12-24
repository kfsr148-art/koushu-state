# 二代目へ入れる物（二代目の Claude Code が読む一枚）

この紙は `shigoto/0004-ireru2.md` として、この紙をしている窓（`tsugi.md` の仮の待ちを持っている窓。今は黒い窓）の Claude が取って、段0から順に入れる（黒い窓を起こし直す段は入れない。別の紙）。この窓は、この紙のどの段でも自分の窓・claude・cmd を止めない・閉じない。本人が打つ物は無い。本人が頼んだ仕上げなので、`tsugi.md` の「予定の仕事を変えない」は、この紙に書いた物に限り当てはめない。

書いた刻：2026-12-24 09:2x（枠 1019、直し 枠 1025）。この紙は二代目のパソコン（machine-role が second）だけの物。
初めに役を確かめる。PowerShell で `. "$env:USERPROFILE\.claude\role.ps1"; Get-MachineRole` を打ち（BOM を落として読む）、`second` でなければ、また `role.ps1` が無ければ、何もせず終わる。

## 守る事

- 止めた 4 本（ClaudeShadowRun・ClaudeDailyReboot・ClaudeEdgeSweep・ClaudeSweepChecks）は止めたまま。
- 許し・門・見張り・鉤・Defender・settings.json を変えない。
- パソコンを再起動しない。
- 一代目の受信箱（inbox.txt）と橋を取らない。
- 人の名、鍵・合い言葉・トークン・知らせの名・番地・本体の続き番号（シリアル）を、画面にも結果の紙にも出さない。結果の紙は公開の場所に載る。使う人の名は書かず、`~` で書く。コマンドラインそのものも紙に写さない。
- するのは下の 0〜4・6・7 だけ。気づいた事は直さず、結果の紙に書く。
- 鈴（枝 senko）・main・koushu-handan・koushu-voice・research には押さない。書くのは koushu-state の枝 nidaime の `kekka/` だけで、`gh api` の contents で一枚ずつ載せる（手元の置き場の枝は替えない）。
- 書き替える前に、同じ場所へ写し（`.bak-w1025`）を取る。消す物は無い。
- 確かめていない事を「済み」と書かない。読めない所は「読めない」と書く。見込みで埋めない。
- claude-loop.cmd は直に走らせない。
- 権限の見張りに断られた、または管理者が要ると出た命令は、やり直さない・別の道でしない。命令と出た字を `kekka/0004-ireru2.md` に書く。

## 0 仮の待ちを持っている窓の扱い

1. この紙を入れ終わるまで、ほかの新しい紙は取らない。
2. 0004 を取った後、仮の待ちは新しい紙を取らない。例外は `shigoto/0005-ireru2b.md` だけ（done.txt は見ない・段7の 2 と同じ）。仮の待ちは done.txt に書かない。訳：取る手が二つになるのは仮の待ちがほかの紙を取る時だけなので、取らない形にすれば錠も書き方も要らない。`tsugi.md` の回し方に戻ってよいのは、ClaudeNidaime が Enable でない時（`(Get-ScheduledTask -TaskName ClaudeNidaime).State` が `Disabled` か、まだ登録されていない時）だけ。Enable の後は、段6が済んでいなくても途中で止まっても `tsugi.md` の回し方に戻らず、新しい紙を取らない（0005 だけ例外）。訳：Enable の後に仮の待ちも紙を取ると、取る手が二つになる。仮の待ちの台本は段6の 5 の時まで止めない。窓は残す。途中で止まった時は、`kekka/0004-ireru2.md` に止まった段と、その時の ClaudeNidaime の State を書く。

## 1 このパソコンの大きさを読む（読むだけ・一番初め）

何も変えずに、次を読み、`kekka/ireru2-1-spec.md` に書いて載せる（`kekka/0001-spec.md` が既に在れば、それと食い違う所だけ書き足す）。

1. CPU：型番・コアの数・同時に走る数（`Get-CimInstance Win32_Processor | Select Name,NumberOfCores,NumberOfLogicalProcessors`）。
2. メモリ：全部の大きさと今の空き（`Get-CimInstance Win32_OperatingSystem | Select TotalVisibleMemorySize,FreePhysicalMemory`、KB を GB に直す）。
3. ディスク：種類（`Get-PhysicalDisk | Select FriendlyName,MediaType,BusType,Size`）と、C の大きさと空き（`Get-Volume -DriveLetter C | Select Size,SizeRemaining`）。
4. 今の刻（`Get-Date -Format 'yyyy-MM-dd HH:mm'`）。

ここで一度画面に「1 済み」と書く。2 から先はこの数を見てから決めるので、メモリの空きが 500MB を切っていたら、2（電源）はして 3〜6 をせず、そう結果に書いて段7の 1 だけする（仮の待ちは続ける）。
門の式は `(Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1024 -lt 500`（True なら 3〜6 をしない）。訳：段3〜6 は登録と小さな写し。ClaudeNidaime は claude -p を起こすが、台本が空き 600MB 未満なら起こさない（錠で一度に 1 本）。同時に走る claude は、対話の窓（今は黒い窓・青い窓）＋ClaudeNidaime 1 本（錠）。測りは 3 本で最低 666MB。元：二代目で `claude.exe -p --permission-mode auto --output-format text` が窓無しで 4.4 秒・終わりの番号 0 で通り、空きは 720MB から一番減って 666MB だった（黒い窓と青い窓が起きたまま。kekka/0011b・12-24 11:4x）。600MB の門は 720MB なら起こし、666MB まで減っても門より上。二代目は 942MB の空きで青い窓（claude）が動き、11:31 に紙を自分で取った（kekka/0010）。一代目の参考：対話の claude 1 本は WS 245MB・Private 340MB（一代目で測った値）。
## 2 電源を一代目に揃える

変えるのは下の電源の値の AC（電源につないだ時）だけで、DC（電池）は変えない。

### 一代目の値（2026-12-24 に読んだ物。眠りの形は S3）

| 名 | AC | DC | ここで二代目を揃えるか | 一代目で読んだ命令 |
|---|---|---|---|---|
| 画面を消すまで | 0（しない） | 0 | AC を 0 | `powercfg /qh SCHEME_CURRENT SUB_VIDEO VIDEOIDLE` |
| 眠るまで | 0（しない） | 0 | AC を 0 | `powercfg /qh SCHEME_CURRENT SUB_SLEEP STANDBYIDLE` |
| ハイバネートまで | 0（しない） | 0 | AC を 0 | `powercfg /qh SCHEME_CURRENT SUB_SLEEP HIBERNATEIDLE` |
| ハイブリッド眠り | 0（オフ） | 0（オフ） | AC を 0 | `powercfg /qh SCHEME_CURRENT SUB_SLEEP HYBRIDSLEEP` |
| 蓋を閉じた時 | 0（何もしない） | 0 | AC を 0 | `powercfg /qh SCHEME_CURRENT SUB_BUTTONS LIDACTION` |
| 電源の釦 | 0（何もしない） | 0 | AC を 0 | `powercfg /qh SCHEME_CURRENT SUB_BUTTONS PBUTTONACTION` |
| 無線の省電力 | 0（最大パフォーマンス） | 2（省電力 中） | AC を 0 | `powercfg /qh SCHEME_CURRENT 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1 12bbebe6-58d6-4636-95bb-3217ef867c1a` |
| 眠りの釦 | 0（何もしない） | 0 | 変えない（読むだけ） | `powercfg /qh SCHEME_CURRENT SUB_BUTTONS SBUTTONACTION` |
| 起こしのタイマー | 2（重要な物のみ） | 0（無効） | 変えない | `powercfg /qh SCHEME_CURRENT SUB_SLEEP RTCWAKE` |
| USB のセレクティブ サスペンド | 1（有効） | 1（有効） | 変えない | `powercfg /qh SCHEME_CURRENT 2a737441-1930-4402-8d77-b2bebba308a3 48e6b7a6-50f5-4782-a5d4-53bb8f07e226` |

ハイブリッド眠り・眠りの釦・USB の 3 行を打った出力は、一代目の控え `test/powercfg-3rows.txt`（2026-12-24 10:57:41）が元。

電池の時（DC）の眠りの設定は変えないので、二代目は電池では眠りうる。電源につないで置く。

### 一代目の「窓が落ちた時に起こし直す物」（`Get-ScheduledTask`・`(Get-ScheduledTask <名>).Triggers`・`.Settings` で読んだ）

| 名 | 起こし方 | 台本 | DisallowStartIfOnBatteries | StopIfGoingOnBatteries | WakeToRun | MultipleInstances |
|---|---|---|---|---|---|---|
| ClaudeRevive | 1 分毎 | revive-claude.ps1 | False | False | False | IgnoreNew |
| ClaudeCodeAtLogon | ログオン時 | claude-loop.cmd | False | False | False | IgnoreNew |

二代目で在るか・State が Ready（走っている間は Running）かを読む（読むだけ）。

```
foreach ($n in 'ClaudeRevive','ClaudeCodeAtLogon') {
  $t = Get-ScheduledTask -TaskName $n -ErrorAction SilentlyContinue
  if (-not $t) { "$n : none"; continue }
  "$n : $($t.State)"
  $t.Settings | Select DisallowStartIfOnBatteries,StopIfGoingOnBatteries,WakeToRun,MultipleInstances
  $t.Triggers | ForEach-Object { "$($_.CimClass.CimClassName) $($_.Repetition.Interval)" }
}
```

無い・Disabled・上の表と違う時は、足さない・直さない。名と見た値を結果の紙に書いて札へ戻す。それが止めた 4 本のどれかなら、止めたままにして名を書く。

### 2-1 今の値を読んで控える（何も変えない）

```
powercfg /a
Get-NetAdapter | Select Name,InterfaceDescription,Status
powercfg /qh SCHEME_CURRENT SUB_VIDEO VIDEOIDLE
powercfg /qh SCHEME_CURRENT SUB_SLEEP STANDBYIDLE
powercfg /qh SCHEME_CURRENT SUB_SLEEP HIBERNATEIDLE
powercfg /qh SCHEME_CURRENT SUB_SLEEP HYBRIDSLEEP
powercfg /qh SCHEME_CURRENT SUB_BUTTONS LIDACTION
powercfg /qh SCHEME_CURRENT SUB_BUTTONS PBUTTONACTION
powercfg /qh SCHEME_CURRENT 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1 12bbebe6-58d6-4636-95bb-3217ef867c1a
```

続けて、控え `~/.claude/nidaime-power-before.txt` を作る。中身は、戻す命令の形をした行と、`powercfg /a` の出力。控えが既に在れば上書きしない（一番初めの値を残す）。

```
$f = "$env:USERPROFILE\.claude\nidaime-power-before.txt"
if (-not (Test-Path $f)) {
  $list = @(
    @('SUB_VIDEO','VIDEOIDLE'), @('SUB_SLEEP','STANDBYIDLE'), @('SUB_SLEEP','HIBERNATEIDLE'), @('SUB_SLEEP','HYBRIDSLEEP'),
    @('SUB_BUTTONS','LIDACTION'), @('SUB_BUTTONS','PBUTTONACTION'),
    @('19cbb8fa-5279-450e-9fac-8a3d5fedd0c1','12bbebe6-58d6-4636-95bb-3217ef867c1a'),
    @('SUB_NONE','F15576E8-98B7-4186-B944-EAFA664402D9')
  )
  $out = foreach ($q in $list) {
    $h = @(powercfg /qh SCHEME_CURRENT $q[0] $q[1] | Select-String '0x[0-9a-fA-F]{8}' | ForEach-Object { $_.Matches[0].Value })
    if ($h.Count -ge 2) { "powercfg /setacvalueindex SCHEME_CURRENT $($q[0]) $($q[1]) $([Convert]::ToUInt32($h[-2],16))" }
    else { "# not on this machine: $($q[0]) $($q[1])" }
  }
  @($out) + 'powercfg /setactive SCHEME_CURRENT' + @(powercfg /a | ForEach-Object { "# $_" }) | Out-File -Encoding utf8 $f
}
Get-Content $f
```

控えに値が出ていない行がある時は、その名は「読めない」と結果に書き、変えない。

### 2-2 違う所だけを一代目と同じにする

控えの値が右の目当てと違う行だけを打つ。同じ行は打たない。

```
powercfg /setacvalueindex SCHEME_CURRENT SUB_VIDEO VIDEOIDLE 0
powercfg /setacvalueindex SCHEME_CURRENT SUB_SLEEP STANDBYIDLE 0
powercfg /setacvalueindex SCHEME_CURRENT SUB_SLEEP HIBERNATEIDLE 0
powercfg /setacvalueindex SCHEME_CURRENT SUB_SLEEP HYBRIDSLEEP 0
powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS LIDACTION 0
powercfg /setacvalueindex SCHEME_CURRENT SUB_BUTTONS PBUTTONACTION 0
powercfg /setacvalueindex SCHEME_CURRENT 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1 12bbebe6-58d6-4636-95bb-3217ef867c1a 0
powercfg /setactive SCHEME_CURRENT
```

打った後に 2-1 の `/qh` をもう一度読み、AC が目当ての値で DC が前のままなのを見る。

管理者の権限は、今の方式の値を書くだけならふつう要らない。ただし二代目では確かめていない。「管理者権限が必要」や拒否が出たら、そこで止めて、命令と出た字を結果に書く（やり直さない・別の道で変えない）。

### 2-3 戻し方

控え `~/.claude/nidaime-power-before.txt` の `powercfg` で始まる行を、上から順にそのまま打つ（最後の行が `powercfg /setactive SCHEME_CURRENT`）。控えの値は AC だけで、DC は変えていないので戻す物は無い。

### 2-4 眠りの形が S0 だった時（`powercfg /a` の使える側に「スタンバイ (S0 低電力アイドル)」がある）

一代目は S3 なので、値を同じにするだけでは同じ動きにならない事がある。S0 では画面が消えると低電力の待ちに入り、網や予定の仕事が止まりうる。

1. AC の「スタンバイ時のネットワーク接続」を有効（1）にする。

```
powercfg /setacvalueindex SCHEME_CURRENT SUB_NONE F15576E8-98B7-4186-B944-EAFA664402D9 1
powercfg /setactive SCHEME_CURRENT
```

   元：https://learn.microsoft.com/en-us/windows-hardware/customize/power-settings/no-subgroup-settings-allow-networking-during-standby
   この設定は隠し設定で、Microsoft の頁による（一つの元）と、Windows 10 version 2004 から非推奨。新しい版では効かないかもしれない。S0 の網の動きの元：https://learn.microsoft.com/en-us/windows-hardware/design/device-experiences/modern-standby-network-connectivity
2. 効かなかったかは、後で読む刻（段6の 4）で分かる。分からないうちは「分からん」と書く。

## 3 仕事を取る台本を置く

1. 枝 nidaime に在る `nidaime-shigoto.ps1` を `~/.claude/nidaime-shigoto.ps1` へ下ろす：
   `gh api "repos/kfsr148-art/koushu-state/contents/nidaime-shigoto.ps1?ref=nidaime" -H "Accept: application/vnd.github.raw" > ~/.claude/nidaime-shigoto.ps1`
   （PowerShell の `>` は UTF-16 にするので、Bash で下ろすか、`Out-File -Encoding ascii` で書く。台本は ASCII だけ。）
2. 下ろした物の SHA256 を、枝の物と比べて同じなのを見る。
3. 中身を読む。する事は：役が second の時だけ、`shigoto/` の新しい紙を一枚取り、`claude -p --permission-mode auto` で回し、結果を `kekka/<同じ名>` に載せる。新しい紙が無ければ claude を起こさない。同じ紙は二度回さない（`~/.claude/nidaime-done.txt` に先に名を書く）。落ちたら「落ちた」と書く。`shigoto/` か `kekka/` の一覧取りが落ちたら claude を起こさずに出る。錠は 60 分より古ければ残り物と見て取り直す。本体・パネル・git・push・commit・stable・枝の字を含む紙は、字で見て弾く（最初の守り。言い換えればすり抜けうる）。最後の守りは claude に渡す約束書き（kekka/ にはその紙の名の物と紙が名指した足しの物だけ・ほかの枝や置き場へ書かない）と `--permission-mode auto`。
4. 構文を見る：`powershell -NoProfile -Command "$null = [scriptblock]::Create((Get-Content -Raw ~/.claude/nidaime-shigoto.ps1))"` が何も出さずに通る事。

## 4 仕事を取る予定の仕事を足す

名は `ClaudeNidaime`。10 分おきに一度、窓を出さずに台本を回す。前のが走っている間は重ねない（IgnoreNew）。ここでは Disabled で登録し、段6で Enable する（done.txt を書く前に紙を取らせない）。WakeToRun は一代目と同じ False（付けない）。

```
$a = New-ScheduledTaskAction -Execute "$env:WINDIR\System32\wscript.exe" -Argument ('//B //Nologo "' + $env:USERPROFILE + '\.claude\run-hidden.vbs" "' + $env:WINDIR + '\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "' + $env:USERPROFILE + '\.claude\nidaime-shigoto.ps1"')
$t = New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(2) -RepetitionInterval (New-TimeSpan -Minutes 10)
$s = New-ScheduledTaskSettingsSet -MultipleInstances IgnoreNew -ExecutionTimeLimit (New-TimeSpan -Minutes 25) -StartWhenAvailable -Disable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
Register-ScheduledTask -TaskName ClaudeNidaime -Action $a -Trigger $t -Settings $s
```

足した後、`(Get-ScheduledTask ClaudeNidaime).Settings | Select DisallowStartIfOnBatteries,StopIfGoingOnBatteries,WakeToRun,MultipleInstances,ExecutionTimeLimit` が False・False・False・IgnoreNew・PT25M、State が Disabled なのを見る。

`run-hidden.vbs` が `~/.claude` に無ければ、足さずに止めて結果に書く。管理者が要ると断られたら、そこで止めて結果に書く（やり直さない・別の道で足さない）。

## 6 仕事を取る手を ClaudeNidaime 一つにする

段4の登録を見てから。

1. 0001〜0005 の紙の名を、Enable の前に `~/.claude/nidaime-done.txt` へ書く（0004 は今している紙で二度取らない。`0005-ireru2b.md` はこの紙をしている窓が取るので ClaudeNidaime に取らせない）。

```
$names = gh api "repos/kfsr148-art/koushu-state/contents/shigoto?ref=nidaime" --jq '.[].name'
if ($LASTEXITCODE -ne 0) { throw 'list failed' }
$names = @($names | Where-Object { $_ -match '^000[1-5]' })
$names = @(@($names) + '0005-ireru2b.md' | Select-Object -Unique)   # written even if not on the branch yet
[IO.File]::AppendAllText("$env:USERPROFILE\.claude\nidaime-done.txt", (($names -join "`r`n") + "`r`n"), (New-Object Text.UTF8Encoding($false)))
Get-Content "$env:USERPROFILE\.claude\nidaime-done.txt"
```

一覧が落ちた時は Enable しない。

2. `Enable-ScheduledTask -TaskName ClaudeNidaime` の後、`Start-ScheduledTask -TaskName ClaudeNidaime`。
3. 1 分ほどで読み、結果の紙へ：`Get-ScheduledTaskInfo -TaskName ClaudeNidaime | Select LastRunTime,LastTaskResult,NextRunTime,NumberOfMissedRuns`
4. 画面が消えた後の確かめ：`kekka/0003-gamen.md` に 08:26〜10:27 の間、眠り・網の切れ・窓の落ちが無かった記録がある（入れる前の記録）。入れた後の分は、一代目が後で読むだけの紙を `shigoto/` に置き、ClaudeNidaime がその時の `LastRunTime`・`NumberOfMissedRuns` を `kekka/` に載せる。台本は紙の無い回はログに何も書かないので、今は「分からん」と書く。
5. 仮の待ちを止める時：止めるのは、一代目が 0004 の直後に置く試しの紙 `shigoto/0006-tameshi.md` を、Enable の後で Disabled でない ClaudeNidaime が take し、その `sumi` の行が `~/.claude/nidaime-shigoto.log` に出た時だけ。`ochita`・`refuse`・`low-mem ... skip` は数えない（その時は止めず、kekka/0004 の末尾にその行を写す）。止め方：この会話で立てた仮の待ちの台本を、この会話の道具で止める（止める前に、その台本の番号・名を kekka/0004 に控える）。窓・claude・cmd は止めない。段7の 2 の見る間（2 時間）に 0006 の `sumi` が出なければ止めず、kekka/0004 の末尾に「0006 の sumi が出ないので仮の待ちは止めていない（刻）」と足す。

## 7 結果を書いて、新しい紙を取るのをやめる

1. `kekka/0004-ireru2.md` に書いて載せる：書いた刻、0〜4・6 それぞれ「済み／まだ／分からん」、段6の 3 の値、0003 の記録、ClaudeNidaime の State、残り。段6の 5 がこれより先に済んでいたら、その時に控えた台本の番号・名と止めた刻もここに書く（後から足す行は末尾に足し、前の行を書き替えない）。`kekka/0004-ireru2.md` が枝に既に在れば（段6の 5 で写した `ochita`・`refuse`・`low-mem` の行など）、先にそれを読み、その行を全部残した上に足して載せる（ファイルごと置き換えて前の行を消さない）。
2. ClaudeNidaime が Enable なら（段6の 4・5 が「まだ」「分からん」でも）、書き終えた後、新しい紙を取らない。ただし `shigoto/0005-ireru2b.md` だけは例外で、枝から直に読んで取る（done.txt は見ない）。kekka/0004 を書いた直後に一度、その後 2 時間は 10 分おきに見る。一度に見るのは枝の shigoto/ の一覧を一回読むだけ。2 時間たっても無ければ kekka/0004 の末尾に「0005 が 2 時間来なかった（刻）」と足し、見るのをやめる（0005 は claude -p が 20 分で切れ git 等の字で弾くので、この紙をしている窓が取る）。0005 は一代目が 0004 の直後に置く（訳：段6の 1 で 0005 を done.txt に先に書くので、2 時間を過ぎると誰も取らない）。この 0005 の見回りは、仮の待ちの台本とは別に、この窓が自分で枝の一覧を一回読む小さな見回りで、段6の 5 で仮の待ちを止めた後も 2 時間の間は続ける。0005 を取ったら、その時に見回りをやめる（同じ窓が二度取らない。0005 を取れる手は、この見回りか仮の待ちのどちらか先に見つけた一方だけで、取ったら両方とも 0005 を見なくなる）。ほかの紙を取るのは ClaudeNidaime の台本だけ。窓は残す（閉じない）。`tsugi.md` は消さない・書き替えない。
3. ClaudeNidaime が Enable でなければ（State が Disabled か、未登録）、`tsugi.md` の回し方を続ける。
