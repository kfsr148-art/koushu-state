# roles\hen.ps1 -- w1043 role "hen" (something is odd, but not a full stop).
# Third machine (Windows 7 SP1, PowerShell 2.0, .NET 3.5). No claude. Reads public places only.
# ASCII only. Japanese words are written as \uXXXX inside regex, and the lines shown to people
# come from $Ctx.Texts (texts.txt). Keys used: see test\hen\texts-hen.txt.
#
# What it notices (each one returns the same Key for as long as the same episode lasts;
# the base sends a Key once and says "modori" when it is gone):
#   1 nidaime-ochi   : second machine results (koushu-state branch nidaime, kekka/<name>) failed:
#                      newest 2 in a row start with "ochita", or 3 of the newest 6.
#   2 nidaime-kaeri  : a paper waits (shigoto/<name> with no kekka/<same name>) and no new kekka
#                      commit for 60 min or more. Only while nidaime iki/iki.json cannot be read:
#                      once that beat exists, the tomari role owns this (no double ring).
#   3 ichidai-kumo   : first machine state.json "warn" says a cloud run is not ending
#                      ("kumo no hashiri ... N fun tatte mo"), and it is still there 60 min after
#                      the run began (begin = first seen - N min). Only while state.json is fresh
#                      (evAt within 15 min); a stale state.json is the "tomari" role's business.
#   4 ichidai-dan    : first machine state.json "sNow" (the step, without the [hand ...] tail)
#                      unchanged for 180 min while evAt is fresh.
#   5 doudou         : the same step name that holds "uradori" or "tashikame" handed to hands
#                      6 or more distinct times within 3 hours (a fix / check loop).
#   6 kumo-mihari    : cloud watch workflow stall-ring.yml: newest run older than 10.5 hours (3 days: 237-569 min apart)
#                      (episode Key per newest run), and once: the runs come far less often
#                      than the cron (median gap > 4 x cron).
# Numbers were set against the records of 2026-12-22..24 (see test\hen\atete.md).

function Invoke-Role_hen { param($Ctx)
  $out = @()
  try {
    if (-not $Ctx.NetOk) { return }
    $sw = [Diagnostics.Stopwatch]::StartNew()
    $now = $Ctx.Now
    $st = Hen-LoadState $Ctx
    $nowS = Hen-ToEpoch $now

    # Cheapest first (one read each), the second machine (most reads) last, so a slow round loses the
    # least. How long each part took (ms, from the role's start) and what was skipped stays in the role's
    # own memory (last round only). The base allows 20 s a role.
    # $dk: the parts this round could decide (ochi kaeri kumo dan doudou kumoochi mabara). A part not
    # decided (could not read, skipped for time, state.json old) gives back its last items that the base
    # has rung (kane.txt), unchanged, so the base does not let them go after 3 quiet rounds and ring again.
    $dk = @{}
    # ---- 3, 4, 5 : first machine state.json ----
    try { $out += @(Hen-Ichidai $Ctx $st $now $nowS $dk) } catch { $st['err_ichidai'] = (([string]$_.Exception.Message) -replace '[\r\n\t]', ' ') }
    $st['ms_ichidai'] = [string]$sw.ElapsedMilliseconds
    # ---- 6 : cloud watch ----
    try { if ($sw.Elapsed.TotalSeconds -lt 14) { $out += @(Hen-Kumo $Ctx $st $now $nowS $dk) } else { $st['skip_kumo'] = [string]$nowS } } catch { $st['err_kumo'] = (([string]$_.Exception.Message) -replace '[\r\n\t]', ' ') }
    $st['ms_kumo'] = [string]$sw.ElapsedMilliseconds
    # ---- 1, 2 : second machine ----
    try { if ($sw.Elapsed.TotalSeconds -lt 14) { $out += @(Hen-Nidaime $Ctx $st $now $nowS $sw $dk) } else { $st['skip_nidaime'] = [string]$nowS } } catch { $st['err_nidaime'] = (([string]$_.Exception.Message) -replace '[\r\n\t]', ' ') }
    $st['ms_nidaime'] = [string]$sw.ElapsedMilliseconds

    try { $out = @(Hen-Kept $Ctx $st $dk $out) } catch { $st['err_kept'] = (([string]$_.Exception.Message) -replace '[\r\n\t]', ' ') }
    $st['dk'] = (@($dk.Keys | Sort-Object) -join ' ')
    Hen-SaveState $Ctx $st
  } catch { }
  $clean = @()
  foreach ($o in $out) { if ($o -is [hashtable] -and $o.Key) { $clean += ,$o } }
  return $clean
}

