# sandaime-mihari.ps1 (w1043, w1105 ban 2: the net mends itself, see M-NetFix; the name lookup looked at, see M-DnsLook;
#   the last hand, a restart of this machine with brakes, see M-Reboot) -- the waker: one round of the third machine's watch.
#   * Run by the task "SandaimeMihari" every 5 minutes as SYSTEM (no log-in needed, no window on the screen),
#     and once at start-up by "SandaimeMihariKidou". The lid stays closed and the screen off; notices go to the phone only.
#   * Reads sandaime-dodai.ps1, then calls roles\<name>.ps1 (tomari first, then name order): Invoke-Role_<name> -Ctx <ctx>.
#   * ASCII only, no BOM. PowerShell 2.0 only (see the forbidden list in sandaime-dodai.ps1).
#   * Switches:  -Tameshi  one test notice now (install, step 2)
#                -Futa     the lid test: run once 2 minutes after install; it rings "lid closed, still awake"
#                -Kidou    start-up run: let w32time start by itself and resync, then a normal round
#                -Ie <dir> w1087: the data place (state\, saki.txt, mihari.log, iki.txt). Given by the starter
#                          (kosin\hajime.ps1) when this set lives in <dir>\ban\<n>\; without it, data = this folder.
param([switch]$Tameshi, [switch]$Futa, [switch]$Kidou, [string]$Ie = '')
$ErrorActionPreference = 'Continue'
$Code = Split-Path -Parent $MyInvocation.MyCommand.Path
$Root = $Code; if ($Ie) { $Root = $Ie }
. (Join-Path $Code 'sandaime-dodai.ps1')

