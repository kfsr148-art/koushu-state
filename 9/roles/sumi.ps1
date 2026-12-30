# roles\sumi.ps1 -- sandaime role "sumi". w1043.
# (a) A version that was written as made (commit title "vNNN" on koushu-handan main, the panel's step log
#     "commit: vNNN", the local parts version coreVer in state.json) must be on the public pages
#     (kfsr148-art.github.io/koushu-handan/panel-ver.txt and ver.txt, read with ?_=random).
#     Panel versions are < 1000, body versions are >= 1000 (panel 3xx, body 16xx today).
#     - not pushed (main is older than the claim): rung 25 min after the claim. compare-dest.js in
#       ichidaime cannot see this (it compares main with the pages only).
#     - not public (main has it, the pages are older): compare-dest.js already rings this, so sumi
#       rings it only while ichidaime is stopped (state.json "at" 20 min or older).
# (b) Finished cards (notices with the check mark, last 24 h, older than 30 min), only where a machine can tell:
#     - reports/<name>.md named in the card must exist on koushu-handan main;
#     - vNNN named in the card must not be newer than the public version;
#     - "reports/<name>.md" or "vNNN" directly followed by "<nakaguro>commit <sha>" must be found in the
#       recent commits of koushu-handan main OR koushu-state main; if not, the sha is asked by name
#       (raw <repo>/<sha>/state.json or ver.txt) and rung only when both repos answer nothing.
#     Suspicious ones: frame number and what is missing, names only (shelf #121, read only).
# Public places only. No secrets. Japanese words from $Ctx.Texts (texts\sumi.txt). ASCII file.
# Windows 7 SP1 / PowerShell 2.0 / .NET 3.5 only.

function SumiGet($d, $k) {
  if ($d -eq $null) { return $null }
  if ($d -is [System.Collections.IDictionary]) { if ($d.ContainsKey($k)) { return $d[$k] } ; return $null }
  return $null
}

