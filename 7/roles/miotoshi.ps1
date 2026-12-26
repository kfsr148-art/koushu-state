# roles\miotoshi.ps1 -- sandaime role "miotoshi" (missed alarms). w1043.
# Finds things that should have been an alarm (ihen) in ichidaime but were not, from public records only
# (shelf #97 and #126, read only).
#   M1 only the minute watcher stopped: senko/beats.json "snap-ring" is fresh (under 20 min: ichidaime
#      itself is alive) but state.json "at" is 20 min or older (the minute watcher / its push stopped),
#      outside the reboot band 04:25-05:20, and no notice after that time says the watcher stopped.
#      When ichidaime stops as a whole (snap-ring old too) it is tomari's business: miotoshi stays silent.
#   M2 second machine falls not shown: the same rule as hen.ps1 (newest 2 kekka in a row fell, or 3 of the
#      newest 6; "fell" = a line that starts with the fall word), and no ichidaime notice after the oldest
#      counted fall names one of them or says the second machine fell. Need = 3 rounds, and silent while
#      hen's Key hen-nidaime-ochi:* is rung (base kane.txt, read only): it speaks only when hen did not.
#   When notices.json cannot be read ($null / Flags.JsonFail) neither M1 nor M2 is given (whether ichidaime said it
#   is not known). M1 and M2 items given are kept in state\miotoshi\kept.txt (today and the day before); on rounds
#   that cannot read (notices: M1 and M2; state.json or beats.json: M1; the nidaime commits, or the kekka reading
#   cut at 12 s before a decision: M2) the ones the base has rung (kane.txt, read only) are returned unchanged,
#   so they are not let go and rung again (also across midnight). Also "not known": beats.json without a snap-ring
#   time, state.json without "at" (M1); a kekka body not read with no decision yet (M2); past 12 s at any of the
#   reads (notices, beats, state.json, commits, each kekka) nothing more is read.
# Already in ichidaime (left out here): inbox-watch.ps1 "watcher stopped" (same machine, 10 min),
#   watch-notify step trace, mimawari-w953.js C1-C4 (local logs, not public).
# Public places only. No secrets. Japanese words from $Ctx.Texts (texts\miotoshi.txt). ASCII file.
# Windows 7 SP1 / PowerShell 2.0 / .NET 3.5 only.

function MioGet($d, $k) {
  if ($d -eq $null) { return $null }
  if ($d -is [System.Collections.IDictionary]) { if ($d.ContainsKey($k)) { return $d[$k] } ; return $null }
  return $null
}

function MioT($Ctx, $key, $fargs) {
  $s = $null
  $tx = $Ctx['Texts']
  if ($tx -ne $null -and ($tx -is [System.Collections.IDictionary]) -and $tx.ContainsKey($key)) { $s = [string]$tx[$key] }
  # w1087: filled by Dodai-T (args taken first, null -> '?', InvariantCulture, {n} one by one if that fails,
  # a failed fill goes to mihari.log). With no text, the stand-in has exactly as many {n} as the values given.
  $a = @(); if ($null -ne $fargs) { $a = @($fargs) }
  if ($s -eq $null -or $s -eq '') {
    $s = [string]$key
    for ($i = 0; $i -lt $a.Count; $i++) { $s += ' {' + $i + '}' }
  }
  if ($a.Count -eq 0) { return $s }
  return (Dodai-T $Ctx $s @a)
}

# Japan time. A DateTime is already Japan time (the base gives Japan values, marked Utc): returned as is.
function MioJst($v) {
  if ($v -eq $null) { return $null }
  if ($v -is [DateTime]) { return $v }
  if ($v -is [int] -or $v -is [long] -or $v -is [double] -or $v -is [decimal]) {
    return ([DateTime]'1970-01-01').AddSeconds([double]$v).AddHours(9)
  }
  $s = [string]$v
  if ($s -match '^[0-9]+$') { return ([DateTime]'1970-01-01').AddSeconds([double]$s).AddHours(9) }
  # an ISO string without an offset is read as UTC (AssumeUniversal), the same as the base
  try { return [DateTime]::Parse($s, [Globalization.CultureInfo]::InvariantCulture, ([Globalization.DateTimeStyles]::AdjustToUniversal -bor [Globalization.DateTimeStyles]::AssumeUniversal)).AddHours(9) } catch { return $null }
}

