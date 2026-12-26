# revive-claude.ps1 (second machine, w1042 tashi 3/4) -- bring the talk window (claude) back.
#   * KEEP THIS FILE ASCII-ONLY, NO BOM. Japanese words are built with \u escapes (J).
#   * Called every minute by the scheduled task ClaudeRevive (same as before).
#   * Base: the first machine's revive-claude.ps1 (2026-09-28). The second machine's own copy could
#     not be read from the first machine; kekka/0005 quotes the same line numbers (244-253), so it is
#     taken to be the same copy. What it did before, it still does:
#       - 0 talk claude for DEAD_MIN (2) minutes -> schtasks /End + /Run ClaudeCodeAtLogon.
#       - not twice within GAP_MIN (10) minutes; the boot wait (quiet band "reboot", 10 minutes).
#       - an idle claude-loop shell (no child) is closed before the task is run.
#       - Check-Stuck: one notice for a window that waits on a permission question / Interrupted.
#   * New in this version (w1042):
#     (A) HANG: a talk claude that is there but does not move is cut. ALL of these, for HANG_MIN
#         (15) minutes and seen on two ticks at least HANG_CONFIRM_MIN (2) minutes apart:
#           - sessions/<pid>.json says status "busy" (the working mark), and
#           - its transcript projects/*/<sessionId>.jsonl was not written for HANG_MIN, and
#           - the last user/assistant record is the model's turn (a user prompt or a tool_result,
#             or an assistant record that is neither a tool_use nor end_turn), and
#           - no child of that claude (other than conhost) started after the last write.
#         NOT cut: status not busy (idle / waiting), last record = assistant tool_use (a question
#         waits for an answer, or a command runs), end_turn, "[Request interrupted", a fresh child
#         (a long command), no sessions file / no transcript / no status field (cannot tell).
#         Cut = only that one claude and its own children, one process at a time, deepest first
#         (Stop-Process -Id, never taskkill /T). conhost is left to close with its owner.
#         The loop (claude-loop.cmd) then starts claude again in the same window; a claude that ran
#         outside the loop becomes "0 talk" and the old path starts the task after DEAD_MIN.
#         One cut per stuck record (its uuid goes to revive-hang-done.txt).
#     (B) START HANG: a claude started by the loop (its command line has "--remote-control" and the
#         boot prompt "boot:") that is older than START_HANG_MIN (15), whose sessions file says
#         "busy" and that has no transcript for its session, seen twice HANG_CONFIRM_MIN apart, is cut
#         the same way. No sessions file / not busy (idle after /clear, a start-up question waiting
#         for an answer) -> never cut. Needs the command line (WMI); skipped when WMI was cut.
#     Children: a process counts as a child only if it started at or after its parent (a parent id
#         used again by Windows must not pull in an unrelated process).
#     (C) STUCK LOOP: a claude-loop.cmd window that has children but no claude, whose youngest child
#         is older than LOOP_STUCK_MIN (5) minutes (role / dup-check / pick powershell that never came
#         back), no longer counts as "alive". It is closed (children deepest first, then the cmd)
#         and the task is run as for an idle shell. Before, such a window made every tick say
#         "loopok" and nothing ever started.
#     (D) WMI CUT: the process list is read with Get-CimInstance in its own runspace, cut after
#         WMI_SEC (20) s. When cut, the list comes from .NET (no command lines): -p runs are told
#         apart by sessions/<pid>.json kind, the parent by IkiPar (same dll as nidaime-iki.ps1), the
#         loop window by its title (LoopTitleRx). Before, a stuck WMI held the whole tick until the
#         task's time limit killed it, with no line in the log.
#     (E) CAPS ARE WRITTEN DOWN: loop-guard's "uchidome" (6th restart within an hour) seen in
#         claude-loop.log -> one "cap" line in revive.log + the mark revive-cap.txt; the shell is then
#         closed and the task run (as before). Own back-off: after REVIVE_MAX_HOUR (3) revives in the
#         last hour the gap becomes GAP_CAP_MIN (30) minutes instead of stopping; that is written
#         once per back-off as a "cap" line and in revive-cap.txt. Nothing here stops for the day.
#     (F) FOOTPRINT: revive-tick.txt is overwritten on every tick with the stage reached and the ms,
#         so a tick killed in the middle shows where it stood.
#     A loop window whose own start (or a direct child's) cannot be read is counted alive, never closed.
#   * Fake values (proof run): -FakeProcs <json> (list of {Id,Ppid,Name,Cmd,AgeMin,Title}; AgeMin < 0 =
#     start time cannot be read; turns
#     fake mode on: nothing is killed, schtasks is not run, notices go to -FakeSay), -FakeRoot,
#     -FakeWmiCut (act as if WMI was cut: command lines dropped), -FakeLogonMin.
param([string]$FakeProcs = '', [string]$FakeRoot = '', [switch]$FakeWmiCut, [int]$FakeLogonMin = -1,
      [string]$FakeSay = '', [string]$LoopTitleRx = 'claude-loop',   # only 'claude-loop': a user's own cmd titled "Claude Code ..." is never closed
      [switch]$ProbeSnap, [switch]$ProbeNet)   # proof run only: read the real list and stop (-ProbeNet: the .NET way)
