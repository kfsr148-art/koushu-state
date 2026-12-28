# tei-soroe.ps1 (w1166, hand tei) -- second machine only.
#   Bring koushu-handan and koushu-ops on this machine to the same state as origin/main
#   (= the first machine), then set core.hooksPath .githooks in the koushu-handan clone.
#   * KEEP THIS FILE ASCII-ONLY.
#   * Folder (same as the first machine and as the black window's /D on this machine):
#       $Base = %USERPROFILE%\Desktop\mahjong   -> $Base\koushu-handan, $Base\koushu-ops
#   * Missing folder           -> git clone (branch main).
#     Folder is a clone        -> git fetch origin, then git merge --ff-only origin/main.
#   * NEVER: reset, checkout -f, git clean, stash, rebase, push, deleting a file or folder.
#   * Stops that repo (changes nothing in it) when any of these is true:
#       tracked files changed or staged, a merge/rebase/cherry-pick is in progress,
#       the branch is not main, origin is not the expected repo, local commits not on
#       origin/main (fast-forward impossible), the folder exists but is not a clone.
#     Untracked files do not stop it (they are counted and printed); git itself refuses a
#     fast-forward that would overwrite an untracked file, and that is reported as a stop.
#   * Idempotent: a second run fetches, finds nothing new, prints "up to date", and sets no
#     config again (hooksPath is written only when it differs).
#   * Every git call is cut after -GitSec seconds (only that git process is killed).
#   * Runs only when ~/.claude/machine-role.txt says second (role.ps1). Else exit 0.
#   * Prints no token, no address: remote URLs are printed without any user:pass@ part,
#     the home folder is printed as ~.
#   * Test values: -Base <dir>, -HandanUrl/-OpsUrl <url or local path>, -SkipRole.
#   Exit code: 0 = both repos ok, 2 = a repo stopped (see STOP lines), 1 = role/setup error.
param(
  [string]$Base = (Join-Path $env:USERPROFILE 'Desktop\mahjong'),
  [string]$HandanUrl = 'https://github.com/kfsr148-art/koushu-handan.git',
  [string]$OpsUrl = 'https://github.com/kfsr148-art/koushu-ops.git',
  [string]$Branch = 'main',
  [int]$GitSec = 55,
  [switch]$SkipRole
)
$ErrorActionPreference = 'Stop'

function Hide-Text([string]$s) {
  if ($null -eq $s) { return '' }
  $s = $s -replace '://[^/@\s]+@', '://'
  if ($env:USERPROFILE) { $s = $s.Replace($env:USERPROFILE, '~') }
  return $s
}
function Say([string]$s) { Write-Host (Hide-Text $s) }   # Write-Host: never mixed into a function's return value

if (-not $SkipRole) {
  $r = Join-Path $env:USERPROFILE '.claude\role.ps1'
  if (-not (Test-Path -LiteralPath $r)) { Say 'role.ps1 missing -> not the second machine, nothing done'; exit 1 }
  . $r
  if (-not (Test-SecondMachine)) { Say 'role is not second -> nothing done'; exit 0 }
}

$env:GIT_TERMINAL_PROMPT = '0'

# Kill one process and only its own children (found by parent PID), leaves first.
# git.exe on PATH is a wrapper that starts mingw64\bin\git.exe, which starts more git
# programs, so killing the wrapper alone would leave them running. Never taskkill /T.
function Stop-Tree([int]$RootId) {
  $all = @()
  try { $all = @(Get-CimInstance Win32_Process -OperationTimeoutSec 20 | Select-Object ProcessId, ParentProcessId) } catch {}
  $order = New-Object System.Collections.ArrayList
  $todo = New-Object System.Collections.Queue
  $todo.Enqueue($RootId)
  while ($todo.Count -gt 0) {
    $id = $todo.Dequeue()
    [void]$order.Add($id)
    foreach ($c in $all) { if ($c.ParentProcessId -eq $id -and $c.ProcessId -ne $id -and -not $order.Contains([int]$c.ProcessId)) { $todo.Enqueue([int]$c.ProcessId) } }
  }
  for ($i = $order.Count - 1; $i -ge 0; $i--) {
    try { Stop-Process -Id $order[$i] -Force -ErrorAction Stop } catch {}
  }
}