# ---------------------------------------------------------------- w1105: the net mends itself
# Only hands that can be undone and change no setting: netsh wlan disconnect / connect (a saved profile, the one
# that was connected), ipconfig /flushdns and /renew. No new profile, nothing removed, no adapter switched off, no
# restart (a restart is only a plan, an-kidou.md, waiting for the person's answer). No network name is written.
# Brake: a hand at most once every 15 minutes and 16 times a day (jotai.txt fixAt / fixDay / fixDayN), written
# down before the hand is done, so a round that falls does not lose it.
# Fake (SANDAIME_FAKE=1): netsh / ipconfig are not run; SANDAIME_FAKE_WLAN=<dir> gives the answers
# (out-<exe>-<args>.txt), calls.txt gets each call, a call starting with fix-on.txt makes fixed.txt,
# and fixed.txt makes the probe say "net up" (in place of FakeDir\net-down).
$script:MFixGapSec = 900
$script:MFixPerDay = 16
$script:MJ = @{
  net_back    = '\u4e09\u4ee3\u76ee\u306e\u7db2\u304c {0}\u301c{1}\uff08{2} \u5206\uff09\u5207\u308c\u3066\u3044\u305f\u30fb{3}'
  back_none   = '\u3072\u3068\u308a\u3067\u306b\u623b\u3063\u305f'
  back_wlan   = '\u7121\u7dda\u3092\u5207\u3063\u3066\u5165\u308c\u76f4\u3057\u305f\u3089\u623b\u3063\u305f'
  back_wlanip = '\u7121\u7dda\u306e\u5165\u308c\u76f4\u3057\u3068\u756a\u5730\u306e\u53d6\u308a\u76f4\u3057\u3067\u623b\u3063\u305f'
  back_reboot = '\u4e09\u4ee3\u76ee\u3092\u8d77\u52d5\u3057\u76f4\u3057\u305f\u3089\u623b\u3063\u305f'
}
function M-J([string]$k) { return [regex]::Unescape([string]$script:MJ[$k]) }
function M-Exec([string]$exe, [string[]]$a, [int]$cutMs) {
  $line = $exe + ' ' + ($a -join ' ')
  if ($env:SANDAIME_FAKE -eq '1') {
    $fd = $env:SANDAIME_FAKE_WLAN
    if (-not $fd) { return @() }
    [IO.File]::AppendAllText((Join-Path $fd 'calls.txt'), ($line + "`r`n"), $script:U8)
    $fx = Join-Path $fd 'fix-on.txt'
    if (Test-Path -LiteralPath $fx) {
      $fix = ([IO.File]::ReadAllText($fx)).Trim()
      if ($fix -and $line.StartsWith($fix)) { [IO.File]::WriteAllText((Join-Path $fd 'fixed.txt'), $line, $script:U8) }
    }
    $key = ($exe + '-' + ((@($a) | Select-Object -First 3) -join '-')) -replace '[^A-Za-z0-9-]', '-'
    $f = Join-Path $fd ('out-' + $key + '.txt')
    if (Test-Path -LiteralPath $f) { return @([IO.File]::ReadAllLines($f, $script:U8)) }
    return @()
  }
  try {
    $pi = New-Object Diagnostics.ProcessStartInfo
    $pi.FileName = Join-Path $env:SystemRoot ('System32\' + $exe + '.exe')
    $pi.Arguments = ($a -join ' ')
    $pi.UseShellExecute = $false; $pi.CreateNoWindow = $true
    $pi.RedirectStandardOutput = $true; $pi.RedirectStandardError = $false
    $p = [Diagnostics.Process]::Start($pi)
    $txt = $p.StandardOutput.ReadToEnd()
    if (-not $p.WaitForExit($cutMs)) { try { $p.Kill() } catch {}; Dodai-Log $Root ($exe + ' cut after ' + [int]($cutMs / 1000) + ' s') }
    return @($txt -split "`r?`n")
  } catch { Dodai-Log $Root ($exe + ' fell: ' + (Dodai-Mask $_.Exception.Message)); return @() }
}
function M-Pause([int]$s) { if ($env:SANDAIME_FAKE -ne '1') { Start-Sleep -Seconds $s } }
function M-Probe($Ctx) {
  Dodai-NetProbe $Ctx
  if ($Ctx.Fake -and $env:SANDAIME_FAKE_WLAN -and (Test-Path -LiteralPath (Join-Path $env:SANDAIME_FAKE_WLAN 'fixed.txt'))) {
    $Ctx.NetOk = $true; $Ctx.NtfyOk = $true; $Ctx.ServerUtc = Dodai-FakeServerUtc
  }
}
# ---------------------------------------------------------------- w1105 ban 2: the name lookup looked at
# Only when the net probe found no answer. Changes nothing (no DNS setting, no hosts file, no adapter): it only
# asks, and writes ONE line to mihari.log, so the window can set it beside the first machine's:
#   dns look: os=<ok|fail> alt=<ok via X|fail|not-tried> tcp443=<ok|fail|not-tried> os-dns=<kinds>
# os  = the Windows lookup ([Net.Dns]) of ntfy.sh. alt = one UDP question (port 53, 2 s) for ntfy.sh to public
# lookups (cf 1.1.1.1, google 8.8.8.8, quad9 9.9.9.9), sent past the Windows lookup. tcp443 = one TCP connect
# (3 s, nothing sent) to the address alt gave. os-dns = the kind of each lookup Windows is set to use
# (private / gateway / public / link-local / none), never the address. The address found is not written either.
# Fake (SANDAIME_FAKE=1): nothing goes out. In SANDAIME_FAKE_WLAN: dns-os-down = the Windows lookup fails,
# dns-alt-up = a public lookup answers and the TCP connect passes, dns-kinds.txt = the os-dns words.
$script:MDnsAlt = @(@('cf', '1.1.1.1'), @('google', '8.8.8.8'), @('quad9', '9.9.9.9'))
function M-DnsAsk([string]$server, [string]$name) {
  # one A question; returns the first IPv4 address of the answer, or $null
  $u = $null
  try {
    $q = New-Object 'System.Collections.Generic.List[System.Byte]'
    $id = Get-Random -Minimum 1 -Maximum 65535
    $q.Add([byte][Math]::Floor($id / 256)); $q.Add([byte]($id % 256))
    foreach ($x in @(1, 0, 0, 1, 0, 0, 0, 0, 0, 0)) { $q.Add([byte]$x) }
    foreach ($lab in $name.Split('.')) {
      $lb = [Text.Encoding]::ASCII.GetBytes($lab)
      $q.Add([byte]$lb.Length); foreach ($c in $lb) { $q.Add($c) }
    }
    foreach ($x in @(0, 0, 1, 0, 1)) { $q.Add([byte]$x) }
    $qb = $q.ToArray()
    $u = New-Object Net.Sockets.UdpClient
    $u.Client.ReceiveTimeout = 2000
    $ep = New-Object Net.IPEndPoint ([Net.IPAddress]::Parse($server)), 53
    [void]$u.Send($qb, $qb.Length, $ep)
    $from = New-Object Net.IPEndPoint ([Net.IPAddress]::Any), 0
    $r = $u.Receive([ref]$from)
    if ($r.Length -lt 12 -or $r[0] -ne $qb[0] -or $r[1] -ne $qb[1]) { return $null }
    if (($r[3] -band 15) -ne 0) { return $null }
    $an = $r[6] * 256 + $r[7]
    $p = 12
    while ($p -lt $r.Length -and $r[$p] -ne 0) { $p += $r[$p] + 1 }
    $p += 5
    for ($k = 0; $k -lt $an -and $p -lt $r.Length; $k++) {
      if (($r[$p] -band 192) -eq 192) { $p += 2 } else { while ($p -lt $r.Length -and $r[$p] -ne 0) { $p += $r[$p] + 1 }; $p += 1 }
      if ($p + 10 -gt $r.Length) { return $null }
      $ty = $r[$p] * 256 + $r[$p + 1]
      $rl = $r[$p + 8] * 256 + $r[$p + 9]
      $p += 10
      if ($ty -eq 1 -and $rl -eq 4 -and $p + 4 -le $r.Length) { return ([string]$r[$p] + '.' + $r[$p + 1] + '.' + $r[$p + 2] + '.' + $r[$p + 3]) }
      $p += $rl
    }
    return $null
  } catch { return $null } finally { if ($u) { $u.Close() } }
}
function M-Tcp443([string]$ip) {
  $t = $null
  try {
    $t = New-Object Net.Sockets.TcpClient
    $ar = $t.BeginConnect($ip, 443, $null, $null)
    if (-not $ar.AsyncWaitHandle.WaitOne(3000, $false)) { return $false }
    $t.EndConnect($ar)
    return [bool]$t.Connected
  } catch { return $false } finally { if ($t) { $t.Close() } }
}
function M-DnsKind([string]$a, [string[]]$gw) {
  if ($gw -contains $a) { return 'gateway' }
  if ($a -match '^10\.|^192\.168\.|^172\.(1[6-9]|2[0-9]|3[01])\.') { return 'private' }
  if ($a -match '^169\.254\.|^(?i)fe80:') { return 'link-local' }
  return 'public'
}
function M-DnsLook($Ctx) {
  $fd = $env:SANDAIME_FAKE_WLAN
  $fake = ($env:SANDAIME_FAKE -eq '1')
  # os
  $os = 'ok'
  if ($fake) { if ($fd -and (Test-Path -LiteralPath (Join-Path $fd 'dns-os-down'))) { $os = 'fail' } }
  else { try { $h = [Net.Dns]::GetHostAddresses('ntfy.sh'); if (-not $h -or $h.Length -eq 0) { $os = 'fail' } } catch { $os = 'fail' } }
  # alt and tcp443: only when the Windows lookup failed
  $alt = 'not-tried'; $tcp = 'not-tried'
  if ($os -eq 'fail') {
    $alt = 'fail'
    foreach ($s in $script:MDnsAlt) {
      $ip = $null
      if ($fake) { if ($fd -and (Test-Path -LiteralPath (Join-Path $fd 'dns-alt-up'))) { $ip = 'fake' } }
      else { $ip = M-DnsAsk $s[1] 'ntfy.sh' }
      if ($ip) {
        $alt = 'ok via ' + $s[0]
        if ($fake) { $tcp = 'ok' } elseif (M-Tcp443 $ip) { $tcp = 'ok' } else { $tcp = 'fail' }
        break
      }
    }
  }
  # os-dns kinds (never the address)
  $kinds = 'none'
  if ($fake) {
    if ($fd -and (Test-Path -LiteralPath (Join-Path $fd 'dns-kinds.txt'))) { $kinds = ([IO.File]::ReadAllText((Join-Path $fd 'dns-kinds.txt'))).Trim() } else { $kinds = 'fake' }
  } else {
    try {
      $ks = @()
      foreach ($c in @(Get-WmiObject Win32_NetworkAdapterConfiguration -Filter 'IPEnabled=TRUE')) {
        $gw = @(); if ($c.DefaultIPGateway) { $gw = @($c.DefaultIPGateway) }
        foreach ($a in @($c.DNSServerSearchOrder)) { if ($a) { $ks += (M-DnsKind ([string]$a) $gw) } }
      }
      if ($ks.Count -gt 0) { $kinds = ($ks -join ',') }
    } catch { $kinds = 'unread' }
  }
  $line = 'dns look: os=' + $os + ' alt=' + $alt + ' tcp443=' + $tcp + ' os-dns=' + $kinds
  Dodai-Log $Root $line
  $Ctx.DnsLook = $line
  return $line
}
# ---------------------------------------------------------------- w1105 ban 2: the last hand, a restart
# On 12-26 06:42-07:15 the wireless said connected, every name lookup failed, and renew / flushdns / the wireless
# cut and connected again did not help; only starting this machine again did. So, when every brake allows it,
# this machine (only this one) is started again: shutdown.exe /r /t 60 (no other machine, no setting changed).
# Brakes, all must pass (each one that stops it writes one line to mihari.log):
#   * the net has been out 20 min or more (jotai cutFrom, taken away in every round the net is there) and a hand
#     of M-NetFix was done in this cut (cutHands >= 1); all times on the server-corrected clock ($Ctx.NowEpoch),
#     a time that comes out negative = rest; the clock in doubt (year not 2026-2035, off 600 s or more) = rest
#   * this machine has been up 30 min or more (Win32_OperatingSystem LastBootUpTime)
#   * the last restart by this watch was 30 min or more ago, and at most 2 in the last 24 hours
#     (state\dodai\saikidou.txt at=<epoch>,..., a file of its own: jotai.txt is rewritten every round)
#   * the home net is there: the router (default gateway) answers a ping. No router, or it does not answer =
#     the whole house is out = a restart would not help: no restart
#   * not while a new set is on trial (kosin\tameshi.txt) (w1168 ban 8: the 05:30-06:00 rest went with M-Asa)
# The morning restart (M-Asa) is counted apart: it has its own once-a-day mark and is not in the 2 a day here;
# the "up 30 min" brake here also holds after it.
# The mark is written to saikidou.txt and read back BEFORE shutdown.exe is called; not the same = no restart.
# Fake (SANDAIME_FAKE=1): shutdown.exe is not run (the call goes to SANDAIME_FAKE_WLAN\calls.txt); in that folder
# up-min.txt = minutes up (default 600), gw-down = the router does not answer, no-gw = there is no router.
$script:MHandNow = $false
$script:MRebootOutSec = 1200
$script:MRebootUpMin = 30
$script:MRebootGapSec = 1800
$script:MRebootPerDay = 2
function M-UpMin {
  if ($env:SANDAIME_FAKE -eq '1') {
    $f = $null; if ($env:SANDAIME_FAKE_WLAN) { $f = Join-Path $env:SANDAIME_FAKE_WLAN 'up-min.txt' }
    if ($f -and (Test-Path -LiteralPath $f)) { return [int](([IO.File]::ReadAllText($f)).Trim()) }
    return 600
  }
  $os = Get-WmiObject Win32_OperatingSystem
  $b = [Management.ManagementDateTimeConverter]::ToDateTime($os.LastBootUpTime)
  return [int]((Get-Date) - $b).TotalMinutes
}
# 'yes' / 'no-gw' / 'gw-down'
function M-HomeNet {
  if ($env:SANDAIME_FAKE -eq '1') {
    $fd = $env:SANDAIME_FAKE_WLAN
    if ($fd -and (Test-Path -LiteralPath (Join-Path $fd 'no-gw'))) { return 'no-gw' }
    if ($fd -and (Test-Path -LiteralPath (Join-Path $fd 'gw-down'))) { return 'gw-down' }
    return 'yes'
  }
  $gws = @()
  foreach ($c in @(Get-WmiObject Win32_NetworkAdapterConfiguration -Filter 'IPEnabled=TRUE')) {
    foreach ($g in @($c.DefaultIPGateway)) { if ([string]$g -match '^[0-9]+\.[0-9]+\.[0-9]+\.[0-9]+$') { $gws += [string]$g } }
  }
  if ($gws.Count -eq 0) { return 'no-gw' }
  foreach ($g in $gws) {
    for ($k = 0; $k -lt 2; $k++) {
      try { $pg = New-Object Net.NetworkInformation.Ping; if ([string]$pg.Send($g, 1500).Status -eq 'Success') { return 'yes' } } catch {}
    }
  }
  return 'gw-down'
}
# returns $true when the restart was asked for
function M-Reboot($Ctx, $ds, [string]$dsF) {
  # w1107: one clock for all of it (the server-corrected $Ctx.NowEpoch / $Ctx.Now), the cut from ds.cutFrom
  $now = [long]$Ctx.NowEpoch
  $from = 0L; if ($ds.cutFrom -match '^[0-9]+$') { $from = [long]$ds.cutFrom }
  if ($from -le 0) { return $false }
  $out = $now - $from
  if ($out -lt 0) { Dodai-Log $Root 'restart rests: the cut start is ahead of now (clock)'; return $false }
  if ($out -lt $script:MRebootOutSec) { Dodai-Log $Root ('restart rests: out only ' + [int]($out / 60) + ' min'); return $false }
  $fn = 0; if ($ds.cutHands -match '^[0-9]+$') { $fn = [int]$ds.cutHands }
  if ($fn -lt 1) { Dodai-Log $Root 'restart rests: no hand of the net was done in this cut yet'; return $false }
  $jp = $Ctx.Now
  if ($jp.Year -lt 2026 -or $jp.Year -gt 2035 -or [Math]::Abs($Ctx.SkewSec) -ge 600) { Dodai-Log $Root ('restart rests: the clock is in doubt (year ' + $jp.Year + ', off ' + $Ctx.SkewSec + ' s)'); return $false }
  # w1168 ban 8: the 05:30-06:00 rest was there only for the morning restart (M-Asa), which is taken out.
  if (M-Trial) { Dodai-Log $Root 'restart rests: a new set is on trial'; return $false }
  $up = M-UpMin
  if ($up -lt $script:MRebootUpMin) { Dodai-Log $Root ('restart rests: up only ' + $up + ' min'); return $false }
  # the restarts kept apart from jotai.txt: state\dodai\saikidou.txt at=<epoch>,<epoch>,... (the last 24 hours)
  $sf = Join-Path $Ctx.DodaiState 'saikidou.txt'
  $sk = @{}
  try { $sk = Dodai-ReadKv $sf } catch { Dodai-Log $Root 'restart rests: saikidou.txt cannot be read'; return $false }
  $ats = @()
  foreach ($x in @(([string]$sk.at).Split(','))) { if ($x -match '^[0-9]+$') { $ats += [long]$x } }
  $last = 0L; $n24 = 0; $keep = @()
  foreach ($x in $ats) {
    if ($x -gt $last) { $last = $x }
    if (($now - $x) -lt 0) { Dodai-Log $Root 'restart rests: a restart mark is ahead of now (clock)'; return $false }
    if (($now - $x) -lt 86400) { $n24++; $keep += [string]$x }
  }
  if ($last -gt 0 -and ($now - $last) -lt $script:MRebootGapSec) { Dodai-Log $Root ('restart rests: the last one ' + [int](($now - $last) / 60) + ' min ago'); return $false }
  if ($n24 -ge $script:MRebootPerDay) { Dodai-Log $Root ('restart rests: ' + $n24 + ' restarts in the last 24 hours already'); return $false }
  $hn = M-HomeNet
  if ($hn -ne 'yes') { Dodai-Log $Root ('restart rests: the home net is out too (' + $hn + '): a restart would not help'); return $false }
  # the mark first, read back, then the hand
  $keep += [string]$now
  $m = @{ at = ($keep -join ',') }
  try {
    Dodai-WriteKv $sf $m
    $r = Dodai-ReadKv $sf
    if ($r.at -ne $m.at) { throw 'read back differs' }
  } catch { Dodai-Log $Root ('restart: the mark was not written (' + (Dodai-Mask $_.Exception.Message) + '): no restart'); return $false }
  $ds.fixHand = 'reboot'
  try { Dodai-WriteKv $dsF $ds } catch {}
  Dodai-Log $Root ('restart ' + ($n24 + 1) + ' in 24 h: net out ' + [int]($out / 60) + ' min after ' + $fn + ' hands, up ' + $up + ' min, router answers: shutdown /r /t 60')
  [void](M-Exec 'shutdown' @('/r', '/t', '60', '/d', 'p:4:1', '/c', '"sandaime-mihari: the net did not come back"') 10000)
  return $true
}
# a new set on trial (the starter's kosin\tameshi.txt has ban=): no restart until it is decided
function M-Trial {
  $f = Join-Path (Join-Path $Root 'kosin') 'tameshi.txt'
  try { if (Test-Path -LiteralPath $f) { return ([IO.File]::ReadAllText($f) -match '(?m)^ban=[0-9]+') } } catch { return $true }
  return $false
}
# ---------------------------------------------------------------- w1109: the morning restart, inside the 5-minute round
# Once a day, the first round at 05:30-05:59 (Japan time, $Ctx.Now) starts this machine again. No new task.
#   * the mark state\dodai\asa-kidou.txt (day / at) is written and read back BEFORE shutdown.exe; not written = no restart
#   * a day whose window had no round is skipped (nothing is made up after 06:00)
#   * skipped when the clock is in doubt: the year is not 2026-2035, or this machine's clock was off 10 min or more
#   * waits (this round does nothing) while a new set is on trial (kosin\tameshi.txt)
#   * after it, the first round of the new start writes back= into the mark; no notice to the phone for it
#     (the start-up notice and the gap notice of that one start are left out: M-AsaQuiet)
# Fake: SANDAIME_FAKE_SERVER gives the time; shutdown.exe is not run (the call goes to SANDAIME_FAKE_WLAN\calls.txt).
function M-AsaPending($Ctx) {
  $af = Join-Path $Ctx.DodaiState 'asa-kidou.txt'
  $a = @{}; try { $a = Dodai-ReadKv $af } catch { return $null }
  if ($a.at -match '^[0-9]+$' -and -not $a.back) { $a['_f'] = $af; return $a }
  return $null
}
# the first round after the morning restart: write back=, and keep that one start quiet
function M-AsaQuiet($Ctx, $ds) {
  $a = M-AsaPending $Ctx
  if ($null -eq $a) {
    # the start-up task may run its round just after the 5-minute one that wrote back=: keep it quiet too
    $b = @{}; try { $b = Dodai-ReadKv (Join-Path $Ctx.DodaiState 'asa-kidou.txt') } catch {}
    if ($b.back -match '^[0-9]+$' -and ($Ctx.NowEpoch - [long]$b.back) -ge 0 -and ($Ctx.NowEpoch - [long]$b.back) -lt 900) { $Ctx.Kidou = $false }
    return
  }
  $at = [long]$a.at
  $up = M-UpMin
  if (($Ctx.NowEpoch - $at) -gt 3600) { $a.back = 'none-in-60-min'; $af = $a['_f']; $a.Remove('_f'); Dodai-WriteKv $af $a; return }
  if ($up -gt [int](($Ctx.NowEpoch - $at) / 60)) { return }     # not started again yet
  $a.back = [string]$Ctx.NowEpoch
  $af = $a['_f']; $a.Remove('_f')
  Dodai-WriteKv $af $a
  $Ctx.Kidou = $false
  if ($ds.lastRound -match '^[0-9]+$') { $ds.lastRound = [string]$Ctx.NowEpoch }
  Dodai-Log $Root ('morning restart back: at ' + (Dodai-HMs $at) + ', back ' + (Dodai-HMs $Ctx.NowEpoch) + ' (no notice)')
}
# returns $true when the restart was asked for
function M-Asa($Ctx) {
  $n = $Ctx.Now
  if (-not ($n.Hour -eq 5 -and $n.Minute -ge 30)) { return $false }
  $day = $n.ToString('yyyyMMdd')
  $af = Join-Path $Ctx.DodaiState 'asa-kidou.txt'
  $a = @{}
  try { $a = Dodai-ReadKv $af } catch { Dodai-Log $Root 'morning restart: the mark cannot be read: no restart'; return $false }
  if ($a.day -eq $day) { return $false }
  if ($n.Year -lt 2026 -or $n.Year -gt 2035 -or [Math]::Abs($Ctx.SkewSec) -ge 600) { Dodai-Log $Root ('morning restart skipped: the clock is in doubt (year ' + $n.Year + ', off ' + $Ctx.SkewSec + ' s)'); return $false }
  if (M-Trial) { Dodai-Log $Root 'morning restart waits: a new set is on trial'; return $false }
  $up = M-UpMin
  if ($up -lt $script:MRebootUpMin) { Dodai-Log $Root ('morning restart rests: up only ' + $up + ' min'); return $false }
  $m = @{ day = $day; at = [string]$Ctx.NowEpoch }
  try {
    Dodai-WriteKv $af $m
    $r = Dodai-ReadKv $af
    if ($r.day -ne $day -or $r.at -ne $m.at) { throw 'read back differs' }
  } catch { Dodai-Log $Root ('morning restart: the mark was not written (' + (Dodai-Mask $_.Exception.Message) + '): no restart'); return $false }
  Dodai-Log $Root ('morning restart ' + $day + ' at ' + $n.ToString('HH:mm') + ': shutdown /r /t 60')
  [void](M-Exec 'shutdown' @('/r', '/t', '60', '/d', 'p:4:1', '/c', '"sandaime-mihari: the morning restart"') 10000)
  return $true
}
# returns the hand done ('wlan' / 'wlan+ip'), or '' when nothing was done (brake, no wireless)
function M-NetFix($Ctx, $ds, [string]$dsF) {
  $now = [long](([DateTime]::UtcNow - $script:Epoch0).TotalSeconds)
  $day = (Get-Date).ToString('yyyyMMdd')
  $last = 0L; if ($ds.fixAt -match '^[0-9]+$') { $last = [long]$ds.fixAt }
  $dn = 0; if ($ds.fixDay -eq $day -and $ds.fixDayN -match '^[0-9]+$') { $dn = [int]$ds.fixDayN }
  if ($last -gt 0 -and ($now - $last) -lt $script:MFixGapSec -and ($now - $last) -ge 0) { Dodai-Log $Root ('net fix rests: last hand ' + [int](($now - $last) / 60) + ' min ago'); return '' }
  if ($dn -ge $script:MFixPerDay) { Dodai-Log $Root ('net fix rests: ' + $dn + ' hands today already'); return '' }
  $o = (@(M-Exec 'netsh' @('wlan', 'show', 'interfaces') 20000) -join "`n")
  $ms = [regex]::Match($o, '(?m)^\s*(State|\u72b6\u614b)\s*:\s*(.+?)\s*$')
  if (-not $ms.Success) { Dodai-Log $Root 'net fix: no wireless interface answered'; return '' }
  $connected = ($ms.Groups[2].Value -match '(?i)^connected$|^\u63a5\u7d9a\u3055\u308c\u307e\u3057\u305f')
  $ifn = ''; $mi = [regex]::Match($o, '(?m)^\s*(Name|\u540d\u524d)\s*:\s*(.+?)\s*$'); if ($mi.Success) { $ifn = $mi.Groups[2].Value }
  $pn = ''; $mp = [regex]::Match($o, '(?m)^\s*(Profile|\u30d7\u30ed\u30d5\u30a1\u30a4\u30eb)\s*:\s*(.+?)\s*$'); if ($mp.Success) { $pn = $mp.Groups[2].Value }
  if (-not $pn) {
    # not connected: the first saved profile (Windows' own order). The name is never kept or written anywhere.
    foreach ($l in @(M-Exec 'netsh' @('wlan', 'show', 'profiles') 20000)) {
      $mm = [regex]::Match($l, '^\s+[^:]*(Profile|\u30d7\u30ed\u30d5\u30a1\u30a4\u30eb)[^:]*:\s*(.+?)\s*$')
      if ($mm.Success) { $pn = $mm.Groups[2].Value; break }
    }
  }
  if (-not $pn) { Dodai-Log $Root 'net fix: no saved wireless profile'; return '' }
  # the brake is written before the hand
  $n = 0; if ($ds.fixN -match '^[0-9]+$') { $n = [int]$ds.fixN }
  $ds.fixAt = [string]$now; $ds.fixDay = $day; $ds.fixDayN = [string]($dn + 1); $ds.fixN = [string]($n + 1)
  try { Dodai-WriteKv $dsF $ds } catch { Dodai-Log $Root ('net fix: jotai.txt not written: ' + (Dodai-Mask $_.Exception.Message)) }
  $ia = @(); if ($ifn) { $ia = @(('interface="' + $ifn + '"')) }
  $hand = 'wlan'
  if ($connected) {
    Dodai-Log $Root ('net fix ' + ($n + 1) + ' (today ' + ($dn + 1) + '/' + $script:MFixPerDay + '): wireless shows connected, net out: disconnect once')
    [void](M-Exec 'netsh' (@('wlan', 'disconnect') + $ia) 20000)
    M-Pause 5
  } else {
    Dodai-Log $Root ('net fix ' + ($n + 1) + ' (today ' + ($dn + 1) + '/' + $script:MFixPerDay + '): wireless not connected')
  }
  [void](M-Exec 'netsh' (@('wlan', 'connect', ('name="' + $pn + '"')) + $ia) 20000)
  if ($n -ge 1) {
    # the second hand and on (the first did not bring it back): the name cache and a new address as well
    $hand = 'wlan+ip'
    M-Pause 5
    [void](M-Exec 'ipconfig' @('/flushdns') 15000)
    [void](M-Exec 'ipconfig' @('/renew') 40000)
  }
  M-Pause 15
  return $hand
}

$sw = [Diagnostics.Stopwatch]::StartNew()
$script:RoundSw = $sw     # Dodai-Send stops sending after 210 s (task cut at 240 s)
$Ctx = Dodai-NewCtx $Root $Code
# the test notices do not take the lock (a round running at the same moment must not swallow the lid test)
$useLock = -not ($Tameshi -or $Futa)
if ($useLock -and -not (Dodai-TakeLock $Ctx.DodaiState)) { Dodai-Log $Root 'another round holds the lock: this one steps back'; exit 0 }
try {
  if ($Kidou -and -not $Ctx.Fake) {
    # after a power cut the clock may be off: make the time service start with Windows and ask it once
    # (the start type found before the first change is kept by yousu.ps1 -Fix in moto-w32time.txt;
    #  if that file is missing here, it is kept now, once, before changing)
    try {
      $mw = Join-Path $Root 'moto-w32time.txt'
      if (-not (Test-Path -LiteralPath $mw)) {
        $q0 = (& sc.exe qc w32time 2>&1 | Out-String)
        $ty = 'demand'
        if ($q0 -match 'START_TYPE\s*:\s*2\s+AUTO_START\s+\(DELAYED\)') { $ty = 'delayed-auto' }
        elseif ($q0 -match 'START_TYPE\s*:\s*2') { $ty = 'auto' }
        elseif ($q0 -match 'START_TYPE\s*:\s*4') { $ty = 'disabled' }
        elseif ($q0 -notmatch 'START_TYPE\s*:\s*3') { $ty = '' }
        [IO.File]::WriteAllText($mw, $ty, (New-Object System.Text.UTF8Encoding($false)))
      }
      & sc.exe config w32time start= auto 2>&1 | Out-Null; & net.exe start w32time 2>&1 | Out-Null; & w32tm.exe /resync /nowait 2>&1 | Out-Null
    } catch {}
    Dodai-Log $Root 'start-up: w32time set to auto and asked to resync'
  }
  $dsF = Join-Path $Ctx.DodaiState 'jotai.txt'
  $ds = Dodai-ReadKv $dsF

  # the net comes up late after a wake: wait for it a little (3 tries, 10 s apart) before calling it cut.
  # w1105: after the first try fails, the net is mended by itself once (M-NetFix: the wireless cut and connected
  # again; from the second hand on also ipconfig /flushdns + /renew), within the brake (15 min apart, 16 a day).
  # A hand that was done and did not bring it back ends the tries (the round must stay inside 240 s).
  for ($i = 0; $i -lt 3; $i++) {
    M-Probe $Ctx
    if ($Ctx.NetOk) { break }
    if ($i -eq 0) {
      Dodai-Log $Root ('net probe: ' + [string]$Ctx.ProbeErr)
      [void](M-DnsLook $Ctx)
      $hand = M-NetFix $Ctx $ds $dsF
      if ($hand) {
        M-Probe $Ctx
        if ($Ctx.NetOk) { $ds.fixHand = $hand; Dodai-Log $Root ('net back after: ' + $hand); break }
        Dodai-Log $Root ('net still out after: ' + $hand + ' (' + [string]$Ctx.ProbeErr + ')')
        $script:MHandNow = $true
        break
      }
    }
    if ($Ctx.Fake) { break }
    Start-Sleep -Seconds 10
  }
  Dodai-Clock $Ctx $ds
  # w1107: the restart's own cut: cutFrom = the first round seen out, cutHands = hands done in it. Both (and fixN)
  # are taken away in every round the net is there, whether or not the back notice went out.
  if ($Ctx.NetOk) { $ds.Remove('cutFrom'); $ds.Remove('cutHands'); $ds.Remove('fixN') }
  else {
    if (-not ($ds.cutFrom -match '^[0-9]+$')) { $ds.cutFrom = [string]$Ctx.NowEpoch; $ds.Remove('cutHands') }
    if ($script:MHandNow) { $ch = 0; if ($ds.cutHands -match '^[0-9]+$') { $ch = [int]$ds.cutHands }; $ds.cutHands = [string]($ch + 1) }
  }
  # w1105: cut and mended inside this one round: the cut began at the start of this round
  if ($Ctx.NetOk -and $ds.fixHand -and -not $ds.netFrom) { $ds.netFrom = [string]($Ctx.NowEpoch - [long]($sw.ElapsedMilliseconds / 1000)) }
  Dodai-AddReaders $Ctx
  if (-not $Ctx.TlsOk) { Dodai-Log $Root 'TLS 1.2 not available in .NET (see yousu.ps1)' }

  if ($Tameshi -or $Futa) {
    $key = 'TAMESHI'; if ($Futa) { $key = 'SAN_FUTA' }
    $ok = Dodai-Send $Ctx (Dodai-T $Ctx $key $Ctx.Now.ToString('HH:mm')) 4 ''
    Dodai-Log $Root ('test notice ' + $key + ' sent=' + $ok)
    if (-not $ok) { exit 2 }
    exit 0
  }

  $Ctx.Kidou = [bool]$Kidou
  # w1229: the third machine's own rest (the panel button), read every round before any notice of this round
  $Ctx.YasumiSan = $false; try { Dodai-YasumiSan $Ctx } catch { $Ctx.YasumiSan = $false; Dodai-Log $Root ('yasumi3 step fell: ' + (Dodai-Mask $_.Exception.Message)) }
  # w1109: the first round after the morning restart writes back= and sends no start-up / gap notice for it
  try { M-AsaQuiet $Ctx $ds } catch { Dodai-Log $Root ('morning restart back step fell: ' + (Dodai-Mask $_.Exception.Message)) }
  # w1105: the net is back: one notice with from-to, the minutes and which hand brought it back. Sent here, before
  # Dodai-Self; when it went out, netFrom/netTo are taken away so Dodai-Self does not ring its own SAN_NET as well.
  # (If this one is not sent, Dodai-Self's usual notice is still there: never two, never none for 10 min or more.)
  if ($Ctx.NetOk -and $ds.netFrom -match '^[0-9]+$') {
    $from = [long]$ds.netFrom; $to = $Ctx.NowEpoch
    $hand = [string]$ds.fixHand
    if (($to - $from) -ge 600 -or $hand) {
      $min = [long][Math]::Ceiling(($to - $from) / 60.0)
      $hw = M-J 'back_none'; if ($hand -eq 'wlan') { $hw = M-J 'back_wlan' } elseif ($hand -eq 'wlan+ip') { $hw = M-J 'back_wlanip' } elseif ($hand -eq 'reboot') { $hw = M-J 'back_reboot' }
      $t = (M-J 'net_back').Replace('{0}', (Dodai-HMs $from)).Replace('{1}', (Dodai-HMs $to)).Replace('{2}', [string]$min).Replace('{3}', $hw)
      if (Dodai-Send $Ctx $t 3 '') { $ds.Remove('netFrom'); $ds.Remove('netTo'); Dodai-Log $Root ('net back notice sent: ' + $min + ' min, hand=' + $hand) }
    }
  }
  Dodai-Self $Ctx $ds
  if ($Ctx.NetOk -and -not $ds.netFrom) { $ds.Remove('fixN'); $ds.Remove('fixHand') }
  # w1105 ban 2: the last hand, only this machine started again (M-Reboot has the brakes)
  # w1109: the morning restart first (05:30-06:00 only); the stuck restart never runs in that window
  # w1168 ban 8: the morning restart (M-Asa, 05:30) is taken out. The function is kept but no longer called;
  #   M-AsaQuiet above still closes a mark left by an older ban (back=), so no notice is made up for it.
  $asaDone = $false
  if (-not $Ctx.NetOk -and -not $asaDone) { try { [void](M-Reboot $Ctx $ds $dsF) } catch { Dodai-Log $Root ('restart step fell: ' + (Dodai-Mask $_.Exception.Message)) } }

  $items = @()
  # how often each role runs (kankaku.txt: name=minutes; missing or 0 = every round). Keeps the
  # api.github.com asks under 60 an hour; a resting role keeps its counts in the once-only ledger.
  $kan = Dodai-ReadKv (Join-Path $Code 'kankaku.txt')
  $ykF = Join-Path $Ctx.DodaiState 'yaku-kai.txt'
  $yk = Dodai-ReadKv $ykF
  $Ctx.Resting = @(); $Ctx.Yasumi = $false; $Ctx.YasumiIchi = $false; $Ctx.YasumiNi = $false; try { Dodai-Yasumi $Ctx } catch { $Ctx.Yasumi = $false; $Ctx.YasumiIchi = $false; $Ctx.YasumiNi = $false; Dodai-Log $Root ('yasumi step fell: ' + (Dodai-Mask $_.Exception.Message)) }   # w1115: the rest mark, each machine on its own (sandaime-dodai.ps1)
  $fell = @{}; $ran = @{}
  $rd = Join-Path $Code 'roles'
  # the order of the roles is a rule: tomari first (a stopped machine is the notice that matters most), then by name
  $script:RolePhase = $true      # role net reads end at the role line (Dodai-NetCap, sandaime-dodai.ps1)
  if (Test-Path -LiteralPath $rd) {
    foreach ($f in @(Get-ChildItem -LiteralPath $rd -Filter '*.ps1' | Sort-Object @{ Expression = { if ($_.Name -eq 'tomari.ps1') { 0 } else { 1 } } }, Name)) {
      $name = [IO.Path]::GetFileNameWithoutExtension($f.Name)
      if ($name -notmatch '^[A-Za-z0-9_]+$') { continue }
      $t0 = Dodai-ElapsedMs
      # the task is cut at 4 minutes: after RoleStartEnd (175 s) no role starts (it rests, counts kept);
      # a started role's net reads end at RoleEnd (195 s, Dodai-NetCap). See the time lines in sandaime-dodai.ps1.
      if ($t0 -gt $script:RoleStartEndMs) { $Ctx.Resting += $name; Dodai-Log $Root ('role ' + $name + ' rests: round over ' + [int]($script:RoleStartEndMs / 1000) + ' s'); continue }
      $every = 0; if ($kan[$name] -match '^[0-9]+$') { $every = [int]$kan[$name] }
      $lastRun = 0L; if ($yk[$name] -match '^[0-9]+$') { $lastRun = [long]$yk[$name] }
      # 30 s of slack: rounds start every 5 minutes, but not to the second
      if ($every -gt 0 -and $lastRun -gt 0 -and ($Ctx.NowEpoch - $lastRun) -lt ($every * 60 - 30)) { $Ctx.Resting += $name; continue }
      $yk[$name] = [string]$Ctx.NowEpoch
      try {
        $rc = $Ctx.Clone()
        $rc.State = Join-Path (Join-Path $Root 'state') $name
        if (-not (Test-Path -LiteralPath $rc.State)) { New-Item -ItemType Directory -Force -Path $rc.State | Out-Null }
        . $f.FullName
        $fn = 'Invoke-Role_' + $name
        if (Get-Command $fn -CommandType Function -ErrorAction SilentlyContinue) {
          $res = & $fn -Ctx $rc
          $n = 0
          foreach ($x in @($res)) { if ($x -is [hashtable] -and $x.Key) { $x.Role = $name; $items += ,$x; $n++ } }
          $ran[$name] = $true
          Dodai-Log $Root ('role ' + $name + ': ' + $n + ' item(s) ' + ((Dodai-ElapsedMs) - $t0) + ' ms')
        } else { Dodai-Log $Root ('role ' + $name + ': no function ' + $fn) }
      } catch {
        # a fallen role is treated as resting: its counts and rung Keys stay (no second ring when it is back);
        # 3 falls in a row are told once (Dodai-YakuOchi)
        $Ctx.Resting += $name
        $fell[$name] = [string]$_.Exception.Message
        Dodai-Log $Root ('role ' + $name + ' fell: ' + (Dodai-Mask $_.Exception.Message))
      }
      if (((Dodai-ElapsedMs) - $t0) -gt 20000) { Dodai-Log $Root ('role ' + $name + ' took over 20 s') }
    }
  }
  $script:RolePhase = $false
  Dodai-WriteKv $ykF $yk
  if ($Ctx.Yasumi) { try { $items = Dodai-YasumiDrop $Ctx $items } catch { Dodai-Log $Root ('yasumi drop fell: ' + (Dodai-Mask $_.Exception.Message)) } }   # w1115: items about a resting machine are not delivered
  Dodai-Deliver $Ctx $items
  # its own catch: an exception here (yaku-ochi.txt read-only or locked) must not skip jotai.txt / iki.txt below
  try { Dodai-YakuOchi $Ctx $fell $ran } catch { Dodai-Log $Root ('yaku-ochi fell: ' + (Dodai-Mask $_.Exception.Message)) }
  Dodai-WriteKv $dsF $ds
  # w1087: which set is running (ban) and when it was last put in (kae); hajime.ps1 reads ban= to know the new set lives
  $line = $Ctx.Now.ToString('yyyy-MM-dd HH:mm:ss') + ' net=' + $Ctx.NetOk + ' tls=' + $Ctx.TlsOk + ' skew=' + $Ctx.SkewSec + ' items=' + $items.Count + ' ms=' + $sw.ElapsedMilliseconds + ' ban=' + $Ctx.Ban + ' kae=' + $Ctx.Kae
  [IO.File]::WriteAllText((Join-Path $Root 'iki.txt'), $line + "`r`n", (New-Object System.Text.UTF8Encoding($false)))
  Dodai-Log $Root ('round ' + $line)
} catch {
  Dodai-Log $Root ('round fell: ' + (Dodai-Mask $_.Exception.Message))
} finally {
  if ($useLock) { Dodai-DropLock $Ctx.DodaiState }
}
exit 0