# ---------- small helpers ----------
function Hen-T { param($Ctx, $name, $fallback, $a0, $a1, $a2)
  $s = $null
  try { if ($Ctx.Texts -and $Ctx.Texts.ContainsKey($name)) { $s = [string]$Ctx.Texts[$name] } } catch { }
  if (-not $s) { $s = $fallback }
  try { return [string]::Format($s, $a0, $a1, $a2) } catch { return $s }
}
function Hen-Item { param($key, $text, $detail)
  return @{ Key = $key; Kind = 'hen'; Text = $text; Detail = $detail }
}
function Hen-ToEpoch { param($d)
  $e = New-Object DateTime 1970, 1, 1, 0, 0, 0
  # Now is Japan time; epoch seconds are UTC
  return [long](($d.AddHours(-9) - $e).TotalSeconds)
}
function Hen-FromEpoch { param([long]$s)
  $e = New-Object DateTime 1970, 1, 1, 0, 0, 0
  return $e.AddSeconds($s).AddHours(9)
}
function Hen-IsoToEpoch { param($s)
  # "2026-12-24T03:44:32Z" (UTC) -> epoch seconds; also accepts [DateTime] (taken as Japan time)
  if ($s -is [DateTime]) { return Hen-ToEpoch $s }
  $str = [string]$s
  $m = [regex]::Match($str, '^(\d{4})-(\d\d)-(\d\d)[T ](\d\d):(\d\d):(\d\d)')
  if (-not $m.Success) { return 0 }
  $d = New-Object DateTime ([int]$m.Groups[1].Value), ([int]$m.Groups[2].Value), ([int]$m.Groups[3].Value), ([int]$m.Groups[4].Value), ([int]$m.Groups[5].Value), ([int]$m.Groups[6].Value)
  $e = New-Object DateTime 1970, 1, 1, 0, 0, 0
  $sec = [long](($d - $e).TotalSeconds)
  if ($str -match '\+09:?00$') { $sec -= 32400 }
  return $sec
}
function Hen-Hash { param($s)
  $md5 = [Security.Cryptography.MD5]::Create()
  $b = $md5.ComputeHash([Text.Encoding]::UTF8.GetBytes([string]$s))
  $h = ''
  for ($i = 0; $i -lt 6; $i++) { $h += $b[$i].ToString('x2') }
  return $h
}
function Hen-Get { param($d, $k)
  try { if ($null -ne $d -and $d.ContainsKey($k)) { return $d[$k] } } catch { }
  return $null
}
function Hen-Dom { param([string]$key)
  foreach ($p in @(@('hen-nidaime-ochi:', 'ochi'), @('hen-nidaime-kaeri:', 'kaeri'), @('hen-ichidai-kumo:', 'kumo'),
                   @('hen-ichidai-dan:', 'dan'), @('hen-doudou:', 'doudou'), @('hen-kumo-ochi:', 'kumoochi'), @('hen-kumo-mabara:', 'mabara'))) {
    if ($key.StartsWith($p[0])) { return $p[1] }
  }
  return ''
}
function Hen-KaneKeys { param($Ctx)
  # Keys the base has rung and not let go yet (state\dodai\kane.txt "key=kind<TAB>epoch"), read only
  $h = @{}
  try {
    $dd = [string]$Ctx.DodaiState
    if ($dd) {
      $f = Join-Path $dd 'kane.txt'
      if (Test-Path -LiteralPath $f) {
        foreach ($ln in [IO.File]::ReadAllLines($f, (New-Object Text.UTF8Encoding $false))) {
          $t = $ln.TrimStart([char]0xFEFF); $i = $t.IndexOf('=')
          if ($i -gt 0) { $h[$t.Substring(0, $i).Trim()] = 1 }
        }
      }
    }
  } catch { }
  return $h
}
function Hen-Kept { param($Ctx, $st, $dk, $out)
  # kept|<Key> = <part><TAB><Text><TAB><Detail>: the items of each part from the last round that decided it
  $res = @(); $have = @{}
  foreach ($o in $out) { if ($o -is [hashtable] -and $o.Key) { $res += ,$o; $have[[string]$o.Key] = 1 } }
  $kane = $null
  foreach ($d in @('ochi', 'kaeri', 'kumo', 'dan', 'doudou', 'kumoochi', 'mabara')) {
    if ($dk.ContainsKey($d)) {
      # the new kept is made in full first, then swapped in (an exception while making it leaves the old one)
      $nk = @{}
      foreach ($o in $res) {
        if ((Hen-Dom ([string]$o.Key)) -eq $d) {
          $nk['kept|' + $o.Key] = $d + "`t" + (([string]$o.Text) -replace '[\t\r\n]+', ' ') + "`t" + (([string]$o.Detail) -replace '[\t\r\n]+', ' ')
        }
      }
      foreach ($k in @($st.Keys)) { if ($k.StartsWith('kept|') -and ([string]$st[$k]).Split("`t")[0] -eq $d) { $st.Remove($k) } }
      foreach ($k in @($nk.Keys)) { $st[$k] = $nk[$k] }
    } else {
      if ($null -eq $kane) { $kane = Hen-KaneKeys $Ctx }
      foreach ($k in @($st.Keys)) {
        if (-not $k.StartsWith('kept|')) { continue }
        $v = ([string]$st[$k]).Split("`t")
        if ($v.Length -lt 3 -or $v[0] -ne $d) { continue }
        $key = $k.Substring(5)
        if ($have.ContainsKey($key)) { continue }
        if (-not $kane.ContainsKey(($key -replace '[=\r\n\t]', '_'))) { continue }
        $res += ,(Hen-Item $key $v[1] $v[2]); $have[$key] = 1
      }
    }
  }
  return $res
}
function Hen-PubStatus { param($Ctx, $repo, $branch, $path)
  # @{ Code; Body }: 200 read / 404 not there / 0 or 5xx do not know. Without GetPublicStatus (older base),
  # GetPublic: text = 200, $null = 404 (the old reading).
  if ($Ctx.GetPublicStatus) {
    $r = & $Ctx.GetPublicStatus $repo $branch $path
    if ($null -ne $r) { return @{ Code = [int]$r.Code; Body = $r.Body } }
    return @{ Code = 0; Body = $null }
  }
  $t = & $Ctx.GetPublic $repo $branch $path
  if ($null -ne $t) { return @{ Code = 200; Body = $t } }
  return @{ Code = 404; Body = $null }
}
function Hen-JsonFailed { param($Ctx)
  # the base sets $Ctx.Flags.JsonFail on every FromJson call ($true only when the text could not be read)
  try { if ($Ctx.Flags -and $Ctx.Flags.JsonFail) { return $true } } catch { }
  return $false
}
function Hen-HM { param([long]$s) return (Hen-FromEpoch $s).ToString('MM-dd HH:mm') }