$ErrorActionPreference = 'Continue'
$Fake = [bool]$FakeProcs
$Root = Join-Path $env:USERPROFILE '.claude'
if ($FakeRoot) { $Root = $FakeRoot }
$U8 = New-Object System.Text.UTF8Encoding($false)
function J([string]$s) { return [regex]::Unescape($s) }
$DeadPath = Join-Path $Root 'revive-dead.txt'
$Log = Join-Path $Root 'revive.log'
$Task = 'ClaudeCodeAtLogon'
$DEAD_MIN = 2; $GAP_MIN = 10; $GAP_CAP_MIN = 30; $REVIVE_MAX_HOUR = 3
$HANG_MIN = 15; $HANG_CONFIRM_MIN = 2; $START_HANG_MIN = 15; $LOOP_STUCK_MIN = 5; $WMI_SEC = 20
$FMT = 'yyyy-MM-dd HH:mm:ss'
$now = Get-Date
$sw = [Diagnostics.Stopwatch]::StartNew()
$FK = $(if ($Fake) { ' (fake)' } else { '' })
function Log([string]$m) { try { [IO.File]::AppendAllText($Log, ((Get-Date).ToString($FMT) + '  ' + $m + "`r`n"), $U8) } catch { } }
function Step([string]$s) { try { [IO.File]::WriteAllText((Join-Path $Root 'revive-tick.txt'), ($now.ToString($FMT) + ' stage ' + $s + ' ' + $sw.ElapsedMilliseconds + ' ms' + "`r`n"), $U8) } catch { } }
function Clean([string]$s) { return ($s.TrimStart([char]0xFEFF)).Trim() }
function Nm([string]$n) { return ($n -replace '(?i)\.exe$', '').ToLower() }
function Say([string]$title, [string[]]$body) {
  if ($Fake) { if ($FakeSay) { try { [IO.File]::AppendAllText($FakeSay, ('title ' + $title + "`r`n" + ($body -join "`r`n") + "`r`n"), $U8) } catch { } }; return }
  # w1066: a notice that did not go out is no longer dropped without a word. Before, a missing
  #   ntfy-say.ps1 returned at once, and ntfy-say.ps1 itself ends with exit 0 and sends nothing on the
  #   second machine (its role guard, w1008), on the daily cap, or when its own send threw; the output
  #   went to Out-Null, so revive.log had no line and nobody knew. Now every Say writes ONE line to
  #   revive.log ("say sent" / "say held (<why>)"), and a held one adds a row to revive-say-held.tsv
  #   (epoch s, why, title). nidaime-iki.ps1 carries the count and the last row to iki/iki.json.
  #   "sent" = ntfy-say printed its own "sent one" line with the status 200; anything else is held
  #   (the safe side: a line that cannot be read counts as held, never as sent).
  $ns = Join-Path $Root 'ntfy-say.ps1'
  $why = ''
  if (-not (Test-Path -LiteralPath $ns)) { $why = 'no ntfy-say.ps1' }
  else {
    $bf = ''
    try {
      $bf = Join-Path $env:TEMP ('revive-' + [guid]::NewGuid().ToString('N').Substring(0, 6) + '.txt')
      [IO.File]::WriteAllText($bf, ($body -join "`r`n"), $U8)
      $global:LASTEXITCODE = 0
      $o = @(& powershell.exe -NoProfile -ExecutionPolicy Bypass -File $ns -Title $title -BodyFile $bf 2>&1 | ForEach-Object { [string]$_ })
      $ec = $LASTEXITCODE
      # one line decides: the "sent one" words, then 200 as the FIRST number after them
      #   ("sent one ... 429 (body 200 bytes)" and a "200" in a title on another line are not "sent")
      $sentRx = [regex]::Escape((J '\u4e00\u901a\u3060\u3051\u9001\u3063\u305f')) + '[^0-9]*200(?![0-9])'
      if (@($o | Where-Object { $_ -match $sentRx }).Count -gt 0) { $why = '' }
      elseif ($o.Count -eq 0) { $why = 'ntfy-say said nothing, exit ' + $ec + ' (second machine guard?)' }
      else { $why = 'ntfy-say did not send, exit ' + $ec }
    } catch {
      $tm = (($_.Exception.Message -replace "[`r`n`t]+", ' ') -replace '[^\x20-\x7E]', '?')
      if ($tm.Length -gt 200) { $tm = $tm.Substring(0, 200) }
      $why = 'ntfy-say threw: ' + $tm
    }
    if ($bf) { Remove-Item -LiteralPath $bf -Force -ErrorAction SilentlyContinue }
  }
  if (-not $why) { Log ('say sent' + $FK); return }
  Log ('say held (' + $why + ')' + $FK)
  try {
    $hf = Join-Path $Root 'revive-say-held.tsv'
    $ep = [long][Math]::Floor(([DateTime]::UtcNow - (New-Object DateTime 1970, 1, 1, 0, 0, 0, ([DateTimeKind]::Utc))).TotalSeconds)
    [IO.File]::AppendAllText($hf, ([string]$ep + "`t" + $why + "`t" + ($title -replace "[`t`r`n]", ' ') + "`n"), $U8)
    if ((Get-Item -LiteralPath $hf).Length -gt 65536) {
      $keep = @([IO.File]::ReadAllLines($hf, $U8) | Select-Object -Last 200)
      [IO.File]::WriteAllText($hf, (($keep -join "`n") + "`n"), $U8)
    }
  } catch { Log ('say held, row not written: ' + (($_.Exception.Message -replace "[`r`n`t]+", ' ') -replace '[^\x20-\x7E]', '?')) }
}
Step 'begin'

