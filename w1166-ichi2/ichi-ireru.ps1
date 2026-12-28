# ichi-ireru.ps1 (w1166 ichi) -- ONE installer for the second machine. Started by one paste line.
#   KEEP THIS FILE ASCII-ONLY (PowerShell 5.1 reads a BOM-less file as the ANSI code page).
#   In order:
#     1) fetch ichi-manifest.txt and every file it lists from -BaseUrl into a temp folder; the
#        manifest's own SHA256 is fixed below, each file's SHA256 is in the manifest. Any mismatch:
#        stop, nothing changed.
#     2) hooks: hei-ireru.ps1 (fetched from -HooksUrl, its SHA is in the manifest) is run with its own
#        -BaseUrl. It backs up settings.json and only ADDS hooks (permissions, autoMode, skillOverrides
#        and every other key are left as they are). If it fails, stop here (steps 3-6 not done).
#     3) scripts into ~/.claude: kakari.js, push-mine.ps1, tei-kakunin.ps1, nidaime-shigoto.ps1 (the file the scheduled
#        task ClaudeNidaime runs). A file that is already the same is kept; one that differs is first
#        copied to <name>.backup-w1166 (only if that backup is not there yet, so the first original is
#        kept). nidaime-shigoto.ps1 is replaced only while ClaudeNidaime is not Running and no
#        nidaime-shigoto.lock / nidaime-slot-N.lock names a live process (waits up to -QuietWaitSec).
#     4) the claim is already wired in that nidaime-shigoto.ps1 (Invoke-Claim -> node kakari.js ima,
#        toru / toru-bubun); it is parse-checked here once more before it is placed.
#     5) ~/.claude/onaji.txt = on (an other content is first copied to onaji.txt.backup-w1166).
#     6) repos: tei-soroe.ps1 (clone, or fetch + merge --ff-only, of koushu-handan and koushu-ops in
#        %USERPROFILE%\Desktop\mahjong; core.hooksPath .githooks). A dirty tree is printed and that
#        repo is left as it is. Never reset, checkout -f, clean, stash or push.
#     7) summary to the screen and to ~/.claude/ichi-ireru-kekka.txt (what was added, HEADs,
#        hooksPath, onaji, node kakari.js narabi).
#   A second run changes nothing (every step compares first).
#   Never prints a token or an address; the home folder is printed as ~.
#   Test values: -LocalDir (copy instead of fetch), -HooksLocalDir, -HomeDir, -Base, -SkipHooks,
#   -SkipRole, -HandanUrl / -OpsUrl (passed to tei-soroe.ps1), -TeiBranch.
param(
  [string]$BaseUrl = 'https://raw.githubusercontent.com/kfsr148-art/koushu-state/nidaime/w1166-ichi2',
  [string]$HooksUrl = 'https://raw.githubusercontent.com/kfsr148-art/koushu-state/nidaime/w1166-hooks',
  [string]$LocalDir = '',
  [string]$HooksLocalDir = '',
  [string]$HomeDir = $env:USERPROFILE,
  [string]$Base = '',
  [int]$QuietWaitSec = 600,
  [switch]$SkipHooks,
  [switch]$SkipRole,
  [string]$HandanUrl = '',
  [string]$OpsUrl = '',
  [string]$TeiBranch = ''
)
$ErrorActionPreference = 'Stop'
try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch { }

# The manifest's own SHA256 (if the manifest is rebuilt, put its new SHA256 here).
$MANIFEST_SHA = 'F0BC08B9F6C8B991A1DD65C9EB49225B4450DA6ADD049A6C50E579D37466EC49'

$claude = Join-Path $HomeDir '.claude'
if (-not $Base) { $Base = Join-Path $HomeDir 'Desktop\mahjong' }
$kekkaF = Join-Path $claude 'ichi-ireru-kekka.txt'
$sum = New-Object System.Collections.ArrayList
function Hide-Text([string]$s) {
  if ($null -eq $s) { return '' }
  $s = $s -replace '://[^/@\s]+@', '://'
  if ($HomeDir) { $s = $s.Replace($HomeDir, '~') }
  if ($env:USERPROFILE) { $s = $s.Replace($env:USERPROFILE, '~') }
  return $s
}
function Say([string]$s) { $t = Hide-Text $s; Write-Host $t; [void]$sum.Add($t) }
function Save-Kekka {
  try { [IO.File]::WriteAllText($kekkaF, (($sum -join "`r`n") + "`r`n"), (New-Object System.Text.UTF8Encoding($false))) } catch { Write-Host ('could not write ' + (Hide-Text $kekkaF)) }
}
function Stop-Here([string]$why, [int]$code) { Say ('STOP: ' + $why); Save-Kekka; exit $code }
function Sha([string]$f) { return (Get-FileHash -LiteralPath $f -Algorithm SHA256).Hash }