# ---------- own memory (state\hen\hen-state.txt, "key<TAB>value" lines, UTF-8 no BOM) ----------
function Hen-LoadState { param($Ctx)
  $st = @{}
  try {
    $p = Join-Path $Ctx.State 'hen-state.txt'
    if (Test-Path -LiteralPath $p) {
      foreach ($line in [IO.File]::ReadAllLines($p, (New-Object Text.UTF8Encoding $false))) {
        $i = $line.IndexOf("`t")
        if ($i -gt 0) { $st[$line.Substring(0, $i)] = $line.Substring($i + 1) }
      }
    }
  } catch { }
  return $st
}
function Hen-SaveState { param($Ctx, $st)
  try {
    $lines = @()
    foreach ($k in @($st.Keys | Sort-Object)) { $lines += ($k + "`t" + [string]$st[$k]) }
    $p = Join-Path $Ctx.State 'hen-state.txt'
    [IO.File]::WriteAllLines($p, [string[]]$lines, (New-Object Text.UTF8Encoding $false))
  } catch { }
}

# ---------- api.github.com read (no key). $Ctx.GetApi is used when the base gives one ----------
function Hen-Api { param($Ctx, $path)
  try {
    # the round's role line (base Dodai-NetCap): past it nothing is read ("do not know"); before it the read
    # never takes longer than the time left
    $to = 15000
    if (Get-Command Dodai-NetCap -CommandType Function -ErrorAction SilentlyContinue) { $to = Dodai-NetCap 15000 }
    if ($to -le 0) { return $null }
    if ($Ctx.Fake -and -not $Ctx.GetApi) {
      $fd = $Ctx.FakeDir; if (-not $fd) { $fd = Join-Path $Ctx.Root 'fake' }
      $f = Join-Path (Join-Path $fd 'api') (($path -replace '[/?&=]', '_') + '.json')
      if (Test-Path -LiteralPath $f) { return [IO.File]::ReadAllText($f, [Text.Encoding]::UTF8) }
      return $null
    }
    # every ask goes through the base's shared hour budget (55 an hour, no key; a 304 counts too).
    # $false = over the budget: do not ask.
    if ($Ctx.ApiTake) { if (-not (& $Ctx.ApiTake)) { return $null } }
    if ($Ctx.GetApi) { return (& $Ctx.GetApi $path) }
    [Net.ServicePointManager]::SecurityProtocol = 3072
    $rq = [Net.HttpWebRequest]::Create('https://api.github.com/' + $path)
    $rq.Timeout = $to; $rq.ReadWriteTimeout = $to
    $rq.UserAgent = 'sandaime-mihari'
    $rq.Accept = 'application/vnd.github+json'
    $rs = $rq.GetResponse()
    try {
      $rd = New-Object IO.StreamReader($rs.GetResponseStream(), [Text.Encoding]::UTF8)
      return $rd.ReadToEnd()
    } finally { $rs.Close() }
  } catch { return $null }
}