# Run git with a time cut. Returns @{ Code; Out; Err; Cut }.
function Invoke-Git([string]$Dir, [string[]]$GitArgs) {
  $psi = New-Object System.Diagnostics.ProcessStartInfo
  $psi.FileName = 'git'
  $q = foreach ($a in $GitArgs) { if ($a -match '[\s"]') { '"' + ($a -replace '"', '\"') + '"' } else { $a } }
  $psi.Arguments = ($q -join ' ')
  $psi.WorkingDirectory = $Dir
  $psi.UseShellExecute = $false
  $psi.CreateNoWindow = $true
  $psi.RedirectStandardOutput = $true
  $psi.RedirectStandardError = $true
  $p = [System.Diagnostics.Process]::Start($psi)
  $to = $p.StandardOutput.ReadToEndAsync()
  $te = $p.StandardError.ReadToEndAsync()
  $cut = $false
  if (-not $p.WaitForExit($GitSec * 1000)) {
    $cut = $true
    Stop-Tree $p.Id
    $null = $p.WaitForExit(5000)
  }
  $out = ''; $err = ''
  try { if ($to.Wait(3000)) { $out = $to.Result } } catch {}
  try { if ($te.Wait(3000)) { $err = $te.Result } } catch {}
  $code = if ($cut) { -1 } else { $p.ExitCode }
  return @{ Code = $code; Out = $out.Trim(); Err = $err.Trim(); Cut = $cut }
}

function Git-Line($res) {
  if ($res.Cut) { return "cut after $GitSec s" }
  $t = ($res.Err + ' ' + $res.Out).Trim()
  if ($t.Length -gt 300) { $t = $t.Substring(0, 300) + '...' }
  return ('exit ' + $res.Code + ': ' + $t)
}

function Same-Remote([string]$a, [string]$b) {
  $n = { param($u) ((Hide-Text $u) -replace '\\', '/' -replace '\.git/?$', '' -replace '/+$', '').ToLower() }
  return ((& $n $a) -eq (& $n $b))
}

