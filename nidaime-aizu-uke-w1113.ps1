# nidaime-aizu-uke.ps1 (w1113 tashi 12) -- second machine only: receive the third machine's signal "ni-okoshi".
#   * KEEP THIS FILE ASCII-ONLY. PowerShell 5.1. Target: under 15 s. Never throws (whole body in try).
#   * Signal = one line "aizu1 <kind> <epoch> <nonce16hex> <hmac64hex>",
#     hmac = HMAC-SHA256(key, "aizu1|<kind>|<epoch>|<nonce>") (same as roles\aizu.ps1 Aizu-Sign and aizu-uke.js).
#   * Key and topic are READ from the same two files the third machine uses for the second machine
#     (roles\aizu.ps1 sets 4a / 4b): <Root>\aizu-kagi-ni.txt (64 lower hex -> 32 bytes, same as Aizu-FromHex)
#     and <Root>\aizu-saki.txt (topic, [A-Za-z0-9_-]{8,64}). No other way (not made from a notice name).
#     A file missing or of a bad form = nothing is read, one log line (never the text itself).
#     The key and the topic are never written to a file, the log, the state or the output.
#   * Only kind ni-okoshi is taken. ichi-* (first machine) is dropped unread: no path between the two machines.
#     Nothing is ever sent from here.
#   * Dropped: bad shape / bad signature / kind not ni-okoshi / signal older than 600 s or more than 120 s
#     ahead / a nonce seen before (kept 1 hour).
#   * What it does on a good ni-okoshi (at most once in 30 minutes, not 03:25-05:15 = the reboot band):
#     ONLY a mark and a log line: <Root>\aizu-okoshi.json {at, ep, nonce} + one line in aizu-uke.log.
#     It does NOT reopen the window and does NOT start ClaudeNidaime: the second machine has no hook yet
#     that reads the mark (revive-claude.ps1's arguments are not known here), so no new way of waking is made.
#   * Files: <Root>\aizu-uke.log, <Root>\aizu-uke-state.json {pos, nonces{nonce:ep}, last{kind:at}}.
#   * Fake (proof run): -Feed <file of ntfy JSON lines> (no net), -NowEpoch <s>, -HM "HH:MM", -Root <dir>.
param(
  [string]$Root = (Join-Path $env:USERPROFILE '.claude'),
  [string]$KagiFile = '',
  [string]$SakiFile = '',
  [string]$Feed = '',
  [double]$NowEpoch = -1,
  [string]$HM = ''
)
$ErrorActionPreference = 'Continue'
$U8 = New-Object System.Text.UTF8Encoding($false)
$E0 = New-Object DateTime 1970, 1, 1, 0, 0, 0, ([DateTimeKind]::Utc)
$NOW = [long][Math]::Floor(([DateTime]::UtcNow - $E0).TotalSeconds)
if ($NowEpoch -ge 0) { $NOW = [long]$NowEpoch }
$GAP = 1800; $OLD = 600; $AHEAD = 120; $KEEP = 3600
$logF = Join-Path $Root 'aizu-uke.log'; $stF = Join-Path $Root 'aizu-uke-state.json'
function Log-One([string]$m) { try { [IO.File]::AppendAllText($logF, ((Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + '  ' + $m + "`r`n"), $U8) } catch {} }
# once a day: the same line is not added again on the same day (the task runs every 5 min)
function Log-Day([string]$m) {
  $d = (Get-Date -Format 'yyyy-MM-dd')
  try { if (Test-Path -LiteralPath $logF) { foreach ($l in [IO.File]::ReadAllLines($logF)) { if ($l.StartsWith($d) -and $l.EndsWith($m)) { return } } } } catch {}
  Log-One $m
}
function Hex([byte[]]$b) { $s = New-Object Text.StringBuilder; foreach ($x in $b) { [void]$s.Append($x.ToString('x2')) }; return $s.ToString() }
function Hmac-Hex([byte[]]$key, [string]$text) {
  $m = New-Object System.Security.Cryptography.HMACSHA256
  $m.Key = $key
  $r = Hex ($m.ComputeHash($U8.GetBytes($text)))
  $m.Clear()
  return $r
}
function From-Hex([string]$h) {
  $b = New-Object byte[] ($h.Length / 2)
  for ($i = 0; $i -lt $b.Length; $i++) { $b[$i] = [Convert]::ToByte($h.Substring($i * 2, 2), 16) }
  return ,$b
}
function Same-Hex([string]$a, [string]$b) {
  if ($a.Length -ne $b.Length) { return $false }
  $d = 0; for ($i = 0; $i -lt $a.Length; $i++) { $d = $d -bor ([int][char]$a[$i] -bxor [int][char]$b[$i]) }
  return ($d -eq 0)
}
function Read-One([string]$p) {
  try { if (Test-Path -LiteralPath $p) { return ([IO.File]::ReadAllText($p)).Trim().TrimStart([char]0xFEFF).Trim() } } catch {}
  return ''
}
function In-Band {
  $h = $HM; if (-not $h) { $h = (Get-Date).ToString('HH:mm') }
  return ($h -ge '03:25' -and $h -lt '05:15')
}
try {
  if (-not $KagiFile) { $KagiFile = Join-Path $Root 'aizu-kagi-ni.txt' }
  if (-not $SakiFile) { $SakiFile = Join-Path $Root 'aizu-saki.txt' }
  $kh = Read-One $KagiFile
  if ($kh -notmatch '^[0-9a-f]{64}$') { Log-Day 'no aizu-kagi-ni.txt (or bad form): signals not read'; exit 0 }
  $topic = Read-One $SakiFile
  if ($topic -notmatch '^[A-Za-z0-9_-]{8,64}$') { Log-Day 'no aizu-saki.txt (or bad form): signals not read'; exit 0 }
  if ((In-Band) -and -not $Feed) { exit 0 }   # no net in the band; later the since/pos read brings them, old ones die by time
  $key = From-Hex $kh; $kh = $null
  # state
  $pos = ''; $nonces = @{}; $last = @{}
  if (Test-Path -LiteralPath $stF) {
    try {
      $o = ConvertFrom-Json ([IO.File]::ReadAllText($stF, $U8))
      if ($o.pos) { $pos = [string]$o.pos }
      if ($o.nonces) { foreach ($p in $o.nonces.PSObject.Properties) { $nonces[$p.Name] = [long]$p.Value } }
      if ($o.last) { foreach ($p in $o.last.PSObject.Properties) { $last[$p.Name] = [long]$p.Value } }
    } catch {}
  }
  foreach ($n in @($nonces.Keys)) { if (($NOW - [long]$nonces[$n]) -gt $KEEP) { $nonces.Remove($n) } }
  # read
  $body = $null
  if ($Feed) { try { $body = [IO.File]::ReadAllText($Feed, $U8) } catch { $body = '' } }
  else {
    $since = '15m'; if ($pos -match '^[A-Za-z0-9]{6,20}$') { $since = $pos }
    try {
      [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
      $rq = [Net.HttpWebRequest]::Create('https://ntfy.sh/' + $topic + '/json?poll=1&since=' + [Uri]::EscapeDataString($since))
      $rq.Timeout = 8000; $rq.ReadWriteTimeout = 8000
      $rs = $rq.GetResponse()
      try { $sr = New-Object IO.StreamReader($rs.GetResponseStream(), $U8); $body = $sr.ReadToEnd(); $sr.Close() } finally { $rs.Close() }
    } catch { Log-One ('signals could not be read (' + ($_.Exception.GetType().Name) + ')'); exit 0 }
    $topic = $null
  }
  $take = $null
  foreach ($ln in @(([string]$body) -split "`r?`n")) {
    if (-not $ln.Trim()) { continue }
    $j = $null; try { $j = ConvertFrom-Json $ln } catch { continue }
    if (-not $j -or [string]$j.event -ne 'message') { continue }
    if ($j.id) { $pos = [string]$j.id }
    $msg = ([string]$j.message).Trim()
    if ($msg -notmatch '^aizu1 ([a-z]+-[a-z]+) ([0-9]{9,11}) ([0-9a-f]{16}) ([0-9a-f]{64})$') { Log-One 'dropped: bad shape'; continue }
    $kind = $Matches[1]; $epS = $Matches[2]; $nonce = $Matches[3]; $sig = $Matches[4]; $ep = [long]$epS
    if ($kind -ne 'ni-okoshi') { Log-One ('dropped: not for the second machine (' + $kind + ')'); continue }
    $want = Hmac-Hex $key ('aizu1|' + $kind + '|' + $epS + '|' + $nonce)
    if (-not (Same-Hex $want $sig)) { Log-One ('dropped: bad signature (' + $kind + ')'); continue }
    if (($NOW - $ep) -gt $OLD) { Log-One ('dropped: old (' + $kind + ', ' + ($NOW - $ep) + ' s ago)'); continue }
    if (($ep - $NOW) -gt $AHEAD) { Log-One ('dropped: ahead (' + $kind + ', ' + ($ep - $NOW) + ' s ahead)'); continue }
    if ($nonces.ContainsKey($nonce)) { Log-One ('dropped: same nonce (' + $kind + ')'); continue }
    $nonces[$nonce] = $ep
    if (-not $take) { $take = @{ kind = $kind; ep = $ep; nonce = $nonce } }
  }
  if ($take) {
    if (In-Band) { Log-One 'got ni-okoshi in 03:25-05:15: nothing done' }
    else {
      $la = 0L; if ($last.ContainsKey('ni-okoshi')) { $la = [long]$last['ni-okoshi'] }
      if (($NOW - $la) -lt $GAP) { Log-One ('skipped: ni-okoshi (' + [int](($NOW - $la) / 60) + ' min after the last one, once in 30 min)') }
      else {
        try {
          [IO.File]::WriteAllText((Join-Path $Root 'aizu-okoshi.json'), ('{"at":' + $NOW + ',"ep":' + $take.ep + ',"nonce":"' + $take.nonce + '"}'), $U8)
          $last['ni-okoshi'] = $NOW
          Log-One 'got: ni-okoshi (mark aizu-okoshi.json written; nothing restarted here)'
        } catch { Log-One ('mark could not be written: ' + $_.Exception.GetType().Name) }
      }
    }
  }
  # save state
  $nb = New-Object Text.StringBuilder
  [void]$nb.Append('{"pos":"' + ($pos -replace '[^A-Za-z0-9]', '') + '","nonces":{')
  $first = $true; foreach ($n in $nonces.Keys) { if (-not $first) { [void]$nb.Append(',') }; $first = $false; [void]$nb.Append('"' + $n + '":' + $nonces[$n]) }
  [void]$nb.Append('},"last":{')
  $first = $true; foreach ($n in $last.Keys) { if (-not $first) { [void]$nb.Append(',') }; $first = $false; [void]$nb.Append('"' + $n + '":' + $last[$n]) }
  [void]$nb.Append('}}')
  try { [IO.File]::WriteAllText($stF, $nb.ToString(), $U8) } catch { Log-One ('state could not be written: ' + $_.Exception.GetType().Name) }
} catch {
  Log-One ('fell: ' + $_.Exception.GetType().Name)
}
exit 0
