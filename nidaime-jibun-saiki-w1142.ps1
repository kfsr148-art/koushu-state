# nidaime-jibun-saiki.ps1 (w1142 tashi10-2 / tashi12-2) -- second machine: restart THIS PC when its own Claude Code
#   has been stopped 30 minutes. Same shape as the first machine's jibun-saiki.ps1, on the second machine's own marks.
#   * KEEP THIS FILE ASCII-ONLY, NO BOM. PowerShell 5.1. Run every minute by the task ClaudeNidaimeJibunSaiki.
#   * Reads only marks that already exist on the second machine (no new detection):
#       last move = newest LastWriteTime of any .jsonl under <Root>\projects (all levels, helpers too)
#       work left = a paper is waiting (<Root>\iki\iki.json "matsu" > 0, only while iki.json is 60 min old or less)
#                   OR nidaime-shigoto.lock / nidaime-slot-*.lock holds a pid that is alive
#   * Stopped = work left AND last move 30 min or more ago AND 30 min or more since Windows started.
#   * Once per stop: after a restart made here, no second restart until a .jsonl moves again (nidaime-jibun-saiki-done.txt).
#   * No work, or a mark that cannot be read = not stopped (nothing is done).
#   * Stopped -> shutdown.exe /r /t 60 and one row. After the restart Claude is stood up by what exists now.
#     Nothing else is stopped or started here. Usage-limit waits are not looked at (left as they are now).
#   * One row per run in <Root>\nidaime-jibun-saiki.log only when the answer changes or a restart is made.
#   * -Karauchi: dry run, never restarts (writes "karauchi" in the row).
#   * Fakes for the dry runs (never set in the task): -NowEpoch, -Root, env JIBUN_UPMIN (minutes since Windows started).
param(
  [string]$Root = (Join-Path $env:USERPROFILE '.claude'),
  [switch]$Karauchi,
  [double]$NowEpoch = -1,
  [int]$StillMin = 30
)
$ErrorActionPreference = 'Continue'
$U8 = New-Object System.Text.UTF8Encoding($false)
$E0 = New-Object DateTime 1970, 1, 1, 0, 0, 0, ([DateTimeKind]::Utc)
$NOW = [long][Math]::Floor(([DateTime]::UtcNow - $E0).TotalSeconds)
if ($NowEpoch -ge 0) { $NOW = [long]$NowEpoch }
$logF = Join-Path $Root 'nidaime-jibun-saiki.log'
$lastF = Join-Path $Root 'nidaime-jibun-saiki-last.txt'
$doneF = Join-Path $Root 'nidaime-jibun-saiki-done.txt'
function Stamp { return $E0.AddSeconds($NOW).AddHours(9).ToString('yyyy-MM-dd HH:mm:ss') }
function Ep([DateTime]$d) { return [long][Math]::Floor(($d.ToUniversalTime() - $E0).TotalSeconds) }
function Write-Row([string]$kind, [string]$why) {
  $row = (Stamp) + "`t" + $kind + "`t" + $why
  $prev = ''; try { $prev = [IO.File]::ReadAllText($lastF) } catch {}
  if ($kind -eq 'saiki' -or $kind -eq 'karauchi-saiki' -or $prev -ne $kind) {
    try { [IO.File]::AppendAllText($logF, $row + "`r`n", $U8) } catch {}
  }
  try { [IO.File]::WriteAllText($lastF, $kind, $U8) } catch {}
  Write-Output $row
}
try {
  # last move
  $last = [long]0
  $pj = Join-Path $Root 'projects'
  # every level (helpers write projects\<p>\<session>\subagents\*.jsonl while the main talk waits)
  foreach ($f in @(Get-ChildItem -LiteralPath $pj -Filter '*.jsonl' -File -Recurse -ErrorAction Stop)) {
    $e = Ep $f.LastWriteTime; if ($e -gt $last) { $last = $e }
  }
  if ($last -le 0) { Write-Row 'yomenai' 'no jsonl under projects'; exit 0 }
  $still = [int][Math]::Floor(($NOW - $last) / 60)
  # work left
  $work = @()
  # matsu counts only while iki.json is fresh (written in the last 60 min); an old sheet is not "work left"
  try {
    $ip = Join-Path $Root 'iki\iki.json'
    $ia = [int][Math]::Floor(($NOW - (Ep (Get-Item -LiteralPath $ip).LastWriteTime)) / 60)
    if ($ia -le 60) {
      $ij = (Get-Content -LiteralPath $ip -Raw -Encoding UTF8) | ConvertFrom-Json
      if ($null -ne $ij.matsu -and [int]$ij.matsu -gt 0) { $work += ('matsu ' + [int]$ij.matsu) }
    }
  } catch {}
  # a lock counts only while the pid written in it is alive (a lock left over by a restart is not work)
  $lk = @()
  $sh = Join-Path $Root 'nidaime-shigoto.lock'; if (Test-Path -LiteralPath $sh) { $lk += Get-Item -LiteralPath $sh }
  $lk += @(Get-ChildItem -LiteralPath $Root -Filter 'nidaime-slot-*.lock' -File -ErrorAction SilentlyContinue)
  $liveN = 0
  foreach ($l in $lk) {
    $lp = ''; try { $lp = ([IO.File]::ReadAllText($l.FullName)).Trim() } catch {}
    if ($lp -match '^[0-9]+$' -and (Get-Process -Id ([int]$lp) -ErrorAction SilentlyContinue)) { $liveN++ }
  }
  if ($liveN) { $work += ('live lock ' + $liveN) }
  if (-not $work.Count) { Write-Row 'shigoto-nashi' ('no work, still ' + $still + ' min'); exit 0 }
  if ($still -lt $StillMin) { Write-Row 'ugoite-iru' ('moved ' + $still + ' min ago, ' + ($work -join ', ')); exit 0 }
  # once per stop
  $doneAt = [long]0
  if (Test-Path -LiteralPath $doneF) {
    $dt = ''; try { $dt = ([IO.File]::ReadAllText($doneF)).Trim() } catch { Write-Row 'yomenai' 'done mark unreadable'; exit 0 }
    if ($dt -match '^[0-9]+$') { $doneAt = [long]$dt } elseif ($dt) { Write-Row 'yomenai' 'done mark unreadable'; exit 0 }
  }
  if ($doneAt -gt 0 -and $last -le $doneAt) { Write-Row 'sumi' ('restarted once for this stop, still ' + $still + ' min'); exit 0 }
  # up time
  $upMin = -1
  if ($env:JIBUN_UPMIN) { $upMin = [int]$env:JIBUN_UPMIN }
  else { try { $upMin = [int][Math]::Floor(([Environment]::TickCount -band 0x7fffffff) / 60000) } catch {} }
  if ($upMin -ge 0 -and $upMin -lt $StillMin) { Write-Row 'okitate' ('up ' + $upMin + ' min'); exit 0 }
  $why = ($work -join ', ') + ', still ' + $still + ' min'
  if ($Karauchi) { Write-Row 'karauchi-saiki' $why; exit 0 }
  try { [IO.File]::WriteAllText($doneF, [string]$last, $U8) } catch { Write-Row 'yomenai' 'cannot write done mark'; exit 0 }
  Write-Row 'saiki' $why
  & shutdown.exe /r /t 60 /c "nidaime-jibun-saiki: Claude Code stopped 30 min" | Out-Null
  if ($LASTEXITCODE -ne 0) {
    $back = ''; if ($doneAt -gt 0) { $back = [string]$doneAt }
    try { [IO.File]::WriteAllText($doneF, $back, $U8) } catch {}
    Write-Row 'saiki-dekinai' ('shutdown.exe rc ' + $LASTEXITCODE)
  }
} catch { Write-Row 'yomenai' ('error ' + $_.Exception.Message) }
exit 0