# ---- (D) the process list: WMI with a cut, else .NET ----
$wmiCut = $false
function Get-SnapWmi {
  $ps = [powershell]::Create()
  [void]$ps.AddScript('Get-CimInstance Win32_Process -ErrorAction Stop | ForEach-Object { [pscustomobject]@{ Id = [int]$_.ProcessId; Ppid = [int]$_.ParentProcessId; Name = [string]$_.Name; Cmd = [string]$_.CommandLine; Start = $_.CreationDate; Title = $null } }')
  $h = $ps.BeginInvoke()
  if (-not $h.AsyncWaitHandle.WaitOne($WMI_SEC * 1000)) { try { [void]$ps.BeginStop($null, $null) } catch { }; return $null }
  $o = $null; try { $o = @($ps.EndInvoke($h)) } catch { $o = $null }
  try { $ps.Dispose() } catch { }
  if ($null -eq $o -or $o.Count -eq 0) { return $null }
  return ,$o
}
function Get-SnapNet {
  $dll = Join-Path $Root 'iki\IkiPar.dll'
  if (-not ('IkiPar' -as [type]) -and (Test-Path -LiteralPath $dll)) { try { Add-Type -Path $dll -ErrorAction Stop } catch { } }
  if (-not ('IkiPar' -as [type])) {
    try {
      $idir = Join-Path $Root 'iki'; if (-not (Test-Path -LiteralPath $idir)) { New-Item -ItemType Directory -Force -Path $idir | Out-Null }
      Add-Type -OutputAssembly $dll -TypeDefinition @'
using System; using System.Runtime.InteropServices;
public static class IkiPar {
  [StructLayout(LayoutKind.Sequential)] struct PBI { public IntPtr a; public IntPtr b; public IntPtr c; public IntPtr d; public IntPtr id; public IntPtr parent; }
  [DllImport("ntdll.dll")] static extern int NtQueryInformationProcess(IntPtr h, int c, ref PBI p, int l, out int r);
  public static int Parent(IntPtr h) { PBI p = new PBI(); int r; if (NtQueryInformationProcess(h, 0, ref p, Marshal.SizeOf(p), out r) != 0) return -1; return p.parent.ToInt32(); }
}
'@ -ErrorAction Stop
      Add-Type -Path $dll -ErrorAction Stop
    } catch { Log ('ikipar  not ready: ' + $_.Exception.Message) }
  }
  $out = @()
  foreach ($p in [Diagnostics.Process]::GetProcesses()) {
    $pp = -1; if ('IkiPar' -as [type]) { try { $pp = [IkiPar]::Parent($p.Handle) } catch { $pp = -1 } }
    $st = $null; try { $st = $p.StartTime } catch { }
    $ti = $null; try { $ti = $p.MainWindowTitle } catch { }
    $out += [pscustomobject]@{ Id = $p.Id; Ppid = $pp; Name = $p.ProcessName + '.exe'; Cmd = $null; Start = $st; Title = $ti }
  }
  return ,$out
}
$snap = $null
if ($Fake) {
  $snap = @()
  $fp = ConvertFrom-Json ([IO.File]::ReadAllText($FakeProcs, $U8))
  foreach ($q in $fp) {
    $c = $(if ($FakeWmiCut) { $null } else { [string]$q.Cmd })
    $snap += [pscustomobject]@{ Id = [int]$q.Id; Ppid = [int]$q.Ppid; Name = [string]$q.Name; Cmd = $c; Start = $(if ([double]$q.AgeMin -lt 0) { $null } else { $now.AddMinutes(-[double]$q.AgeMin) }); Title = [string]$q.Title }
  }
  if ($FakeWmiCut) { $wmiCut = $true; Log ('wmi-cut WMI did not come back in ' + $WMI_SEC + ' s, using the .NET list' + $FK) }
} else {
  if (-not $ProbeNet) { $snap = Get-SnapWmi }
  if ($null -eq $snap) { $wmiCut = $true; Log ('wmi-cut WMI did not come back in ' + $WMI_SEC + ' s, using the .NET list'); $snap = Get-SnapNet }
}
Step ('snap ' + $(if ($wmiCut) { 'net' } else { 'wmi' }))
$byId = @{}; foreach ($q in $snap) { $byId[[int]$q.Id] = $q }
# a child that started before its parent is not its child: the parent id was used again (as in
#   nidaime-shigoto.ps1 Get-Tree, w1039d). A child whose start or the parent's start cannot be read is left out.
function Get-Kids([int]$id) {
  $par = $byId[$id]
  return @($snap | Where-Object { $_.Ppid -eq $id -and $_.Id -ne $id -and $par -and $par.Start -and $_.Start -and $_.Start -ge $par.Start })
}
# all descendants, deepest first (a cycle from a reused parent id is cut by $seen)
function Get-Desc([int]$id) {
  $res = @(); $seen = @{ $id = 1 }; $lvl = @(Get-Kids $id); $d = 1; $all = @()
  while ($lvl.Count -gt 0 -and $d -lt 20) {
    $next = @()
    foreach ($k in $lvl) { if ($seen.ContainsKey([int]$k.Id)) { continue }; $seen[[int]$k.Id] = 1; $all += [pscustomobject]@{ P = $k; D = $d }; $next += @(Get-Kids $k.Id) }
    $lvl = $next; $d++
  }
  return @($all | Sort-Object D -Descending | ForEach-Object { $_.P })
}
# cut one tree: children deepest first, one at a time, then the top. conhost is left alone.
function Stop-OneTree([int]$top, [string]$why) {
  $order = @(Get-Desc $top | Where-Object { (Nm $_.Name) -ne 'conhost' }) + @($byId[$top])
  $names = @()
  foreach ($q in $order) {
    if (-not $q) { continue }
    if ($q.Id -eq $PID -or $q.Id -le 4) { continue }
    $names += ((Nm $q.Name) + ':' + $q.Id)
    if (-not $Fake) { try { Stop-Process -Id $q.Id -Force -ErrorAction Stop } catch { } }
  }
  Log ('cut     ' + $why + ' -> stopped one by one: ' + ($names -join ' ') + $FK)
}

