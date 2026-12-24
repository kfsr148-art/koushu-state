# 二代目へ入れる物（二代目の Claude Code が読む一枚）

この紙は `shigoto/0005-ireru2b.md` の紙。黒い窓は `~\Downloads\taba` でもう起きている（11:45:12 に起こし、11:55:07 に起こし直した・kekka/0012）ので、この紙は起こすのでなく、落ちた後・ログオンの後に同じ形で起き直る所を作る。本人が打つ物は無い。本人が頼んだ仕上げなので、`tsugi.md` の「予定の仕事を変えない」は、この紙に書いた物に限り当てはめない。この紙をするのは、仮の待ちを持っている窓（今は黒い窓）。

書いた刻：2026-12-24 09:2x（枠 1019、直し 枠 1025）。この紙は二代目のパソコン（machine-role が second）だけの物。
初めに役を確かめる。PowerShell で `. "$env:USERPROFILE\.claude\role.ps1"; Get-MachineRole` を打ち（BOM を落として読む）、`second` でなければ、また `role.ps1` が無ければ、何もせず終わる。

## 守る事

- **11:55:07 に起こし直した黒い窓（子に claude.exe のある cmd /k・その claude の CommandLine に `--remote-control koushu-nidaime`）を止めない・閉じない。**
- **この紙をしている窓（今は黒い窓：`cmd.exe` 13048・`claude.exe` 5532。番号は下の命令で確かめる）の claude と cmd には、どの段でも触らない（止めない・閉じない）。`Stop-ScheduledTask`・`Unregister-ScheduledTask` は打たない。**
- PowerShell 5.1 は BOM の無い UTF-8 を読み違える（kekka/0011b）。この紙の命令を `.ps1` に保存して回す時は、BOM 付き UTF-8 にする（`Out-File -Encoding utf8`）。
- 止めた 4 本（ClaudeShadowRun・ClaudeDailyReboot・ClaudeEdgeSweep・ClaudeSweepChecks）は止めたまま。
- 許し・門・見張り・鉤・Defender・settings.json を変えない。
- パソコンを再起動しない。
- 一代目の受信箱（inbox.txt）と橋を取らない。
- 人の名、鍵・合い言葉・トークン・知らせの名・番地・本体の続き番号（シリアル）を、画面にも結果の紙にも出さない。結果の紙は公開の場所に載る。使う人の名は書かず、`~` で書く。コマンドラインそのものも紙に写さない。
- するのは下の 0・5・6 だけ。気づいた事は直さず、結果の紙に書く。
- 鈴（枝 senko）・main・koushu-handan・koushu-voice・research には押さない。書くのは koushu-state の枝 nidaime の `kekka/` だけで、`gh api` の contents で一枚ずつ載せる（手元の置き場の枝は替えない）。
- 書き替える前に、同じ場所へ写し（`.bak-w1025`）を取る。消す物は無い。
- 確かめていない事を「済み」と書かない。読めない所は「読めない」と書く。見込みで埋めない。
- claude-loop.cmd は直に走らせない。起こすのは段5の予定の仕事だけ。
- 権限の見張りに断られた、または管理者が要ると出た命令は、やり直さない・別の道でしない。命令と出た字を `kekka/0005-ireru2.md` に書く。

## 0 始める前に done.txt に 0005 があるかを読む

`~/.claude/nidaime-done.txt` に `0005-ireru2b.md` があるかを読むだけ。書かない。無ければ結果に「done.txt に 0005 が無い」と書いて、段5へ進む。

```
Get-Content "$env:USERPROFILE\.claude\nidaime-done.txt"
```

## 5 黒い窓（落ちた後・ログオンの後に同じ形で起き直る所を作る）

遠隔の名は `koushu-nidaime`。名と二代目の起こし言葉は `claude-loop.cmd` が役を読んで決める。

### 5-1 claude-loop.cmd を置く

1. `~/.claude` に `role.ps1`・`loop-guard.ps1`・`pick-resume.ps1` が在り、`~/.local/bin/claude.exe` が在るのを見る。一つでも無ければ段5はせず、無い名を書いて段6の 1 へ。
2. 前の `~/.claude/claude-loop.cmd` があれば `claude-loop.cmd.bak-w1025` へ写す。
3. 枝 nidaime の `claude-loop.cmd.draft` を下ろし、一代目の道を `%USERPROFILE%` に替え、二代目の起こし言葉に「紙を取らない」を足して、ASCII・CRLF で置く：

