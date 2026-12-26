**段 11〜14 は枠 1113 で足した物。** この紙の「守る事」の 18 行目（置き換えるのは段 5 等の物だけ）と 21 行目（するのは 0〜10 だけ・予定の仕事を変えないの例外は段 10 だけ）の例外は、この四つの段の次の三つだけ：`nidaime-iki.ps1` の入れ替え一つ（段 11）と、有効な予定の仕事 `ClaudeNidaimeAizuUke` 一つ（段 12。台本 `nidaime-aizu-uke.ps1` を新しく置く）と、`nidaime-reboot.ps1` の入れ替え一つ（段 14。予定の仕事 `ClaudeNidaimeReboot` は触らない）。それ以外の「守る事」は、そのまま守る。

## 11 生きている印に三つの値を足す（枠 1113）

段 0〜10 が済んでから（途中で止めた時は、その後に）する。`nidaime-iki.ps1` を、`win_busy`（窓の会話が仕事中か）・`win_at`（その会話の記録が最後に書かれた刻・epoch 秒）・`floor`（`{floor, run, m}`。floor は前の回の並べる本数とその回の頭で待っていた紙の数の小さい方、run はその回で一番多く走った本数、m は今待っている紙の数）を足した物に入れ替える。今ある値と字は変わらない（足すだけ）。`win_busy`・`win_at` は、分からない時は null になり、`null_why` に訳が出る。`floor` は、分からない時は欄ごと書かれず、`null_why.floor` に訳が出る。`floor` が出るのは、ClaudeNidaime の回が紙の一覧を読んだ時で、置き場の台本が段 5 の物（同時に何本も回す物）で、`nidaime-heiretsu.tsv` の最後の行が 30 分より新しく、その前の一覧の行が `iki\iki-log.tsv` に在る時だけ。

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| nidaime-iki.ps1 | `nidaime-iki-w1113.ps1` | `F87DCB0F8F9DAB924945376645B698C5CFA9865BDAF465816073F47451E51EBA` |

1. 写しを取る（在れば作り直さない）：

```
$c = "$env:USERPROFILE\.claude"; $p = "$c\nidaime-iki.ps1"
if ((Test-Path $p) -and -not (Test-Path "$p.before-w1113")) { Copy-Item $p "$p.before-w1113" }
(Get-FileHash "$p.before-w1113" -Algorithm SHA256).Hash
```

写しの SHA256 が `4DB2DE40931812CB3FE6B3A9711A91625E1DB5FAC11F180991C88581B44E3EAB`（その7 の物：段 3 で その7 が置く `nidaime-iki.ps1`・say_held を足した物。段 0〜10 の後の二代目の台本はこれ）でなければ、置かずに止め、出た値の頭 16 字を結果に書く。

2. 枝から取って `.new` に置き、SHA256 と構文を見る：