function MioPublic($Ctx, $repo, $branch, $path) {
  try { return (& $Ctx['GetPublic'] $repo $branch $path) } catch { return $null }
}

function MioJson($Ctx, $s) {
  if ($s -eq $null -or $s -eq '') { return $null }
  try {
    $j = & $Ctx['FromJson'] $s
    if (MioFlag $Ctx 'JsonFail') { return $null }      # base: could not read (not "empty")
    if ($null -eq $j) { return $null }
    return ,$j                                         # an empty list [] stays an empty array: read, 0 notices
  } catch { return $null }
}

# Is a base flag up? ($Ctx.Flags.CommitsFail / JsonFail: reset to $false at each call, $true only when it could not read)
function MioFlag($Ctx, $name) {
  $f = $Ctx['Flags']
  if ($f -eq $null -or -not ($f -is [System.Collections.IDictionary])) { return $false }
  if (-not $f.ContainsKey($name)) { return $false }
  return [bool]$f[$name]
}

# GetCommits may give a plain array or the array as one object (return ,$out): flatten one level.
# $null = could not read (Flags.CommitsFail right after the call, or an error): "not known", not "empty".
function MioCommits($Ctx, $repo, $branch, $n) {
  $res = @()
  try {
    $x = & $Ctx['GetCommits'] $repo $branch $n
    if (MioFlag $Ctx 'CommitsFail') { return $null }
    foreach ($e in @($x)) {
      if ($e -eq $null) { continue }
      if ($e -is [Array]) { foreach ($y in $e) { if ($y -ne $null) { $res += ,$y } } } else { $res += ,$e }
    }
  } catch { return $null }
  return ,$res
}

# Is hen's second-machine-fell Key rung now? (base kane.txt, read only)
function MioHenRung($Ctx) {
  try {
    $dd = [string]$Ctx['DodaiState']
    if ($dd -eq '') { return $false }
    $f = Join-Path $dd 'kane.txt'
    if (-not (Test-Path -LiteralPath $f)) { return $false }
    foreach ($ln in [IO.File]::ReadAllLines($f)) { if ($ln.StartsWith('hen-nidaime-ochi')) { return $true } }
  } catch { }
  return $false
}

# Is <key> rung now? (base kane.txt "key=...", read only)
function MioKaneHas($Ctx, $key) {
  try {
    $dd = [string]$Ctx['DodaiState']
    if ($dd -eq '') { return $false }
    $f = Join-Path $dd 'kane.txt'
    if (-not (Test-Path -LiteralPath $f)) { return $false }
    foreach ($ln in [IO.File]::ReadAllLines($f)) { if ($ln.StartsWith($key + '=')) { return $true } }
  } catch { }
  return $false
}

# state\miotoshi\kept.txt: M1 / M2 items given, one per line:
#   yyyy-MM-dd TAB Key TAB Need (empty = base default) TAB Text TAB Detail   (UTF-8)
# Lines of today and of the day before are kept (an item rung at 23:xx must not ring again after midnight).
function MioSaveKept($Ctx, $now, $it) {
  try {
    $f = Join-Path ([string]$Ctx['State']) 'kept.txt'
    $day = $now.ToString('yyyy-MM-dd'); $prev = $now.AddDays(-1).ToString('yyyy-MM-dd')
    $keep = @()
    if (Test-Path -LiteralPath $f) {
      foreach ($ln in [IO.File]::ReadAllLines($f, (New-Object Text.UTF8Encoding($false)))) {
        $c = $ln.Split("`t")
        if ($c.Length -ge 5 -and ($c[0] -eq $day -or $c[0] -eq $prev) -and $c[1] -ne $it.Key) { $keep += $ln }
      }
    }
    $need = ''; if ($it.ContainsKey('Need')) { $need = [string]$it.Need }
    $keep += ($day + "`t" + $it.Key + "`t" + $need + "`t" + (([string]$it.Text) -replace '[\t\r\n]+', ' ') + "`t" + (([string]$it.Detail) -replace '[\t\r\n]+', ' '))
    [IO.File]::WriteAllLines($f, [string[]]$keep, (New-Object Text.UTF8Encoding($false)))
  } catch { }
}