```
$raw = gh api "repos/kfsr148-art/koushu-state/contents/claude-loop.cmd.draft?ref=nidaime" --jq .content
if ($LASTEXITCODE -ne 0) { throw 'download failed' }
$t = [Text.Encoding]::ASCII.GetString([Convert]::FromBase64String((($raw -join '') -replace '\s','')))
$t = $t.Replace('C:\Users\user','%USERPROFILE%').Replace('C:/Users/user','%USERPROFILE%')
$t = $t.Replace('do not read inbox.txt or the bridge. wait for the user.','do not read inbox.txt or the bridge. do not take shigoto papers and do not follow tsugi.md. wait for the user.')
$t = ($t -replace "`r`n","`n") -replace "`n","`r`n"
[IO.File]::WriteAllText("$env:USERPROFILE\.claude\claude-loop.cmd", $t, [Text.Encoding]::ASCII)
Select-String -Path "$env:USERPROFILE\.claude\claude-loop.cmd" -Pattern 'BOOT_PROMPT=boot: this is the second','--remote-control %RC_NAME%','goto dup','set "CLAUDECODE="'
```

4. 四つの文字列（二代目の起こし言葉・`--remote-control %RC_NAME%`・`goto dup`・`set "CLAUDECODE="`）の行が出るのを見る。`goto dup` は「黒い窓が既に走っていれば二つ目を起こさない」の行で、無ければ 5-4 の Run の試しをしない。`CLAUDE_EXE` は `%USERPROFILE%\.local\bin\claude.exe`（11:45 に起こした実の道と同じ）。二代目の起こし言葉が「受信箱と橋を読まない・紙を取らない・待つ」になっている事を結果に書く。黒い窓（遠隔の窓）は紙を取らない。

### 5-2 字を選ぶ状態で固まらないようにする

黒い窓だけ字の選びを切る。窓の題は `Claude Code nidaime`（5-3 の `start "<題>"` に渡す字）。`HKCU\Console\Claude Code nidaime` に `QuickEdit`=0 を書く。`HKCU\Console` 本体は変えない。窓の題の鍵は窓が開く時に読まれるので、5-3 の起こしより先に書く。`claude-loop.cmd` に題の行は足さない。前の値を控える（控えが在れば上書きしない）。今開いている 11:55 の窓には効かない（次に起きる窓から）。

```
$k = 'HKCU:\Console\Claude Code nidaime'
$f = "$env:USERPROFILE\.claude\nidaime-quickedit-before.txt"
$v = (Get-ItemProperty $k -ErrorAction SilentlyContinue).QuickEdit
if (-not (Test-Path $f)) { $(if (-not (Test-Path $k)) { 'nokey' } elseif ($null -eq $v) { 'none' } else { $v }) | Out-File -Encoding ascii $f }
if (-not (Test-Path $k)) { New-Item -Path $k | Out-Null }
New-ItemProperty -Path $k -Name QuickEdit -PropertyType DWord -Value 0 -Force | Out-Null
(Get-ItemProperty $k).QuickEdit
```

戻し方（控えが `nokey` の時、鍵を消す一行）：`Remove-Item 'HKCU:\Console\Claude Code nidaime'`。控えが数なら `Set-ItemProperty 'HKCU:\Console\Claude Code nidaime' -Name QuickEdit -Value <控えの数>`、`none` なら `Remove-ItemProperty 'HKCU:\Console\Claude Code nidaime' -Name QuickEdit`。

**Revive が起こす窓の分。** 二代目の revive の台本を読むだけで開き（`~\.claude\revive-claude.ps1`。無ければ予定の仕事 `ClaudeRevive` の起こす台本）、`start "<題>"` の題を拾う。台本は書き替えない。