```
$c = "$env:USERPROFILE\.claude"
$b = gh api "repos/kfsr148-art/koushu-state/contents/nidaime-iki-w1113.ps1`?ref=nidaime" --jq .content
[IO.File]::WriteAllBytes("$c\nidaime-iki.ps1.new", [Convert]::FromBase64String(($b -join '')))
(Get-FileHash "$c\nidaime-iki.ps1.new" -Algorithm SHA256).Hash
$null = [scriptblock]::Create((Get-Content -Raw "$c\nidaime-iki.ps1.new")); 'syntax ok'
```

SHA256 が表と違うか、構文で落ちたら、置かずに止める（`.new` は残す・消さない）。

3. 入れ替える（ClaudeNidaime が Running でなく、`nidaime-shigoto.lock` が無い時だけ。そうでなければ 1 分おきに 25 分まで待つ。それでもそうならなければ、置かずに訳を結果に書く）：

```
$c = "$env:USERPROFILE\.claude"
if ((Get-ScheduledTask -TaskName ClaudeNidaime).State -ne 'Running' -and -not (Test-Path "$c\nidaime-shigoto.lock")) {
  Copy-Item -Force "$c\nidaime-iki.ps1.new" "$c\nidaime-iki.ps1"
  'nidaime-iki.ps1 ' + (Get-FileHash "$c\nidaime-iki.ps1" -Algorithm SHA256).Hash
} else { 'running or locked: not placed' }
```

置いた後の SHA256 が表と違えば、戻し方で戻す。

戻し方：`Copy-Item -Force "$c\nidaime-iki.ps1.before-w1113" "$c\nidaime-iki.ps1"` を打ち、SHA256 が写しと同じに戻った事を見て、戻した刻を結果に書く。

## 12 三代目の合図の受け手を置く（枠 1113）

`nidaime-aizu-uke.ps1` を新しく置き、5 分おきに走る予定の仕事 `ClaudeNidaimeAizuUke` を作る。受け手は、三代目が送る `ni-okoshi` だけを受け、署名・刻（600 秒より古い／120 秒より先は捨てる）・一度見た nonce・30 分に一度・03:25〜05:15 は何もしない、を見て、合った時に `aizu-okoshi.json`（刻と nonce だけ）と `aizu-uke.log` に一行を書く。それ以外は何もしない（窓を開き直さない・ClaudeNidaime を起こさない・何も送らない・一代目あての合図は読まずに捨てる）。鍵は `aizu-kagi-ni.txt`（64 桁の 16 進）、話題の名は `aizu-saki.txt` から読む（三代目が二代目あてに使う物と同じ名・同じ中身の二つ）。鍵と話題の名はどこにも書かない。どちらかが無い・形が違う時は、受け手は受けずに記録へ一行だけ書く（中身は書かない）。

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| nidaime-aizu-uke.ps1 | `nidaime-aizu-uke-w1113.ps1` | `02574A15BCC5F354F85CB25E520A5729E7670B4ED6DCEC64C6F9B2ED35B25E2D` |

1. 写し：新しく置く物なので、同じ名が既に在れば置かずに止める（上書きしない・消さない）。`aizu-kagi-ni.txt` と `aizu-saki.txt` は、在るかと形が合うかだけを見る（中身は表に出さない・結果にも書かない）：

```
$c = "$env:USERPROFILE\.claude"
function Read-One($p) { if (Test-Path -LiteralPath $p) { return ([IO.File]::ReadAllText($p)).Trim().TrimStart([char]0xFEFF).Trim() }; return '' }
'uke there: ' + (Test-Path "$c\nidaime-aizu-uke.ps1")
'kagi form ok: ' + ((Read-One "$c\aizu-kagi-ni.txt") -match '^[0-9a-f]{64}$')
'saki form ok: ' + ((Read-One "$c\aizu-saki.txt") -match '^[A-Za-z0-9_-]{8,64}$')
```

`kagi form ok` か `saki form ok` が True でなければ、段 12 をここで止め（置かない・仕事を作らない）、どちらが無いか形が違うかだけを `kekka/ireru8.md` に書いて返す（中身は書かない・この窓で作らない）。

2. 枝から取って SHA256 と構文を見る：

```
$c = "$env:USERPROFILE\.claude"
$b = gh api "repos/kfsr148-art/koushu-state/contents/nidaime-aizu-uke-w1113.ps1`?ref=nidaime" --jq .content
[IO.File]::WriteAllBytes("$c\nidaime-aizu-uke.ps1.new", [Convert]::FromBase64String(($b -join '')))
(Get-FileHash "$c\nidaime-aizu-uke.ps1.new" -Algorithm SHA256).Hash
$null = [scriptblock]::Create((Get-Content -Raw "$c\nidaime-aizu-uke.ps1.new")); 'syntax ok'
```

SHA256 が表と違うか、構文で落ちたら、置かずに止める（`.new` は残す・消さない）。仕事（4）も作らない。

3. 合えば置く：

```
$c = "$env:USERPROFILE\.claude"
if (-not (Test-Path "$c\nidaime-aizu-uke.ps1")) { Move-Item "$c\nidaime-aizu-uke.ps1.new" "$c\nidaime-aizu-uke.ps1"; 'placed' } else { 'already there: not placed' }
```

4. 予定の仕事を作る（段 10 と同じ形：`run-hidden.vbs` 越し・Interactive・Limited・`-Password` を使わない・IgnoreNew）。同じ名の仕事が既に在れば作らない。作った後に一度も走らせない（`Start-ScheduledTask`・`schtasks /run` を打たない。次の 5 分の刻で自分で走る）：

```
$c = "$env:USERPROFILE\.claude"
if (-not (Get-ScheduledTask -TaskName ClaudeNidaimeAizuUke -ErrorAction SilentlyContinue)) {
  $ps = "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe"
  $arg = '-NoProfile -ExecutionPolicy Bypass -File "' + "$c\nidaime-aizu-uke.ps1" + '"'
  if (Test-Path "$c\run-hidden.vbs") { $act = New-ScheduledTaskAction -Execute "$env:SystemRoot\System32\wscript.exe" -Argument ('//B //Nologo "' + "$c\run-hidden.vbs" + '" "' + $ps + '" ' + $arg) }
  else { $act = New-ScheduledTaskAction -Execute $ps -Argument $arg }
  $tr = New-ScheduledTaskTrigger -Once -At ((Get-Date).Date.AddMinutes(5 * [Math]::Ceiling(((Get-Date) - (Get-Date).Date).TotalMinutes / 5))) -RepetitionInterval (New-TimeSpan -Minutes 5) -RepetitionDuration (New-TimeSpan -Days 3650)
  $set = New-ScheduledTaskSettingsSet -MultipleInstances IgnoreNew -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Minutes 2)
  $pr = New-ScheduledTaskPrincipal -UserId ([Security.Principal.WindowsIdentity]::GetCurrent().Name) -LogonType Interactive -RunLevel Limited
  Register-ScheduledTask -TaskName ClaudeNidaimeAizuUke -Action $act -Trigger $tr -Settings $set -Principal $pr -Description 'w1113: receive the third machine signal ni-okoshi (mark and log only).' | Out-Null
}
$t = Get-ScheduledTask -TaskName ClaudeNidaimeAizuUke; 'State ' + $t.State + ' / ' + $t.Principal.LogonType + ' / ' + $t.Principal.RunLevel
```

管理者が要ると出たら、作らずに、出た字（伏せを通す）を結果に書いて止める。打ち直さない・別の書き方で作らない。

戻し方：`Disable-ScheduledTask -TaskName ClaudeNidaimeAizuUke` を一度打ち、State が Disabled になった事を見る（仕事も台本も消さない）。

## 13 置いた後を読んで返す（枠 1113）

段 11 の後の ClaudeNidaime の回が一覧を読み終えるのを待つ（1 分おき・25 分まで）。読み終えた見分け方：`iki\iki.json` の `t` が段 11 で置いた刻より後で、`matsu` が null でない（一覧を読んだ時だけ数が入る）。25 分のうちにそうならなければ、そのまま読んで「一覧の後の印はまだ」と書く。それから `iki\iki.json` を読み、次を結果に書く（伏せを通す）：

```
$c = "$env:USERPROFILE\.claude"
$j = Get-Content -Raw "$c\iki\iki.json" | ConvertFrom-Json
'win_busy=' + $j.win_busy + ' win_at=' + $j.win_at + ' floor=' + ($j.floor | ConvertTo-Json -Compress)
'why: win_busy=' + $j.null_why.win_busy + ' / win_at=' + $j.null_why.win_at + ' / floor=' + $j.null_why.floor
if (Test-Path "$c\iki\iki-err.txt") { Get-Content "$c\iki\iki-err.txt" -Tail 3 }
if (Test-Path "$c\aizu-uke.log") { Get-Content "$c\aizu-uke.log" -Tail 3 }
(Get-ScheduledTaskInfo -TaskName ClaudeNidaimeAizuUke) | Select LastRunTime,LastTaskResult,NextRunTime
```

`kekka/ireru8.md` に段 11・12・13 の行として、写しの SHA（頭 16 字）・置いた SHA が表と合ったか・置いた刻・三つの値（出なかった物は `null_why` の訳）・`iki-err.txt` の新しい行・受け手の記録の最後の 3 行・仕事の State と LastTaskResult を足す（前の行は全部残す）。会話の名・宛先の字・鍵・話題の名は書かない。`win_at` が 20 分より古く `win_busy` が真なら、その事も一行書く（三代目はそれを固まりと読む）。

## 14 再起動の台本を /g に替える（枠 1113・足し13）

段 10 が済んでから（段 11〜13 の後でよい）する。`nidaime-reboot.ps1` の `shutdown /r /t 60` と書いた三か所（40 行目の打つ所・13 行目の注・39 行目の記録の字）を `/g /t 60` に替えた物に入れ替える。ほかの字は一字も変わらない（記録が「/r で落とした」と嘘を書かないよう、注と記録の字も同じに替えた）。`/g` は再起動の後に、設定の「更新または再起動の後に、サインイン情報を使ってデバイスのセットアップを自動的に完了」がオンなら前の人で入って鍵をかけた形になる。`/r` ではこれが効かず、入力待ちで止まる。予定の仕事 `ClaudeNidaimeReboot` は触らない（窓は有効にしない・作り直さない。有効にするのは本人）。パスワードと暗証番号には触れない・訊かない・書かない。

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| nidaime-reboot.ps1 | `nidaime-reboot-w1113g.ps1` | `1FA98F69F3615BDCAA8F79C575B5F6406542C90554F4A00F3E4850F6AE0801FD` |

1. 写しを取る（在れば作り直さない）：

```
$c = "$env:USERPROFILE\.claude"; $p = "$c\nidaime-reboot.ps1"
if ((Test-Path $p) -and -not (Test-Path "$p.before-w1113g")) { Copy-Item $p "$p.before-w1113g" }
(Get-FileHash "$p.before-w1113g" -Algorithm SHA256).Hash
```

写しの SHA256 が `41299AC0E9D4252F4DD5F5933E802E552A94BCA0D388804855F5E5686E05A0CF`（段 10 で置いた物）でなければ、置かずに止め、出た値の頭 16 字を結果に書く。`nidaime-reboot.ps1` が無ければ（段 10 で置いていなければ）何もせずに止める。

2. 枝から取って `.new` に置き、SHA256 と構文を見る：

```
$c = "$env:USERPROFILE\.claude"
$b = gh api "repos/kfsr148-art/koushu-state/contents/nidaime-reboot-w1113g.ps1`?ref=nidaime" --jq .content
[IO.File]::WriteAllBytes("$c\nidaime-reboot.ps1.new", [Convert]::FromBase64String((($b -join '') -replace '\s','')))
(Get-FileHash "$c\nidaime-reboot.ps1.new" -Algorithm SHA256).Hash
try { $null = [scriptblock]::Create((Get-Content -Raw "$c\nidaime-reboot.ps1.new")); 'syntax ok' } catch { 'syntax NG: ' + $_.Exception.GetType().Name }
```

SHA256 が表と合わないか `syntax ok` が出なければ、置かずに止め、`.new` はそのまま残す。

3. 合えば置き替え、読み直す：

```
$c = "$env:USERPROFILE\.claude"
Move-Item -Force "$c\nidaime-reboot.ps1.new" "$c\nidaime-reboot.ps1"
(Get-FileHash "$c\nidaime-reboot.ps1" -Algorithm SHA256).Hash
Select-String -Path "$c\nidaime-reboot.ps1" -Pattern 'shutdown.exe /g /t 60' | Select -Expand LineNumber
(Get-ScheduledTask -TaskName ClaudeNidaimeReboot).State
```

置いた SHA が表と合い、行の番号が 40 なら済み。置いた SHA が表と違うか、行の番号が 40 でなければ、下の戻し方で写しに戻し、戻した後の SHA が `41299AC0E9D4252F4DD5F5933E802E552A94BCA0D388804855F5E5686E05A0CF` かを見て、戻した刻と SHA（頭 16 字）を結果に書いて止める。State は読むだけで、有効・無効を変えない（本人が有効にしていれば Ready のままでよい）。`kekka/ireru8.md` に段 14 の行として、写しの SHA（頭 16 字）・置いた SHA が表と合ったか・置いた刻・行の番号・State を足す（前の行は全部残す）。台本は走らせない。試しの再起動もしない。

戻し方：`Copy-Item -Force "$env:USERPROFILE\.claude\nidaime-reboot.ps1.before-w1113g" "$env:USERPROFILE\.claude\nidaime-reboot.ps1"` で元に戻す（写しは消さない）。戻した後に `(Get-FileHash "$env:USERPROFILE\.claude\nidaime-reboot.ps1" -Algorithm SHA256).Hash` が写しの SHA と同じかを見て、戻した刻を結果に書く。