Say ('ichi-ireru w1166  ' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
if (-not (Test-Path -LiteralPath $claude)) { Write-Host ('STOP: no folder ' + (Hide-Text $claude) + '. Nothing changed.'); exit 2 }

# ---- 0) role ----
if (-not $SkipRole) {
  $r = Join-Path $claude 'role.ps1'
  if (-not (Test-Path -LiteralPath $r)) { Stop-Here 'role.ps1 missing, so this is not the second machine. Nothing changed.' 2 }
  . $r
  if (-not (Test-SecondMachine)) { Stop-Here 'machine-role.txt does not say second. Nothing changed.' 2 }
}

# ---- 1) fetch and check ----
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('ichi-w1166-' + [Guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Path $tmp | Out-Null
function Get-One([string]$name, [string]$url, [string]$dir) {
  $dst = Join-Path $tmp $name
  if ($dir) { Copy-Item -LiteralPath (Join-Path $dir $name) -Destination $dst }
  elseif ($name -eq 'nidaime-shigoto.ps1') {
    # too big to be put in one piece: two parts, joined as bytes. The joined file's SHA256 is checked like any other.
    $all = New-Object System.IO.MemoryStream
    foreach ($k in 1, 2) {
      $pf = Join-Path $tmp ('nidaime-shigoto.part' + $k + '.txt')
      Invoke-WebRequest -UseBasicParsing -Uri ($url.TrimEnd('/') + '/nidaime-shigoto.part' + $k + '.txt') -OutFile $pf -TimeoutSec 30
      $by = [IO.File]::ReadAllBytes($pf); $all.Write($by, 0, $by.Length)
    }
    [IO.File]::WriteAllBytes($dst, $all.ToArray())
  }
  else { Invoke-WebRequest -UseBasicParsing -Uri ($url.TrimEnd('/') + '/' + $name) -OutFile $dst -TimeoutSec 30 }
  return $dst
}
try { $mf = Get-One 'ichi-manifest.txt' $BaseUrl $LocalDir } catch { Stop-Here ('manifest not fetched: ' + $_.Exception.Message + '. Nothing changed.') 3 }
$mh = Sha $mf
if ($mh -ne $MANIFEST_SHA) { Stop-Here ('ichi-manifest.txt SHA256 ' + $mh.Substring(0, 16) + ' is not ' + $MANIFEST_SHA.Substring(0, [Math]::Min(16, $MANIFEST_SHA.Length)) + '. Nothing changed.') 3 }
$want = [ordered]@{}
foreach ($ln in [IO.File]::ReadAllLines($mf)) {
  $t = $ln.Trim(); if (-not $t -or $t.StartsWith('#')) { continue }
  $p = $t -split '\s+'
  if ($p.Count -ne 2 -or $p[1] -notmatch '^[0-9A-Fa-f]{64}$' -or $p[0] -notmatch '^[A-Za-z0-9._-]+$') { Stop-Here ('manifest line not understood: ' + $t + '. Nothing changed.') 3 }
  $want[$p[0]] = $p[1].ToUpper()
}
foreach ($need in @('kakari.js', 'push-mine.ps1', 'nidaime-shigoto.ps1', 'tei-soroe.ps1', 'tei-kakunin.ps1', 'hei-ireru.ps1')) {
  if (-not $want.Contains($need)) { Stop-Here ('manifest has no ' + $need + '. Nothing changed.') 3 }
}
$got = @{}
foreach ($n in $want.Keys) {
  try {
    if ($n -eq 'hei-ireru.ps1') { $got[$n] = Get-One $n $HooksUrl $HooksLocalDir }
    else { $got[$n] = Get-One $n $BaseUrl $LocalDir }
  } catch { Stop-Here ($n + ' not fetched: ' + $_.Exception.Message + '. Nothing changed.') 3 }
  $h = Sha $got[$n]
  if ($h -ne $want[$n]) { Stop-Here ($n + ' SHA256 ' + $h.Substring(0, 16) + ' is not ' + $want[$n].Substring(0, 16) + '. Nothing changed. Fetched copies left in ' + $tmp) 3 }
}
Say ('1) fetched and checked: manifest + ' + $want.Count + ' files')

# parse check of every ps1 before anything is changed (the wired nidaime-shigoto.ps1 above all)
foreach ($n in @($want.Keys | Where-Object { $_ -like '*.ps1' })) {
  $tok = $null; $err = $null
  $null = [System.Management.Automation.Language.Parser]::ParseFile($got[$n], [ref]$tok, [ref]$err)
  if ($err.Count -gt 0) { Stop-Here ($n + ' has ' + $err.Count + ' parse error(s). Nothing changed.') 3 }
}
$wired = [IO.File]::ReadAllText($got['nidaime-shigoto.ps1'])
if ($wired -notmatch "Invoke-Kakari @\('ima'\)" -or $wired -notmatch "'toru-na'" -or $wired -match 'CLAIM HELPER STUB') { Stop-Here 'nidaime-shigoto.ps1 is not the wired one. Nothing changed.' 3 }
Say '   parse check: 0 errors in every ps1; nidaime-shigoto.ps1 has the wired claim'

$node = Get-Command node -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $node) { Stop-Here 'node is not on PATH. Nothing changed.' 2 }

# ---- 2) hooks ----
if ($SkipHooks) { Say '2) hooks: skipped (-SkipHooks, test)' }
else {
  Say '2) hooks: hei-ireru.ps1'
  $ha = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $got['hei-ireru.ps1'], '-HomeDir', $HomeDir)
  if ($HooksLocalDir) { $ha += @('-LocalDir', $HooksLocalDir) } else { $ha += @('-BaseUrl', $HooksUrl) }
  $ErrorActionPreference = 'Continue'   # PS 5.1: a child's stderr line under 'Stop' would end this script
  $ho = & powershell.exe @ha 2>&1
  $hrc = $LASTEXITCODE
  $ErrorActionPreference = 'Stop'
  foreach ($l in @($ho)) { Say ('   ' + [string]$l) }
  if ($hrc -ne 0) { Stop-Here ('hei-ireru.ps1 exit ' + $hrc + '. Steps 3-6 not done.') $hrc }
}

# ---- 3) scripts into ~/.claude ----
$added = New-Object System.Collections.ArrayList
function Place([string]$n) {
  $src = $got[$n]; $dst = Join-Path $claude $n
  if (Test-Path -LiteralPath $dst) {
    if ((Sha $dst) -eq $want[$n]) { Say ('   kept (same): ' + $n); return }
    $bk = $dst + '.backup-w1166'
    if (-not (Test-Path -LiteralPath $bk)) { Copy-Item -LiteralPath $dst -Destination $bk; Say ('   backup made: ' + $n + '.backup-w1166') }
    else { Say ('   backup kept (already there): ' + $n + '.backup-w1166') }
  }
  Copy-Item -LiteralPath $src -Destination $dst -Force
  if ((Sha $dst) -ne $want[$n]) { Stop-Here ($n + ' placed but its SHA256 differs; the backup is ' + $n + '.backup-w1166') 4 }
  [void]$added.Add($n); Say ('   placed: ' + $n + ' (' + $want[$n].Substring(0, 16) + ')')
}
function Get-LivePidFromLock([string]$f) {
  if (-not (Test-Path -LiteralPath $f)) { return $null }
  $t = ''; try { $t = [IO.File]::ReadAllText($f) } catch { return -1 }
  if ($t -match '(\d+)') { $id = [int]$Matches[1]; if (Get-Process -Id $id -ErrorAction SilentlyContinue) { return $id } }
  return $null
}
function Test-Quiet {
  $st = $null
  try { $st = (Get-ScheduledTask -TaskName 'ClaudeNidaime' -ErrorAction Stop).State } catch { $st = $null }
  if ([string]$st -eq 'Running') { return 'ClaudeNidaime is Running' }
  foreach ($ln in @('nidaime-shigoto.lock', 'nidaime-slot-1.lock', 'nidaime-slot-2.lock', 'nidaime-slot-3.lock', 'nidaime-slot-4.lock')) {
    $lp = Get-LivePidFromLock (Join-Path $claude $ln)
    if ($null -ne $lp) { return ($ln + ' names a live process') }
  }
  return ''
}
Say '3) scripts into ~/.claude'
Place 'kakari.js'
Place 'push-mine.ps1'
Place 'tei-kakunin.ps1'   # read-only look at the repos; a paper can run it so its stdout lands in kekka/
$ns = Join-Path $claude 'nidaime-shigoto.ps1'
if ((Test-Path -LiteralPath $ns) -and (Sha $ns) -eq $want['nidaime-shigoto.ps1']) { Say '   kept (same): nidaime-shigoto.ps1' }
else {
  $sw = [Diagnostics.Stopwatch]::StartNew(); $why = Test-Quiet
  while ($why -and $sw.Elapsed.TotalSeconds -lt $QuietWaitSec) { Write-Host ('   waiting: ' + $why); Start-Sleep -Seconds 15; $why = Test-Quiet }
  if ($why) { Say ('   NOT placed: nidaime-shigoto.ps1 (' + $why + ' after ' + $QuietWaitSec + ' s). Run this line again later.') }
  else { Place 'nidaime-shigoto.ps1' }
}

# ---- 5) onaji ----
$on = Join-Path $claude 'onaji.txt'
$cur = $null; if (Test-Path -LiteralPath $on) { try { $cur = [IO.File]::ReadAllText($on) } catch { $cur = $null } }
if ($null -ne $cur -and $cur.Trim() -ceq 'on') { Say '5) onaji.txt: kept (already on)' }
else {
  if ($null -ne $cur -and -not (Test-Path -LiteralPath ($on + '.backup-w1166'))) { Copy-Item -LiteralPath $on -Destination ($on + '.backup-w1166') }
  [IO.File]::WriteAllText($on, "on`r`n", (New-Object System.Text.UTF8Encoding($false)))
  [void]$added.Add('onaji.txt'); Say '5) onaji.txt: written (on)'
}

# ---- 5b) can git on this machine reach the private repo (= is git signed in, so that a push can work)? ----
#   Only when it can not, and gh is already signed in: gh auth setup-git (gh's own official way: git asks the
#   gh that is already signed in). No new sign-in, no token is read or printed. Nothing is done when git works.
$env:GIT_TERMINAL_PROMPT = '0'; $env:GCM_INTERACTIVE = 'never'
$opsU = $(if ($OpsUrl) { $OpsUrl } else { 'https://github.com/kfsr148-art/koushu-ops.git' })
function Test-GitAuth { $ErrorActionPreference = 'Continue'; $null = & git ls-remote $opsU HEAD 2>&1; return ($LASTEXITCODE -eq 0) }
$gitAuth = Test-GitAuth
if ($gitAuth) { Say '5b) git sign-in: ok (already)' }
else {
  $ErrorActionPreference = 'Continue'
  $null = & gh auth status --hostname github.com 2>&1; $ghOk = ($LASTEXITCODE -eq 0)
  if ($ghOk) { $null = & gh auth setup-git --hostname github.com 2>&1; $gitAuth = Test-GitAuth }
  $ErrorActionPreference = 'Stop'
  if ($gitAuth) { [void]$added.Add('git uses the gh sign-in'); Say '5b) git sign-in: ok now (git uses the gh that was already signed in)' }
  else { Say ('5b) git sign-in: NOT ok (gh signed in: ' + $ghOk + '). A push from this machine will not work yet.') }
}

# ---- 6) repos ----
Say '6) repos (tei-soroe.ps1)'
$ta = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $got['tei-soroe.ps1'], '-Base', $Base, '-GitSec', '1800')   # 35,000 voice files: 55 s is too short
if ($SkipRole) { $ta += '-SkipRole' }
if ($HandanUrl) { $ta += @('-HandanUrl', $HandanUrl) }
if ($OpsUrl) { $ta += @('-OpsUrl', $OpsUrl) }
if ($TeiBranch) { $ta += @('-Branch', $TeiBranch) }
$ErrorActionPreference = 'Continue'
$to = & powershell.exe @ta 2>&1
$trc = $LASTEXITCODE
$ErrorActionPreference = 'Stop'
foreach ($l in @($to)) { Say ('   ' + [string]$l) }
$repoState = if ($trc -eq 0) { 'ok' } elseif ($trc -eq 2) { 'STOPPED for a repo (see STOP above; nothing overwritten)' } else { 'tei-soroe exit ' + $trc }