# ---------- 1, 2 : second machine ----------
function Hen-Rx { param($n)
  switch ($n) {
    'ochita'  { return '^\u843D\u3061\u305F\s*([:\uFF1A(\uFF08]|$)' }   # "ochita" at line head, then : or ( or end
    'kumo'    { return '\u96F2\u306E\u8D70\u308A[^\uFF08]*?(\d+)\u5206\u305F\u3063\u3066\u3082[^\uFF08]*\uFF08([^\u30FB\uFF08\uFF09]+)\u30FB' }
    'hand'    { return '^(.*?)\u3014\u624B\uFF1A([0-9A-Za-z_-]+)(.*?)\u3015' }
    'watashi' { return '\u30FB\u6E21\u3057\s*([0-9-]+ [0-9:]+)' }
    'okiru'   { return '\u8D77\u304D\u308B\u523B[^\uFF08]*\uFF08([^\u30FB\uFF08\uFF09]+)\u30FB' }   # "okiru koku ... (mark"
    'loop'    { return '\u88CF\u53D6\u308A|\u78BA\u304B\u3081' }
  }
}

# The parts this function decides are gathered in its own $dk and given to the round only when it returns:
# an exception in a later part (caught by the role) then leaves every part of this function undecided,
# so kept gives back their rung items instead of a decided part with no item.
function Hen-Nidaime { param($Ctx, $st, $now, [long]$nowS, $sw, $dk)
  $ldk = @{}
  $r = @(Hen-NidaimeIn $Ctx $st $now $nowS $sw $ldk)
  foreach ($k in @($ldk.Keys)) { $dk[$k] = 1 }
  return $r
}
function Hen-NidaimeIn { param($Ctx, $st, $now, [long]$nowS, $sw, $dk)
  $res = @()
  # GetCommits returns a plain (unrolled) array: one commit = one hashtable, none = nothing. Always wrap.
  $commits = @(& $Ctx.GetCommits 'kfsr148-art/koushu-state' 'nidaime' 40)
  # not read = do not know (ochi and kaeri stay undecided this round)
  $cf = $false; try { if ($Ctx.Flags -and $Ctx.Flags.CommitsFail) { $cf = $true } } catch { }
  if ($commits.Count -eq 0 -or $cf) { return }
  # kekka commits, newest first, one per name
  $seen = @{}; $kk = @()
  $rows = @()
  foreach ($c in $commits) {
    $msg = [string](Hen-Get $c 'msg'); if (-not $msg) { try { $msg = [string]$c.msg } catch { } }
    $at = Hen-Get $c 'at'; if ($null -eq $at) { try { $at = $c.at } catch { } }
    $rows += ,@{ msg = $msg; at = (Hen-IsoToEpoch $at) }
  }
  $rows = @($rows | Sort-Object { $_.at } -Descending)
  # newest commit time per kekka "token": a result can be written again later under a shorter or
  # longer message ("kekka 0005-ireru2: toki naoshi", "kekka 0019e: ...", "kekka 0013 tsuiki").
  # The token is the name up to ".md", a space or a colon; it stands for kekka/<token>.md and kekka/<token>-*.md.
  $rw = @{}
  foreach ($r in $rows) {
    $m = [regex]::Match($r.msg, '^kekka:?\s+([0-9A-Za-z][0-9A-Za-z_-]*)')
    if ($m.Success) { $tk = $m.Groups[1].Value; if (-not $rw.ContainsKey($tk) -or $r.at -gt [long]$rw[$tk]) { $rw[$tk] = $r.at } }
  }
  $lastK = 0
  foreach ($r in $rows) {
    $m = [regex]::Match($r.msg, '^kekka:?\s+([0-9A-Za-z._-]+\.md)')
    if (-not $m.Success) { continue }
    if ($lastK -eq 0) { $lastK = $r.at }
    $n = $m.Groups[1].Value
    if ($seen.ContainsKey($n)) { continue }
    $seen[$n] = 1; $kk += ,@{ name = $n; at = $r.at }
    if ($kk.Count -ge 6) { break }
  }

  # 1 ochita
  # a result's verdict is kept (kk_<name>@<time of its newest commit> = 1 failed / 0 not), so a kekka
  # file is read once, and read again when it was written again (a new commit time = a new key)
  $fails = @(); $run = 0; $runOpen = $true; $whole = $true; $keepKk = @{}
  foreach ($k in $kk) {
    $base = $k.name -replace '\.md$', ''
    $wt = [long]$k.at
    foreach ($tk in @($rw.Keys)) {
      if (($base -eq $tk -or $base.StartsWith($tk + '-')) -and [long]$rw[$tk] -gt $wt) { $wt = [long]$rw[$tk] }
    }
    $kn = 'kk_' + $k.name + '@' + $wt
    $keepKk[$kn] = 1
    if ($st[$kn] -eq '1' -or $st[$kn] -eq '0') { $f = ($st[$kn] -eq '1') }
    else {
      if ($sw.Elapsed.TotalSeconds -gt 17) { $whole = $false; break }
      # 404 = the file was taken away: not a result, pass over it (it must not keep the round undecided);
      # 0 or 5xx = do not know this round
      $ps = Hen-PubStatus $Ctx 'kfsr148-art/koushu-state' 'nidaime' ('kekka/' + $k.name)
      if ($ps.Code -eq 404) { continue }
      if ($ps.Code -ne 200 -or $null -eq $ps.Body) { $whole = $false; break }
      $f = [regex]::IsMatch([string]$ps.Body, (Hen-Rx 'ochita'), 'Multiline')
      if ($f) { $st[$kn] = '1' } else { $st[$kn] = '0' }
    }
    if ($f) { $fails += ,$k; if ($runOpen) { $run++ } } else { $runOpen = $false }
  }
  foreach ($x in @($st.Keys)) { if ($x -like 'kk_*' -and -not $keepKk.ContainsKey($x)) { $st.Remove($x) } }
  if (-not $whole) {
    # could not read them all this round: undecided (Hen-Kept gives back the rung item unchanged)
  } elseif ($run -ge 2 -or $fails.Count -ge 3) {
    if (-not $st['ochi_ep']) { $st['ochi_ep'] = $fails[$fails.Count - 1].name }   # oldest counted fail names the episode
    $names = (@($fails | ForEach-Object { $_.name -replace '\.md$', '' }) -join ' ')
    $res += ,(Hen-Item ('hen-nidaime-ochi:' + $st['ochi_ep']) (Hen-T $Ctx 'hen_nidaime_ochi' 'hen: nidaime results failed {0} of last {1}' $fails.Count $kk.Count) ('koushu-state nidaime kekka/ : ' + $names))
    $dk['ochi'] = 1                                   # decided only once the item is made
  } else { $st.Remove('ochi_ep'); $dk['ochi'] = 1 }

  # 2 no result while a paper waits (list only when the gap is long: 2 api reads)
  # No kekka in the newest 40 commits: that is known too (not "do not know"): the bound is the oldest of
  # those commits (no result since at least then); iki.json and the waiting papers decide as usual.
  $noK = $false
  if ($lastK -le 0) { foreach ($r in $rows) { if ($r.at -gt 0 -and ($lastK -le 0 -or $r.at -lt $lastK)) { $lastK = $r.at } }; $noK = $true }
  $gapMin = 0; if ($lastK -gt 0) { $gapMin = [int](($nowS - $lastK) / 60) }
  # When the second machine's beat (iki/iki.json) can be read, its liveness and "same paper 90 min /
  # work waiting 30 min" belong to the tomari role: hen stays quiet here so the two never ring together.
  #   iki.json 200 = tomari's / 404 = hen's / 0 or 5xx = do not know (kaeri_ep stays, undecided).
  #   A round with too little time left is undecided too (kaeri_ep is not dropped).
  if ($lastK -le 0) { return $res }                  # no commit times at all: do not know
  # with no kekka in the 40 commits and those commits all within 60 min, nothing is known about the gap:
  # undecided (kaeri_ep stays)
  if ($gapMin -lt 60) { if ($noK) { return $res }; $st.Remove('kaeri_ep'); $dk['kaeri'] = 1; return $res }
  $iki = Hen-PubStatus $Ctx 'kfsr148-art/koushu-state' 'nidaime' 'iki/iki.json'
  if ($iki.Code -eq 200) { $st.Remove('kaeri_ep'); $dk['kaeri'] = 1 }
  elseif ($iki.Code -eq 404 -and $sw.Elapsed.TotalSeconds -lt 15) {
    $wait = Hen-NidaimeWaiting $Ctx
    if ($wait.ok -and $wait.names.Count -gt 0) {
      if (-not $st['kaeri_ep']) { $st['kaeri_ep'] = [string]$lastK }
      $lk = 'last kekka '; if ($noK) { $lk = 'no kekka in the newest 40 commits, since at least ' }
      $res += ,(Hen-Item ('hen-nidaime-kaeri:' + $st['kaeri_ep']) (Hen-T $Ctx 'hen_nidaime_kaeri' 'hen: nidaime no result for {0} min, {1} papers wait' $gapMin $wait.names.Count (Hen-HM $lastK)) ('koushu-state nidaime shigoto/ kekka/ : ' + $lk + (Hen-HM $lastK) + ' ; waiting ' + ((@($wait.names) | Select-Object -First 3) -join ' ')))
      $dk['kaeri'] = 1
    } elseif ($wait.ok) { $st.Remove('kaeri_ep'); $dk['kaeri'] = 1 }
  }
  return $res
}
function Hen-NidaimeWaiting { param($Ctx)
  $a = Hen-Api $Ctx 'repos/kfsr148-art/koushu-state/contents/shigoto?ref=nidaime'
  $b = Hen-Api $Ctx 'repos/kfsr148-art/koushu-state/contents/kekka?ref=nidaime'
  if ($null -eq $a -or $null -eq $b) { return @{ ok = $false; names = @() } }
  # a list that could not be read as JSON is "do not know" (not "no paper waits"): ok = $false keeps kaeri_ep
  $pa = & $Ctx.FromJson $a
  if ((Hen-JsonFailed $Ctx) -or $null -eq $pa) { return @{ ok = $false; names = @() } }
  $pb = & $Ctx.FromJson $b
  if ((Hen-JsonFailed $Ctx) -or $null -eq $pb) { return @{ ok = $false; names = @() } }
  $have = @{}
  foreach ($x in @($pb)) { $n = Hen-Get $x 'name'; if ($n) { $have[[string]$n] = 1 } }
  $w = @()
  foreach ($x in @($pa)) { $n = [string](Hen-Get $x 'name'); if ($n -like '*.md' -and -not $have.ContainsKey($n)) { $w += $n } }
  return @{ ok = $true; names = @($w | Sort-Object) }
}

