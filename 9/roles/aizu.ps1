# roles\aizu.ps1 (w1091 / w1092, put in set 3 by w1108; w1108 adds the "helpers stay under the line 40 min"
#   case for both machines, see HONSU_OKOSHI) -- role "aizu": the third machine looks at the first and second
#   machines from outside and, only for three fixed cases, puts ONE signed signal on a private ntfy topic.
#   * ASCII only, no BOM, PowerShell 2.0 only (no -in, ConvertFrom-Json, Invoke-WebRequest, [ordered], -NoNewline).
#   * Reads only public files, no key for reading: koushu-state main state.json, nidaime iki/iki.json
#     (Ctx.GetPublic). The signing keys: ichi made in memory from saki.txt (w1113 set 4a), ni from aizu-kagi-ni.txt.
#   * The three signals (nothing else is ever sent by this role):
#       ichi-tarinai : the first machine is awake and working, and foot.floor says fewer helpers run than the
#                      lower line with some it can start, for 10 min or more. No foot.floor = never sent.
#       ichi-okoshi  : the first machine's watcher is alive (state.json fresh), the window says "working" but no
#                      tool event for 20 min or more, seen in 2 rounds or more
#       ni-okoshi    : the second machine's script is alive (iki.json fresh), its window is there and says busy
#                      but its conversation has not moved for 20 min (win_busy / win_at), for 20 min or more
#   * w1108: ichi-okoshi / ni-okoshi also go out when that machine's helpers stay under the lower line (with
#     some startable) for 40 min: first machine state.json foot.floor, second machine iki.json floor.
#   * The second machine's window NOT there (loop_window false, no null_why.loop) for 20 min = a notice to the
#     phone only (item aizu.ni.nowin), never a signal. null_why.loop present = do not know.
#   * Could not read (no net, 404, bad JSON) = "do not know": nothing is sent and nothing is counted or reset.
#   * A silent or stopped machine (beat old) is NOT signalled here: role tomari tells the phone; no restart path.
#   * Signal = one line "aizu1 <kind> <epoch> <nonce16hex> <hmac64hex>", hmac = HMAC-SHA256 over
#     "aizu1|<kind>|<epoch>|<nonce>" with the key of the TARGET machine (first machine: made from saki.txt,
#     see Aizu-Derive (w1113 set 4a); second machine: aizu-kagi-ni.txt, 64 hex, next to saki.txt, never in the
#     public set). Topic name: first machine made from saki.txt, second machine aizu-saki.txt. None is ever logged.
#   * Each kind goes out at most once in 30 minutes (state\aizu\aizu.txt). 04:30-04:45 nothing. The first
#     machine part is silent until 05:20 and drops ichiLow (an ichiLow from before 05:20 is not kept after it).
#   * Fake (SANDAIME_FAKE=1): the line is added to <FakeDir>\aizu-feed.jsonl in ntfy's JSON shape; the ichi key
#     is made from <FakeDir>\saki.txt, the ni key from <FakeDir>\aizu-kagi-ni.txt. Nothing goes out.
function Aizu-Hex([byte[]]$b) { $s = New-Object Text.StringBuilder; foreach ($x in $b) { [void]$s.Append($x.ToString('x2')) }; return $s.ToString() }
function Aizu-FromHex([string]$h) {
  if ($h -notmatch '^[0-9a-f]{64}$') { return $null }
  $b = New-Object byte[] 32
  for ($i = 0; $i -lt 32; $i++) { $b[$i] = [Convert]::ToByte($h.Substring($i * 2, 2), 16) }
  return ,$b
}
function Aizu-Sign([byte[]]$key, [string]$text) {
  $m = New-Object System.Security.Cryptography.HMACSHA256
  $m.Key = $key
  $r = Aizu-Hex ($m.ComputeHash((New-Object System.Text.UTF8Encoding($false)).GetBytes($text)))
  $m.Clear()
  return $r
}
function Aizu-ReadOne([string]$p) {
  try { if (Test-Path -LiteralPath $p) { return ([IO.File]::ReadAllText($p)).Trim().TrimStart([char]0xFEFF).Trim() } } catch {}
  return ''
}
# w1113 (set 4a): the first machine's key and topic are MADE here from the notice target name (saki.txt), never
#   kept in a file: key = HMAC-SHA256(key = UTF-8 bytes of the saki text, "aizu1-kagi-ichi") as 64 hex, topic =
#   "aizu1-" + the first 24 hex of HMAC-SHA256(saki text, "aizu1-saki-ichi"). The first machine makes the same two
#   from its own copy of the same name (aizu-uke.js). The second machine is unchanged (aizu-kagi-ni.txt,
#   aizu-saki.txt). Neither the name, the key nor the topic is ever logged. Fake: saki.txt in FakeDir.
function Aizu-Derive([string]$saki, [string]$label) {
  $m = New-Object System.Security.Cryptography.HMACSHA256
  $m.Key = (New-Object System.Text.UTF8Encoding($false)).GetBytes($saki)
  $r = Aizu-Hex ($m.ComputeHash((New-Object System.Text.UTF8Encoding($false)).GetBytes($label)))
  $m.Clear()
  return $r
}
function Aizu-Send($Ctx, [string]$kind) {
  $kdir = $Ctx.Root; if ($Ctx.Fake) { $kdir = $Ctx.FakeDir }
  $who = 'ichi'; if ($kind -like 'ni-*') { $who = 'ni' }
  if (($who -eq 'ichi' -and $Ctx.YasumiIchi) -or ($who -eq 'ni' -and $Ctx.YasumiNi)) { return $false }   # w1115: that machine rests (sandaime-dodai.ps1 Dodai-Yasumi)
  $sakiI = $null
  if ($who -eq 'ichi') {
    $sakiI = Dodai-Saki $kdir
    if (-not $sakiI) { Dodai-Log $Ctx.Root 'aizu: no saki.txt (or bad form): no key for ichi: not sent'; return $false }
    $key = Aizu-FromHex (Aizu-Derive $sakiI 'aizu1-kagi-ichi')
  } else {
    $key = Aizu-FromHex (Aizu-ReadOne (Join-Path $kdir ('aizu-kagi-' + $who + '.txt')))
  }
  if ($null -eq $key) { Dodai-Log $Ctx.Root ('aizu: no key for ' + $who + ': not sent'); return $false }
  # w1092: same line as Dodai-Send: after 210 s of the round nothing more goes out (the task is cut at 240 s)
  if ($script:RoundSw -and (Dodai-ElapsedMs) -gt 210000) { Dodai-Log $Ctx.Root ('aizu: not sent, round over 210 s: ' + $kind); return $false }
  $rb = New-Object byte[] 8
  (New-Object System.Security.Cryptography.RNGCryptoServiceProvider).GetBytes($rb)
  $nonce = Aizu-Hex $rb
  $ep = [string]$Ctx.NowEpoch
  $line = 'aizu1 ' + $kind + ' ' + $ep + ' ' + $nonce + ' ' + (Aizu-Sign $key ('aizu1|' + $kind + '|' + $ep + '|' + $nonce))
  if ($Ctx.Fake) {
    if (-not $Ctx.NetOk) { return $false }
    $j = '{"id":"f' + $nonce + '","time":' + $ep + ',"event":"message","topic":"fake","message":"' + $line + '"}' + "`n"
    [IO.File]::AppendAllText((Join-Path $Ctx.FakeDir 'aizu-feed.jsonl'), $j, (New-Object System.Text.UTF8Encoding($false)))
    Dodai-Log $Ctx.Root ('aizu: fake sent ' + $kind)
    return $true
  }
  if (-not $Ctx.NetOk) { return $false }
  if ($who -eq 'ichi') { $topic = 'aizu1-' + (Aizu-Derive $sakiI 'aizu1-saki-ichi').Substring(0, 24) }
  else { $topic = Aizu-ReadOne (Join-Path $Ctx.Root 'aizu-saki.txt') }
  if ($topic -notmatch '^[A-Za-z0-9_-]{8,64}$') {
    if ($who -eq 'ichi') { Dodai-Log $Ctx.Root 'aizu: topic for ichi (made from saki.txt) bad form: not sent' }
    else { Dodai-Log $Ctx.Root 'aizu: no aizu-saki.txt (or bad form): not sent' }
    return $false
  }
  $json = '{"topic":"' + $topic + '","message":"' + $line + '","priority":1}'
  $r = Dodai-Http 'https://ntfy.sh/' 'POST' ((New-Object System.Text.UTF8Encoding($false)).GetBytes($json)) 'application/json; charset=utf-8' 15000
  Dodai-Log $Ctx.Root ('aizu: send ' + $r.code + ' ' + $kind)
  return [bool]$r.ok
}
function Aizu-Num($d, [string]$k) {
  try { if ($d -and $d.ContainsKey($k) -and $null -ne $d[$k]) { return [double]$d[$k] } } catch {}
  return $null
}

