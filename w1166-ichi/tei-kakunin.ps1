# tei-kakunin.ps1 (w1166, hand tei) -- READ ONLY look at koushu-handan / koushu-ops on this machine.
#   Prints a markdown report to stdout (a paper run on the second machine puts stdout into
#   kekka/<paper>.md, so the window reads it there). Nothing is written anywhere:
#   no fetch, no config write, no file write. The remote side is read with git ls-remote.
#   * KEEP THIS FILE ASCII-ONLY.
#   * Folder: $Base = %USERPROFILE%\Desktop\mahjong (same as tei-soroe.ps1).
#   * No token, no address: URLs without user:pass@, the home folder printed as ~.
#   * Every git call is cut after -GitSec seconds.
param(
  [string]$Base = (Join-Path $env:USERPROFILE 'Desktop\mahjong'),
  [string]$Branch = 'main',
  [int]$GitSec = 30
)
$ErrorActionPreference = 'Stop'
$env:GIT_TERMINAL_PROMPT = '0'
$env:GIT_OPTIONAL_LOCKS = '0'   # git status must not refresh the index file

function Hide-Text([string]$s) {
  if ($null -eq $s) { return '' }
  $s = $s -replace '://[^/@\s]+@', '://'
  if ($env:USERPROFILE) { $s = $s.Replace($env:USERPROFILE, '~') }
  return $s
}
function Say([string]$s) { Write-Host (Hide-Text $s) }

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
  if (-not $p.WaitForExit($GitSec * 1000)) { $cut = $true; try { $p.Kill() } catch {}; $null = $p.WaitForExit(5000) }
  $out = ''; $err = ''
  try { if ($to.Wait(3000)) { $out = $to.Result } } catch {}
  try { if ($te.Wait(3000)) { $err = $te.Result } } catch {}
  return @{ Code = $(if ($cut) { -1 } else { $p.ExitCode }); Out = $out.Trim(); Err = $err.Trim(); Cut = $cut }
}

Say '# tei-kakunin (w1166)'
Say ''
Say ('- time: ' + (Get-Date -Format 'yyyy-MM-dd HH:mm:ss'))
$roleF = Join-Path $env:USERPROFILE '.claude\machine-role.txt'
$role = if (Test-Path -LiteralPath $roleF) { (([IO.File]::ReadAllText($roleF).Trim()) -split '\s+')[0] } else { '(no machine-role.txt)' }
Say ('- role: ' + $role)
Say ('- base: ' + $Base + '  exists: ' + (Test-Path -LiteralPath $Base))
Say ('- git: ' + (Invoke-Git $env:USERPROFILE @('--version')).Out)
Say ('- ~/.claude/CLAUDE.md exists: ' + (Test-Path -LiteralPath (Join-Path $env:USERPROFILE '.claude\CLAUDE.md')))