# ---------- 3, 4, 5 : first machine (koushu-state main state.json) ----------

function Hen-Ichidai { param($Ctx, $st, $now, [long]$nowS, $dk)
  $res = @()
  # not read, not JSON, or old (a still first machine is the tomari role's): undecided this round
  $txt = & $Ctx.GetPublic 'kfsr148-art/koushu-state' 'main' 'state.json'
  if ($null -eq $txt) { return }
  $j = & $Ctx.FromJson $txt
  if ((Hen-JsonFailed $Ctx) -or $null -eq $j) { return }
  $evAt = [long](Hen-Get $j 'evAt')
  $fresh = ($evAt -gt 0) -and (($nowS - $evAt) -lt 900)
  if (-not $fresh) { return }
  $warn = [string](Hen-Get $j 'warn')
  $sNow = [string](Hen-Get $j 'sNow')
  $subj = [string](Hen-Get $j 'subj')

  # 3 cloud run not ending
  $marks = @{}
  # sightings: "kumo no hashiri ga N fun tatte mo owaranai (mark ..." gives the begin (now - N min);
  # "okiru koku X wo sugita (mark ..." only says the same wait is still there (no begin from it).
  $sight = @()
  foreach ($m in [regex]::Matches($warn, (Hen-Rx 'kumo'))) { $sight += ,@{ mark = $m.Groups[2].Value.Trim(); mins = [int]$m.Groups[1].Value } }
  foreach ($m in [regex]::Matches($warn, (Hen-Rx 'okiru'))) { $sight += ,@{ mark = $m.Groups[1].Value.Trim(); mins = -1 } }
  foreach ($s in $sight) {
    $mark = $s.mark
    $hk = 'kumo_' + (Hen-Hash $mark)
    $old = [long]0; if ($st[$hk]) { $old = [long]$st[$hk] }
    if ($s.mins -ge 0) {
      $begin = $nowS - 60 * $s.mins
      if ($old -eq 0 -or $begin -lt $old) { $st[$hk] = [string]$begin; $old = $begin }
    }
    if ($old -eq 0) { continue }          # an "okiru koku" sighting with no begin known yet
    $st[$hk + '_seen'] = [string]$nowS
    if ($marks.ContainsKey($hk)) { continue }
    $marks[$hk] = 1
    $age = [int](($nowS - $old) / 60)
    # 60 min: over the 3 days the waits that ended by themselves lasted 50, 52 and 59 min; the two that
    # did not (224 min, and w999-ship 17:57-19:21) pass 60 in two rounds in a row (the base needs 2)
    if ($age -ge 60) {
      $res += ,(Hen-Item ('hen-ichidai-kumo:' + $mark) (Hen-T $Ctx 'hen_ichidai_kumo' 'hen: ichidai cloud run {0} not ending for {1} min (from {2})' $mark $age (Hen-HM $old)) ('koushu-state main state.json warn'))
    }
  }
  # forget marks not seen for 60 min (the run ended or the warn went away)
  foreach ($k in @($st.Keys)) {
    if ($k -like 'kumo_*_seen') {
      $base = $k.Substring(0, $k.Length - 5)
      if (-not $marks.ContainsKey($base) -and ($nowS - [long]$st[$k]) -gt 3600) { $st.Remove($k); $st.Remove($base) }
    }
  }

  # 4 same step for long
  $hm = [regex]::Match($sNow, (Hen-Rx 'hand'))
  $stepBase = $sNow; if ($hm.Success) { $stepBase = $hm.Groups[1].Value }
  $stepBase = $stepBase.Trim()
  if ($stepBase) {
    $h = Hen-Hash $stepBase
    if ($st['dan_hash'] -ne $h) { $st['dan_hash'] = $h; $st['dan_first'] = [string]$nowS }
    $age = [int](($nowS - [long]$st['dan_first']) / 60)
    if ($age -ge 180) {
      $res += ,(Hen-Item ('hen-ichidai-dan:' + $h + ':' + $st['dan_first']) (Hen-T $Ctx 'hen_ichidai_dan' 'hen: ichidai on the same step for {0} min (from {1})' $age (Hen-HM ([long]$st['dan_first']))) ('koushu-state main state.json sNow'))
    }
  } else { $st.Remove('dan_hash'); $st.Remove('dan_first') }

  # 5 fix / check loop
  if ($hm.Success -and [regex]::IsMatch($stepBase, (Hen-Rx 'loop'))) {
    $wm = [regex]::Match($hm.Groups[3].Value, (Hen-Rx 'watashi'))
    if ($wm.Success) {
      $lk = 'loop_' + (Hen-Hash ($subj + '|' + $stepBase))
      $tok = $hm.Groups[2].Value + '@' + $wm.Groups[1].Value
      $keep = @()
      if ($st[$lk]) {
        foreach ($p in ([string]$st[$lk]).Split(';')) {
          $q = $p.Split('#'); if ($q.Length -eq 2 -and ($nowS - [long]$q[1]) -lt 10800) { $keep += $p }
        }
      }
      $has = $false; foreach ($p in $keep) { if ($p.StartsWith($tok + '#')) { $has = $true } }
      if (-not $has) { $keep += ($tok + '#' + $nowS) }
      $st[$lk] = ($keep -join ';')
      if ($keep.Count -ge 6) {
        $first = $keep[0].Split('#')[1]
        $res += ,(Hen-Item ('hen-doudou:' + $lk.Substring(5) + ':' + $first) (Hen-T $Ctx 'hen_doudou' 'hen: ichidai loops: the same check handed out {0} times since {1}' $keep.Count (Hen-HM ([long]$first))) ('koushu-state main state.json sNow / subj'))
      }
    }
  }
  # drop loop records older than 3 hours
  foreach ($k in @($st.Keys)) {
    if ($k -like 'loop_*') {
      $alive = $false
      foreach ($p in ([string]$st[$k]).Split(';')) { $q = $p.Split('#'); if ($q.Length -eq 2 -and ($nowS - [long]$q[1]) -lt 10800) { $alive = $true } }
      if (-not $alive) { $st.Remove($k) }
    }
  }
  # decided only here, once every item is made (an exception above leaves these parts undecided, kept stays)
  $dk['kumo'] = 1; $dk['dan'] = 1; $dk['doudou'] = 1
  return $res
}