function Invoke-Role_aizu {
  param($Ctx)
  $out = @()
  try {
    if (-not $Ctx.NetOk) { return ,$out }
    $now = $Ctx.Now
    if ($now.Hour -eq 4 -and $now.Minute -ge 30 -and $now.Minute -lt 45) { return ,$out }
    $stF = Join-Path $Ctx.State 'aizu.txt'
    $st = Dodai-ReadKv $stF
    $NE = [long]$Ctx.NowEpoch
    $LINE = 2      # lower line of helpers when state.json does not give one (field shitaSen)
    $HONSU_OKOSHI = 2400   # w1108: helpers under the line this long (s) = ask that machine to open its window again
    $want = @()

    # ---- first machine: state.json on main (pushed by inbox-watch at least every aliveSec)
    $s = & $Ctx.FromJson (& $Ctx.GetPublic 'kfsr148-art/koushu-state' 'main' 'state.json')
    $at = Aizu-Num $s 'at'
    # w1113 tashi20: the first machine restarts at 04:30 and can be still for about 40 min; 04:30-05:20 the
    # first machine part says nothing; 04:45-05:20 drops ichiLow (04:30-04:45 the role does nothing), so counting starts again after 05:20 (the second machine part is not changed).
    $ichiQuiet = (($now.Hour -eq 4 -and $now.Minute -ge 30) -or ($now.Hour -eq 5 -and $now.Minute -lt 20))
    if ($ichiQuiet) { $st.Remove('ichiLow') }
    elseif ($null -ne $at) {
      $alive = Aizu-Num $s 'aliveSec'; if ($null -eq $alive) { $alive = 1080 }
      $fresh = (($NE - [long]$at) -le ([long]$alive + 600))
      $working = ([string]$s['stat'] -eq ([regex]::Unescape('\u4f5c\u696d\u4e2d')))   # "sagyouchuu"
      if ($fresh) {
        # stuck window
        $evAt = Aizu-Num $s 'evAt'
        $stuck = ($working -and $null -ne $evAt -and ($NE - [long]$evAt) -ge 1200)
        if ($stuck) {
          # w1092 (3rd check): "two rounds IN A ROW": the count goes on only when the round before (5 min apart,
          #   up to 7 min) also saw it; a gap (rounds rested, could not read) starts the count again at 1.
          $prev = 0L; if ($st['ichiStuckAt'] -match '^[0-9]+$') { $prev = [long]$st['ichiStuckAt'] }
          if ($prev -gt 0 -and ($NE - $prev) -le 420 -and $st['ichiStuckN'] -match '^[0-9]+$') { $st['ichiStuckN'] = [string]([int]$st['ichiStuckN'] + 1) } else { $st['ichiStuckN'] = '1' }
          $st['ichiStuckAt'] = [string]$NE
          if ([int]$st['ichiStuckN'] -ge 2) { $want += 'ichi-okoshi' }
        } else { $st.Remove('ichiStuck'); $st.Remove('ichiStuckN'); $st.Remove('ichiStuckAt') }
        # too few helpers
        # w1092 (2nd check): ONLY foot.floor {floor, run, m} (the same numbers as the first machine's
        #   "node heiretsu-check.js --floor", put in by foot-stats.js). Without it: "do not know" = no ichi-tarinai
        #   (steps.hataraki is [] on the real state.json while helpers run, so it would cry wolf every 30 min).
        $n = 0; $sen = 0; $ready = 0; $haveFloor = $false
        $fl = $null; try { if ($s['foot'] -and $s['foot'].ContainsKey('floor')) { $fl = $s['foot']['floor'] } } catch { $fl = $null }
        $flF = Aizu-Num $fl 'floor'; $flR = Aizu-Num $fl 'run'; $flM = Aizu-Num $fl 'm'
        if ($null -ne $flF -and $null -ne $flR -and $null -ne $flM) { $sen = $flF; $n = $flR; $ready = $flM; $haveFloor = $true }
        $low = ($haveFloor -and $working -and $n -lt $sen -and $ready -gt 0)
        if ($low) {
          $bEnd = $now.Date.AddMinutes(320); if ($now -ge $bEnd -and $st['ichiLow'] -match '^[0-9]+$' -and [long]$st['ichiLow'] -lt ($NE - [long]($now - $bEnd).TotalSeconds)) { $st.Remove('ichiLow') }   # tashi20: an ichiLow from before today's 05:20 (band rounds all fell at 106 / catch) is not kept
          if (-not $st.ContainsKey('ichiLow')) { $st['ichiLow'] = [string]$NE }
          if (($NE - [long]$st['ichiLow']) -ge 600) { $want += 'ichi-tarinai' }
          # w1108 (set 3): still under the line 40 min on (30 min after the inbox line could have helped) = the
          #   window itself is asked to open again (ichi-okoshi; the receiver keeps its own brakes)
          if (($NE - [long]$st['ichiLow']) -ge $HONSU_OKOSHI -and -not ($want -contains 'ichi-okoshi')) { $want += 'ichi-okoshi' }
        } else { $st.Remove('ichiLow') }
      }
    } else { Dodai-Log $Ctx.Root 'aizu: state.json not read (nothing counted)' }

    # ---- second machine: iki/iki.json on nidaime (every 10 min)
    $iki = & $Ctx.FromJson (& $Ctx.GetPublic 'kfsr148-art/koushu-state' 'nidaime' 'iki/iki.json')
    $t = $null
    try { if ($iki -and $iki['t']) { $t = [DateTime]::ParseExact(([string]$iki['t']).Substring(0, 19), 'yyyy-MM-ddTHH:mm:ss', [Globalization.CultureInfo]::InvariantCulture) } } catch { $t = $null }
    if ($t) {
      $e0 = New-Object DateTime 1970, 1, 1, 0, 0, 0, ([DateTimeKind]::Utc)
      $tE = [long](($t.AddHours(-9) - $e0).TotalSeconds)
      if (($NE - $tE) -le 1500) {
        # w1092 (2nd check): loop_window is false by default in nidaime-iki.ps1, and a failed look leaves
        #   null_why.loop. So: null_why.loop present = do not know (nothing counted, nothing reset). A window that
        #   is NOT there is never a ni-okoshi (te-hiraku does nothing without a window): it is told to the phone
        #   (an item for Dodai-Deliver). ni-okoshi = the window is there, busy, and its conversation still 20 min.
        $loopWhy = $false; try { if ($iki['null_why'] -and $iki['null_why'].ContainsKey('loop')) { $loopWhy = $true } } catch { $loopWhy = $false }
        if (-not $loopWhy) {
          $noWin = $false; try { if ($iki.ContainsKey('loop_window') -and $iki['loop_window'] -eq $false) { $noWin = $true } } catch {}
          if ($noWin) {
            if (-not $st.ContainsKey('niNoWin')) { $st['niNoWin'] = [string]$NE }
            if (($NE - [long]$st['niNoWin']) -ge 1200) {
              # "nidaime no mado ga mitsukaranai (N fun). okoshinaoshi wa shinai (mado ga nai to hirakinaosenai)"
              $mins = [int](($NE - [long]$st['niNoWin']) / 60)
              $txt = [regex]::Unescape('\u4e8c\u4ee3\u76ee\u306e\u9ed2\u3044\u7a93\u304c\u898b\u3064\u304b\u3089\u306a\u3044\uff08') + $mins + [regex]::Unescape(' \u5206\uff09\u3002\u4e09\u4ee3\u76ee\u304b\u3089\u306f\u8d77\u3053\u3057\u76f4\u3055\u306a\u3044')
              $out += ,@{ Key = 'aizu.ni.nowin'; Kind = 'aizu'; Text = $txt; Detail = 'loop_window false' }
            }
          } else { $st.Remove('niNoWin') }
          $wa = Aizu-Num $iki 'win_at'
          $frozen = $false
          try { if (-not $noWin -and $iki.ContainsKey('win_busy') -and $iki['win_busy'] -eq $true -and $null -ne $wa -and ($tE - [long]$wa) -ge 1200) { $frozen = $true } } catch {}
          if ($frozen) {
            if (-not $st.ContainsKey('niBad')) { $st['niBad'] = [string]$NE }
            if (($NE - [long]$st['niBad']) -ge 1200) { $want += 'ni-okoshi' }
          } else { $st.Remove('niBad') }
          # w1108 (set 3): helpers under the line on the second machine: iki.json "floor" {floor, run, m} (the same
          #   shape as the first machine's foot.floor). nidaime-iki.ps1 does not write it yet: no field = do not
          #   know = nothing. Window there + under the line + startable > 0, held 40 min = ni-okoshi.
          #   (PowerShell names are not case-sensitive: the dictionary and the numbers have different names)
          $niFl = $null; try { if ($iki.ContainsKey('floor') -and $iki['floor'] -is [Collections.IDictionary]) { $niFl = $iki['floor'] } } catch { $niFl = $null }
          $niSen = Aizu-Num $niFl 'floor'; $niRun = Aizu-Num $niFl 'run'; $niM = Aizu-Num $niFl 'm'
          $niLow = (-not $noWin -and $null -ne $niSen -and $null -ne $niRun -and $null -ne $niM -and $niRun -lt $niSen -and $niM -gt 0)
          if ($niLow) {
            if (-not $st.ContainsKey('niLow')) { $st['niLow'] = [string]$NE }
            if (($NE - [long]$st['niLow']) -ge $HONSU_OKOSHI -and -not ($want -contains 'ni-okoshi')) { $want += 'ni-okoshi' }
          } else { $st.Remove('niLow') }
        }
      }
    } else { Dodai-Log $Ctx.Root 'aizu: iki.json not read (nothing counted)' }

    foreach ($k in $want) {
      $last = 0L; if ($st['sent.' + $k] -match '^[0-9]+$') { $last = [long]$st['sent.' + $k] }
      if ($last -gt 0 -and ($NE - $last) -lt 1800) { continue }
      if (Aizu-Send $Ctx $k) { $st['sent.' + $k] = [string]$NE }
    }
    Dodai-WriteKv $stF $st
  } catch {
    Dodai-Log $Ctx.Root ('aizu fell inside: ' + $_.Exception.Message)
  }
  return ,$out
}