# On a round that cannot read: kept items (today or the day before) whose Key starts with $prefix and that the
# base has rung (kane.txt) come back unchanged, so the base does not let them go after quiet rounds and ring again.
function MioKept($Ctx, $now, $prefix) {
  $res = @()
  try {
    $f = Join-Path ([string]$Ctx['State']) 'kept.txt'
    if (-not (Test-Path -LiteralPath $f)) { return @() }
    $day = $now.ToString('yyyy-MM-dd'); $prev = $now.AddDays(-1).ToString('yyyy-MM-dd')
    foreach ($ln in [IO.File]::ReadAllLines($f, (New-Object Text.UTF8Encoding($false)))) {
      $c = $ln.Split("`t")
      if ($c.Length -lt 5 -or -not ($c[0] -eq $day -or $c[0] -eq $prev)) { continue }
      if (-not $c[1].StartsWith($prefix)) { continue }
      if (-not (MioKaneHas $Ctx $c[1])) { continue }
      $it = @{ Key = $c[1]; Kind = 'miotoshi'; Text = $c[3]; Detail = $c[4] }
      if ($c[2] -match '^[0-9]+$') { $it.Need = [int]$c[2] }
      $res += $it
    }
  } catch { }
  return $res
}

# Seconds used by this round. $Ctx.ElapsedSec (a scriptblock) replaces the stopwatch in tests only, so the
# 12 s path can be tried without sleeping (the fake readers move that clock on).
function MioElapsed($Ctx, $sw) {
  try { if ($Ctx['ElapsedSec'] -ne $null) { return [double](& $Ctx['ElapsedSec']) } } catch { }
  return $sw.Elapsed.TotalSeconds
}