# ---------- 6 : cloud watch runs (koushu-handan actions) ----------
# The parts this function decides are gathered in its own $dk and given to the round only when it returns:
# an exception in a later part (caught by the role) then leaves every part of this function undecided,
# so kept gives back their rung items instead of a decided part with no item.
function Hen-Kumo { param($Ctx, $st, $now, [long]$nowS, $dk)
  $ldk = @{}
  $r = @(Hen-KumoIn $Ctx $st $now $nowS $ldk)
  foreach ($k in @($ldk.Keys)) { $dk[$k] = 1 }
  return $r
}
function Hen-KumoIn { param($Ctx, $st, $now, [long]$nowS, $dk)
  $res = @()
  $watch = @( @{ wf = 'stall-ring.yml'; name = 'stall-ring'; cronMin = 15; maxGapH = 10.5 } )
  foreach ($w in $watch) {
    $ck = 'wf_' + $w.name
    $last = [long]0; if ($st[$ck + '_checked']) { $last = [long]$st[$ck + '_checked'] }
    if (($nowS - $last) -ge 1800 -or -not $st[$ck + '_newest']) {
      $txt = Hen-Api $Ctx ('repos/kfsr148-art/koushu-handan/actions/workflows/' + $w.wf + '/runs?per_page=12')
      $j = $null
      if ($null -ne $txt) { $j = & $Ctx.FromJson $txt }
      # not read (no answer, or not read as JSON) = leave _checked so the next round asks again;
      # the last newest/median kept in memory still speak this round
      if ($null -ne $txt -and -not (Hen-JsonFailed $Ctx) -and $null -ne $j -and $null -ne (Hen-Get $j 'workflow_runs')) {
        $runs = @(Hen-Get $j 'workflow_runs')
        $ts = @()
        foreach ($r in $runs) { $e = Hen-IsoToEpoch (Hen-Get $r 'created_at'); if ($e -gt 0) { $ts += $e } }
        $ts = @($ts | Sort-Object -Descending)
        if ($ts.Count -gt 0) {
          $st[$ck + '_newest'] = [string]$ts[0]
          $gaps = @(); for ($i = 0; $i -lt $ts.Count - 1; $i++) { $gaps += [int](($ts[$i] - $ts[$i + 1]) / 60) }
          $gaps = @($gaps | Sort-Object)
          if ($gaps.Count -ge 3) { $st[$ck + '_median'] = [string]$gaps[[int][Math]::Floor($gaps.Count / 2)] }
        }
        $st[$ck + '_checked'] = [string]$nowS
      }
    }
    if ($st[$ck + '_newest']) {
      $newest = [long]$st[$ck + '_newest']
      $gapH = [Math]::Round(($nowS - $newest) / 3600.0, 1)
      if ($gapH -ge $w.maxGapH) {
        $res += ,(Hen-Item ('hen-kumo-ochi:' + $w.name + ':' + $newest) (Hen-T $Ctx 'hen_kumo_ochi' 'hen: cloud watch {0} has not run for {1} h (last {2})' $w.name $gapH (Hen-HM $newest)) ('koushu-handan actions ' + $w.wf))
      }
      $dk['kumoochi'] = 1      # decided (from a read now or kept from an earlier one), once the item is made
    }
    if ($st[$ck + '_median']) {
      $med = [int]$st[$ck + '_median']
      if ($med -gt 4 * $w.cronMin) {
        $res += ,(Hen-Item ('hen-kumo-mabara:' + $w.name) (Hen-T $Ctx 'hen_kumo_mabara' 'hen: cloud watch {0} runs every {1} min, set for {2} min' $w.name $med $w.cronMin) ('koushu-handan actions ' + $w.wf))
      }
      $dk['mabara'] = 1
    }
  }
  return $res
}