# Bring one repo up. Returns $true when ok, $false when stopped.
function Sync-Repo([string]$Name, [string]$Url) {
  $dir = Join-Path $Base $Name
  Say ''
  Say ('== ' + $Name + '  (' + $dir + ')')

  if (-not (Test-Path -LiteralPath $dir)) {
    if (-not (Test-Path -LiteralPath $Base)) { Say ('STOP ' + $Name + ': base folder missing: ' + $Base); return $false }
    Say ('clone ' + $Url + ' (branch ' + $Branch + ')')
    $r = Invoke-Git $Base @('clone', '--branch', $Branch, '--', $Url, $Name)
    if ($r.Code -ne 0) {
      # An empty repository has no branch yet: clone without --branch.
      if (($r.Err -match 'not found in upstream|Remote branch .* not found') -and -not (Test-Path -LiteralPath $dir)) {
        $r = Invoke-Git $Base @('clone', '--', $Url, $Name)
      }
    }
    if ($r.Code -ne 0) {
      Say ('STOP ' + $Name + ': clone failed, ' + (Git-Line $r))
      if (Test-Path -LiteralPath $dir) { Say ('  a part folder may be left at ' + $dir + ' (not removed; look before the next run)') }
      return $false
    }
    Say 'cloned'
    return $true
  }

  $top = Invoke-Git $dir @('rev-parse', '--show-toplevel')
  if ($top.Code -ne 0) { Say ('STOP ' + $Name + ': folder exists but is not a git clone, ' + (Git-Line $top)); return $false }
  $want = (Resolve-Path -LiteralPath $dir).Path -replace '\\', '/'
  if (($top.Out -replace '\\', '/').TrimEnd('/').ToLower() -ne $want.TrimEnd('/').ToLower()) {
    Say ('STOP ' + $Name + ': folder is inside another clone (' + $top.Out + ')'); return $false
  }

  $o = Invoke-Git $dir @('remote', 'get-url', 'origin')
  if ($o.Code -ne 0) { Say ('STOP ' + $Name + ': no origin, ' + (Git-Line $o)); return $false }
  if (-not (Same-Remote $o.Out $Url)) { Say ('STOP ' + $Name + ': origin is ' + $o.Out + ', expected ' + $Url); return $false }

  $gd = Invoke-Git $dir @('rev-parse', '--git-dir')
  $gdir = $gd.Out
  if (-not [IO.Path]::IsPathRooted($gdir)) { $gdir = Join-Path $dir $gdir }
  foreach ($m in @('MERGE_HEAD', 'CHERRY_PICK_HEAD', 'REVERT_HEAD', 'rebase-merge', 'rebase-apply', 'BISECT_LOG')) {
    if (Test-Path -LiteralPath (Join-Path $gdir $m)) { Say ('STOP ' + $Name + ': ' + $m + ' is there (an operation is in progress)'); return $false }
  }

  $empty = ((Invoke-Git $dir @('rev-parse', '--verify', '-q', 'HEAD')).Code -ne 0)

  if (-not $empty) {
    $b = Invoke-Git $dir @('symbolic-ref', '--short', '-q', 'HEAD')
    if ($b.Out -ne $Branch) { Say ('STOP ' + $Name + ': on branch "' + $b.Out + '", not ' + $Branch + ' (not switched)'); return $false }
  }

  $st = Invoke-Git $dir @('status', '--porcelain', '--untracked-files=no')
  if ($st.Code -ne 0) { Say ('STOP ' + $Name + ': git status failed, ' + (Git-Line $st)); return $false }
  if ($st.Out) {
    $lines = @($st.Out -split "`n")
    Say ('STOP ' + $Name + ': working tree has local changes (' + $lines.Count + ' tracked files), nothing overwritten:')
    $lines | Select-Object -First 20 | ForEach-Object { Say ('  ' + $_.TrimEnd()) }
    return $false
  }
  $un = Invoke-Git $dir @('ls-files', '--others', '--exclude-standard')
  $unN = if ($un.Out) { @($un.Out -split "`n").Count } else { 0 }
  if ($unN -gt 0) { Say ('untracked files: ' + $unN + ' (left as they are)') }

  $f = Invoke-Git $dir @('fetch', '--prune', 'origin')
  if ($f.Code -ne 0) { Say ('STOP ' + $Name + ': fetch failed, ' + (Git-Line $f)); return $false }

  $rv = Invoke-Git $dir @('rev-parse', '--verify', '-q', ('refs/remotes/origin/' + $Branch))
  if ($rv.Code -ne 0) {
    if ($empty) { Say ('origin has no ' + $Branch + ' yet (empty repository) -> nothing to bring'); return $true }
    Say ('STOP ' + $Name + ': origin/' + $Branch + ' not found after fetch'); return $false
  }
  $theirs = $rv.Out

  if ($empty) {
    # Unborn local branch (cloned when origin was empty): create it at origin/main.
    $c = Invoke-Git $dir @('checkout', '-b', $Branch, '--track', ('origin/' + $Branch))
    if ($c.Code -ne 0) {
      $c = Invoke-Git $dir @('merge', '--ff-only', ('origin/' + $Branch))
    }
    if ($c.Code -ne 0) { Say ('STOP ' + $Name + ': first checkout failed, ' + (Git-Line $c)); return $false }
    Say ('brought to ' + $theirs.Substring(0, 12)); return $true
  }

  $mine = (Invoke-Git $dir @('rev-parse', 'HEAD')).Out
  if ($mine -eq $theirs) { Say 'up to date (nothing to bring)'; return $true }

  $ab = Invoke-Git $dir @('rev-list', '--left-right', '--count', ('HEAD...origin/' + $Branch))
  $ahead = 0; $behind = 0
  if ($ab.Code -eq 0 -and $ab.Out -match '^(\d+)\s+(\d+)$') { $ahead = [int]$Matches[1]; $behind = [int]$Matches[2] }
  if ($ahead -gt 0) {
    Say ('STOP ' + $Name + ': ' + $ahead + ' local commit(s) not on origin/' + $Branch + ' (behind ' + $behind + '); fast-forward impossible, nothing changed')
    return $false
  }

  $mg = Invoke-Git $dir @('merge', '--ff-only', ('origin/' + $Branch))
  if ($mg.Code -ne 0) { Say ('STOP ' + $Name + ': fast-forward refused, ' + (Git-Line $mg)); return $false }
  Say ('fast-forwarded ' + $behind + ' commit(s): ' + $mine.Substring(0, 12) + ' -> ' + $theirs.Substring(0, 12))
  return $true
}