function Invoke-Role_miotoshi { param($Ctx)
  $out = @()
  try {
    if (-not $Ctx['NetOk']) { return @() }
    $now = [DateTime]$Ctx['Now']
    $sw = [Diagnostics.Stopwatch]::StartNew()
    $lim = 12      # past 12 s nothing more is read (the 20 s promise); what is not read is "not known"

    # ichidaime notices (title + message), from notices.json
    $notices = @()
    $arr = MioJson $Ctx (MioPublic $Ctx 'kfsr148-art/koushu-state' 'main' 'notices.json')
    # not read ($null / Flags.JsonFail): whether ichidaime said it is not known -> no new M1, no new M2 this
    # round; the rung ones come back unchanged. Past 12 s already: the same.
    if ($null -eq $arr -or (MioElapsed $Ctx $sw) -gt $lim) { return (MioKept $Ctx $now 'mio-') }
    foreach ($n in @($arr)) {
      if ($n -eq $null) { continue }
      $t = MioJst (MioGet $n 'time')
      if ($t -eq $null) { continue }
      $notices += @{ at = $t; text = ([string](MioGet $n 'title') + ' ' + [string](MioGet $n 'message')) }
    }

    # ---------- M1 only the minute watcher stopped ----------
    $bj = MioJson $Ctx (MioPublic $Ctx 'kfsr148-art/koushu-state' 'main' 'senko/beats.json')
    if ((MioElapsed $Ctx $sw) -gt $lim) { return (MioKept $Ctx $now 'mio-') }
    $snapAt = $null
    try { $snapAt = MioJst (MioGet (MioGet $bj 'snap-ring') 'at') } catch { $snapAt = $null }
    $stJ = MioJson $Ctx (MioPublic $Ctx 'kfsr148-art/koushu-state' 'main' 'state.json')
    $sat = $null
    try { $sat = MioJst (MioGet $stJ 'at') } catch { $sat = $null }
    # not known: state.json or beats.json not read, beats.json read but no snap-ring time, state.json read but
    # no "at" -> the rung M1 items come back unchanged
    if ($null -eq $stJ -or $null -eq $bj -or $null -eq $snapAt -or $null -eq $sat) {
      foreach ($it in (MioKept $Ctx $now 'mio-stale-')) { $out += $it }
    }
    elseif (($now - $snapAt).TotalMinutes -lt 20) {
      if ($sat -ne $null) {
        $age = [int](($now - $sat).TotalMinutes)
        $hm = $now.Hour * 60 + $now.Minute
        $band = ($hm -ge (4 * 60 + 25) -and $hm -lt (5 * 60 + 20))   # w1113 tashi20: 05:15 -> 05:20
        if ($age -ge 20 -and -not $band) {
          $said = $false
          $reStop = '\u898B\u5F35\u308A.{0,6}\u6B62\u307E|\u6B62\u307E\u3063\u3066\u3044\u307E\u3059'   # mihari..toma | tomatte imasu
          foreach ($x in $notices) { if ($x.at -ge $sat -and $x.text -match $reStop) { $said = $true; break } }
          if (-not $said) {
            $it = @{ Key = ('mio-stale-' + $sat.ToString('yyyyMMddHHmm')); Kind = 'miotoshi'
              Text = (MioT $Ctx 'miotoshi.stale' @($age, $sat.ToString('HH:mm')))
              Detail = 'koushu-state main state.json at / senko/beats.json snap-ring' }
            MioSaveKept $Ctx $now $it
            $out += $it
          }
        }
      }
    }

    # ---------- M2 second machine falls not shown (hen's rule) ----------
    if (-not (MioHenRung $Ctx)) {
      $reOchita = '(?m)^\u843D\u3061\u305F\s*([:\uFF1A(\uFF08]|$)'
      $reFall = '\u843D\u3061'                     # ochi
      $re2nd = '\u4E8C\u4EE3\u76EE'                # nidaime
      $rows = @()
      $m2Unknown = $false
      $csN = $null
      if ((MioElapsed $Ctx $sw) -le $lim) { $csN = MioCommits $Ctx 'kfsr148-art/koushu-state' 'nidaime' 40 }
      if ((MioElapsed $Ctx $sw) -gt $lim) { $m2Unknown = $true }      # past 12 s before / while reading the list
      if ($null -eq $csN) { $m2Unknown = $true; $csN = @() }      # could not read: not known (not "no falls")
      foreach ($c in $csN) {
        $msg = [string](MioGet $c 'msg')
        if ($msg -notmatch '^kekka:?[ ]+([A-Za-z0-9_.-]+\.md)') { continue }
        $t = MioJst (MioGet $c 'at')
        if ($t -eq $null) { continue }
        $rows += ,@{ name = $matches[1]; at = $t }
      }
      $rows = @($rows | Sort-Object { $_.at } -Descending)
      $kseen = @{}; $kk = @()
      foreach ($r in $rows) {
        if ($kseen.ContainsKey($r.name)) { continue }
        $kseen[$r.name] = 1; $kk += ,$r
        if ($kk.Count -ge 6) { break }
      }
      $fails = @(); $run = 0; $runOpen = $true
      $cut = $false; $noBody = $false
      if (-not $m2Unknown) {
        foreach ($k in $kk) {
          # past 12 s: stop reading the rest; a cut count is not known unless already decided
          if ((MioElapsed $Ctx $sw) -gt $lim) { $cut = $true; break }
          $body = MioPublic $Ctx 'kfsr148-art/koushu-state' 'nidaime' ('kekka/' + $k.name)
          if ($null -eq $body) { $noBody = $true; $runOpen = $false; continue }      # not read: not known
          $f = ([string]$body -match $reOchita)
          if ($f) { $fails += ,$k; if ($runOpen) { $run++ } } else { $runOpen = $false }
        }
      }
      $decided = ($run -ge 2 -or $fails.Count -ge 3)
      if ($m2Unknown -or (($cut -or $noBody) -and -not $decided)) {
        foreach ($it in (MioKept $Ctx $now 'mio-kekka-')) { $out += $it }
      }
      elseif ($decided) {
        $first = $fails[$fails.Count - 1]
        $said = $false
        foreach ($x in $notices) {
          if ($x.at -lt $first.at) { continue }
          foreach ($fl in $fails) { if ($x.text.Contains(($fl.name -replace '\.md$', ''))) { $said = $true; break } }
          if ($said) { break }
          if ($x.text -match $re2nd -and $x.text -match $reFall) { $said = $true; break }
        }
        if (-not $said) {
          $base = $first.name -replace '\.md$', ''
          $it = @{ Key = ('mio-kekka-' + $base); Kind = 'miotoshi'; Need = 3
            Text = (MioT $Ctx 'miotoshi.nidaime' @($fails.Count, $kk.Count, $first.at.ToString('HH:mm')))
            Detail = 'koushu-state nidaime kekka/' }
          MioSaveKept $Ctx $now $it
          $out += $it
        }
      }
    }
  } catch {
    return @()
  }
  return $out
}
