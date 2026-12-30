# roles\asa.ps1 -- sandaime role "asa" (morning note). w1043.
# From 07:30 to 23:59 every round returns the SAME item, Key asa-YYYYMMDD. The base rings it once
# (kane.txt); a failed send is tried again next round because the item is still there. After midnight
# the item stops and the base lets the Key go.
# Once given, the item is kept in state\asa\given.txt and the same item is returned for the rest of the day
# without reading (unreadable rounds too). If nothing could be read (commits: Flags.CommitsFail; notices or
# state.json: $null / Flags.JsonFail) it says nothing until 09:00, then once with "?" numbers.
# The note holds numbers only: overnight (yesterday 21:00 .. today 07:30) finished / fallen, and how many
# things are stopped now. "sandaime is watching" is in the same line (no second note). No usage numbers.
# No names, no warn / red text, no result names.
# Sources (public, read only):
#   koushu-state main   : notices.json, notices-archive.json (cards / notices), state.json (stopped now)
#   koushu-state nidaime: commits "kekka <name>" and kekka/<name> (fallen = a line that starts with the fall word,
#                         the same reading as hen.ps1)
#   koushu-handan main  : commits (count only)
# Japanese words come from $Ctx.Texts (texts\asa.txt). Japanese patterns are \uXXXX so this file stays ASCII.
# Windows 7 SP1 / PowerShell 2.0 / .NET 3.5 only.

function AsaGet($d, $k) {
  if ($d -eq $null) { return $null }
  if ($d -is [System.Collections.IDictionary]) { if ($d.ContainsKey($k)) { return $d[$k] } ; return $null }
  return $null
}