Say ('tei-soroe w1166  ' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + '  base ' + $Base)
$okH = Sync-Repo 'koushu-handan' $HandanUrl
$okO = Sync-Repo 'koushu-ops' $OpsUrl

# hooksPath (koushu-handan only, only when the clone is usable)
$hd = Join-Path $Base 'koushu-handan'
Say ''
Say '== hooksPath'
if ($okH -and (Test-Path -LiteralPath (Join-Path $hd '.git'))) {
  $cur = Invoke-Git $hd @('config', '--local', '--get', 'core.hooksPath')
  if ($cur.Out -eq '.githooks') { Say 'core.hooksPath already .githooks' }
  else {
    $s = Invoke-Git $hd @('config', '--local', 'core.hooksPath', '.githooks')
    if ($s.Code -ne 0) { Say ('STOP hooksPath: ' + (Git-Line $s)); $okH = $false }
    else { Say ('core.hooksPath set (was "' + $cur.Out + '")') }
  }
} else { Say 'not set (koushu-handan stopped)' }

# Confirm
Say ''
Say '== confirm'
foreach ($n in @('koushu-handan', 'koushu-ops')) {
  $d = Join-Path $Base $n
  if (-not (Test-Path -LiteralPath (Join-Path $d '.git'))) { Say ($n + ' HEAD: (no clone)'); continue }
  $h = Invoke-Git $d @('log', '-1', '--format=%H %cd %s', '--date=format:%Y-%m-%d %H:%M')
  $om = Invoke-Git $d @('rev-parse', '--verify', '-q', ('refs/remotes/origin/' + $Branch))
  $hs = if ($h.Code -eq 0 -and $h.Out) { $h.Out } else { '(empty, no commit)' }
  $same = if ($h.Code -eq 0 -and $om.Code -eq 0 -and $h.Out.StartsWith($om.Out)) { 'same as origin/' + $Branch } elseif ($om.Code -ne 0) { 'origin/' + $Branch + ' none' } else { 'NOT same as origin/' + $Branch }
  Say ($n + ' HEAD: ' + $hs + '  [' + $same + ']')
}
if (Test-Path -LiteralPath (Join-Path $hd '.git')) {
  $hp = Invoke-Git $hd @('config', '--get', 'core.hooksPath')
  Say ('koushu-handan core.hooksPath: ' + $(if ($hp.Out) { $hp.Out } else { '(unset)' }))
  $gh = Join-Path $hd '.githooks'
  $hk = if (Test-Path -LiteralPath $gh) { (Get-ChildItem -LiteralPath $gh -File | Where-Object { $_.Name -in @('pre-commit', 'pre-push') } | ForEach-Object Name) -join ', ' } else { '' }
  Say ('koushu-handan .githooks: ' + $(if ($hk) { $hk } else { '(none)' }))
}
Say ('koushu-handan CLAUDE.md exists: ' + (Test-Path -LiteralPath (Join-Path $hd 'CLAUDE.md')))
Say ''
if ($okH -and $okO) { Say 'RESULT ok'; exit 0 } else { Say 'RESULT stopped (see STOP lines; nothing was overwritten)'; exit 2 }
