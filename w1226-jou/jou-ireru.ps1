# jou-ireru.ps1 (w1226, from w1175) -- the locks of frame 1168 for the second machine. Started by one paste line.
#   w1226: takes the place of w1225-jou (never pasted). The same set as w1175-jou with kakari.js changed (the frame 1225
#     fix + the frame 1226 --kami: toru-na / sumi / kaesu take the paper's name, kakari keeps x.hashiru and x.kamiSumi,
#     a frame is done only when all its papers are) and nidaime-shigoto.ps1 changed (Invoke-Claim and Close-Waku pass
#     the paper's name: toru-na <frame> --kami <name>, sumi / kaesu <frame> --kami <name>). jou.js, block-wait.js and
#     push-mine.ps1 are the same as before (kept when the same). Backups are <name>.backup-w1226.
#   KEEP THIS FILE ASCII-ONLY (PowerShell 5.1 reads a BOM-less file as the ANSI code page).
#   What goes in (all into the folders the w1166 installers already use; settings.json is NOT written):
#     ~/.claude/jou.js                 the count place of the locks (two stops -> that lock is off, never on again;
#                                       lock o never goes off). Counts live in ~/.claude/hooks-w1166/jou-<lock>.json.
#     ~/.claude/kakari.js              lock A: "sumi" / "oshita" look that the commits named are in origin/main
#     ~/.claude/nidaime-shigoto.ps1    lock A wired (Test-JouA): OWARI without the push -> the answer ends in TOCHUU
#     ~/.claude/hooks-w1166/block-wait.js   lock O: --no-verify, core.hooksPath, force push, a push not through
#                                       push-mine.ps1 are stopped (the hook entry in settings.json is already there
#                                       since w1166 and points at this file: only the file is changed)
#   w1173 (the four rules of the queue): kakari.js and nidaime-shigoto.ps1 carry rules 2-4; when the manifest
#     lists push-mine.ps1, it is placed too (rule 4: kakari.js oseru before git push, exit 5 = not pushed), but
#     only over a push-mine.ps1 that is the w1166 one (it names onaji.txt); else it is left and said so.
#   Lock E (.githooks/pre-commit) comes with koushu-handan main; step 5 brings the clone up with tei-soroe.ps1.
#   Lock U (kumo-set.ps1) is a first-machine script; this machine has none (its own "three outside falls" close is in
#   nidaime-shigoto.ps1 already).
#   In order:
#     1) fetch jou-manifest.txt (its SHA256 is fixed below) and every file it lists; check each SHA256. Any mismatch:
#        stop, nothing changed. Parse-check the ps1, node --check the js.
#     2) TRY ON A COPY first: a temp home with a copy of ~/.claude's files that are replaced (and of the hook's
#        neighbours mae-timeout.js / heavy-local.js); the new files are placed there and tried end to end:
#        lock O stops a force push / --no-verify / a direct git push and lets push-mine.ps1 through, and still stops
#        after three; lock A stops an unpushed commit twice and is then off and stays off; jou.js keeps "off".
#        Any FAIL: stop, the real ~/.claude is not changed.
#     3) settings.json is only READ: the PreToolUse hook must already run hooks-w1166/block-wait.js. If not: stop.
#     4) the real place: each file that differs is first copied to <name>.backup-w1226 (the first original kept),
#        then replaced. nidaime-shigoto.ps1 only while ClaudeNidaime is not Running and no live lock file
#        (waits up to -QuietWaitSec, else says so and leaves the old one).
#     5) the koushu-handan clone: tei-soroe.ps1 (fetch + merge --ff-only; a dirty tree is left as it is), then says
#        whether its .githooks/pre-commit has lock E.
#     6) the result: ~/.claude/jou-ireru-kekka.txt, and the same text as kekka/w1226-jou-ireru.md on koushu-state
#        branch nidaime (gh api contents PUT; no token is printed).
#   Undo: copy each <name>.backup-w1226 back over <name> (the hook entry was never changed).
#   Test values: -LocalDir (copy instead of fetch), -HomeDir, -CopyOnly (steps 1-2 only), -NoKekka, -SettingsPath.
param(
  [string]$BaseUrl = 'https://raw.githubusercontent.com/kfsr148-art/koushu-state/nidaime/w1226-jou',
  [string]$LocalDir = '',
  [string]$HomeDir = $env:USERPROFILE,
  [int]$QuietWaitSec = 600,
  [switch]$CopyOnly,
  [switch]$NoKekka,
  [string]$SettingsPath = '',    # test value only: read this file instead of ~/.claude/settings.json
  [string]$Part = ''             # test value only: 'o' or 'a' = only that half of the copy try, then stop (a slow machine)
)
$ErrorActionPreference = 'Stop'
try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch { }
$MANIFEST_SHA = '57C02E5B2C8B2BAD397DF5936FDE4EC7E42E4516508A2D93836CA95533127E82'
$claude = Join-Path $HomeDir '.claude'
$hooksD = Join-Path $claude 'hooks-w1166'
$kekkaF = Join-Path $claude 'jou-ireru-kekka.txt'
$U8 = New-Object System.Text.UTF8Encoding($false)
$sum = New-Object System.Collections.ArrayList
function Hide-Text([string]$s) { if ($null -eq $s) { return '' }; $s = $s -replace '://[^/@\s]+@', '://'; if ($HomeDir) { $s = $s.Replace($HomeDir, '~') }; if ($env:USERPROFILE) { $s = $s.Replace($env:USERPROFILE, '~') }; return $s }
function Say([string]$s) { $t = Hide-Text $s; Write-Host $t; [void]$sum.Add($t) }
function Put-Kekka {
  try { [IO.File]::WriteAllText($kekkaF, (($sum -join "`r`n") + "`r`n"), $U8) } catch { Write-Host 'could not write jou-ireru-kekka.txt' }
  if ($NoKekka) { return }
  try {
    $ErrorActionPreference = 'Continue'
    $p = 'repos/kfsr148-art/koushu-state/contents/kekka/w1226-jou-ireru.md'
    $old = $null; $j = (& gh api ($p + '?ref=nidaime') 2>$null | Out-String); if ($LASTEXITCODE -eq 0 -and $j.Trim()) { $old = ($j | ConvertFrom-Json).sha }
    $txt = '# kekka w1226-jou-ireru.md' + "`n`n" + (Get-Date -Format 'yyyy-MM-dd HH:mm') + ' / machine: second' + "`n`n" + ($sum -join "`n") + "`n"
    $body = @{ message = 'kekka w1226-jou-ireru.md'; branch = 'nidaime'; content = [Convert]::ToBase64String($U8.GetBytes($txt)) }
    if ($old) { $body.sha = $old }
    $bf = Join-Path ([IO.Path]::GetTempPath()) ('jou-ireru-' + [Guid]::NewGuid().ToString('N').Substring(0, 8) + '.json')
    [IO.File]::WriteAllText($bf, ($body | ConvertTo-Json -Compress), $U8)
    $null = & gh api -X PUT $p --input $bf 2>&1
    if ($LASTEXITCODE -eq 0) { Write-Host 'kekka/w1226-jou-ireru.md put on nidaime' } else { Write-Host ('kekka/w1226-jou-ireru.md NOT put (gh exit ' + $LASTEXITCODE + ')') }
  } catch { Write-Host ('kekka not put: ' + $_.Exception.Message) }
}
function Stop-Here([string]$why, [int]$code) { Say ('STOP: ' + $why); Put-Kekka; exit $code }
function Sha([string]$f) { return (Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash }

Say ('jou-ireru w1226  ' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
if (-not (Test-Path -LiteralPath $claude)) { Write-Host 'STOP: no ~/.claude. Nothing changed.'; exit 2 }
$r = Join-Path $claude 'role.ps1'
if (Test-Path -LiteralPath $r) { . $r; if (-not (Test-SecondMachine)) { Stop-Here 'machine-role.txt does not say second. Nothing changed.' 2 } }
else { Stop-Here 'role.ps1 missing, so this is not the second machine. Nothing changed.' 2 }

# ---- 1) fetch and check ----
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('jou-w1226-' + [Guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Path $tmp | Out-Null
function Get-One([string]$name) {
  $dst = Join-Path $tmp $name
  if ($LocalDir) { Copy-Item -LiteralPath (Join-Path $LocalDir $name) -Destination $dst; return $dst }
  if ($name -eq 'nidaime-shigoto.ps1') {
    $all = New-Object System.IO.MemoryStream
    foreach ($k in 1, 2) {
      $pf = Join-Path $tmp ('nidaime-shigoto.part' + $k + '.txt')
      Invoke-WebRequest -UseBasicParsing -Uri ($BaseUrl.TrimEnd('/') + '/nidaime-shigoto.part' + $k + '.txt') -OutFile $pf -TimeoutSec 30
      $by = [IO.File]::ReadAllBytes($pf); $all.Write($by, 0, $by.Length)
    }
    [IO.File]::WriteAllBytes($dst, $all.ToArray()); return $dst
  }
  Invoke-WebRequest -UseBasicParsing -Uri ($BaseUrl.TrimEnd('/') + '/' + $name) -OutFile $dst -TimeoutSec 30
  return $dst
}
try { $mf = Get-One 'jou-manifest.txt' } catch { Stop-Here ('manifest not fetched: ' + $_.Exception.Message + '. Nothing changed.') 3 }
if ((Sha $mf) -ne $MANIFEST_SHA) { Stop-Here ('jou-manifest.txt SHA256 ' + (Sha $mf).Substring(0, 16) + ' is not the fixed one. Nothing changed.') 3 }
$want = [ordered]@{}
foreach ($ln in [IO.File]::ReadAllLines($mf)) {
  $t = $ln.Trim(); if (-not $t -or $t.StartsWith('#')) { continue }
  $p = $t -split '\s+'
  if ($p.Count -ne 2 -or $p[1] -notmatch '^[0-9A-Fa-f]{64}$' -or $p[0] -notmatch '^[A-Za-z0-9._-]+$') { Stop-Here ('manifest line not understood: ' + $t + '. Nothing changed.') 3 }
  $want[$p[0]] = $p[1].ToUpper()
}
foreach ($need in @('jou.js', 'kakari.js', 'block-wait.js', 'nidaime-shigoto.ps1')) { if (-not $want.Contains($need)) { Stop-Here ('manifest has no ' + $need + '. Nothing changed.') 3 } }
$got = @{}
foreach ($n in $want.Keys) {
  try { $got[$n] = Get-One $n } catch { Stop-Here ($n + ' not fetched: ' + $_.Exception.Message + '. Nothing changed.') 3 }
  if ((Sha $got[$n]) -ne $want[$n]) { Stop-Here ($n + ' SHA256 differs from the manifest. Nothing changed.') 3 }
}
$tok = $null; $err = $null
$null = [System.Management.Automation.Language.Parser]::ParseFile($got['nidaime-shigoto.ps1'], [ref]$tok, [ref]$err)
if ($err.Count -gt 0) { Stop-Here ('nidaime-shigoto.ps1 has ' + $err.Count + ' parse error(s). Nothing changed.') 3 }
$wired = [IO.File]::ReadAllText($got['nidaime-shigoto.ps1'])
if ($wired -notmatch 'function Test-JouA' -or $wired -notmatch 'function Close-Waku' -or $wired -notmatch "'toru-na'") { Stop-Here 'nidaime-shigoto.ps1 is not the w1175 one. Nothing changed.' 3 }
if ($want.Contains('push-mine.ps1')) {
  $tok = $null; $err = $null
  $null = [System.Management.Automation.Language.Parser]::ParseFile($got['push-mine.ps1'], [ref]$tok, [ref]$err)
  if ($err.Count -gt 0) { Stop-Here ('push-mine.ps1 has ' + $err.Count + ' parse error(s). Nothing changed.') 3 }
  if ([IO.File]::ReadAllText($got['push-mine.ps1']) -notmatch 'kakari\.js') { Stop-Here 'push-mine.ps1 is not the w1173 one. Nothing changed.' 3 }
}
$node = Get-Command node -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $node) { Stop-Here 'node is not on PATH. Nothing changed.' 2 }
$ErrorActionPreference = 'Continue'
foreach ($n in @('jou.js', 'kakari.js', 'block-wait.js')) { $null = & $node.Source --check $got[$n] 2>&1; if ($LASTEXITCODE -ne 0) { $ErrorActionPreference = 'Stop'; Stop-Here ($n + ' fails node --check. Nothing changed.') 3 } }
$ErrorActionPreference = 'Stop'
Say ('1) fetched and checked: manifest + ' + $want.Count + ' files (SHA256, parse, node --check)')

# ---- 2) try on a copy ----
$cp = Join-Path $tmp 'kopi'
$cc = Join-Path $cp '.claude'; $ch = Join-Path $cc 'hooks-w1166'
New-Item -ItemType Directory -Path $ch -Force | Out-Null
foreach ($n in @('mae-timeout.js', 'heavy-local.js', 'block-wait.js')) { $s = Join-Path $hooksD $n; if (Test-Path -LiteralPath $s) { Copy-Item -LiteralPath $s -Destination (Join-Path $ch $n) } }
foreach ($n in @('kakari.js', 'nidaime-shigoto.ps1')) { $s = Join-Path $claude $n; if (Test-Path -LiteralPath $s) { Copy-Item -LiteralPath $s -Destination (Join-Path $cc $n) } }
Copy-Item -LiteralPath $got['jou.js'] -Destination (Join-Path $cc 'jou.js') -Force
Copy-Item -LiteralPath $got['kakari.js'] -Destination (Join-Path $cc 'kakari.js') -Force
Copy-Item -LiteralPath $got['nidaime-shigoto.ps1'] -Destination (Join-Path $cc 'nidaime-shigoto.ps1') -Force
Copy-Item -LiteralPath $got['block-wait.js'] -Destination (Join-Path $ch 'block-wait.js') -Force
$script:okN = 0; $script:ngN = 0
function T([string]$name, [bool]$c, [string]$d) { if ($c) { $script:okN++ } else { $script:ngN++ }; Say ('   ' + $(if ($c) { 'PASS ' } else { 'FAIL ' }) + $name + $(if ($d) { '  | ' + ($d -replace '\s+', ' ') } else { '' })) }
function Run-Node([string[]]$a, [string]$inp, [hashtable]$envs) {
  $psi = New-Object Diagnostics.ProcessStartInfo; $psi.FileName = $node.Source
  $psi.Arguments = (($a | ForEach-Object { '"' + ([string]$_ -replace '"', '\"') + '"' }) -join ' ')
  $psi.UseShellExecute = $false; $psi.RedirectStandardInput = $true; $psi.RedirectStandardOutput = $true; $psi.RedirectStandardError = $true; $psi.CreateNoWindow = $true
  $psi.StandardOutputEncoding = $U8; $psi.StandardErrorEncoding = $U8
  foreach ($k in $envs.Keys) { $psi.EnvironmentVariables[$k] = [string]$envs[$k] }
  $p = [Diagnostics.Process]::Start($psi)
  if ($inp) { $p.StandardInput.Write($inp) }; $p.StandardInput.Close()
  $o = $p.StandardOutput.ReadToEnd(); $e = $p.StandardError.ReadToEnd()
  if (-not $p.WaitForExit(30000)) { try { $p.Kill() } catch { }; return @{ Code = -1; Out = $o; Err = 'cut' } }
  return @{ Code = $p.ExitCode; Out = $o; Err = $e }
}
Say '2) tried on a copy (a temp home; the real ~/.claude not touched)'
$bw = Join-Path $ch 'block-wait.js'
function BW([string]$c) { return (Run-Node @($bw) ('{"tool_name":"Bash","tool_input":{"command":' + (ConvertTo-Json $c -Compress) + '}}') @{}) }
if ($Part -ne 'a') {
$x = BW 'git push -f origin stable'; T 'lock O stops a force push' ($x.Code -eq 2 -and $x.Err -match '1168') $x.Err.Substring(0, [Math]::Min(80, $x.Err.Length))
$x = BW 'git commit --no-verify -m x'; T 'lock O stops --no-verify' ($x.Code -eq 2) ''
$x = BW 'git -C C:/x push'; T 'lock O stops a git push not through push-mine.ps1' ($x.Code -eq 2) ''
$x = BW 'git -c core.hooksPath=NUL commit -m x'; T 'lock O stops -c core.hooksPath' ($x.Code -eq 2) ''
$x = BW 'powershell -NoProfile -ExecutionPolicy Bypass -File C:/x/push-mine.ps1 -Repo C:/y'; T 'lock O lets push-mine.ps1 through' ($x.Code -eq 0) ''
$x = BW 'git stash push -m w'; T 'lock O lets git stash push through' ($x.Code -eq 0) $(if ($x.Code -ne 0) { 'exit ' + $x.Code + ' ' + $x.Err } else { '' })
$x3 = $true; foreach ($i in 1, 2, 3) { $x = BW ('git push --force origin b' + $i); $x3 = $x3 -and ($x.Code -eq 2) }; T 'lock O still stops after three (never off)' $x3 ''
}
if ($Part -ne 'o') {
# lock A on a temp repo (a bare "origin" in the temp folder; nothing leaves this machine)
$jd = Join-Path $tmp 'joud'; New-Item -ItemType Directory -Path $jd | Out-Null
$bare = Join-Path $tmp 'o.git'; $wk = Join-Path $tmp 'wk'
$ErrorActionPreference = 'Continue'
$null = & git init -q --bare $bare 2>&1; $null = & git init -q $wk 2>&1
$null = & git -C $wk config user.email t@example.invalid 2>&1; $null = & git -C $wk config user.name t 2>&1
[IO.File]::WriteAllText((Join-Path $wk 'f.txt'), "a`n"); $null = & git -C $wk add f.txt 2>&1; $null = & git -C $wk commit -q -m A 2>&1
$null = & git -C $wk branch -M main 2>&1; $null = & git -C $wk remote add origin $bare 2>&1; $null = & git -C $wk push -q origin main 2>&1
$t0 = [long](([DateTime]::UtcNow - [datetime]'1970-01-01').TotalSeconds) - 5
[IO.File]::WriteAllText((Join-Path $wk 'f.txt'), "b`n"); $null = & git -C $wk commit -q -am B 2>&1
$B = ((& git -C $wk rev-parse HEAD 2>&1) | Out-String).Trim()
$ErrorActionPreference = 'Stop'
$ke = @{ JOU_DIR = $jd; KAKARI_NOFETCH = '1'; KAKARI_REPO = $wk }
$kk = Join-Path $cc 'kakari.js'
$x = Run-Node @($kk, 'oshita', '9901', '--commits', $B) '' $ke; T 'lock A stops an unpushed commit (1)' ($x.Code -eq 4 -and $x.Out -match '1168') ''
$x = Run-Node @($kk, 'oshita', '9902', '--since', [string]$t0) '' $ke; T 'lock A stops again (2) and is then off' ($x.Code -eq 4) ''
$x = Run-Node @($kk, 'oshita', '9903', '--commits', $B) '' $ke; T 'lock A is off and stays off (lets it through)' ($x.Code -eq 0) ''
$jf = Join-Path $jd 'jou-a.json'; $jj = $null; try { $jj = [IO.File]::ReadAllText($jf) | ConvertFrom-Json } catch { }
T 'jou-a.json says off, n=2' ($jj -and $jj.off -eq $true -and $jj.n -eq 2) ''
$x = Run-Node @((Join-Path $cc 'jou.js'), 'on', 'o') '' @{ JOU_DIR = $jd }; T 'lock O is never off (jou.js on o = 0)' ($x.Code -eq 0) ''
# w1173 rule 4 on a temp queue (KAKARI_STORE: nothing goes to GitHub): a frame whose mark was taken off is refused
$ks = Join-Path $tmp 'kstore'; New-Item -ItemType Directory -Path (Join-Path $ks 'narabi') -Force | Out-Null
[IO.File]::WriteAllText((Join-Path $ks 'narabi\narabi.json'), '{"v":1,"seq":2,"saisaki":null,"items":[{"waku":"9904","tier":0,"sys":0,"seq":1,"at":1,"taken":null,"sumi":null,"bubun":[],"hazushi":{"kara":"nidaime","by":"ichidai","at":2,"iki":1}},{"waku":"9905","tier":0,"sys":0,"seq":2,"at":1,"taken":{"by":"nidaime","at":1},"sumi":null,"bubun":[]}]}', $U8)
$ke2 = @{ KAKARI_STORE = $ks; KAKARI_ME = 'nidaime'; KAKARI_SAIYUSEN_DIR = $ks }
$x = Run-Node @($kk, 'oseru', '--waku', '9904') '' $ke2; T 'w1173 rule 4: oseru refuses a frame whose mark was taken off (exit 5)' ($x.Code -eq 5) ''
$x = Run-Node @($kk, 'oseru', '--waku', '9905') '' $ke2; T 'w1173 rule 4: oseru lets its own mark through (exit 0)' ($x.Code -eq 0) ''
}
if ($Part) { Say ('   copy try part ' + $Part + ': PASS ' + $script:okN + ', FAIL ' + $script:ngN + ' (-Part: stopped here)'); Put-Kekka; exit $(if ($script:ngN) { 4 } else { 0 }) }
if ($script:ngN -gt 0) { Stop-Here ('the copy try had ' + $script:ngN + ' FAIL. The real ~/.claude is not changed.') 4 }
Say ('   copy try: PASS ' + $script:okN + ', FAIL 0')
if ($CopyOnly) { Say 'done (-CopyOnly: the real place not touched)'; Put-Kekka; exit 0 }

# ---- 3) settings.json: read only ----
$set = Join-Path $claude 'settings.json'; if ($SettingsPath) { $set = $SettingsPath }
$st = ''; try { $st = [IO.File]::ReadAllText($set) } catch { }
if ($st -notmatch 'hooks-w1166[/\\]+block-wait\.js') { Stop-Here 'settings.json has no hook running hooks-w1166/block-wait.js (w1166 hei-ireru first). Nothing changed in the real place.' 5 }
Say '3) settings.json read: the hook runs hooks-w1166/block-wait.js (not written)'

# ---- 4) the real place ----
$added = New-Object System.Collections.ArrayList
function Place([string]$n, [string]$dst) {
  if (Test-Path -LiteralPath $dst) {
    if ((Sha $dst) -eq $want[$n]) { Say ('   kept (same): ' + $n); return }
    $bk = $dst + '.backup-w1226'
    if (-not (Test-Path -LiteralPath $bk)) { Copy-Item -LiteralPath $dst -Destination $bk; Say ('   backup made: ' + (Split-Path -Leaf $bk)) } else { Say ('   backup kept: ' + (Split-Path -Leaf $bk)) }
  }
  Copy-Item -LiteralPath $got[$n] -Destination $dst -Force
  if ((Sha $dst) -ne $want[$n]) { Stop-Here ($n + ' placed but its SHA256 differs; the backup is ' + $n + '.backup-w1226') 4 }
  [void]$added.Add($n); Say ('   placed: ' + $n + ' (' + $want[$n].Substring(0, 16) + ')')
}
function Get-LivePidFromLock([string]$f) {
  if (-not (Test-Path -LiteralPath $f)) { return $null }
  $t = ''; try { $t = [IO.File]::ReadAllText($f) } catch { return -1 }
  if ($t -match '(\d+)') { $id = [int]$Matches[1]; if (Get-Process -Id $id -ErrorAction SilentlyContinue) { return $id } }
  return $null
}
function Test-Quiet {
  $s = $null; try { $s = (Get-ScheduledTask -TaskName 'ClaudeNidaime' -ErrorAction Stop).State } catch { $s = $null }
  if ([string]$s -eq 'Running') { return 'ClaudeNidaime is Running' }
  foreach ($ln in @('nidaime-shigoto.lock', 'nidaime-slot-1.lock', 'nidaime-slot-2.lock', 'nidaime-slot-3.lock', 'nidaime-slot-4.lock')) { if ($null -ne (Get-LivePidFromLock (Join-Path $claude $ln))) { return ($ln + ' names a live process') } }
  return ''
}
Say '4) the real place'
Place 'jou.js' (Join-Path $claude 'jou.js')
Place 'kakari.js' (Join-Path $claude 'kakari.js')
Place 'block-wait.js' (Join-Path $hooksD 'block-wait.js')
if ($want.Contains('push-mine.ps1')) {
  $pm = Join-Path $claude 'push-mine.ps1'
  if ((Test-Path -LiteralPath $pm) -and ([IO.File]::ReadAllText($pm) -notmatch 'onaji\.txt')) { Say '   NOT placed: push-mine.ps1 (the one here is not the w1166 one that names onaji.txt; rule 4 is then only in the rules of nidaime-shigoto.ps1)' }
  else { Place 'push-mine.ps1' $pm }
}
$ns = Join-Path $claude 'nidaime-shigoto.ps1'
if ((Test-Path -LiteralPath $ns) -and (Sha $ns) -eq $want['nidaime-shigoto.ps1']) { Say '   kept (same): nidaime-shigoto.ps1' }
else {
  $sw = [Diagnostics.Stopwatch]::StartNew(); $why = Test-Quiet
  while ($why -and $sw.Elapsed.TotalSeconds -lt $QuietWaitSec) { Write-Host ('   waiting: ' + $why); [Threading.Thread]::Sleep(15000); $why = Test-Quiet }
  if ($why) { Say ('   NOT placed: nidaime-shigoto.ps1 (' + $why + ' after ' + $QuietWaitSec + ' s). Run the line again later.') }
  else { Place 'nidaime-shigoto.ps1' $ns }
}

# ---- 5) the koushu-handan clone (lock E comes with main) ----
$hd = Join-Path $HomeDir 'Desktop\mahjong\koushu-handan'
$ts = Join-Path $claude 'tei-soroe.ps1'
if (Test-Path -LiteralPath $ts) {
  $ErrorActionPreference = 'Continue'
  $to = & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $ts -Base (Join-Path $HomeDir 'Desktop\mahjong') -GitSec 1800 2>&1
  $ErrorActionPreference = 'Stop'
  foreach ($l in @($to) | Select-Object -Last 6) { Say ('   tei-soroe: ' + [string]$l) }
} else { Say '   tei-soroe.ps1 not here: the clone was not brought up' }
$pc = Join-Path $hd '.githooks\pre-commit'
$hasE = (Test-Path -LiteralPath $pc) -and ([IO.File]::ReadAllText($pc) -match '1168')
Say ('5) koushu-handan .githooks/pre-commit has lock E: ' + $hasE + $(if ($hasE) { '' } else { ' (comes with the next fetch of main)' }))

# ---- 6) summary ----
Say ''
Say ('== summary: added or changed: ' + $(if ($added.Count) { $added -join ', ' } else { 'nothing (all already in place)' }))
$ErrorActionPreference = 'Continue'
$prevEnc = [Console]::OutputEncoding; try { [Console]::OutputEncoding = $U8 } catch { }
$jl = & $node.Source (Join-Path $claude 'jou.js') list 2>&1
try { [Console]::OutputEncoding = $prevEnc } catch { }
$ErrorActionPreference = 'Stop'
foreach ($l in @($jl)) { Say ('   jou: ' + [string]$l) }
Say 'undo: copy each <name>.backup-w1226 back over <name> (settings.json was never written)'
Put-Kekka
exit 0