function AsaT($Ctx, $key, $fargs) {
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
# A number is epoch seconds. A string is an ISO time with its own offset.
function AsaJst($v) {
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

function AsaPublic($Ctx, $repo, $branch, $path) {
  try { return (& $Ctx['GetPublic'] $repo $branch $path) } catch { return $null }
}

function AsaJson($Ctx, $s) {
  if ($s -eq $null -or $s -eq '') { return $null }
  try {
    $j = & $Ctx['FromJson'] $s
    if (AsaFlag $Ctx 'JsonFail') { return $null }      # base: could not read (not "empty")
    if ($null -eq $j) { return $null }
    return ,$j                                         # an empty list [] stays an empty array: read, 0 notices
  } catch { return $null }
}

# Is a base flag up? ($Ctx.Flags.CommitsFail / JsonFail: reset to $false at each call, $true only when it could not read)
function AsaFlag($Ctx, $name) {
  $f = $Ctx['Flags']
  if ($f -eq $null -or -not ($f -is [System.Collections.IDictionary])) { return $false }
  if (-not $f.ContainsKey($name)) { return $false }
  return [bool]$f[$name]
}

# GetCommits may give a plain array or the array as one object (return ,$out): flatten one level.
# $null = could not read (Flags.CommitsFail right after the call, or an error): "not known", not "0".
function AsaCommits($Ctx, $repo, $branch, $n) {
  $res = @()
  try {
    $x = & $Ctx['GetCommits'] $repo $branch $n
    if (AsaFlag $Ctx 'CommitsFail') { return $null }
    foreach ($e in @($x)) {
      if ($e -eq $null) { continue }
      if ($e -is [Array]) { foreach ($y in $e) { if ($y -ne $null) { $res += ,$y } } } else { $res += ,$e }
    }
  } catch { return $null }
  return ,$res
}

# state\asa\given.txt: the item given today (3 lines: yyyy-MM-dd / Text / Detail, UTF-8).
# Once given, every later round of the same day returns that same item without reading, so the base never
# lets the Key go after quiet rounds and never rings it a second time that day (also on unreadable rounds).
function AsaLoadGiven($Ctx, $day) {
  try {
    $f = Join-Path ([string]$Ctx['State']) 'given.txt'
    if (-not (Test-Path -LiteralPath $f)) { return $null }
    $l = [IO.File]::ReadAllLines($f, (New-Object Text.UTF8Encoding($false)))
    if ($l.Length -ge 3 -and $l[0] -eq $day) { return @{ Text = $l[1]; Detail = $l[2] } }
  } catch { }
  return $null
}
function AsaSaveGiven($Ctx, $day, $text, $detail) {
  try {
    $f = Join-Path ([string]$Ctx['State']) 'given.txt'
    $t = ([string]$text) -replace '[\r\n]+', ' '
    $d = ([string]$detail) -replace '[\r\n]+', ' '
    [IO.File]::WriteAllText($f, ($day + "`r`n" + $t + "`r`n" + $d + "`r`n"), (New-Object Text.UTF8Encoding($false)))
  } catch { }
}

function Invoke-Role_asa { param($Ctx)
  $out = @()
  try {
    if (-not $Ctx['NetOk']) { return @() }
    $now = [DateTime]$Ctx['Now']
    $end = $now.Date.AddHours(7).AddMinutes(30)
    if ($now -lt $end) { return @() }
    $since = $now.Date.AddDays(-1).AddHours(21)
    $day = $now.ToString('yyyy-MM-dd')
    $key = 'asa-' + $now.ToString('yyyyMMdd')
    $given = AsaLoadGiven $Ctx $day
    if ($given -ne $null) { return @(@{ Key = $key; Kind = 'asa'; Text = $given.Text; Detail = $given.Detail }) }
    $readOk = $true

    # --- notices (cards) ---
    $reDone = '\u2705'                                  # check mark = finished card
    $reFall = '\u7570\u5E38|\u843D\u3061'                # ijou | ochi (in the title)
    $seen = @{}
    $nDone = 0; $nFallN = 0; $noticeOk = $false
    foreach ($f in @('notices.json', 'notices-archive.json')) {
      $arr = AsaJson $Ctx (AsaPublic $Ctx 'kfsr148-art/koushu-state' 'main' $f)
      if ($arr -eq $null) { continue }
      $noticeOk = $true
      foreach ($n in @($arr)) {
        $t = AsaJst (AsaGet $n 'time')
        if ($t -eq $null -or $t -lt $since -or $t -gt $end) { continue }
        $title = [string](AsaGet $n 'title')
        $k = $t.ToString('s') + '|' + $title
        if ($seen.ContainsKey($k)) { continue }
        $seen[$k] = 1
        if ($title -match $reDone) { $nDone++ }
        elseif ($title -match $reFall) { $nFallN++ }
      }
    }

    # --- body commits ---
    $nCommit = 0
    $csB = AsaCommits $Ctx 'kfsr148-art/koushu-handan' 'main' 50
    if ($null -eq $csB) { $readOk = $false; $csB = @() }      # could not read: not a "0"
    foreach ($c in $csB) {
      $t = AsaJst (AsaGet $c 'at')
      if ($t -ne $null -and $t -ge $since -and $t -le $end) { $nCommit++ }
    }

    # --- second machine results (kekka) ---
    $reOchita = '(?m)^\u843D\u3061\u305F\s*([:\uFF1A(\uFF08]|$)'     # "ochita" at a line head (as hen.ps1)
    $nKekka = 0; $nKekkaFall = 0; $looked = 0; $kseen = @{}
    $csN = AsaCommits $Ctx 'kfsr148-art/koushu-state' 'nidaime' 40
    if ($null -eq $csN) { $readOk = $false; $csN = @() }      # could not read: not a "0"
    foreach ($c in $csN) {
      $msg = [string](AsaGet $c 'msg')
      if ($msg -notmatch '^kekka:?[ ]+([A-Za-z0-9_.-]+\.md)') { continue }
      $name = $matches[1]
      if ($kseen.ContainsKey($name)) { continue }
      $kseen[$name] = 1
      $t = AsaJst (AsaGet $c 'at')
      if ($t -eq $null -or $t -lt $since -or $t -gt $end) { continue }
      $nKekka++
      if ($looked -ge 8) { continue }
      $looked++
      $body = AsaPublic $Ctx 'kfsr148-art/koushu-state' 'nidaime' ('kekka/' + $name)
      if ($body -ne $null -and $body -match $reOchita) { $nKekkaFall++ }
    }

    # --- stopped now (state.json): counts only ---
    $nStale = 0; $nWarn = 0; $nRed = 0
    $stJ = AsaJson $Ctx (AsaPublic $Ctx 'kfsr148-art/koushu-state' 'main' 'state.json')
    $stOk = ($stJ -ne $null)
    if ($stOk) {
      $sat = AsaJst (AsaGet $stJ 'at')
      if ($sat -ne $null -and ($now - $sat).TotalMinutes -ge 20) { $nStale = 1 }
      if ([string](AsaGet $stJ 'warn') -ne '') { $nWarn = 1 }
      foreach ($r in @(AsaGet (AsaGet $stJ 'panelView') 'red')) { if ($r -ne $null) { $nRed++ } }
    }

    if (-not $noticeOk -or -not $stOk) { $readOk = $false }

    $q = '?'
    if ($readOk) {
      $line = AsaT $Ctx 'asa.line' @($since.ToString('MM-dd HH:mm'), $end.ToString('HH:mm'), [string]($nDone + $nKekka - $nKekkaFall), [string]($nFallN + $nKekkaFall), [string]($nStale + $nWarn + $nRed))
      $detail = AsaT $Ctx 'asa.detail' @($nDone, $nKekka, $nKekkaFall, $nFallN, $nCommit)
      $detail = $detail + ' / ' + (AsaT $Ctx 'asa.stops' @($nStale, $nWarn, $nRed))
    } else {
      # not read: say nothing until 09:00; then once with "?" numbers, so a missing morning note is not
      # taken for "sandaime stopped"
      if ($now -lt $now.Date.AddHours(9)) { return @() }
      $line = AsaT $Ctx 'asa.line' @($since.ToString('MM-dd HH:mm'), $end.ToString('HH:mm'), $q, $q, $q)
      $detail = AsaT $Ctx 'asa.unknown' $null
    }
    AsaSaveGiven $Ctx $day $line $detail
    $out += @{ Key = $key; Kind = 'asa'; Text = $line; Detail = $detail }
  } catch {
    return @()
  }
  return $out
}