function SumiT($Ctx, $key, $fargs) {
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
function SumiJst($v) {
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

function SumiPublic($Ctx, $repo, $branch, $path) {
  try { return (& $Ctx['GetPublic'] $repo $branch $path) } catch { return $null }
}

function SumiJson($Ctx, $s) {
  if ($s -eq $null -or $s -eq '') { return $null }
  try { return (& $Ctx['FromJson'] $s) } catch { return $null }
}

# GetCommits may give a plain array or the array as one object (return ,$out): flatten one level.
function SumiCommits($Ctx, $repo, $branch, $n) {
  $res = @()
  try {
    $x = & $Ctx['GetCommits'] $repo $branch $n
    foreach ($e in @($x)) {
      if ($e -eq $null) { continue }
      if ($e -is [Array]) { foreach ($y in $e) { if ($y -ne $null) { $res += ,$y } } } else { $res += ,$e }
    }
  } catch { }
  return ,$res
}

# Public pages file (github.io) through $Ctx.GetUrl. Without GetUrl: own WebRequest, TLS 1.2, 15 s.
function SumiPages($Ctx, $file) {
  $url = 'https://kfsr148-art.github.io/koushu-handan/' + $file + '?_=' + (New-Object Random).Next(100000000, 999999999)
  try {
    if ($Ctx['GetUrl'] -ne $null) { return (& $Ctx['GetUrl'] $url) }
    if ($Ctx['Fake']) { return $null }
    [Net.ServicePointManager]::SecurityProtocol = 3072
    $req = [Net.WebRequest]::Create($url)
    $req.Timeout = 15000
    $req.ReadWriteTimeout = 15000
    $res = $req.GetResponse()
    try {
      $sr = New-Object IO.StreamReader($res.GetResponseStream(), [Text.Encoding]::UTF8)
      return $sr.ReadToEnd()
    } finally { $res.Close() }
  } catch { return $null }
}

function SumiInt($s) {
  if ($s -eq $null) { return -1 }
  $t = ([string]$s).Trim()
  if ($t -match '^v?([0-9]+)') { return [int]$matches[1] }
  return -1
}

# seen.txt: one line per key: <key> TAB <value> TAB <yyyy-MM-dd HH:mm when written>.
# Keys: panel-/body-<v> (first seen), rep-<name> (report found), sha-<sha> (commit found), nai-<sha> (both repos 404),
# ask-<sha> (last ask that gave no answer). $at holds the written time; a line without one gets the load time.
function SumiLoadSeen($f, $now) {
  $h = @{}; $at = @{}
  if (Test-Path -LiteralPath $f) {
    foreach ($ln in [IO.File]::ReadAllLines($f)) {
      $c = $ln.Split("`t")
      if ($c.Length -lt 2) { continue }
      $h[$c[0]] = $c[1]
      $t = $null
      if ($c.Length -ge 3) { try { $t = [DateTime]::ParseExact($c[2], 'yyyy-MM-dd HH:mm', $null) } catch { $t = $null } }
      if ($t -eq $null) { $t = $now }
      $at[$c[0]] = $t
    }
  }
  return @{ v = $h; at = $at }
}

# Lines older than 48 hours are dropped when written.
function SumiSaveSeen($f, $h, $at, $now) {
  $lines = @()
  foreach ($k in $h.Keys) {
    $t = $now
    if ($at.ContainsKey($k)) { $t = $at[$k] }
    if (($now - $t).TotalHours -ge 48) { continue }
    $lines += ($k + "`t" + $h[$k] + "`t" + $t.ToString('yyyy-MM-dd HH:mm'))
  }
  try { [IO.File]::WriteAllLines($f, [string[]]$lines) } catch { }
}

# Code of a public file / page: 200 found, 404 not there, anything else (0 = timeout or no net, 5xx, 429) = no answer.
function SumiCode($r) {
  if ($r -eq $null) { return 0 }
  $c = SumiGet $r 'Code'
  if ($c -eq $null) { return 0 }
  try { return [int]$c } catch { return 0 }
}

# Is commit <sha> in <repo>? 'found' | '404' | 'unknown'. Needs $Ctx.GetPublicStatus (raw, @{Code;Body}).
# 1st ask: raw <repo>/<sha>/<file every version of that branch has>. When that is 404 and the base gives
# $Ctx.GetUrlStatus, ask github.com/<repo>/commit/<sha>.patch too (it does not depend on any file:
# a commit on another branch, e.g. nidaime, has no state.json).
# $pb.n counts .patch asks this round ($pb = $null: no .patch for this repo): at most ONE a round
# (each may take up to 15 s in the base). When the
# .patch ask is not allowed, a raw 404 stays 'unknown' (not counted), so a commit on another branch is never
# called missing from the raw file alone.
function SumiShaIn($Ctx, $repo, $file, $h, $pb) {
  $c1 = 0
  try { $c1 = SumiCode (& $Ctx['GetPublicStatus'] $repo $h $file) } catch { $c1 = 0 }
  if ($c1 -eq 200) { return 'found' }
  if ($c1 -ne 404) { return 'unknown' }
  if ($pb -ne $null -and $Ctx['GetUrlStatus'] -ne $null) {
    if ($pb.n -ge 1) { return 'unknown' }
    $pb.n = $pb.n + 1
    $c2 = 0
    try { $c2 = SumiCode (& $Ctx['GetUrlStatus'] ('https://github.com/' + $repo + '/commit/' + $h + '.patch')) } catch { $c2 = 0 }
    if ($c2 -eq 200) { return 'found' }
    if ($c2 -ne 404) { return 'unknown' }
  }
  return '404'
}

function Invoke-Role_sumi { param($Ctx)
  $out = @()
  try {
    if (-not $Ctx['NetOk']) { return @() }
    $now = [DateTime]$Ctx['Now']
    $seenF = Join-Path ([string]$Ctx['State']) 'seen.txt'
    $sv = SumiLoadSeen $seenF $now
    $seen = $sv.v
    $seenAt = $sv.at
    $fmt = 'yyyy-MM-dd HH:mm'

    $pubP = SumiInt (SumiPages $Ctx 'panel-ver.txt')
    $pubB = SumiInt (SumiPages $Ctx 'ver.txt')
    $mainP = SumiInt (SumiPublic $Ctx 'kfsr148-art/koushu-handan' 'main' 'panel-ver.txt')
    $mainB = SumiInt (SumiPublic $Ctx 'kfsr148-art/koushu-handan' 'main' 'ver.txt')

    # ---------- (a) claims ----------
    $claims = @()
    $cs = SumiCommits $Ctx 'kfsr148-art/koushu-handan' 'main' 50
    foreach ($c in $cs) {
      $msg = [string](SumiGet $c 'msg')
      $firstLine = ($msg -split "`n")[0]
      if ($firstLine -match '(?:^|[^A-Za-z0-9])v([0-9]{3,4})(?:[^0-9]|$)') {
        $claims += @{ v = [int]$matches[1]; at = (SumiJst (SumiGet $c 'at')); where = 'main commit' }
      }
    }
    $ichiStopped = $false
    $stJ = SumiJson $Ctx (SumiPublic $Ctx 'kfsr148-art/koushu-state' 'main' 'state.json')
    if ($stJ -ne $null) {
      $sat = SumiJst (SumiGet $stJ 'at')
      if ($sat -ne $null -and ($now - $sat).TotalMinutes -ge 20) { $ichiStopped = $true }
      $pv = SumiGet $stJ 'panelView'
      $core = SumiInt (SumiGet $pv 'coreVer')
      if ($core -lt 0) { $core = SumiInt (SumiGet $stJ 'coreVer') }
      if ($core -gt 0) { $claims += @{ v = $core; at = $null; where = 'coreVer' } }
      $sl = SumiGet $pv 'stepLog'
      foreach ($r in @(SumiGet $sl 'rows')) {
        if ($r -eq $null) { continue }
        $rt = [string](SumiGet $r 't')
        if ($rt -match 'commit[^A-Za-z0-9]{0,3}v([0-9]{3,4})(?:[^0-9]|$)') {
          $v = [int]$matches[1]
          $ra = [string](SumiGet $r 'at')
          $t = $null
          if ($ra -match '^([0-9]{1,2}):([0-9]{2})$') {
            $t = $now.Date.AddHours([int]$matches[1]).AddMinutes([int]$matches[2])
            if ($t -gt $now.AddMinutes(5)) { $t = $t.AddDays(-1) }
          }
          $claims += @{ v = $v; at = $t; where = 'stepLog' }
        }
      }
    }

    $flaggedV = @{}
    foreach ($kind in @('panel', 'body')) {
      if ($kind -eq 'panel') { $pub = $pubP; $main = $mainP } else { $pub = $pubB; $main = $mainB }
      if ($pub -lt 0) { continue }
      $top = -1; $topAt = $null; $wheres = @()
      foreach ($c in $claims) {
        $isBody = ($c.v -ge 1000)
        if (($kind -eq 'body') -ne $isBody) { continue }
        if ($c.v -gt $top) { $top = $c.v; $topAt = $null; $wheres = @() }
        if ($c.v -eq $top) {
          if ($c.at -ne $null -and ($topAt -eq $null -or $c.at -lt $topAt)) { $topAt = $c.at }
          if (-not ($wheres -contains $c.where)) { $wheres += $c.where }
        }
      }
      if ($top -le $pub) { continue }
      $sk = $kind + '-' + $top
      $firstSeen = $null
      if ($seen.ContainsKey($sk)) { try { $firstSeen = [DateTime]::ParseExact($seen[$sk], $fmt, $null) } catch { $firstSeen = $null } }
      if ($firstSeen -eq $null) { $firstSeen = $now; $seen[$sk] = $now.ToString($fmt) }
      if ($topAt -eq $null -or $firstSeen -lt $topAt) { $since = $firstSeen } else { $since = $topAt }
      if (($now - $since).TotalMinutes -lt 25) { continue }
      $notPushed = ($main -ge 0 -and $main -lt $top)
      # main has it and only the pages are old: compare-dest.js rings this while ichidaime runs
      if (-not $notPushed -and -not $ichiStopped) { continue }
      $flaggedV[$sk] = 1
      $kindW = SumiT $Ctx ('sumi.kind.' + $kind) $null
      if ($notPushed) { $tk = 'sumi.a.notpushed' } else { $tk = 'sumi.a.notpublic' }
      $mainS = '?'; if ($main -ge 0) { $mainS = [string]$main }
      $out += @{ Key = ('sumi-a-' + $sk); Kind = 'sumi'
        Text = (SumiT $Ctx $tk @($kindW, $top, $since.ToString('HH:mm'), $pub))
        Detail = ('public ' + $pub + ' / main ' + $mainS + ' / seen in: ' + [string]::Join(', ', [string[]]$wheres)) }
    }

    # ---------- (b) finished cards ----------
    $reDone = '\u2705'
    $reFrame = '\u67A0[ \u3000]*([0-9]+)'
    $reAfter = '(?:reports/[A-Za-z0-9_][A-Za-z0-9_.-]*\.md|(?:^|[^A-Za-z0-9])v[0-9]{3,4})\u30FBcommit[ ]+([0-9a-f]{7,40})((?:\u30FB[0-9a-f]{7,40})*)'
    $hashes = @()
    $cs2 = SumiCommits $Ctx 'kfsr148-art/koushu-state' 'main' 50
    foreach ($grp in @($cs, $cs2)) {
      foreach ($c in $grp) { $hashes += ([string](SumiGet $c 'sha')).ToLower() }
    }
    # The last 50 commits of koushu-state reach back only ~85 min (a state commit every ~1.7 min), so a sha
    # not in them is asked by name (SumiShaIn, no api use). "Not there" = BOTH repos answer 404; any other
    # answer (0, 5xx, 429) is not counted this round and gives no item. Found shas: seen sha-<sha>, never asked
    # again. Not-there shas: seen nai-<sha>; the same item is returned without asking for 60 min, then asked again.
    # At most 6 asks a round and never past 8 seconds. Shas asked least recently (never = first), oldest card
    # first, so shas that never answer do not starve older cards. Without $Ctx.GetPublicStatus: no ask, silent.
    $cands = @()
    $candSeen = @{}
    $arr = SumiJson $Ctx (SumiPublic $Ctx 'kfsr148-art/koushu-state' 'main' 'notices.json')
    $fetches = 0
    $done = @{}
    foreach ($n in @($arr)) {
      if ($n -eq $null) { continue }
      $title = [string](SumiGet $n 'title')
      if ($title -notmatch $reDone) { continue }
      $t = SumiJst (SumiGet $n 'time')
      if ($t -eq $null) { continue }
      $ageM = ($now - $t).TotalMinutes
      if ($ageM -lt 30 -or $ageM -gt 1440) { continue }
      $msg = [string](SumiGet $n 'message')
      $fr = $t.ToString('MM-dd HH:mm')
      if ($msg -match $reFrame) { $fr = $matches[1] }

      # reports/<name>.md must exist on koushu-handan main
      foreach ($m in [regex]::Matches($msg, 'reports/([A-Za-z0-9_][A-Za-z0-9_.-]*\.md)')) {
        $rn = $m.Groups[1].Value
        $rk = 'rep-' + $rn
        if ($seen.ContainsKey($rk)) { continue }
        if ($fetches -ge 8) { continue }
        $fetches++
        $body = SumiPublic $Ctx 'kfsr148-art/koushu-handan' 'main' ('reports/' + $rn)
        if ($body -ne $null) { $seen[$rk] = 'ok'; continue }
        $key = 'sumi-b-' + $fr + '-' + $rn
        if ($done.ContainsKey($key)) { continue }
        $done[$key] = 1
        $out += @{ Key = $key; Kind = 'sumi'; Text = (SumiT $Ctx 'sumi.b.nofile' @($fr, ('reports/' + $rn))); Detail = ('koushu-handan main reports/' + $rn) }
      }

      # vNNN named in the card must be public
      foreach ($m in [regex]::Matches($msg, '(?:^|[^A-Za-z0-9])v([0-9]{3,4})(?:[^0-9]|$)')) {
        $v = [int]$m.Groups[1].Value
        if ($v -ge 1000) { $kind = 'body'; $pub = $pubB } else { $kind = 'panel'; $pub = $pubP }
        if ($pub -lt 0 -or $v -le $pub) { continue }
        if ($flaggedV.ContainsKey($kind + '-' + $v)) { continue }
        $key = 'sumi-b-' + $fr + '-v' + $v
        if ($done.ContainsKey($key)) { continue }
        $done[$key] = 1
        $out += @{ Key = $key; Kind = 'sumi'; Text = (SumiT $Ctx 'sumi.b.vernotpub' @($fr, $v, $pub)); Detail = ($kind + ' public ' + $pub) }
      }

      # "reports/x.md<nakaguro>commit <sha>" or "vNNN<nakaguro>commit <sha>": in koushu-handan main or koushu-state main
      foreach ($m in [regex]::Matches($msg, $reAfter)) {
        $list = @($m.Groups[1].Value)
        foreach ($x in [regex]::Matches($m.Groups[2].Value, '[0-9a-f]{7,40}')) { $list += $x.Value }
        foreach ($h in $list) {
          if ($h -match '^[0-9]+$') { continue }
          $hit = $false
          foreach ($full in $hashes) { if ($full.StartsWith($h)) { $hit = $true; break } }
          if ($hit) { continue }
          if ($seen.ContainsKey('sha-' + $h)) { continue }
          if ($candSeen.ContainsKey($h)) { continue }
          $candSeen[$h] = 1
          $cands += ,@{ h = $h; fr = $fr; t = $t }
        }
      }
    }

    # ask by name / return what is already known
    $hasStatus = ($Ctx['GetPublicStatus'] -ne $null)
    $sw = [Diagnostics.Stopwatch]::StartNew()
    $asks = 0
    $patchBudget = @{ n = 0 }
    $order = @()
    foreach ($cd in $cands) {
      $last = [DateTime]::MinValue
      if ($seenAt.ContainsKey('ask-' + $cd.h)) { $last = $seenAt['ask-' + $cd.h] }
      if ($seenAt.ContainsKey('nai-' + $cd.h)) { $last = $seenAt['nai-' + $cd.h] }
      $order += ,@{ cd = $cd; last = $last }
    }
    $order = @($order | Sort-Object @{ Expression = { $_.last } }, @{ Expression = { $_.cd.t } })
    foreach ($o in $order) {
      $cd = $o.cd; $h = $cd.h
      $key = 'sumi-b-' + $cd.fr + '-' + $h
      $naiK = 'nai-' + $h
      $naiFresh = ($seen.ContainsKey($naiK) -and ($now - $seenAt[$naiK]).TotalMinutes -lt 60)
      $res = 'skip'
      if (-not $naiFresh -and $hasStatus -and $asks -lt 6 -and $sw.Elapsed.TotalSeconds -lt 8) {
        $asks++
        # .patch only for koushu-state (its other branches, e.g. nidaime, have no state.json; every
        # koushu-handan version has ver.txt), and only one a round
        # koushu-handan first (no .patch), so the one .patch is spent only on shas not found there
        $b = SumiShaIn $Ctx 'kfsr148-art/koushu-handan' 'ver.txt' $h $null
        if ($b -eq 'found') { $res = 'found' }
        else {
          $a = SumiShaIn $Ctx 'kfsr148-art/koushu-state' 'state.json' $h $patchBudget
          if ($a -eq 'found') { $res = 'found' }
          elseif ($a -eq '404' -and $b -eq '404') { $res = 'nai' }
          else { $res = 'unknown' }
        }
      }
      if ($res -eq 'found') {
        $seen['sha-' + $h] = 'found'; $seenAt['sha-' + $h] = $now
        $seen.Remove($naiK); $seen.Remove('ask-' + $h)
        continue
      }
      if ($res -eq 'nai') {
        $seen[$naiK] = 'both 404'; $seenAt[$naiK] = $now
        $seen.Remove('ask-' + $h)
        $naiFresh = $true
      }
      if ($res -eq 'unknown') { $seen['ask-' + $h] = 'no answer'; $seenAt['ask-' + $h] = $now; continue }
      # rung: both 404 now, or known both-404 and not asked this round (within 60 min, or over the ask budget)
      if (($res -eq 'nai' -or ($res -eq 'skip' -and $seen.ContainsKey($naiK))) -and -not $done.ContainsKey($key)) {
        $done[$key] = 1
        $out += @{ Key = $key; Kind = 'sumi'; Text = (SumiT $Ctx 'sumi.b.nocommit' @($cd.fr, $h)); Detail = 'koushu-state and koushu-handan: both 404 by name' }
      }
    }
    SumiSaveSeen $seenF $seen $seenAt $now
  } catch {
    return @()
  }
  return $out
}