# ---- 7) summary ----
Say ''
Say '== summary'
Say ('added or changed: ' + $(if ($added.Count) { $added -join ', ' } else { 'nothing (all already in place)' }))
Say ('repos: ' + $repoState)
$onNow = (Test-Path -LiteralPath $on) -and (([IO.File]::ReadAllText($on)).Trim() -ceq 'on')
Say ('onaji on: ' + $onNow)
Say ('git sign-in: ' + $gitAuth)
Say 'kakari narabi:'
$kj = Join-Path $claude 'kakari.js'
try {
  $prev = [Console]::OutputEncoding; [Console]::OutputEncoding = New-Object System.Text.UTF8Encoding($false)
  $ErrorActionPreference = 'Continue'
  $nb = & $node.Source $kj 'narabi' 2>&1
  $ErrorActionPreference = 'Stop'
  [Console]::OutputEncoding = $prev
  $nl = @($nb | ForEach-Object { [string]$_ } | Where-Object { $_.Trim() })
  if ($nl.Count) { foreach ($l in $nl) { Say ('   ' + $l) } } else { Say '   (empty list)' }
} catch { Say ('   narabi failed: ' + $_.Exception.Message) }
Say ('kekka file: ~\.claude\ichi-ireru-kekka.txt')
Save-Kekka
if ($trc -ne 0) { exit 2 }
exit 0