# ---- talk claude (not -p / --print) ----
function Read-Sess([int]$id) {
  $sf = Join-Path $Root ('sessions\' + $id + '.json')
  if (-not (Test-Path -LiteralPath $sf)) { return $null }
  try { return (ConvertFrom-Json ([IO.File]::ReadAllText($sf, $U8))) } catch { return $null }
}
$talk = @()
foreach ($q in $snap) {
  if ((Nm $q.Name) -ne 'claude') { continue }
  if ($null -ne $q.Cmd -and -not $wmiCut) {
    if ($q.Cmd -match '(^|[ ])-p([ ]|$)' -or $q.Cmd -match '--print') { continue }
  } else {
    $s = Read-Sess $q.Id
    if ($s -and $s.kind -and [string]$s.kind -ne 'interactive') { continue }   # no file yet = counted (do not start a second one)
  }
  $talk += $q
}
$n = $talk.Count
if ($ProbeSnap) {   # proof run only: read the list, say what was seen, act on nothing
  'probe snap=' + $snap.Count + ' wmiCut=' + $wmiCut + ' talk=' + $n + ' claude=' + @($snap | Where-Object { (Nm $_.Name) -eq 'claude' }).Count + ' withParent=' + @($snap | Where-Object { $_.Ppid -gt 0 }).Count + ' ms=' + $sw.ElapsedMilliseconds
  exit 0
}

function Find-Jsonl([string]$sid) {
  if (-not $sid) { return $null }
  $pd = Join-Path $Root 'projects'
  foreach ($d in @(Get-ChildItem -LiteralPath $pd -Directory -ErrorAction SilentlyContinue)) {
    $f = Join-Path $d.FullName ($sid + '.jsonl')
    if (Test-Path -LiteralPath $f) { return (Get-Item -LiteralPath $f) }
  }
  return $null
}
# the last user / assistant record and what it means
function Get-LastRec($jf) {
  $tail = @(); try { $tail = @(Get-Content -LiteralPath $jf.FullName -Tail 40 -Encoding UTF8) } catch { return $null }
  for ($i = $tail.Count - 1; $i -ge 0; $i--) {
    $o = $null; try { $o = $tail[$i] | ConvertFrom-Json } catch { continue }
    if (-not $o -or ($o.type -ne 'assistant' -and $o.type -ne 'user')) { continue }
    $c = $o.message.content; $kind = ''
    if ($o.type -eq 'assistant') {
      $tu = $null; foreach ($x in @($c)) { if ($x.type -eq 'tool_use') { $tu = $x } }
      if ($tu) { $kind = 'tool_use:' + $tu.name }
      elseif ([string]$o.message.stop_reason -eq 'end_turn') { $kind = 'end_turn' }
      else { $kind = 'assistant-open' }
    } else {
      $txt = $(if ($c -is [string]) { $c } else { (@($c) | ForEach-Object { [string]$_.text }) -join ' ' })
      if ($txt -match '\[Request interrupted') { $kind = 'interrupted' }
      elseif (@(@($c) | Where-Object { $_.type -eq 'tool_result' }).Count -gt 0) { $kind = 'tool_result' }
      else { $kind = 'user' }
    }
    return [pscustomobject]@{ Kind = $kind; Uuid = [string]$o.uuid; Rec = $o }
  }
  return $null
}
function Has-FreshKid([int]$id, [datetime]$after) {
  foreach ($k in @(Get-Desc $id)) {
    if ((Nm $k.Name) -eq 'conhost') { continue }
    if ($k.Start -and $k.Start -gt $after.AddSeconds(-2)) { return $true }
  }
  return $false
}

# ---- (A) hang / (B) start hang: one claude at a time ----
# seen twice, HANG_CONFIRM_MIN apart, with the same key (revive-hang.txt); one cut per key (revive-hang-done.txt)
function Confirm-Twice([string]$key, [string]$tag, [string]$what) {
  $hp = Join-Path $Root 'revive-hang.txt'; $dp = Join-Path $Root 'revive-hang-done.txt'
  if (Test-Path -LiteralPath $dp) { if ((Clean ([IO.File]::ReadAllText($dp, $U8))) -eq $tag) { return $false } }
  $first = $null
  if (Test-Path -LiteralPath $hp) {
    $z = Clean ([IO.File]::ReadAllText($hp, $U8))
    if ($z -match '^(.+) \| (.+)$' -and $matches[2] -eq $key) { try { $first = [datetime]::ParseExact($matches[1], $FMT, $null) } catch { } }
  }
  if (-not $first) {
    [IO.File]::WriteAllText($hp, ($now.ToString($FMT) + ' | ' + $key), $U8)
    Log ('hang?   ' + $what + ': look again in ' + $HANG_CONFIRM_MIN + ' min' + $FK)
    return $false
  }
  if (($now - $first).TotalMinutes -lt $HANG_CONFIRM_MIN) { return $false }
  [IO.File]::WriteAllText($dp, $tag, $U8)
  return $true
}
function Check-Hang($q) {
  $s = Read-Sess $q.Id
  $age = $(if ($q.Start) { ($now - $q.Start).TotalMinutes } else { 0 })
  if (-not $s) { return $false }   # no sessions file: no working mark, cannot tell (never cut)
  if ([string]$s.status -ne 'busy') { return $false }   # idle / waiting / no status field: not ours to cut
  $jf = Find-Jsonl ([string]$s.sessionId)
  if (-not $jf) {
    # (B) busy, no transcript for its session, a loop-started claude (command line needed), seen twice
    if (-not $wmiCut -and $q.Cmd -match '--remote-control' -and $q.Cmd -match 'boot:' -and $age -ge $START_HANG_MIN) {
      $tag = 'start-' + [string]$s.sessionId
      if (-not (Confirm-Twice ([string]$q.Id + ' ' + $tag) $tag ('claude ' + $q.Id + ' busy, ' + [int]$age + ' min, no transcript for its session'))) { return $false }
      Stop-OneTree $q.Id ('start-hang claude ' + $q.Id + ' (busy, ' + [int]$age + ' min, no transcript for its session)')
      Say ((J '\ud83e\ude9f \u56fa\u307e\u3063\u305f\u7a93\u3092\u843d\u3068\u3057\u307e\u3057\u305f\uff08') + [int]$age + (J '\u5206\u52d5\u304b\u305a\uff09')) @((J '\u5bfe\u8a71\u306e Claude Code \u304c\u3001\u4f5c\u696d\u4e2d\u306e\u5370\u306e\u307e\u307e\u8a18\u9332\u304c\u5897\u3048\u305a\u3001\u5b50\u306e\u547d\u4ee4\u3082\u7121\u304b\u3063\u305f\u306e\u3067\u3001\u305d\u306e\u4e00\u672c\u3060\u3051\u3092\u843d\u3068\u3057\u307e\u3057\u305f\u3002'), 'start-hang')
      return $true
    }
    return $false
  }
  $still = ($now - $jf.LastWriteTime).TotalMinutes
  if ($still -lt $HANG_MIN) { return $false }
  if (Has-FreshKid $q.Id $jf.LastWriteTime) { return $false }   # a command is running
  $r = Get-LastRec $jf
  if (-not $r) { return $false }
  if ($r.Kind -like 'tool_use:*' -or $r.Kind -eq 'end_turn' -or $r.Kind -eq 'interrupted') { return $false }
  if (-not (Confirm-Twice ([string]$q.Id + ' ' + $r.Uuid) $r.Uuid ('claude ' + $q.Id + ' busy, transcript still ' + [int]$still + ' min, last=' + $r.Kind + ', no fresh child'))) { return $false }
  Stop-OneTree $q.Id ('hang claude ' + $q.Id + ' (busy, transcript still ' + [int]$still + ' min, last=' + $r.Kind + ', no fresh child)')
  Say ((J '\ud83e\ude9f \u56fa\u307e\u3063\u305f\u7a93\u3092\u843d\u3068\u3057\u307e\u3057\u305f\uff08') + [int]$still + (J '\u5206\u52d5\u304b\u305a\uff09')) @(
    (J '\u5bfe\u8a71\u306e Claude Code \u304c\u3001\u4f5c\u696d\u4e2d\u306e\u5370\u306e\u307e\u307e\u8a18\u9332\u304c\u5897\u3048\u305a\u3001\u5b50\u306e\u547d\u4ee4\u3082\u7121\u304b\u3063\u305f\u306e\u3067\u3001\u305d\u306e\u4e00\u672c\u3060\u3051\u3092\u843d\u3068\u3057\u307e\u3057\u305f\u3002'),
    (J '\u8f2a\u306e\u7a93\uff08claude-loop\uff09\u304c\u540c\u3058\u7a93\u3067\u8d77\u3053\u3057\u76f4\u3057\u307e\u3059\u3002\u8f2a\u306e\u5916\u306e\u7a93\u306a\u3089\u30012\u5206\u5f8c\u306b ClaudeRevive \u304c\u8d77\u3053\u3057\u307e\u3059\u3002'),
    (J '\uff0a\u8a18\u9332\u306f ~/.claude/revive.log \u306b\u3042\u308a\u307e\u3059\u3002'))
  return $true
}

# ---- waiting on a permission question / Interrupted: one notice (as before) ----
function Check-Stuck($q) {
  $STUCK_MIN = 10
  try {
    $hlp = Join-Path $Root 'hook.log'
    if (-not (Test-Path -LiteralPath $hlp)) { return }
    $hl = @(Get-Content -LiteralPath $hlp -Tail 4 -Encoding UTF8 | Where-Object { $_ -match '^[0-9]{4}-' })
    if ($hl.Count -eq 0 -or $hl[$hl.Count - 1] -notmatch '^[0-9-]{10} [0-9:]{8}  notification') { return }
    $s = Read-Sess $q.Id; if (-not $s) { return }
    $jf = Find-Jsonl ([string]$s.sessionId); if (-not $jf) { return }
    $age = ($now - $jf.LastWriteTime).TotalMinutes
    if ($age -lt $STUCK_MIN) { return }
    if (Has-FreshKid $q.Id $jf.LastWriteTime) { return }
    $r = Get-LastRec $jf; if (-not $r) { return }
    $why = ''
    if ($r.Kind -like 'tool_use:*') { $why = (J '\u8a31\u53ef\u306e\u554f\u3044\uff08') + ($r.Kind -replace '^tool_use:', '') + ')' }
    elseif ($r.Kind -eq 'interrupted') { $why = 'Interrupted' }
    if (-not $why) { return }
    $seenP = Join-Path $Root 'stuck-seen.txt'
    $seen = ''; if (Test-Path -LiteralPath $seenP) { try { $seen = Clean ([IO.File]::ReadAllText($seenP, $U8)) } catch { } }
    if ($seen -eq $r.Uuid) { return }
    [IO.File]::WriteAllText($seenP, $r.Uuid, $U8)
    Log ('stuck   waiting for input (' + $r.Kind + ', ' + [int]$age + ' min)' + $FK)
    Say ((J '\ud83e\ude9f \u6b62\u307e\u3063\u3066\u3044\u307e\u3059\uff08') + $why + ' ' + [int]$age + (J '\u5206') + ')') @(
      (J '\u7a93\u306f\u751f\u304d\u3066\u3044\u307e\u3059\u304c\u3001\u5165\u529b\u5f85\u3061\u306e\u307e\u307e\u6b62\u307e\u3063\u3066\u3044\u307e\u3059\u3002'),
      (J '\u3053\u3061\u3089\u304c\u3059\u308b\u3053\u3068\uff1aCode \u30bf\u30d6\u304b\u3089\u3001\u8a31\u53ef\u3059\u308b\u304b\u6307\u793a\u3092\u9001\u3063\u3066\u304f\u3060\u3055\u3044\u3002'))
  } catch { }
}

if ($n -gt 0) {
  Step ('talk ' + $n)
  $cutAny = $false
  foreach ($q in $talk) {
    $c = $false; try { $c = Check-Hang $q } catch { Log ('hang-check failed: ' + $_.Exception.Message) }
    if ($c) { $cutAny = $true } else { Check-Stuck $q }
  }
  if (-not $cutAny -and (Test-Path -LiteralPath $DeadPath)) {
    Log ('alive   back again (0 seen at ' + (Clean ([IO.File]::ReadAllText($DeadPath, $U8))) + ')' + $FK)
    Remove-Item -LiteralPath $DeadPath -Force -ErrorAction SilentlyContinue
  }
  Step 'end talk'
  exit 0
}

# ---- 0 talk. since when ----
$since = $null
try { if (Test-Path -LiteralPath $DeadPath) { $since = [datetime]::ParseExact((Clean ([IO.File]::ReadAllText($DeadPath, $U8))), $FMT, $null) } } catch { }
if (-not $since) {
  [IO.File]::WriteAllText($DeadPath, $now.ToString($FMT), $U8)
  Log ('dead    0 talk claude' + $FK)
  try { . (Join-Path $PSScriptRoot 'quiet-band.ps1'); $script:QuietBandPath = Join-Path $Root 'quiet-band.txt'; Enter-QuietBand (J '\u7a93\u306e\u7acb\u3061\u76f4\u308a') $now } catch { }
  Step 'dead first'
  exit 0
}
# ---- boot wait (as before) ----
$BOOT_WAIT_MIN = 10
$logonAt = $null
if ($FakeLogonMin -ge 0) { $logonAt = $now.AddMinutes(-$FakeLogonMin) }
elseif (-not $Fake) { $ex = @($snap | Where-Object { (Nm $_.Name) -eq 'explorer' -and $_.Start } | Sort-Object Start | Select-Object -First 1); if ($ex.Count -gt 0) { $logonAt = $ex[0].Start } }
if ($logonAt -and $since -lt $logonAt) { $since = $logonAt }
if ($logonAt -and ($now - $logonAt).TotalMinutes -lt $BOOT_WAIT_MIN) {
  $qb = $null
  try { . (Join-Path $PSScriptRoot 'quiet-band.ps1'); $script:QuietBandPath = Join-Path $Root 'quiet-band.txt'; $qb = Get-QuietBand } catch { }
  if ($qb -and $qb.why -eq (J '\u518d\u8d77\u52d5')) { Log ('bootwait ' + [int]($now - $logonAt).TotalMinutes + ' min after logon in the reboot band: ClaudeCodeAtLogon has it' + $FK); exit 0 }
}
if (($now - $since).TotalMinutes -lt $DEAD_MIN) { exit 0 }

# ---- the loop windows: alive / idle shell / (C) stuck ----
Step 'loops'
$loops = @()
foreach ($q in $snap) {
  if ((Nm $q.Name) -ne 'cmd') { continue }
  if ($null -ne $q.Cmd -and -not $wmiCut) { if ($q.Cmd -match 'claude-loop\.cmd') { $loops += $q } }
  elseif ($q.Title -and $q.Title -match $LoopTitleRx) { $loops += $q }
}
$loopAlive = @(); $loopClose = @()
foreach ($lc in $loops) {
  # w1042b: a loop whose start (or a direct child's start) cannot be read is counted alive and never
  #   closed: Get-Kids leaves such children out, so it would look like an idle shell
  $noTime = @($snap | Where-Object { $_.Ppid -eq $lc.Id -and $_.Id -ne $lc.Id -and (Nm $_.Name) -ne 'conhost' -and -not $_.Start })
  if (-not $lc.Start -or $noTime.Count -gt 0) { $loopAlive += $lc.Id; Log ('loopok? cmd ' + $lc.Id + ': its start time (or a child''s) cannot be read, counted alive' + $FK); continue }
  $d = @(Get-Desc $lc.Id | Where-Object { (Nm $_.Name) -ne 'conhost' })
  if ($d.Count -eq 0) { $loopClose += [pscustomobject]@{ Q = $lc; Why = 'idle shell (no child)' }; continue }
  if (@($d | Where-Object { (Nm $_.Name) -eq 'claude' }).Count -gt 0) { $loopAlive += $lc.Id; continue }
  $young = @($d | Where-Object { $_.Start } | Sort-Object Start -Descending | Select-Object -First 1)
  $ym = $(if ($young.Count -gt 0) { ($now - $young[0].Start).TotalMinutes } else { 0 })
  if ($ym -ge $LOOP_STUCK_MIN) {
    $loopClose += [pscustomobject]@{ Q = $lc; Why = ('stuck: no claude, youngest child ' + (Nm $young[0].Name) + ' is ' + [int]$ym + ' min old') }
  } else { $loopAlive += $lc.Id }
}
if ($loopAlive.Count -gt 0) { Log ('loopok  a claude-loop window is alive (cmd ' + ($loopAlive -join ',') + ')' + $FK); Step 'loopok'; exit 0 }

# ---- (E) caps ----
$capP = Join-Path $Root 'revive-cap.txt'
$capOld = ''; if (Test-Path -LiteralPath $capP) { try { $capOld = Clean ([IO.File]::ReadAllText($capP, $U8)) } catch { } }
try {
  $cl = Join-Path $Root 'claude-loop.log'
  if ($loopClose.Count -gt 0 -and (Test-Path -LiteralPath $cl)) {
    $tome = J '\u6253\u3061\u6b62\u3081'
    $hit = @(Get-Content -LiteralPath $cl -Tail 20 -Encoding UTF8 | Where-Object { $_ -match ('^([0-9-]{10} [0-9:]{8})  ' + $tome) } | Select-Object -Last 1)
    if ($hit.Count -gt 0 -and $hit[0] -match '^([0-9-]{10} [0-9:]{8})') {
      $ts = [datetime]::ParseExact($matches[1], $FMT, $null)
      $mark = 'loop-guard ' + $ts.ToString($FMT)
      if (($now - $ts).TotalMinutes -le 60 -and $capOld -ne $mark) {
        [IO.File]::WriteAllText($capP, $mark, $U8); $capOld = $mark
        Log ('cap     loop-guard stopped the loop at ' + $ts.ToString('HH:mm:ss') + ' (6th restart in 1 hour): closing that shell and starting again' + $FK)
      }
    }
  }
} catch { }
$last = $null; $hour = 0; $today = 0
try {
  if (Test-Path -LiteralPath $Log) {
    foreach ($l in (Get-Content -LiteralPath $Log -Encoding UTF8)) {
      $z = Clean $l
      if ($z -match '^([0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}:[0-9]{2})  revive') {
        $t = [datetime]::ParseExact($matches[1], $FMT, $null)
        $last = $t
        if ($t.Date -eq $now.Date) { $today++ }
        if (($now - $t).TotalMinutes -le 60) { $hour++ }
      }
    }
  }
} catch { }
$gap = $GAP_MIN
if ($hour -ge $REVIVE_MAX_HOUR) {
  $gap = $GAP_CAP_MIN
  $mark = 'backoff ' + $(if ($last) { $last.ToString($FMT) } else { '' })
  if ($capOld -ne $mark) {
    [IO.File]::WriteAllText($capP, $mark, $U8)
    Log ('cap     ' + $hour + ' revives in the last hour: the gap is ' + $GAP_CAP_MIN + ' min now (not stopping)' + $FK)
  }
}
if ($last -and ($now - $last).TotalMinutes -lt $gap) { Step ('gap ' + $gap); exit 0 }

# ---- close the shells that hold nothing / are stuck (C) ----
foreach ($x in $loopClose) { Stop-OneTree $x.Q.Id ('loop window cmd ' + $x.Q.Id + ': ' + $x.Why) }

Log ('waking  0 talk for ' + [int][math]::Round(($now - $since).TotalMinutes) + ' min' + $FK)
if (-not $Fake) {
  $lcp = Join-Path $Root 'ledger-close.ps1'
  if (Test-Path -LiteralPath $lcp) { try { Start-Process -FilePath 'powershell.exe' -WindowStyle Hidden -ArgumentList @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', ('"' + $lcp + '"'), '-Why', (J '\u7a93\u306e\u8d77\u3053\u3057\u76f4\u3057')) | Out-Null } catch { } }
}
Step 'schtasks'
if ($Fake) {
  Log ('revive  (fake) start (0 talk, today ' + ($today + 1) + '). schtasks not run')
  Remove-Item -LiteralPath $DeadPath -Force -ErrorAction SilentlyContinue
  exit 0
}
try {
  & schtasks.exe /End /TN $Task 2>$null | Out-Null
  $out = [string](& schtasks.exe /Run /TN $Task 2>&1)
  if ($LASTEXITCODE -ne 0) { throw ('schtasks /Run exit ' + $LASTEXITCODE + ': ' + $out) }
} catch { Log ('fail    could not start: ' + $_.Exception.Message); exit 0 }
$today++
$deadMin = [int][math]::Round(($now - $since).TotalMinutes)
Log ('revive  started again (today ' + $today + ', 0 talk for ' + $deadMin + ' min, 0 seen at ' + $since.ToString('HH:mm:ss') + ')')
Remove-Item -LiteralPath $DeadPath -Force -ErrorAction SilentlyContinue
Say ((J '\ud83e\ude9f \u7a93\u3092\u8d77\u3053\u3057\u76f4\u3057\u307e\u3057\u305f\uff08\u4eca\u65e5') + $today + (J '\u56de\u76ee\uff09')) @(
  (J '\u5bfe\u8a71\u306e Claude Code \u304c0\u672c\u306b\u306a\u3063\u3066\u3044\u305f\u306e\u3067\u3001claude \u3067\u8d77\u3053\u3057\u76f4\u3057\u307e\u3057\u305f\uff08--continue \u306f\u4ed8\u3051\u306a\u3044\uff09\u3002'),
  ($since.ToString('HH:mm:ss') + ' -> ' + $now.ToString('HH:mm:ss') + ' (' + $deadMin + ' min)'),
  (J '\uff0a\u8a18\u9332\u306f ~/.claude/revive.log \u306b\u3042\u308a\u307e\u3059\u3002'))
Step 'end revive'
try {
  $ln = @(Get-Content -LiteralPath $Log -Encoding UTF8)
  if ($ln.Count -gt 300) { [IO.File]::WriteAllLines($Log, [string[]]$ln[($ln.Count - 300)..($ln.Count - 1)], $U8) }
} catch { }
