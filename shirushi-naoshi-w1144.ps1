# shirushi-naoshi.ps1 (w1144 2) -- the first and the second machine watch each other, turn about.
#   * KEEP THIS FILE ASCII-ONLY, NO BOM. PowerShell 5.1. Run every minute by one task on each machine.
#   * Order (only this): stopped 30 min -> restart (jibun-saiki) -> not back -> the OTHER machine sends "fix the mark".
#   * "Not back" = the other machine's mark that already exists on GitHub is old:
#       -Me ichi looks at the second machine: iki/iki.json "t" on branch nidaime, older than 20 min.
#       -Me ni   looks at the first machine:  newest commit on branch main, older than 60 min.
#     Then it sends once (one file on branch nidaime: shirushi/naoshi-<other>.txt = "naoshi <that mark epoch> <now>").
#     Once per silence: not sent again until the other machine's mark moves (shirushi-sent-<other>.txt).
#   * Each machine reads shirushi/naoshi-<me>.txt. A new one -> the fix of 12-27 21:21 and nothing else:
#     in -Repo, the files .git/refs/heads/<Branch> and .git/refs/remotes/origin/<Branch> that are NOT one 40-hex line
#     are written back to the same commit GitHub has for <Branch> (a copy of the broken file is kept next to it first).
#     No reason is looked for. Nothing else is changed, nothing is restarted, nothing is pushed.
#   * Reads and writes GitHub only by gh api (works while the local git is broken).
#   * One row per run in <Root>\shirushi-naoshi.log only when something is sent or fixed or cannot be read.
#   * Fakes for the dry runs (never set in the task): -Fake <dir> (stands for GitHub: <dir>\<branch>\<path>,
#     <dir>\sha-<branch>.txt, <dir>\time-main.txt), -NowEpoch, -Root.
param(
  [Parameter(Mandatory = $true)][ValidateSet('ichi', 'ni')][string]$Me,
  [Parameter(Mandatory = $true)][string]$Repo,
  [string]$Branch = 'main',
  [string]$Root = (Join-Path $env:USERPROFILE '.claude'),
  [string]$Fake = '',
  [double]$NowEpoch = -1
)
$ErrorActionPreference = 'Continue'
$U8 = New-Object System.Text.UTF8Encoding($false)
$E0 = New-Object DateTime 1970, 1, 1, 0, 0, 0, ([DateTimeKind]::Utc)
$NOW = [long][Math]::Floor(([DateTime]::UtcNow - $E0).TotalSeconds)
if ($NowEpoch -ge 0) { $NOW = [long]$NowEpoch }
$GH = 'repos/kfsr148-art/koushu-state'
$MAIL = 'nidaime'
$logF = Join-Path $Root 'shirushi-naoshi.log'
function Stamp { return $E0.AddSeconds($NOW).AddHours(9).ToString('yyyy-MM-dd HH:mm:ss') }
function Row([string]$kind, [string]$why) {
  $r = (Stamp) + "`t" + $Me + "`t" + $kind + "`t" + $why
  try { [IO.File]::AppendAllText($logF, $r + "`r`n", $U8) } catch {}
  Write-Output $r
}
function Ep([string]$iso) { try { return [long][Math]::Floor(([DateTimeOffset]::Parse($iso).UtcDateTime - $E0).TotalSeconds) } catch { return -1 } }
function Gh([string[]]$a) {
  try { [Console]::OutputEncoding = $U8; $o = & gh.exe @a 2>$null; if ($LASTEXITCODE -ne 0) { return $null }; return (($o -join '') -replace '\s', '') } catch { return $null }
}
# GitHub file: text or $null; sha of the file (for PUT) or ''
function Get-Mail([string]$p) {
  if ($Fake) { $f = Join-Path $Fake ($MAIL + '\' + $p); if (Test-Path $f) { return [IO.File]::ReadAllText($f) }; return $null }
  $b = Gh @('api', ($GH + '/contents/' + $p + '?ref=' + $MAIL), '--jq', '.content')
  if (-not $b) { return $null }
  try { return $U8.GetString([Convert]::FromBase64String($b)) } catch { return $null }
}
function Put-Mail([string]$p, [string]$text) {
  if ($Fake) { $f = Join-Path $Fake ($MAIL + '\' + $p); New-Item -ItemType Directory -Force (Split-Path $f) | Out-Null; [IO.File]::WriteAllText($f, $text, $U8); return $true }
  $old = Gh @('api', ($GH + '/contents/' + $p + '?ref=' + $MAIL), '--jq', '.sha')
  $a = @('api', '-X', 'PUT', ($GH + '/contents/' + $p), '-f', ('message=shirushi ' + $p), '-f', ('content=' + [Convert]::ToBase64String($U8.GetBytes($text))), '-f', ('branch=' + $MAIL))
  if ($old) { $a += @('-f', ('sha=' + $old)) }
  return ($null -ne (Gh $a))
}
function Get-BranchSha([string]$b) {
  if ($Fake) { try { return ([IO.File]::ReadAllText((Join-Path $Fake ('sha-' + $b + '.txt')))).Trim() } catch { return $null } }
  return (Gh @('api', ($GH + '/git/ref/heads/' + $b), '--jq', '.object.sha'))
}
# the other machine's mark (epoch) or -1
function Get-OtherMark {
  if ($Me -eq 'ichi') {
    $t = Get-Mail 'iki/iki.json'; if (-not $t) { return -1 }
    try { return (Ep (($t | ConvertFrom-Json).t)) } catch { return -1 }
  }
  if ($Fake) { try { return [long](([IO.File]::ReadAllText((Join-Path $Fake 'time-main.txt'))).Trim()) } catch { return -1 } }
  $d = Gh @('api', ($GH + '/commits/main'), '--jq', '.commit.committer.date')
  if (-not $d) { return -1 }
  return (Ep $d)
}

# 1 send: the other machine is not back
$other = 'ni'; $lateMin = 20
if ($Me -eq 'ni') { $other = 'ichi'; $lateMin = 60 }
$mark = Get-OtherMark
if ($mark -lt 0) { Row 'wakaranai' ('mark of ' + $other + ' unreadable') }
else {
  $ageMin = [Math]::Floor(($NOW - $mark) / 60)
  $sentF = Join-Path $Root ('shirushi-sent-' + $other + '.txt')
  $sent = ''; try { $sent = ([IO.File]::ReadAllText($sentF)).Trim() } catch {}
  if ($ageMin -ge $lateMin -and $sent -ne [string]$mark) {
    if (Put-Mail ('shirushi/naoshi-' + $other + '.txt') ('naoshi ' + $mark + ' ' + $NOW)) {
      try { [IO.File]::WriteAllText($sentF, [string]$mark, $U8) } catch {}
      Row 'okutta' ($other + ' mark ' + $ageMin + ' min old')
    } else { Row 'okurenai' ('PUT failed for ' + $other) }
  }
}

# 2 receive: a new "fix the mark" for me -> the 21:21 fix only
$msg = Get-Mail ('shirushi/naoshi-' + $Me + '.txt')
if ($msg -and $msg -match '^naoshi ([0-9]+) ([0-9]+)') {
  $id = $Matches[1] + ' ' + $Matches[2]
  $doneF = Join-Path $Root ('shirushi-done-' + $Me + '.txt')
  $done = ''; try { $done = ([IO.File]::ReadAllText($doneF)).Trim() } catch {}
  if ($done -ne $id) {
    $sha = Get-BranchSha $Branch
    if (-not ($sha -match '^[0-9a-f]{40}$')) { Row 'wakaranai' ('GitHub sha of ' + $Branch + ' unreadable'); exit 0 }
    $fixed = 0
    foreach ($rel in @(('refs\heads\' + $Branch), ('refs\remotes\origin\' + $Branch))) {
      $f = Join-Path $Repo ('.git\' + $rel)
      if (-not (Test-Path $f)) { continue }
      $now1 = ''; try { $now1 = [IO.File]::ReadAllText($f) } catch {}
      if ($now1 -match '^[0-9a-f]{40}\r?\n?$' -and $now1 -notmatch '^0{40}') { continue }
      try {
        [IO.File]::Copy($f, ($f + '.bak-shirushi-' + $NOW), $true)
        [IO.File]::WriteAllText($f, ($sha + "`n"), (New-Object System.Text.ASCIIEncoding))
        $fixed++
      } catch { Row 'naosenai' ($rel + ': ' + $_.Exception.Message); exit 0 }
    }
    try { [IO.File]::WriteAllText($doneF, $id, $U8) } catch {}
    Row 'naoshita' ($fixed.ToString() + ' file(s) -> ' + $sha.Substring(0, 9))
  }
}
exit 0