foreach ($n in @('koushu-handan', 'koushu-ops')) {
  $d = Join-Path $Base $n
  Say ''
  Say ('## ' + $n)
  Say ''
  if (-not (Test-Path -LiteralPath $d)) { Say '- folder: missing'; continue }
  if (-not (Test-Path -LiteralPath (Join-Path $d '.git'))) { Say '- folder: exists, but no .git (not a clone)'; continue }
  $o = Invoke-Git $d @('remote', 'get-url', 'origin')
  Say ('- origin: ' + $(if ($o.Code -eq 0) { $o.Out } else { '(none)' }))
  $b = Invoke-Git $d @('symbolic-ref', '--short', '-q', 'HEAD')
  Say ('- branch: ' + $(if ($b.Out) { $b.Out } else { '(detached)' }))
  $h = Invoke-Git $d @('log', '-1', '--format=%H %cd %s', '--date=format:%Y-%m-%d %H:%M')
  $head = (Invoke-Git $d @('rev-parse', '--verify', '-q', 'HEAD')).Out
  Say ('- HEAD: ' + $(if ($h.Code -eq 0 -and $h.Out) { $h.Out } else { '(empty, no commit)' }))
  $om = Invoke-Git $d @('rev-parse', '--verify', '-q', ('refs/remotes/origin/' + $Branch))
  Say ('- origin/' + $Branch + ' (local ref, last fetch): ' + $(if ($om.Code -eq 0) { $om.Out } else { '(none)' }))
  $ls = Invoke-Git $d @('ls-remote', 'origin', ('refs/heads/' + $Branch))
  if ($ls.Cut) { $remote = '(ls-remote cut after ' + $GitSec + ' s)' }
  elseif ($ls.Code -ne 0) { $remote = '(ls-remote failed, exit ' + $ls.Code + ')' }
  elseif (-not $ls.Out) { $remote = '(no ' + $Branch + ' on origin, empty repository)' }
  else { $remote = ($ls.Out -split '\s+')[0] }
  Say ('- ' + $Branch + ' on GitHub now (ls-remote): ' + $remote)
  if ($head -and $remote -match '^[0-9a-f]{40}$') {
    if ($head -eq $remote) { Say '- same as GitHub: True' }
    else {
      $ab = Invoke-Git $d @('rev-list', '--left-right', '--count', ('HEAD...' + $remote))
      if ($ab.Code -eq 0) { Say ('- same as GitHub: False (ahead/behind: ' + ($ab.Out -replace '\s+', '/') + ')') }
      else { Say '- same as GitHub: False (GitHub commit not fetched here yet; run tei-soroe.ps1)' }
    }
  }
  $gdir = (Invoke-Git $d @('rev-parse', '--git-dir')).Out
  if (-not [IO.Path]::IsPathRooted($gdir)) { $gdir = Join-Path $d $gdir }
  $busy = @('MERGE_HEAD', 'CHERRY_PICK_HEAD', 'REVERT_HEAD', 'rebase-merge', 'rebase-apply', 'BISECT_LOG') | Where-Object { Test-Path -LiteralPath (Join-Path $gdir $_) }
  Say ('- in progress: ' + $(if ($busy) { $busy -join ', ' } else { 'none' }))
  $st = Invoke-Git $d @('--no-optional-locks', 'status', '--porcelain', '--untracked-files=no')
  $tn = if ($st.Out) { @($st.Out -split "`n").Count } else { 0 }
  $un = Invoke-Git $d @('ls-files', '--others', '--exclude-standard')
  $uu = if ($un.Out) { @($un.Out -split "`n").Count } else { 0 }
  Say ('- tracked changes: ' + $tn + '   untracked files: ' + $uu)
  if ($tn -gt 0) { @($st.Out -split "`n") | Select-Object -First 10 | ForEach-Object { Say ('    ' + $_.TrimEnd()) } }
  if ($n -eq 'koushu-handan') {
    $hp = Invoke-Git $d @('config', '--get', 'core.hooksPath')
    Say ('- core.hooksPath: ' + $(if ($hp.Out) { $hp.Out } else { '(unset)' }))
    $gh = Join-Path $d '.githooks'
    foreach ($k in @('pre-commit', 'pre-push')) {
      $kp = Join-Path $gh $k
      if (Test-Path -LiteralPath $kp) { Say ('- .githooks/' + $k + ': ' + (Get-FileHash -LiteralPath $kp -Algorithm SHA256).Hash.Substring(0, 16)) }
      else { Say ('- .githooks/' + $k + ': missing') }
    }
    $cm = Join-Path $d 'CLAUDE.md'
    if (Test-Path -LiteralPath $cm) { Say ('- CLAUDE.md: exists, ' + (Get-Item -LiteralPath $cm).Length + ' bytes, SHA256 ' + (Get-FileHash -LiteralPath $cm -Algorithm SHA256).Hash.Substring(0, 16)) }
    else { Say '- CLAUDE.md: missing' }
  }
}