```
$r = "$env:USERPROFILE\.claude\revive-claude.ps1"
$titles = @()
if (Test-Path -LiteralPath $r) { $titles = @(Get-Content -LiteralPath $r -Encoding UTF8 | Where-Object { $_ -notmatch '^\s*#' } | ForEach-Object { [regex]::Matches($_, '\bstart\s+[`\\]?"([^"`\\$]+)[`\\]?"') } | ForEach-Object { $_.Groups[1].Value } | Select-Object -Unique) }
"titles=$($titles -join ' | ')"
```

拾えた題が `Claude Code nidaime` と違えば、その題ごとに同じく書く（控えは題の順に一行ずつ足し、同じ題が控えに在れば上書きしない）。

```
$f = "$env:USERPROFILE\.claude\nidaime-quickedit-revive-before.txt"
foreach ($title in @($titles | Where-Object { $_ -ne 'Claude Code nidaime' })) {
  $k = "HKCU:\Console\$title"
  $v = (Get-ItemProperty -LiteralPath $k -ErrorAction SilentlyContinue).QuickEdit
  $before = if (-not (Test-Path -LiteralPath $k)) { 'nokey' } elseif ($null -eq $v) { 'none' } else { $v }
  if (-not ((Test-Path $f) -and (Get-Content $f -Encoding UTF8 | Where-Object { $_.StartsWith("$title`t") }))) { "$title`t$before" | Out-File -Append -Encoding utf8 $f }
  if (-not (Test-Path -LiteralPath $k)) { New-Item -Path $k | Out-Null }
  New-ItemProperty -LiteralPath $k -Name QuickEdit -PropertyType DWord -Value 0 -Force | Out-Null
  "$title = $((Get-ItemProperty -LiteralPath $k).QuickEdit)"
}
```

戻し方（控えの題ごと）：控えが `nokey` なら `Remove-Item -LiteralPath 'HKCU:\Console\<題>'`。数なら `Set-ItemProperty -LiteralPath 'HKCU:\Console\<題>' -Name QuickEdit -Value <控えの数>`、`none` なら `Remove-ItemProperty -LiteralPath 'HKCU:\Console\<題>' -Name QuickEdit`。

ただし台本に `start` の題が無く、`schtasks.exe` で予定の仕事 `ClaudeCodeAtLogon` を叩いて起こす作りなら（一代目の revive-claude.ps1 はこの作り）、題は 5-3 の `Claude Code nidaime` と同じなので足す鍵は無い。そう結果に書く。

上のどちらでもなく、台本が無い・題が拾えない時は、結果に「Revive の題が拾えず QuickEdit は黒い窓の題だけ」と書き、段は止めずに 5-3 へ進む。

### 5-3 ログオン時の予定の仕事 ClaudeCodeAtLogon

一代目と同じ設定：LogonTrigger・DisallowStartIfOnBatteries False・StopIfGoingOnBatteries False・WakeToRun False・IgnoreNew・ExecutionTimeLimit PT0S。起こす形は `cmd.exe /c start "<題>" /D "<作業の場所>" cmd.exe /k <claude-loop.cmd>`。遠隔の名は引数 `--remote-control koushu-nidaime` で渡した名が題になる（https://code.claude.com/docs/en/remote-control の「Connect from another device」）。`--name=` は使わない。

作業の場所は、二代目で信頼済みの場所にする。`~\.claude.json` は読むだけで開き、`projects` の中で `hasTrustDialogAccepted` が true の道を選ぶ（`~\Downloads\taba` がそうなら、それが先。黒い窓が信頼の問い無しで起きた場所）。`.claude.json` と信頼の設定は書き替えない。信頼されていない場所では対話の窓が信頼を訊いて止まり、家の場所の信頼は残らない（https://code.claude.com/docs/en/permissions）。

```
Add-Type -AssemblyName System.Web.Extensions
$js = New-Object System.Web.Script.Serialization.JavaScriptSerializer; $js.MaxJsonLength = [int]::MaxValue
$c = $js.DeserializeObject([IO.File]::ReadAllText("$env:USERPROFILE\.claude.json"))
$ok = @($c['projects'].Keys | Where-Object { $c['projects'][$_]['hasTrustDialogAccepted'] -eq $true } | ForEach-Object { $_.Replace('/','\').TrimEnd('\') } | Where-Object { $_ -ne $env:USERPROFILE -and (Test-Path -LiteralPath $_ -PathType Container) })
$here = (Get-Location).Path.TrimEnd('\')
$taba = Join-Path $env:USERPROFILE 'Downloads\taba'
$dir = if ($ok -contains $taba) { $taba } elseif ($ok -contains $here) { $here } else { $ok | Select-Object -First 1 }
$asks = -not $dir; if ($asks) { $dir = (Get-Location).Path }
"trusted=$($ok.Count) asks=$asks"
```

選んだ道は、家の場所を `~` にして結果に書く（`"$dir".Replace($env:USERPROFILE,'~')`。`/D` は `~\Downloads\taba` になるはず。違えば見た道を書く）。

`asks=True`（信頼済みの場所が一つも無い・読めない）なら、予定の仕事の `/D` はこの紙をしている窓（今は黒い窓）が今いる場所にし、5-4 の Run の試しはしない。`.claude.json` は書かない。問いに代わりに答えない。結果に「信頼の問いが出ている所で止まっている・本人が一度押す」と書き、段5は済みにしない。変数は次の命令に残らないので、登録の命令はこの命令と同じ一回で打つか、選んだ道を入れ直す。

同じ名が在るかを先に読む。

```
$old = Get-ScheduledTask -TaskName ClaudeCodeAtLogon -ErrorAction SilentlyContinue
if ($old) { Export-ScheduledTask -TaskName ClaudeCodeAtLogon | Out-File "$env:USERPROFILE\.claude\ClaudeCodeAtLogon.xml.bak-w1025"; $old.State; $old.Actions; $old.Triggers; $old.Settings }
```

在れば、上と違う所だけを `Set-ScheduledTask` で揃える。合っていれば何もしない。無ければ足す。今の仕事の `/D` は `~\Desktop\mahjong\koushu-handan` なので、選んだ信頼済みの場所に替える：下の `$a` を作った後、`Register-ScheduledTask` の代わりに `Set-ScheduledTask -TaskName ClaudeCodeAtLogon -Action $a` を打つ。`claude-loop.cmd` に `cd` は無いので、起こした場所は `/D` で決まる。

```
if (-not $dir) { throw 'no trusted dir' }; $a = New-ScheduledTaskAction -Execute "$env:WINDIR\System32\cmd.exe" -Argument ('/c start "Claude Code nidaime" /D "' + $dir + '" cmd.exe /k "' + $env:USERPROFILE + '\.claude\claude-loop.cmd"')
$t = New-ScheduledTaskTrigger -AtLogOn -User $env:USERNAME
$s = New-ScheduledTaskSettingsSet -MultipleInstances IgnoreNew -ExecutionTimeLimit ([TimeSpan]::Zero) -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries
Register-ScheduledTask -TaskName ClaudeCodeAtLogon -Action $a -Trigger $t -Settings $s
```

止めた 4 本の名の仕事は触らない。同じ起こし方の仕事が 4 本の中に在ったら、そのままにして札へ返す（結果に書く）。

**空きメモリの門（起こす前に）。** 空きを読み、600MB 未満なら、下の輪の窓を閉じる段と 5-4 の Run の試しをせず、結果に「空き N MB で起こさなかった」（N は読んだ数）と書き、段5を済みにせず段6の 1 へ。
訳：二代目の本物の値で、黒い窓と青い窓が起きたまま裏の claude を一度回して、空きは 720MB から一番減って 666MB（kekka/0011b）。参考：一代目の対話の claude 1 本は WS 245MB・Private 340MB（12-24 11:4x に一代目で測った・6 時間動いた後）。12:00 ごろの空きは 656MB（kekka/0013）で、門の 600MB の上。

```
$mb = [int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1024); "free=$mb MB stop=$($mb -lt 600)"
```

**止まった輪の窓を閉じる（起こす前に）。** 08:29:36 に起きた claude-loop の cmd が、中に claude の無いまま開いている。`ClaudeRevive` はこれを生きていると見て起こさない。claude-loop の cmd のうち、子に `claude.exe` が無い物だけを、PID と起きた刻を控えてから閉じる。子に claude がある物は触らない。輪は起こし直しの間（10 秒）も子が無いので、30 秒空けて二度とも無い物だけにする。11:55 の黒い窓はこれに当たらない（cmd の CommandLine に `claude-loop.cmd` が無く、子に claude がある）。下の命令は、黒い窓の claude の親と、この紙をしている窓（自分の `$PID` から親を辿った `claude.exe` と `cmd.exe`）を名指しで外す。

```
function Get-Self { $all = Get-CimInstance Win32_Process; $p = $all | Where-Object { $_.ProcessId -eq $PID }; $seen = @(); while ($p -and $seen -notcontains $p.ProcessId) { $seen += $p.ProcessId; $p = $all | Where-Object { $_.ProcessId -eq $p.ParentProcessId } }; $seen }
$self = @(Get-Self)   # this PowerShell and all its parents: claude.exe, cmd.exe of this window
"self=$($self -join ',')"
function Get-Stale { $all = Get-CimInstance Win32_Process; $all | Where-Object { $p = $_; $p.Name -eq 'cmd.exe' -and $p.ProcessId -ne $PID -and $p.CommandLine -match 'claude-loop\.cmd' -and $p.CommandLine -notmatch '\sstart\s' -and -not ($all | Where-Object { $_.ParentProcessId -eq $p.ProcessId -and $_.Name -eq 'claude.exe' }) } }
$first = @(Get-Stale | ForEach-Object { $_.ProcessId })
Start-Sleep -Seconds 30
$stale = @(Get-Stale | Where-Object { $first -contains $_.ProcessId })
$black = @(Get-CimInstance Win32_Process -Filter "Name='claude.exe'" | Where-Object { $_.CommandLine -match '--remote-control\s+koushu-nidaime' } | ForEach-Object { $_.ParentProcessId })
$stale = @($stale | Where-Object { $black -notcontains $_.ProcessId })
$stale = @($stale | Where-Object { $self -notcontains $_.ProcessId })
"black-parent=$($black -join ',') stale=$(@($stale | ForEach-Object { $_.ProcessId }) -join ',')"
$stale | ForEach-Object { "$($_.ProcessId) $($_.CreationDate.ToString('yyyy-MM-dd HH:mm:ss'))" } | Tee-Object -FilePath "$env:USERPROFILE\.claude\nidaime-closed-loop.txt" -Append
$stale | ForEach-Object { Stop-Process -Id $_.ProcessId }
```

控えた PID と刻を結果に書く。無ければ「無い」と書く。断られたら、やり直さず、出た字を書く。

ここでは起こさない（黒い窓は起きている）。予定の仕事を Run する試しは 5-4。

### 5-4 今の黒い窓を確かめ、起き直りの形を止めずに試す

今の窓は落とさない・止めない。落として起き直る試しはしない。

```
function Get-Black { Get-CimInstance Win32_Process -Filter "Name='claude.exe'" | Where-Object { $_.CommandLine -match '--remote-control\s+koushu-nidaime' } | Select-Object ProcessId,ParentProcessId,CreationDate }
Get-Black
```

1. `Get-Black` が一つだけ出るのを見る（11:55:07 に起きた窓。`claude.exe` 5532・親は `cmd.exe` 13048）。刻・PID・親 PID を書く。出ない時は「出ない」と書き、2 はせず 3 へ。二つ以上の時は全部の刻と PID を書き、止めずに段6の 1 へ。
2. 5 秒おきに最大 5 分待って見る（一回の命令が長くならないよう、1 分ずつに分けて打ってよい）：(a) その claude.exe の CommandLine に `--remote-control koushu-nidaime` がある（`Get-Black` に出る）、(b) `sessions\<PID>.json` に bridgeSessionId がある。

```
$sf = "$env:USERPROFILE\.claude\sessions\<PID>.json"; $j = $null
for ($i = 0; $i -lt 12; $i++) {
  if (Test-Path -LiteralPath $sf) {
    try { $j = (Get-Content -LiteralPath $sf -Raw -Encoding UTF8) | ConvertFrom-Json } catch { }
    if ($j -and $j.bridgeSessionId) { break }
  }
  Start-Sleep -Seconds 5
}
"bridge=$([bool]$j.bridgeSessionId) name=$($j.name) nameSource=$($j.nameSource)"
```

   どちらかが無ければ、見た値を結果に書き、段5を済みにしない。`name`・`nameSource` は手元の既定の名（場所の名と 2 字・https://code.claude.com/docs/en/sessions）で、遠隔の題ではない。判定に使わず、見た値を段6にそのまま書く。bridgeSessionId の値そのものは書かない（有る・無しだけ）。
3. Run の試し（二つ目が起きないのを見る）。前に三つを見る：5-1 の `goto dup` の行がある・上の空きメモリの門が 600MB 以上・`asks=False`。一つでも欠ければ打たず、そう書く。起きる前の PID を控え、後との差で新しい物を決める。下は一回の命令で打つ。

```
function Get-Black { Get-CimInstance Win32_Process -Filter "Name='claude.exe'" | Where-Object { $_.CommandLine -match '--remote-control\s+koushu-nidaime' } }
function Get-Self { $all = Get-CimInstance Win32_Process; $p = $all | Where-Object { $_.ProcessId -eq $PID }; $seen = @(); while ($p -and $seen -notcontains $p.ProcessId) { $seen += $p.ProcessId; $p = $all | Where-Object { $_.ProcessId -eq $p.ParentProcessId } }; $seen }
$self = @(Get-Self)
$before = @(Get-Black | ForEach-Object { $_.ProcessId })
Start-ScheduledTask -TaskName ClaudeCodeAtLogon
Start-Sleep -Seconds 50
$new = @(Get-Black | Where-Object { $before -notcontains $_.ProcessId -and $self -notcontains $_.ProcessId })
"before=$($before -join ',') after=$(@(Get-Black | ForEach-Object { $_.ProcessId }) -join ',') new=$(@($new | ForEach-Object { $_.ProcessId }) -join ',')"
if ($before.Count -ge 1) { foreach ($n in $new) { Stop-Process -Id $n.ProcessId; if ($self -notcontains $n.ParentProcessId) { Stop-Process -Id $n.ParentProcessId } } }
Get-Content "$env:USERPROFILE\.claude\claude-loop-start.log" -Tail 3
```

   黒い窓が生きていた時：`new` が空で、記録の終わりに `dup: already running, not started` があるのを見る。`new` があれば「二つ起きた」と PID を書き（上の命令が新しい方の claude と cmd だけを止める。前からいた窓と自分の窓は止めない）、段5を済みにしない。`before` が空だった時：一つ起きて残る。2 を同じく見る。

4. `ClaudeRevive` が二代目に在るかを読む（`Get-ScheduledTask -TaskName ClaudeRevive -ErrorAction SilentlyContinue`）。無い・違う時は足さず・直さず、書くだけ。止めた物は止めたまま。
5. 落ちた後に本当に起き直る所は、落とす試しをしないので「分からん」と書く。スマホの Code の一覧に `koushu-nidaime` が出るのは、本人が見た（12-24 11:52）と書く。

### 5-5 青い窓は閉じてよいかを読むだけで確かめる

何も止めない・閉じない。黒い窓（この紙をしている窓）の `cmd.exe` と `claude.exe` が、青い窓の PowerShell と、親・job・conhost で別なのを読む。

```
Add-Type -Namespace W -Name J -MemberDefinition '[DllImport("kernel32.dll")] public static extern bool IsProcessInJob(IntPtr p, IntPtr j, out bool r);'
$all = Get-CimInstance Win32_Process
function Info($id) { $p = $all | Where-Object { $_.ProcessId -eq $id }; if (-not $p) { return "pid=$id none" }; $in = $false; $ok = $false; try { $ok = [W.J]::IsProcessInJob((Get-Process -Id $id).Handle, [IntPtr]::Zero, [ref]$in) } catch { }; $con = @($all | Where-Object { $_.Name -eq 'conhost.exe' -and $_.ParentProcessId -eq $id } | ForEach-Object { $_.ProcessId }) -join ','; "$($p.Name) pid=$id parent=$($p.ParentProcessId) job=$(if ($ok) { $in } else { 'unreadable' }) conhost=$con" }
foreach ($c in @($all | Where-Object { $_.Name -eq 'claude.exe' -and $_.CommandLine -match '--remote-control|--rc' })) { $who = if ($c.CommandLine -match '--remote-control\s+koushu-nidaime') { 'black' } else { 'other' }; "$who $(Info $c.ProcessId)"; "$who-parent $(Info $c.ParentProcessId)" }
```

黒い `cmd.exe` の親が青い窓の PowerShell でも青い claude でもなく、conhost の番号が違い、黒い `cmd.exe` の job が False なら「青い窓は閉じてよい形」と書く。違う・読めない・青い窓がもう無い時は、見たままを書く。青い窓は閉じない（閉じるのは本人か次の紙）。本当に閉じて確かめてはいないので、「閉じても黒い窓が残る事は見込み」と書き添える。

## 6 結果を書く

1. `kekka/0005-ireru2.md` に書いて載せる：書いた刻、0・5 それぞれ「済み／まだ／分からん」、黒い窓（11:55:07）の刻と、`sessions\<PID>.json` で見た `name`・`nameSource`・bridgeSessionId の有る無しそのまま、PID（Run の試しの前と後）、二代目の起こし言葉、QuickEdit の前の値（`HKCU\Console\Claude Code nidaime`）、選んだ信頼済みの場所、閉じた輪の窓の PID と起きた刻、空きメモリ、Run の試しの記録の行、信頼の問いで止まったか、5-5 の見た物、残り。
2. 仮の待ちは紙 a の段6の 5 が止める。b は仮の待ちに触らない・`nidaime-done.txt` に書かない・新しい紙を取らない（0005 は今している紙）。
