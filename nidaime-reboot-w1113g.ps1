# nidaime-reboot.ps1 - w1116: the second machine's daily reboot (same shape as the first machine's
#   ClaudeDailyReboot / daily-reboot.ps1, cut down to what the second machine has).
# The task ClaudeNidaimeReboot runs this at 03:30, again every 30 min for 1 h 30 min (03:30 04:00 04:30 05:00).
# The task is made DISABLED. Only the owner enables it, after the owner has set up the sign-in after a reboot.
# This script never reads, writes or asks for a password or a sign-in setting.
# Rules:
#   - one reboot per day: reboot-done-nidaime-<date>.txt is written before shutdown; later runs that day do nothing
#   - only between 03:25 and 05:15 (a run started late by StartWhenAvailable never reboots in the day)
#   - hold (do not reboot, the next 30-min run looks again) while ClaudeNidaime is Running, or
#     nidaime-shigoto.lock / a nidaime-slot-<k>.lock is newer than 60 min
#   - after the last run (05:00) a hold is just left: no reboot that day
#   - every run writes one line to nidaime-reboot.log
#   - shutdown /g /t 60
param([string]$Root = (Join-Path $env:USERPROFILE '.claude'), [string]$RebootCmd = '', [string]$Now = '')
$ErrorActionPreference = 'Continue'
$Log = Join-Path $Root 'nidaime-reboot.log'
function Note([string]$m) {
  try { [IO.File]::AppendAllText($Log, ((Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + '  ' + $m + "`r`n")) } catch { }
  Write-Output $m
}
$t = Get-Date; if ($Now) { $t = [datetime]::Parse($Now) }
$mins = $t.Hour * 60 + $t.Minute
if ($mins -lt (3 * 60 + 25) -or $mins -gt (5 * 60 + 15)) { Note ('not in the 03:25-05:15 window (' + $t.ToString('HH:mm') + '): no reboot'); exit 0 }
$done = Join-Path $Root ('reboot-done-nidaime-' + $t.ToString('yyyy-MM-dd') + '.txt')
try {
  foreach ($od in @(Get-ChildItem -LiteralPath $Root -Filter 'reboot-done-nidaime-*.txt' -ErrorAction SilentlyContinue)) {
    if ($od.LastWriteTime -lt (Get-Date).AddDays(-3)) { Remove-Item -LiteralPath $od.FullName -Force -ErrorAction SilentlyContinue }
  }
} catch { }
if (Test-Path -LiteralPath $done) { Note ('already rebooted today: nothing to do'); exit 0 }
$why = @()
try { $st = (Get-ScheduledTask -TaskName ClaudeNidaime -ErrorAction Stop).State; if ([string]$st -eq 'Running') { $why += 'ClaudeNidaime Running' } } catch { }
$locks = @()
$lk = Join-Path $Root 'nidaime-shigoto.lock'; if (Test-Path -LiteralPath $lk) { $locks += Get-Item -LiteralPath $lk }
$locks += @(Get-ChildItem -LiteralPath $Root -Filter 'nidaime-slot-*.lock' -File -ErrorAction SilentlyContinue)
foreach ($l in $locks) { if ($l.LastWriteTime -gt (Get-Date).AddMinutes(-60)) { $why += ('lock ' + $l.Name) } }
if ($why.Count) { Note ('hold: ' + ($why -join ', ') + '. the next 30-min run looks again'); exit 0 }
try { [IO.File]::WriteAllText($done, (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')) } catch { }
Note 'shutdown /g /t 60'
if ($RebootCmd) { & powershell.exe -NoProfile -ExecutionPolicy Bypass -File $RebootCmd } else { & shutdown.exe /g /t 60 }
exit 0
