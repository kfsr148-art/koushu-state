# roles\tomari.ps1 (w1043) -- role "tomari": the first and second machines stopping, and coming back.
#   * ASCII only, no BOM, PowerShell 2.0 only. Words: texts\tomari.txt (UTF-8).
#   * Two things are looked at apart:
#       okite  ("awake")    : the newest beat is fresh.
#                             first  = koushu-state main senko/beats.json "snap-ring".at (epoch, every 5 min)
#                             second = koushu-state nidaime iki/iki.json "t" (Japan time, every 10 min)
#       susumi ("moved on") : the last time something was finished.
#                             first  = newest commit on koushu-state main (only read when the first is not awake,
#                                      to show in the notice; an idle first is not trouble, so it never rings by itself)
#                             second = iki.json "paper": the same paper held for 90 min or more = not moving on;
#                                      "matsu" > 0 with no paper for 30 min or more = work waiting, nobody taking it
#   * One miss never rings: the base rings a Key only after it came back 2 rounds in a row (about 5 min apart).
#     Coming back (modori) rings once, only for a Key that was rung.
#   * Could not read (no net, 404, bad JSON) = "do not know": no stall, no modori.
#   * 04:30-04:45 is the daily restart: nothing is said, nothing moves. The first machine's okite stays quiet
#     longer, 04:30-05:20 (w1113 tashi20).
#   * w1168 (ban 8) the lock: no "stopped" ring while the record still moves (12-28/29 it rang for nothing).
#       ichi.okite                : held while koushu-state main state.json "at" is under 15 min old
#                                   (the sheet only the first machine writes; the newest commit is not used,
#                                   the cloud runs push there too).
#       ni.okite                  : held while koushu-state nidaime has any commit under 30 min old.
#       ni.susumi / ni.matsu      : held while nidaime has a commit other than "iki" under 30 min old
#                                   (a kekka, a paper, the queue: the second machine is getting work done).
#     The two reads are made only when a key is in trouble (no extra api.github.com asks in a quiet round).
#     Self release (the frame's rule): when a held key later rings anyway (the record stopped too) the lock
#     held back a ring that was needed: that is one count. Two counts (two different stops) and the lock is
#     off for good: state\tomari\jou.txt off=1. Nothing here ever writes off back; an unreadable jou.txt is
#     taken as off and not written. The lock is on again only when that file is taken away by hand.
#   * w1199 (ban 9): mita1 / mita2 in state\tomari\tomari.txt = the epoch of the last round that read state.json
#     (main) / iki/iki.json (nidaime) AND could read the time inside. Not read = the old value stays.
#     Dodai-Self (sandaime-dodai.ps1) puts them at the tail of the quiet "sandaime ..." line.
function Invoke-Role_tomari {
  param($Ctx)
  $out = @()
  try {
    if (-not $Ctx.NetOk) { return @() }
    $now = $Ctx.Now
    if ($now.Hour -eq 4 -and $now.Minute -ge 30 -and $now.Minute -lt 45) { return @() }
    $U8 = New-Object System.Text.UTF8Encoding($false)
    $stF = Join-Path $Ctx.State 'tomari.txt'
    $st = Dodai-ReadKv $stF
    $e0 = New-Object DateTime 1970, 1, 1, 0, 0, 0, ([DateTimeKind]::Utc)
    $ICHI = Dodai-T $Ctx 'ICHI'; $NI = Dodai-T $Ctx 'NI'

    # one check -> one item. $bad: is it in trouble now; $sinceKey: where the start of the trouble is kept
    function Tomari-Item($key, [bool]$bad, $textBad, $who, $sinceVal) {
      if ($bad) {
        if (-not $st.ContainsKey($key)) { $st[$key] = [string]$sinceVal }
        return @{ Key = 'tomari.' + $key; Kind = 'tomari'; Text = $textBad; Detail = $key }
      }
      $from = 0L; if ($st[$key] -match '^[0-9]+$') { $from = [long]$st[$key] }
      $st.Remove($key)
      $mins = 0; if ($from -gt 0) { $mins = [int](($Ctx.NowEpoch - $from) / 60) }
      return @{ Key = 'tomari.' + $key; Kind = 'modori'; Text = (Dodai-T $Ctx 'TOMARI_MODORI' $who $now.ToString('HH:mm') $mins); Detail = $key }
    }

    # ---------------- w1168 (ban 8): the lock "no stopped ring while the record moves"
    $jouF = Join-Path $Ctx.State 'jou.txt'
    $jouBroken = $false
    $jou = @{}
    try { $jou = Dodai-ReadKv $jouF } catch { $jouBroken = $true; $jou = @{} }
    $jouOn = (-not $jouBroken) -and ([string]$jou['off'] -ne '1')
    $mv = @{}
    function Tomari-IchiMoving {
      if ($mv.ContainsKey('ichi')) { return [bool]$mv['ichi'] }
      $r = $false
      try {
        $s = & $Ctx.FromJson (& $Ctx.GetPublic 'kfsr148-art/koushu-state' 'main' 'state.json')
        $v = $null; if ($s) { $v = $s['at'] }
        if ($null -ne $v -and [string]$v -match '^[0-9]+$') { $r = (($Ctx.NowEpoch - [long]$v) -lt 900); $st['mita1'] = [string]$Ctx.NowEpoch }   # w1199: read, with its time
      } catch { $r = $false }
      $mv['ichi'] = $r
      return $r
    }
    $null = Tomari-IchiMoving   # w1199: read state.json once each round so mita1 moves (the answer is kept in $mv; no ring and no text change)
    function Tomari-NiMoving([bool]$anyMsg) {
      $k = 'ni' + [string]$anyMsg
      if ($mv.ContainsKey($k)) { return [bool]$mv[$k] }
      $r = $false
      try {
        $raw = @(& $Ctx.GetCommits 'kfsr148-art/koushu-state' 'nidaime' 30)
        $cs = @()
        foreach ($e in $raw) { if ($e -is [Array]) { foreach ($y in $e) { if ($null -ne $y) { $cs += ,$y } } } elseif ($null -ne $e) { $cs += ,$e } }
        foreach ($c in $cs) {
          $t = $c.at
          if (-not ($t -is [DateTime])) { continue }
          if (($now - $t).TotalMinutes -ge 30) { continue }
          if ($anyMsg -or ([string]$c.msg) -notmatch '^iki\s*$') { $r = $true; break }
        }
      } catch { $r = $false }
      $mv[$k] = $r
      return $r
    }
    # $true = hold this ring (no item this round, the trouble start in tomari.txt is kept)
    function Jou-Hold($key, [bool]$moving) {
      if (-not $jouOn -or -not $moving) { return $false }
      if (-not $jou.ContainsKey('held.' + $key)) { $jou['held.' + $key] = [string]$Ctx.NowEpoch }
      Dodai-Log $Ctx.Root ('tomari: ' + $key + ' held by the w1168 lock (the record moves)')
      return $true
    }
    # after a key was judged without a hold: rung while held before = one count; fine = the hold was right
    function Jou-After($key, [bool]$bad) {
      $hk = 'held.' + $key
      if (-not $jou.ContainsKey($hk)) { return }
      if ($bad -and $jouOn) {
        $k2 = $key + '@' + [string]$jou[$hk]
        # (the list is kept under 'tometa': a key named 'keys' would hide $h.Keys in Dodai-WriteKv)
        $ks = @(([string]$jou['tometa']).Split(',') | Where-Object { $_ })
        if ($ks -notcontains $k2) {
          $n = 0; if ([string]$jou['n'] -match '^[0-9]+$') { $n = [int]$jou['n'] }
          $n++
          $ks += $k2
          $jou['n'] = [string]$n; $jou['tometa'] = ($ks -join ',')
          Dodai-Log $Ctx.Root ('tomari: the w1168 lock held back a ring that was needed (' + $k2 + '), count ' + $n)
          if ($n -ge 2) { $jou['off'] = '1'; $jou['offAt'] = [string]$Ctx.NowEpoch; Dodai-Log $Ctx.Root 'tomari: the w1168 lock is off for good (2 counts); it is never put back by this script' }
        }
      }
      $jou.Remove($hk)
    }

    # ---------------- first: awake
    $bj = & $Ctx.GetPublic 'kfsr148-art/koushu-state' 'main' 'senko/beats.json'
    $b = & $Ctx.FromJson $bj
    $at = 0L
    try { if ($b -and $b['snap-ring']) { $at = [long]$b['snap-ring']['at'] } } catch { $at = 0L }
    # w1113 tashi20: the first machine restarts at 04:30 and its beat can stay still for about 40 min, so
    # ichi.okite says nothing (and keeps its state) 04:30-05:20; a beat still old after 05:20 rings as before.
    $ichiQuiet = (($now.Hour -eq 4 -and $now.Minute -ge 30) -or ($now.Hour -eq 5 -and $now.Minute -lt 20))
    if ($ichiQuiet) { }
    elseif ($at -gt 0) {
      $age = [int](($Ctx.NowEpoch - $at) / 60)
      $bad = ($age -ge 20)
      $txt = $null
      if ($bad -and (Jou-Hold 'ichi.okite' (Tomari-IchiMoving))) { }      # w1168: the record moves -> no ring
      else {
        if ($bad) {
          $last = '?'
          $cs = @(& $Ctx.GetCommits 'kfsr148-art/koushu-state' 'main' 1)
          if ($cs -and $cs.Count -gt 0) { $last = $cs[0].at.ToString('HH:mm') }
          $txt = Dodai-T $Ctx 'TOMARI_OKITE' $ICHI $age ($e0.AddSeconds($at).AddHours(9).ToString('HH:mm')) $last
        }
        Jou-After 'ichi.okite' $bad
        $out += ,(Tomari-Item 'ichi.okite' $bad $txt $ICHI $at)
      }
    } else { Dodai-Log $Ctx.Root 'tomari: first beat unknown (not read)' }

    # ---------------- second: awake, and moving on
    $ij = & $Ctx.GetPublic 'kfsr148-art/koushu-state' 'nidaime' 'iki/iki.json'
    $iki = & $Ctx.FromJson $ij
    $t = $null
    try { if ($iki -and $iki['t']) { $t = [DateTime]::ParseExact(([string]$iki['t']).Substring(0, 19), 'yyyy-MM-ddTHH:mm:ss', [Globalization.CultureInfo]::InvariantCulture) } } catch { $t = $null }
    if ($t) {
      $st['mita2'] = [string]$Ctx.NowEpoch      # w1199: iki.json read, with its time
      $tEpoch = [long](($t.AddHours(-9) - $e0).TotalSeconds)
      $age = [int](($Ctx.NowEpoch - $tEpoch) / 60)
      $bad = ($age -ge 30)
      $txt = $null
      if ($bad -and (Jou-Hold 'ni.okite' (Tomari-NiMoving $true))) { }      # w1168: the record moves -> no ring
      else {
        if ($bad) { $txt = Dodai-T $Ctx 'TOMARI_OKITE' $NI $age ($t.ToString('HH:mm')) '?' }
        Jou-After 'ni.okite' $bad
        $out += ,(Tomari-Item 'ni.okite' $bad $txt $NI $tEpoch)
      }

      if (-not $bad) {
        # moving on: only judged while the second is awake (a stopped machine is told by okite alone)
        $paper = [string]$iki['paper']
        $matsu = -1; try { if ($null -ne $iki['matsu']) { $matsu = [int]$iki['matsu'] } } catch {}
        # same paper held since when
        if ($paper) {
          if ($st['paperName'] -ne $paper) { $st['paperName'] = $paper; $st['paperSince'] = [string]$tEpoch }
        } else { $st.Remove('paperName'); $st.Remove('paperSince') }
        $held = 0; if ($st['paperSince'] -match '^[0-9]+$') { $held = [int](($Ctx.NowEpoch - [long]$st['paperSince']) / 60) }
        $bad2 = ($paper -and $held -ge 90)
        $txt2 = $null; if ($bad2) { $txt2 = Dodai-T $Ctx 'TOMARI_SUSUMI' $NI $held $paper }
        $since2 = 0L; if ($st['paperSince'] -match '^[0-9]+$') { $since2 = [long]$st['paperSince'] }
        if ($bad2 -and (Jou-Hold 'ni.susumi' (Tomari-NiMoving $false))) { }      # w1168
        else { Jou-After 'ni.susumi' ([bool]$bad2); $out += ,(Tomari-Item 'ni.susumi' $bad2 $txt2 $NI $since2) }
        # work waiting and nobody taking it
        # w1087: iki.json is written at the head of each run (every 10 min), before it takes a paper, so a run
        # that is working a paper shows paper=null + null_why.paper 'lock is this run ...'. A run that takes
        # nothing ends in under a minute and the next run rewrites t within about 10 min; so when that snapshot
        # is 15 min old or more (and the second is still awake), the run that wrote it is still going = it has
        # a paper in hand. A live lock held by another run ('lock held ...') is also someone on it.
        $whyP = ''; try { if ($iki['null_why'] -and $iki['null_why']['paper']) { $whyP = [string]$iki['null_why']['paper'] } } catch { $whyP = '' }
        $onIt = $false
        if ($whyP -like 'lock held*') { $onIt = $true }
        if ($whyP -like 'lock is this run*' -and $age -ge 15) { $onIt = $true }
        if (-not $paper -and -not $onIt -and $matsu -gt 0) {
          if (-not $st['idleSince']) { $st['idleSince'] = [string]$tEpoch }
        } else { $st.Remove('idleSince') }
        $idle = 0; if ($st['idleSince'] -match '^[0-9]+$') { $idle = [int](($Ctx.NowEpoch - [long]$st['idleSince']) / 60) }
        $bad3 = ($idle -ge 30)
        $txt3 = $null; if ($bad3) { $txt3 = Dodai-T $Ctx 'TOMARI_MATSU' $NI $idle $matsu }
        $since3 = 0L; if ($st['idleSince'] -match '^[0-9]+$') { $since3 = [long]$st['idleSince'] }
        if ($bad3 -and (Jou-Hold 'ni.matsu' (Tomari-NiMoving $false))) { }      # w1168
        else { Jou-After 'ni.matsu' ([bool]$bad3); $out += ,(Tomari-Item 'ni.matsu' $bad3 $txt3 $NI $since3) }
      }
    } else { Dodai-Log $Ctx.Root 'tomari: second beat unknown (iki/iki.json not read)' }

    Dodai-WriteKv $stF $st
    if (-not $jouBroken) { try { Dodai-WriteKv $jouF $jou } catch { Dodai-Log $Ctx.Root ('tomari: jou.txt not written: ' + $_.Exception.Message) } }   # w1168
  } catch {
    Dodai-Log $Ctx.Root ('tomari fell inside: ' + $_.Exception.Message)
  }
  return ,$out
}
