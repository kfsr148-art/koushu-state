# sandaime-dodai.ps1 (w1043) -- the base for the third machine's watch (Windows 7 SP1, PowerShell 2.0, .NET 3.5).
#   * ASCII only, no BOM. Japanese words come from texts.txt (UTF-8) through $Ctx.Texts.
#   * claude is NOT used. Only public places are read, with no key. The notice target name lives in saki.txt only.
#   * Dot-sourced by sandaime-mihari.ps1. It defines functions only; nothing runs at load time.
#   * The usual form: lid closed, screen off, no board on the screen. Notices go to the phone only.
#   * Forbidden here (PS 2.0): ConvertFrom-Json, ConvertTo-Json, Invoke-WebRequest, Invoke-RestMethod,
#     Get-CimInstance, ordered hashtables, ::new(), class, new -Encoding values, $PSItem, -in, -notin.

$script:DodaiVer = 'w1087-1'
$script:U8 = New-Object System.Text.UTF8Encoding($false)
$script:Epoch0 = New-Object DateTime 1970, 1, 1, 0, 0, 0, ([DateTimeKind]::Utc)

# ---------------------------------------------------------------- small helpers
function Dodai-Log([string]$Root, [string]$msg) {
  try {
    $f = Join-Path $Root 'mihari.log'
    $line = (Get-Date).ToString('yyyy-MM-dd HH:mm:ss') + ' [' + $PID + '] ' + ($msg -replace "[`r`n]", ' ') + "`r`n"
    [IO.File]::AppendAllText($f, $line, $script:U8)
    $fi = New-Object IO.FileInfo($f)
    if ($fi.Length -gt 524288) {
      # keep the last 3000 lines (rewritten, never deleted)
      $all = [IO.File]::ReadAllLines($f, $script:U8)
      $keep = $all[([Math]::Max(0, $all.Length - 3000))..($all.Length - 1)]
      [IO.File]::WriteAllLines($f, $keep, $script:U8)
    }
  } catch {}
}

function Dodai-ReadKv([string]$path) {
  $h = @{}
  if (Test-Path -LiteralPath $path) {
    foreach ($l in [IO.File]::ReadAllLines($path, $script:U8)) {
      $t = $l.TrimStart([char]0xFEFF)
      if ($t -match '^\s*#' -or $t.IndexOf('=') -lt 1) { continue }
      $i = $t.IndexOf('=')
      $h[$t.Substring(0, $i).Trim()] = $t.Substring($i + 1)
    }
  }
  return $h
}

function Dodai-WriteKv([string]$path, $h) {
  $lines = @()
  foreach ($k in ($h.Keys | Sort-Object)) { $lines += ($k + '=' + ([string]$h[$k] -replace "[`r`n]", ' ')) }
  [IO.File]::WriteAllLines($path, [string[]]$lines, $script:U8)
}

function Dodai-JsonEsc([string]$s) {
  if ($null -eq $s) { return '' }
  $sb = New-Object System.Text.StringBuilder
  foreach ($c in $s.ToCharArray()) {
    $n = [int]$c
    if ($c -eq '"') { [void]$sb.Append('\"') }
    elseif ($c -eq '\') { [void]$sb.Append('\\') }
    elseif ($n -lt 32) { [void]$sb.Append('\u' + $n.ToString('x4')) }
    else { [void]$sb.Append($c) }
  }
  return $sb.ToString()
}

function Dodai-Mask([string]$s) {
  # keep secrets out of logs and notices: home path, user name, mail, IPv4
  if ($null -eq $s) { return $null }
  $t = $s
  if ($env:USERPROFILE) { $t = [regex]::Replace($t, [regex]::Escape($env:USERPROFILE), '~', 'IgnoreCase') }
  if ($env:USERNAME) { $t = [regex]::Replace($t, [regex]::Escape($env:USERNAME), '(user)', 'IgnoreCase') }
  $t = [regex]::Replace($t, '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}', '(mail)')
  $t = [regex]::Replace($t, '\b(?:[0-9]{1,3}\.){3}[0-9]{1,3}\b', '(addr)')
  return $t
}

# fake paths are joined from words in the calls: a word with '..' or '\' is refused (never leaves FakeDir)
function Dodai-FakeOk([string[]]$parts) {
  foreach ($p in $parts) { if ($null -eq $p -or $p.Contains('..') -or $p.Contains('\')) { return $false } }
  return $true
}

function Dodai-HM([long]$epoch) { return $script:Epoch0.AddSeconds($epoch).AddHours(9).ToString('HH:mm') }

# ---------------------------------------------------------------- the round's time (the task is cut at 240 s)
# The order of the roles is fixed: tomari first (a stopped machine is the notice that matters most), then the
# others by name. Lines, in ms from the start of the round ($script:RoundSw, set by sandaime-mihari.ps1):
#   RoleStartEnd (175 s): no role starts after it (more's own 18 s outside the net still fits before 195 s).
#   RoleEnd (195 s): no role net read after it. A name lookup (DNS) is outside HttpWebRequest's time limit and
#     can take up to 15 s more, so a read started just before 195 s still ends by about 210 s.
#   Dodai-Send sends nothing after 210 s: the last send ends by 210 + 15 (its limit) + 15 (DNS) = 240 s, inside
#     the task's cut PT4M (240 s).
# A read cut by the line counts as "no answer" (the role's usual "not known"), never as "stopped".
# Fake only: SANDAIME_FAKE_ADD_MS is added to the round clock (a test moves the clock without waiting).
$script:RoleEndMs = 195000
$script:RoleStartEndMs = 175000
$script:RolePhase = $false      # $true only while the roles run (the probe and the sends are not capped)
function Dodai-ElapsedMs {
  if (-not $script:RoundSw) { return 0L }
  $e = [long]$script:RoundSw.ElapsedMilliseconds
  if ($env:SANDAIME_FAKE -eq '1' -and $env:SANDAIME_FAKE_ADD_MS -match '^[0-9]+$') { $e += [long]$env:SANDAIME_FAKE_ADD_MS }
  return $e
}
function Dodai-NetCap([int]$ms) {
  # how long a role's net read may take now: min(ms, time left before RoleEnd); 0 = none left, do not read
  if (-not $script:RoundSw -or -not $script:RolePhase) { return $ms }
  $left = $script:RoleEndMs - (Dodai-ElapsedMs)
  if ($left -lt 1000) { return 0 }
  return [int][Math]::Min([long]$ms, $left)
}

# ---------------------------------------------------------------- TLS 1.2
function Dodai-Tls12 {
  # .NET 3.5 knows TLS 1.2 (3072) only after the .NET update that carries KB3154518, and the Windows 7
  # Schannel client needs "TLS 1.2\Client" Enabled=1 / DisabledByDefault=0 (set by secchi.ps1, checked by yousu.ps1).
  try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]3072; return $true }
  catch { return $false }
}

# ---------------------------------------------------------------- web (HttpWebRequest: it has a time limit, WebClient has none)
function Dodai-Http([string]$url, [string]$method, [byte[]]$body, [string]$ctype, [int]$timeoutMs, [string]$etag, [int]$maxChars = 0, [switch]$NoRedirect) {
  # returns @{ ok; code; text; date (UTC DateTime or $null); etag; err }   304 (not changed) comes back as code 304, ok false
  #   -maxChars N: the body is read only up to N characters (cut while reading, the rest is never read)
  #   -NoRedirect: a 3xx is not followed; its code comes back as it is
  $r = @{ ok = $false; code = 0; text = $null; date = $null; etag = $null; err = $null }
  # while the roles run, a read never goes past the role line (Dodai-NetCap)
  $cap = Dodai-NetCap $timeoutMs
  if ($cap -le 0) { $r.err = 'round time: role line passed, not read'; return $r }
  $timeoutMs = $cap
  $resp = $null
  try {
    $q = [Net.HttpWebRequest]::Create($url)
    $q.Method = $method
    $q.Timeout = $timeoutMs
    $q.ReadWriteTimeout = $timeoutMs
    $q.UserAgent = 'sandaime-mihari'
    if ($NoRedirect) { $q.AllowAutoRedirect = $false }
    if ($etag) { $q.Headers.Add('If-None-Match', $etag) }
    if ($body) {
      $q.ContentType = $ctype
      $q.ContentLength = $body.Length
      $st = $q.GetRequestStream(); $st.Write($body, 0, $body.Length); $st.Close()
    }
    $resp = $q.GetResponse()
  } catch [Net.WebException] {
    $resp = $_.Exception.Response
    $r.err = $_.Exception.Status.ToString() + ': ' + $_.Exception.Message
  } catch {
    $r.err = $_.Exception.Message
  }
  if ($resp) {
    try {
      $r.code = [int]$resp.StatusCode
      $r.etag = $resp.Headers['ETag']
      $d = $resp.Headers['Date']
      if ($d) {
        $r.date = [DateTime]::Parse($d, [Globalization.CultureInfo]::InvariantCulture,
          ([Globalization.DateTimeStyles]::AdjustToUniversal -bor [Globalization.DateTimeStyles]::AssumeUniversal))
      }
      if ($method -ne 'HEAD' -and $r.code -ne 304) {
        $sr = New-Object IO.StreamReader($resp.GetResponseStream(), $script:U8)
        if ($maxChars -gt 0) {
          $buf = New-Object char[] 8192
          $sb = New-Object System.Text.StringBuilder
          while ($sb.Length -lt $maxChars) {
            $k = $sr.Read($buf, 0, [Math]::Min(8192, $maxChars - $sb.Length))
            if ($k -le 0) { break }
            [void]$sb.Append($buf, 0, $k)
          }
          $r.text = $sb.ToString()
        } else { $r.text = $sr.ReadToEnd() }
        $sr.Close()
      }
      if ($r.code -ge 200 -and $r.code -lt 300) { $r.ok = $true }
    } catch { $r.err = $_.Exception.Message } finally { $resp.Close() }
  }
  return $r
}

# ---------------------------------------------------------------- JSON (JavaScriptSerializer, .NET 3.5 System.Web.Extensions)
# In a fresh PowerShell 2.0 process the first one or two JavaScriptSerializer calls can throw
# "the configuration system failed to initialize" (ConfigurationErrorsException). Only for that one,
# the same text is read again, at most 3 more times. If it still fails, the "could not read" mark
# @{ _yomenai = $true } comes back (test it with Dodai-Yomenai), never $null, so a caller can tell
# "could not read" from "empty". Any other exception (bad JSON) is as before: $null.
function Dodai-IsConfigInitFail($e) {
  $x = $e
  while ($null -ne $x) {
    if ($x.GetType().FullName -eq 'System.Configuration.ConfigurationErrorsException') { return $true }
    if ([string]$x.Message -match 'onfiguration system failed to initiali') { return $true }
    $x = $x.InnerException
  }
  return $false
}

function Dodai-Yomenai($x) { return ($x -is [hashtable] -and $x.ContainsKey('_yomenai') -and $x['_yomenai'] -eq $true) }

# Dodai-FromJsonOne gives the read object WITHOUT unrolling (an empty JSON list comes back as an empty
# array, not nothing). Dodai-FromJson keeps the old, unrolled shape.
function Dodai-FromJson([string]$s) {
  $o = Dodai-FromJsonOne $s
  return $o
}

function Dodai-FromJsonOne([string]$s) {
  if ($null -eq $s -or $s.Trim() -eq '') { return $null }
  $t = $s.TrimStart([char]0xFEFF)
  for ($try = 0; $try -le 3; $try++) {
    $cfg = $false
    try {
      [void][Reflection.Assembly]::LoadWithPartialName('System.Web.Extensions')
      $js = New-Object System.Web.Script.Serialization.JavaScriptSerializer
      $js.MaxJsonLength = [int]::MaxValue
      $o = $js.DeserializeObject($t)
      if ($null -eq $o) { return $null }
      return ,$o
    } catch {
      if (-not (Dodai-IsConfigInitFail $_.Exception)) { return $null }
      $cfg = $true
    }
    if ($cfg) { $script:JsonRetries++ }
  }
  return @{ _yomenai = $true }
}

# ---------------------------------------------------------------- lock (two runs never overlap; only our own PID lifts it)
function Dodai-TakeLock([string]$dir) {
  $f = Join-Path $dir 'lock.txt'
  $me = [Diagnostics.Process]::GetCurrentProcess()
  $mine = [string]$PID + ' ' + $me.StartTime.ToUniversalTime().Ticks
  if (Test-Path -LiteralPath $f) {
    $held = ''
    try { $held = ([IO.File]::ReadAllText($f)).Trim() } catch {}
    $age = ((Get-Date) - (Get-Item -LiteralPath $f).LastWriteTime).TotalMinutes
    $alive = $false
    if ($held -match '^([0-9]+) ([0-9]+)$') {
      $hp = $Matches[1]; $ht = $Matches[2]
      try {
        $p = [Diagnostics.Process]::GetProcessById([int]$hp)
        # same pid AND same start time: a pid reused after a power cut does not count
        if ([string]$p.StartTime.ToUniversalTime().Ticks -eq $ht) { $alive = $true }
      } catch {}
    }
    if ($alive -and $age -lt 10) { return $false }
  }
  [IO.File]::WriteAllText($f, $mine, $script:U8)
  # read back: if another run wrote at the same moment, the later writer wins and the other steps back
  return ((([IO.File]::ReadAllText($f)).Trim()) -eq $mine)
}

function Dodai-DropLock([string]$dir) {
  $f = Join-Path $dir 'lock.txt'
  try {
    if (Test-Path -LiteralPath $f) {
      $held = ([IO.File]::ReadAllText($f)).Trim()
      if ($held -match '^([0-9]+) ' -and $Matches[1] -eq [string]$PID) {
        # emptied, not deleted (these scripts never delete files)
        [IO.File]::WriteAllText($f, '', $script:U8)
      }
    }
  } catch {}
}

# ---------------------------------------------------------------- texts
function Dodai-Texts([string]$Root) {
  # texts.txt (shared) and then texts\<role>.txt (each role's own words, so roles never edit one shared file)
  $t = Dodai-ReadKv (Join-Path $Root 'texts.txt')
  $td = Join-Path $Root 'texts'
  if (Test-Path -LiteralPath $td) {
    foreach ($f in @(Get-ChildItem -LiteralPath $td -Filter '*.txt' | Sort-Object Name)) {
      $more = Dodai-ReadKv $f.FullName
      foreach ($k in $more.Keys) { $t[$k] = $more[$k] }
    }
  }
  # ASCII fallbacks so a missing texts.txt never stops the watch
  $fb = @{
    SAN_NET   = 'sandaime net was cut {0}-{1}'
    SAN_GAP   = 'sandaime itself stood still {0}-{1} (power or sleep)'
    SAN_TOKEI = 'sandaime clock is off {0} s (being set again)'
    SAN_TOKEI_MODORI = 'sandaime clock is right again ({0} s)'
    SAN_FUTA  = '[test] lid closed 2 min ago: sandaime is awake ({0})'
    SAN_KIDOU = 'sandaime started up ({0}, last round before it {1})'
    TAMESHI   = '[test] a notice from sandaime ({0})'
    SAN_YAKU_OCHI   = 'sandaime role {0} keeps falling ({1} rounds in a row)'
    SAN_YAKU_MODORI = 'sandaime role {0} works again ({1})'
    HOKA      = ' (and {0} more)'
  }
  foreach ($k in $fb.Keys) { if (-not $t.ContainsKey($k)) { $t[$k] = $fb[$k] } }
  return $t
}

function Dodai-T($Ctx, [string]$key) {
  # Texts lookup; {0} {1} ... are filled from the rest of the arguments.
  # w1063: the arguments are taken into $a first (outside any try), a missing one is '?', they are filled with
  # String.Format; if that still fails, each {n} is replaced one by one, so a "{0}" never goes out as it is.
  # A fill that failed is written to mihari.log (key, number of arguments, the error).
  $a = @($args)
  $f = $null
  if ($Ctx -and $Ctx.Texts) { $f = $Ctx.Texts[$key] }
  if (-not $f) { $f = $key }
  if ($a.Count -eq 0) { return $f }
  $o = New-Object 'object[]' $a.Count
  for ($i = 0; $i -lt $a.Count; $i++) { if ($null -eq $a[$i]) { $o[$i] = '?' } else { $o[$i] = [string]$a[$i] } }
  $err = $null
  try { return [string]::Format([Globalization.CultureInfo]::InvariantCulture, [string]$f, $o) } catch { $err = $_.Exception.Message }
  $s = [string]$f
  for ($i = 0; $i -lt 10; $i++) {
    $v = '?'; if ($i -lt $o.Length) { $v = [string]$o[$i] }
    $s = $s.Replace('{' + $i + '}', $v)
  }
  try { Dodai-Log $Ctx.Root ('text fill failed ' + $key + ' args=' + $a.Count + ': ' + $err) } catch {}
  return $s
}

# HH:mm of an epoch kept as text in jotai.txt; '?' when it is not a number or out of range (never throws)
function Dodai-HMs($v) {
  $s = [string]$v
  if ($s -notmatch '^-?[0-9]+$') { return '?' }
  try { return (Dodai-HM ([long]$s)) } catch { return '?' }
}

# ---------------------------------------------------------------- context
function Dodai-NewCtx([string]$Root, [string]$Code = '') {
  # w1087: $Code = where this set's scripts and words are (ban\<n>\); $Root = the data place. Same folder when no -Ie.
  if (-not $Code) { $Code = $Root }
  $ban = 'mae'; $kae = '-'
  if ($Code -ne $Root) { $ban = Split-Path -Leaf $Code }
  try {
    $kf = Join-Path (Join-Path $Root 'kosin') 'kaeta.txt'
    if (Test-Path -LiteralPath $kf) { $kv = ([IO.File]::ReadAllText($kf, $script:U8)).Trim(); if ($kv -match '^[0-9 :-]{1,20}$') { $kae = $kv -replace ' ', '_' } }
  } catch {}
  $fake = ($env:SANDAIME_FAKE -eq '1')
  $st = Join-Path $Root 'state'
  $dd = Join-Path $st 'dodai'
  foreach ($d in @($st, $dd)) { if (-not (Test-Path -LiteralPath $d)) { New-Item -ItemType Directory -Force -Path $d | Out-Null } }
  $fakeDir = $env:SANDAIME_FAKE_DIR
  if (-not $fakeDir) { $fakeDir = Join-Path $Root 'fake' }
  return @{
    Root = $Root; Code = $Code; Ban = $ban; Kae = $kae; Fake = $fake; FakeDir = $fakeDir; DodaiState = $dd
    Texts = (Dodai-Texts $Code); NetOk = $false; TlsOk = $false; NtfyOk = $false
    Cache = @{}; CacheN = @{}; Flags = @{ CommitsFail = $false; JsonFail = $false }; SkewSec = 0; ServerUtc = $null; ClockOff = $false; ClockOk = $false
  }
}

function Dodai-FakeServerUtc {
  if (-not $env:SANDAIME_FAKE_SERVER) { return $null }
  return [DateTime]::ParseExact($env:SANDAIME_FAKE_SERVER, 'yyyy-MM-dd HH:mm', [Globalization.CultureInfo]::InvariantCulture).AddHours(-9)
}

function Dodai-NetProbe($Ctx) {
  # Is the third machine itself out on the net?  Two different places must both fail before we call it "cut":
  #   ntfy.sh/v1/health (where we send) and raw.githubusercontent.com (where we read).
  # Their Date headers also give the true time (an old laptop's clock drifts).
  if ($Ctx.Fake) {
    $down = Test-Path -LiteralPath (Join-Path $Ctx.FakeDir 'net-down')
    $Ctx.NetOk = -not $down; $Ctx.NtfyOk = -not $down; $Ctx.TlsOk = $true
    if (-not $down) { $Ctx.ServerUtc = Dodai-FakeServerUtc }
    return
  }
  $Ctx.TlsOk = Dodai-Tls12
  # 8 s each: a round's probe is at most 3 tries x (8 + 8 + 10) s + 2 x 10 s of waiting = 98 s
  $a = Dodai-Http 'https://ntfy.sh/v1/health' 'GET' $null $null 8000
  $b = Dodai-Http 'https://raw.githubusercontent.com/kfsr148-art/koushu-state/main/senko/beats.json' 'HEAD' $null $null 8000
  # any HTTP answer (even 404) proves the net; only "no answer at all" from both counts as cut
  $Ctx.NetOk = ($a.code -gt 0 -or $b.code -gt 0)
  $Ctx.NtfyOk = $a.ok
  if (-not $Ctx.NetOk) { $Ctx.ProbeErr = Dodai-Mask ([string]$a.err + ' | ' + [string]$b.err) }
  if ($a.date) { $Ctx.ServerUtc = $a.date } elseif ($b.date) { $Ctx.ServerUtc = $b.date }
  if (-not $Ctx.ServerUtc) {
    # TLS can fail because the clock is so far off that certificates look "not yet valid": ask plain http for the time
    $c = Dodai-Http 'http://www.msftncsi.com/ncsi.txt' 'GET' $null $null 10000
    if ($c.date -and $c.date.Year -ge 2026) { $Ctx.ServerUtc = $c.date }
  }
}

function Dodai-Clock($Ctx, $ds) {
  # Now = Japan time from the server's clock when we have it; the local clock (corrected by the last skew) otherwise.
  $localUtc = [DateTime]::UtcNow
  if ($Ctx.Fake) {
    $fs = Dodai-FakeServerUtc
    if ($fs) { $localUtc = $fs }
    if ($env:SANDAIME_FAKE_SKEW) { $localUtc = $localUtc.AddSeconds([int]$env:SANDAIME_FAKE_SKEW) }
  }
  if ($Ctx.ServerUtc) {
    $Ctx.SkewSec = [int](($localUtc - $Ctx.ServerUtc).TotalSeconds)
    $utc = $Ctx.ServerUtc
    $ds.skew = [string]$Ctx.SkewSec
  } else {
    $last = 0; if ($ds.skew -match '^-?[0-9]+$') { $last = [int]$ds.skew }
    $Ctx.SkewSec = $last
    $utc = $localUtc.AddSeconds(-$last)
  }
  $Ctx.NowUtc = $utc
  $Ctx.Now = $utc.AddHours(9)      # Japan has no summer time
  $Ctx.NowEpoch = [long](($utc - $script:Epoch0).TotalSeconds)

  # set the clock again when it is off by more than 2 minutes, at most once an hour
  $abs = [Math]::Abs($Ctx.SkewSec)
  $lastFix = 0L; if ($ds.clockFixAt -match '^[0-9]+$') { $lastFix = [long]$ds.clockFixAt }
  if ($Ctx.ServerUtc -and $abs -gt 120 -and ($Ctx.NowEpoch - $lastFix) -gt 3600) {
    $ds.clockFixAt = [string]$Ctx.NowEpoch
    if ($Ctx.Fake) { Dodai-Log $Ctx.Root ('clock off ' + $Ctx.SkewSec + ' s: (fake) would set the clock') }
    elseif ($abs -gt 54000) {
      # w32tm does not move a stand-alone PC by more than 15 h (MaxPos/NegPhaseCorrection 54000 s): set it straight
      try { Set-Date -Date ($Ctx.ServerUtc.ToLocalTime()) | Out-Null; Dodai-Log $Ctx.Root ('clock off ' + $Ctx.SkewSec + ' s: Set-Date from server time') }
      catch { Dodai-Log $Ctx.Root ('Set-Date failed: ' + $_.Exception.Message) }
    } else {
      try { & w32tm.exe /resync /nowait 2>&1 | Out-Null; Dodai-Log $Ctx.Root ('clock off ' + $Ctx.SkewSec + ' s: w32tm /resync /nowait') }
      catch { Dodai-Log $Ctx.Root ('w32tm failed: ' + $_.Exception.Message) }
    }
  }
  # what Dodai-Self tells: off by more than 10 min = told once for this drift; back within 2 min = told once
  $Ctx.ClockOff = ($Ctx.ServerUtc -and $abs -gt 600)
  $Ctx.ClockOk = ($Ctx.ServerUtc -and $abs -le 120)
}

# ---------------------------------------------------------------- the api.github.com budget (no key: 60 an hour per address)
$script:ApiCap = 55     # 5 left over for a person looking at the same address by hand
function Dodai-ApiTake($Ctx) {
  $f = Join-Path $Ctx.DodaiState 'api-kai.txt'
  $hour = $Ctx.Now.ToString('yyyyMMddHH')
  $n = 0
  try { if (Test-Path -LiteralPath $f) { $a = ([IO.File]::ReadAllText($f)).Trim().Split(' '); if ($a.Length -ge 2 -and $a[0] -eq $hour) { $n = [int]$a[1] } } } catch {}
  if ($n -ge $script:ApiCap) { Dodai-Log $Ctx.Root ('api budget used up this hour (' + $n + ')'); return $false }
  [IO.File]::WriteAllText($f, $hour + ' ' + ($n + 1), $script:U8)
  return $true
}

function Dodai-AddReaders($Ctx) {
  # the readers find the context through $global:SandaimeCtx (no GetNewClosure: its module scope hides our functions)
  $global:SandaimeCtx = $Ctx
  # GetPublic: text of a file in a public repo, no key. $null = could not read (that is NOT "stopped").
  $Ctx.GetPublic = {
    param([string]$repo, [string]$branch, [string]$path)
    $Ctx = $global:SandaimeCtx
    $key = 'pub|' + $repo + '|' + $branch + '|' + $path
    if ($Ctx.Cache.ContainsKey($key)) { return $Ctx.Cache[$key] }
    $txt = $null
    if ($Ctx.Fake) {
      if ($Ctx.NetOk -and (Dodai-NetCap 15000) -gt 0) {
        if (Dodai-FakeOk @($repo, $branch, $path)) {
          $fp = Join-Path (Join-Path (Join-Path $Ctx.FakeDir ($repo -replace '/', '\')) $branch) ($path -replace '/', '\')
          if (Test-Path -LiteralPath $fp) { $txt = [IO.File]::ReadAllText($fp, (New-Object System.Text.UTF8Encoding($false))) }
        }
      }
    } elseif ($Ctx.NetOk) {
      $u = 'https://raw.githubusercontent.com/' + $repo + '/' + $branch + '/' + $path
      $r = Dodai-Http $u 'GET' $null $null 15000
      if ($r.ok) { $txt = $r.text } else { Dodai-Log $Ctx.Root ('read failed ' + $repo + '/' + $branch + '/' + $path + ' ' + $r.code + ' ' + (Dodai-Mask $r.err)) }
    }
    $Ctx.Cache[$key] = $txt
    return $txt
  }
  # GetCommits: newest N commits of a branch (api.github.com, no key: 60 a hour per address; cached within the round)
  # GetCommits: newest N commits of a branch (api.github.com, no key).
  #   * One ask per repo+branch, always 50 (or more if N is bigger); a smaller N takes the head of it.
  #   * The answer is kept on disk 15 minutes and reused across rounds (CommitTtlMin), so 4 branches cost
  #     at most 16 asks an hour. Every ask goes through the hour budget (Dodai-ApiTake).
  #   * RETURNS A PLAIN ARRAY (unrolled). Roles ALWAYS wrap the call: @(& $Ctx.GetCommits r b n)
  #     (one commit comes back as one hashtable, none as nothing; @() makes both an array).
  #   * 304 is NOT free without a key (GitHub: only "correctly authorized" conditional requests are not
  #     counted), so no ETag is sent; the disk copy does the saving.
  $Ctx.GetCommits = {
    param([string]$repo, [string]$branch, [int]$n)
    $Ctx = $global:SandaimeCtx
    if ($null -eq $Ctx.Flags) { $Ctx.Flags = @{} }
    $Ctx.Flags.CommitsFail = $false
    if ($n -lt 1) { $n = 1 }
    $per = [Math]::Max(50, $n)
    $key = 'com|' + $repo + '|' + $branch
    $all = $null
    if ($Ctx.Cache.ContainsKey($key) -and [int]$Ctx.CacheN[$key] -ge $n) { $all = $Ctx.Cache[$key] }
    if ($null -eq $all) {
      $txt = $null
      if ($Ctx.Fake) {
        if ($Ctx.NetOk -and (Dodai-NetCap 15000) -gt 0) {
          $fp = Join-Path (Join-Path $Ctx.FakeDir ($repo -replace '/', '\')) ('commits-' + $branch + '.json')
          if ((Dodai-FakeOk @($repo, $branch)) -and (Test-Path -LiteralPath $fp)) { $txt = [IO.File]::ReadAllText($fp, (New-Object System.Text.UTF8Encoding($false))) }
        }
      } elseif ($Ctx.NetOk) {
        $ed = Join-Path $Ctx.DodaiState 'commits'
        if (-not (Test-Path -LiteralPath $ed)) { New-Item -ItemType Directory -Force -Path $ed | Out-Null }
        $bf = Join-Path $ed ((($repo + '_' + $branch) -replace '[^A-Za-z0-9_.-]', '_') + '.json')
        $fresh = $false
        if (Test-Path -LiteralPath $bf) {
          $fi = Get-Item -LiteralPath $bf
          $ttl = 15; if ($Ctx.CommitTtlMin) { $ttl = [int]$Ctx.CommitTtlMin }
          $firstLine = ''
          try { $firstLine = ([IO.File]::ReadAllLines($bf))[0] } catch {}
          if ($firstLine -match '^#per=([0-9]+)$' -and [int]$Matches[1] -ge $per -and ((Get-Date) - $fi.LastWriteTime).TotalMinutes -lt $ttl) { $fresh = $true }
        }
        if ($fresh) {
          $lines = [IO.File]::ReadAllLines($bf, (New-Object System.Text.UTF8Encoding($false)))
          $txt = ($lines[1..($lines.Length - 1)] -join "`n")
        } elseif ((Dodai-NetCap 15000) -gt 0 -and (Dodai-ApiTake $Ctx)) {
          $u = 'https://api.github.com/repos/' + $repo + '/commits?sha=' + $branch + '&per_page=' + $per
          $r = Dodai-Http $u 'GET' $null $null 15000
          if ($r.ok) {
            $txt = $r.text
            [IO.File]::WriteAllText($bf, ('#per=' + $per + "`n" + $txt), (New-Object System.Text.UTF8Encoding($false)))
          } else { Dodai-Log $Ctx.Root ('commits failed ' + $repo + ' ' + $branch + ' ' + $r.code) }
        } elseif (Test-Path -LiteralPath $bf) {
          # over the budget: an older copy is better than nothing (it says how old in the log)
          $lines = [IO.File]::ReadAllLines($bf, (New-Object System.Text.UTF8Encoding($false)))
          $txt = ($lines[1..($lines.Length - 1)] -join "`n")
          Dodai-Log $Ctx.Root ('commits over budget, old copy used: ' + $repo + ' ' + $branch)
        }
      }
      $all = @()
      $arr = Dodai-FromJsonOne $txt
      $why = ''
      if ($null -eq $txt -or $txt.Trim() -eq '') { $why = 'no text' }
      elseif (Dodai-Yomenai $arr) { $why = 'json unreadable' }
      elseif ($null -eq $arr) { $why = 'text but no json' }
      elseif (-not ($arr -is [object[]])) { $why = 'answer not a list' }
      if ($why) {
        # NOT "no commits": not kept in Cache (the next call tries again); returns nothing with
        # $Ctx.Flags.CommitsFail = $true (Flags is one hashtable shared by every role copy of $Ctx).
        if ($why -ne 'no text') { Dodai-Log $Ctx.Root ('commits ' + $why + ' ' + $repo + ' ' + $branch) }
        $Ctx.Flags.CommitsFail = $true
        return
      }
      if ($arr) {
        foreach ($c in $arr) {
          try {
            $at = [DateTime]::Parse([string]$c['commit']['committer']['date'], [Globalization.CultureInfo]::InvariantCulture,
              ([Globalization.DateTimeStyles]::AdjustToUniversal -bor [Globalization.DateTimeStyles]::AssumeUniversal)).AddHours(9)
            $all += ,@{ sha = [string]$c['sha']; at = $at; msg = [string]$c['commit']['message'] }
          } catch {}
        }
      }
      $Ctx.Cache[$key] = $all
      $Ctx.CacheN[$key] = $per
    }
    $m = [Math]::Min($n, $all.Count)
    if ($m -le 0) { return }
    return $all[0..($m - 1)]
  }
  # ApiTake: roles that ask api.github.com themselves call this first; $false = over the hour budget, skip.
  $Ctx.ApiTake = { Dodai-ApiTake $global:SandaimeCtx }
  # GetPublicStatus: like GetPublic, but also the status: @{ Code = <int, 0 = no answer (time-out / net cut)>; Body = <text or $null> }.
  #   Body is given only for 200. raw.githubusercontent.com does not count toward the api budget (no ApiTake).
  #   Fake: <FakeDir>\<owner>\<repo>\<branch or sha>\<path> = 200; '<path>.503' = 503; otherwise 404; net-down = 0.
  $Ctx.GetPublicStatus = {
    param([string]$repo, [string]$branch, [string]$path)
    $Ctx = $global:SandaimeCtx
    $key = 'pst|' + $repo + '|' + $branch + '|' + $path
    if ($Ctx.Cache.ContainsKey($key)) { return $Ctx.Cache[$key] }
    $res = @{ Code = 0; Body = $null }
    if ($Ctx.Fake) {
      if ($Ctx.NetOk -and (Dodai-NetCap 15000) -gt 0) {
        $fp = Join-Path (Join-Path (Join-Path $Ctx.FakeDir ($repo -replace '/', '\')) $branch) ($path -replace '/', '\')
        if (-not (Dodai-FakeOk @($repo, $branch, $path))) { $res.Code = 0 }
        elseif (Test-Path -LiteralPath $fp) { $res.Code = 200; $res.Body = [IO.File]::ReadAllText($fp, (New-Object System.Text.UTF8Encoding($false))) }
        elseif (Test-Path -LiteralPath ($fp + '.503')) { $res.Code = 503 }
        else { $res.Code = 404 }
      }
    } elseif ($Ctx.NetOk) {
      $r = Dodai-Http ('https://raw.githubusercontent.com/' + $repo + '/' + $branch + '/' + $path) 'GET' $null $null 15000
      $res.Code = [int]$r.code
      if ($r.ok) { $res.Body = $r.text }
    }
    $Ctx.Cache[$key] = $res
    return $res
  }
  # GetUrlStatus: a github.com / raw.githubusercontent.com address only (others: Code 0, never read).
  #   Returns @{ Code = <int, 0 = no answer / not allowed>; Body = <text, cut at 64 KB, only for 200> }. No ApiTake.
  #   Fake: <FakeDir>\url\<address with / and : made _> = 200; '<name>.404' = 404; '<name>.503' = 503; none = 404.
  #         (also read, for the sumi stand-in: <FakeDir>\patch\<last part> and '<last part>.status')
  $Ctx.GetUrlStatus = {
    param([string]$url)
    $Ctx = $global:SandaimeCtx
    $res = @{ Code = 0; Body = $null }
    if ($url -notmatch '^https://(github\.com|raw\.githubusercontent\.com)/') { return $res }
    $key = 'ust|' + $url
    if ($Ctx.Cache.ContainsKey($key)) { return $Ctx.Cache[$key] }
    if ($Ctx.Fake) {
      if ($Ctx.NetOk -and (Dodai-NetCap 15000) -gt 0) {
        $nm = ($url -replace '\?.*$', '') -replace '[/:]', '_'
        $last = (($url -replace '\?.*$', '') -split '/')[-1]
        $fp = Join-Path (Join-Path $Ctx.FakeDir 'url') $nm
        $pp = Join-Path (Join-Path $Ctx.FakeDir 'patch') $last
        if (-not (Dodai-FakeOk @($nm, $last))) { $res.Code = 0 }
        elseif (Test-Path -LiteralPath $fp) { $res.Code = 200; $res.Body = [IO.File]::ReadAllText($fp, (New-Object System.Text.UTF8Encoding($false))) }
        elseif (Test-Path -LiteralPath ($fp + '.503')) { $res.Code = 503 }
        elseif (Test-Path -LiteralPath ($fp + '.404')) { $res.Code = 404 }
        elseif (Test-Path -LiteralPath ($pp + '.status')) { $res.Code = [int](([IO.File]::ReadAllText($pp + '.status')).Trim()) }
        elseif (Test-Path -LiteralPath $pp) { $res.Code = 200; $res.Body = [IO.File]::ReadAllText($pp, (New-Object System.Text.UTF8Encoding($false))) }
        else { $res.Code = 404 }
      }
    } elseif ($Ctx.NetOk) {
      $r = Dodai-Http $url 'GET' $null $null 15000 $null 65536 -NoRedirect
      $res.Code = [int]$r.code
      if ($r.ok) { $res.Body = $r.text }
    }
    if ($res.Body -and $res.Body.Length -gt 65536) { $res.Body = $res.Body.Substring(0, 65536) }
    $Ctx.Cache[$key] = $res
    return $res
  }
  # GetUrl: any public page (github.io etc.), no key. Fake: <FakeDir>\pages\<last part of the path>. $null = could not read.
  $Ctx.GetUrl = {
    param([string]$url)
    $Ctx = $global:SandaimeCtx
    $key = 'url|' + ($url -replace '\?.*$', '')
    if ($Ctx.Cache.ContainsKey($key)) { return $Ctx.Cache[$key] }
    $txt = $null
    if ($Ctx.Fake) {
      if ($Ctx.NetOk -and (Dodai-NetCap 15000) -gt 0) {
        $nm = (($url -replace '\?.*$', '') -split '/')[-1]
        $fp = Join-Path (Join-Path $Ctx.FakeDir 'pages') $nm
        if ((Dodai-FakeOk @($nm)) -and (Test-Path -LiteralPath $fp)) { $txt = [IO.File]::ReadAllText($fp, (New-Object System.Text.UTF8Encoding($false))) }
      }
    } elseif ($Ctx.NetOk) {
      $r = Dodai-Http $url 'GET' $null $null 15000
      if ($r.ok) { $txt = $r.text } else { Dodai-Log $Ctx.Root ('page failed ' + ($url -replace '\?.*$', '') + ' ' + $r.code) }
    }
    $Ctx.Cache[$key] = $txt
    return $txt
  }
  # Two answers, told apart:
  #   read     : the object as before (a list of 2 or more = an array, of 1 = its one item), and an EMPTY
  #              list [] as an empty array (NOT $null); Flags.JsonFail = $false
  #   not read : no text, bad JSON, or the config-init failure: $null with Flags.JsonFail = $true
  # (JsonFail is set back to $false first on every call; read it right after the call.) A role that keeps
  # the answer in its own function must give it back with "return ,$x" or the empty array is lost.
  $Ctx.FromJson = {
    param([string]$s)
    $fl = $null; if ($null -ne $global:SandaimeCtx) { $fl = $global:SandaimeCtx.Flags }
    if ($null -ne $fl) { $fl.JsonFail = $false }
    $o = Dodai-FromJsonOne $s
    $bad = (($null -eq $o) -or (Dodai-Yomenai $o))
    if ($null -ne $fl) { $fl.JsonFail = $bad }
    if ($bad) { return $null }
    if ($o -is [object[]] -and $o.Length -eq 0) { return ,$o }
    return $o
  }
}

# ---------------------------------------------------------------- notices
function Dodai-Saki([string]$Root) {
  $f = Join-Path $Root 'saki.txt'
  if (-not (Test-Path -LiteralPath $f)) { return $null }
  $s = ([IO.File]::ReadAllText($f, $script:U8)).Trim().TrimStart([char]0xFEFF).Trim()
  if ($s -notmatch '^[A-Za-z0-9_-]{1,64}$') { return $null }
  return $s
}

function Dodai-Send($Ctx, [string]$title, [int]$prio, [string]$suffix, [string]$detail) {
  # the task is cut at 240 s; a name lookup (DNS) is outside HttpWebRequest's time limit, so the round's own
  # clock is looked at here: after 210 s nothing more is sent (not marked as sent: the next round tries again)
  # w1229: while the third machine itself rests (Dodai-YasumiSan, the panel button), no notice goes to the phone.
  #   Only the quiet "alive" topic (-iki) still goes out. Not marked as sent, so after "off" things go on as before.
  if ($Ctx.YasumiSan -and $suffix -ne '-iki') { Dodai-Log $Ctx.Root ('resting (yasumi3): not sent: ' + $title); return $false }
  if ($script:RoundSw -and (Dodai-ElapsedMs) -gt 210000) { Dodai-Log $Ctx.Root ('not sent, round over 210 s: ' + $title); return $false }
  # one notice to the phone. Fake: a line in fake-out.txt only. The target name is never written to a log.
  if ($Ctx.Fake) {
    if (-not $Ctx.NetOk) { return $false }
    $line = $Ctx.Now.ToString('yyyy-MM-dd HH:mm') + "`t" + 'p' + $prio + "`t" + 'saki' + $suffix + "`t" + $title
    if ($detail) { $line += "`t" + ($detail -replace "[`r`n`t]", ' ') }
    $line += "`r`n"
    [IO.File]::AppendAllText((Join-Path $Ctx.Root 'fake-out.txt'), $line, $script:U8)
    return $true
  }
  if (-not $Ctx.NetOk) { return $false }
  $msg = $title; if ($detail) { $msg = $title + "`n" + (Dodai-Mask $detail) }
  $saki = Dodai-Saki $Ctx.Root
  if (-not $saki) { Dodai-Log $Ctx.Root 'no saki.txt (or bad form): not sent'; return $false }
  $json = '{"topic":"' + (Dodai-JsonEsc ($saki + $suffix)) + '","title":"' + (Dodai-JsonEsc $title) +
          '","message":"' + (Dodai-JsonEsc $msg) + '","priority":' + $prio + '}'
  $r = Dodai-Http 'https://ntfy.sh/' 'POST' ($script:U8.GetBytes($json)) 'application/json; charset=utf-8' 15000
  Dodai-Log $Ctx.Root ('send ' + $r.code + ' p' + $prio + ' ' + $title)
  return $r.ok
}

function Dodai-Deliver($Ctx, $items) {
  # The once-only ledger, shared by every role.
  #   * Kind other than modori: rung only after the same Key came back in Need rounds IN A ROW
  #     (Need: the item's own value, else 2; asa 1). One miss is never rung. Then rung once until let go.
  #   * Kind=modori: rung once, and only if that Key had been rung.
  #   * A failed send is not marked, so the next round tries again.
  #   * While the third machine's own net is cut (NetOk false) nothing moves: no counting, no letting go.
  $actF = Join-Path $Ctx.DodaiState 'kane.txt'      # Key -> "<kind>`t<epoch>"  (rung, waiting for modori / let-go)
  $cntF = Join-Path $Ctx.DodaiState 'tsuzuki.txt'   # Key -> rounds in a row seen, not yet rung
  $qF   = Join-Path $Ctx.DodaiState 'shizuka.txt'   # Key -> quiet rounds of a rung key that no role reports now
  $act = Dodai-ReadKv $actF; $cnt = Dodai-ReadKv $cntF; $quiet = Dodai-ReadKv $qF
  if (-not $Ctx.NetOk) { return }
  $seen = @{}
  $ready = @{}      # Kind -> list of @{k; it} that reached Need this round
  foreach ($it in $items) {
    if (-not $it -or -not $it.Key) { continue }
    $k = ([string]$it.Key) -replace '[=\r\n\t]', '_'
    if ($seen.ContainsKey($k)) { continue }
    $seen[$k] = $true
    if ($it.Kind -eq 'modori') {
      if ($act.ContainsKey($k)) {
        if (Dodai-Send $Ctx ([string]$it.Text) 3 '' ([string]$it.Detail)) { $act.Remove($k); $quiet.Remove($k) }
      }
      $cnt.Remove($k)
      continue
    }
    if ($act.ContainsKey($k)) { $quiet.Remove($k); continue }
    $need = 2
    if ($it.Kind -eq 'asa') { $need = 1 }
    if ($it.Need -is [int] -and $it.Need -ge 1) { $need = $it.Need }
    $n = 0; if ($cnt[$k] -match '^[0-9]+$') { $n = [int]$cnt[$k] }
    $n++
    $cnt[$k] = [string]$n
    if ($n -lt $need) { continue }
    $kind = [string]$it.Kind
    if (-not $ready.ContainsKey($kind)) { $ready[$kind] = @() }
    $ready[$kind] += ,@{ k = $k; it = $it }
  }
  # send. Not too many: more than 3 new of one Kind in one round go out as ONE notice ("... and N more"),
  # and every Key in it is marked as rung.
  foreach ($kind in @($ready.Keys)) {
    $list = $ready[$kind]
    $p = 4; if ($kind -eq 'asa') { $p = 2 }
    if ($list.Count -le 3) {
      foreach ($x in $list) {
        if (Dodai-Send $Ctx ([string]$x.it.Text) $p '' ([string]$x.it.Detail)) { $act[$x.k] = $kind + "`t" + $Ctx.NowEpoch; $cnt.Remove($x.k) }
      }
    } else {
      $first = $list[0].it
      $title = [string]$first.Text + (Dodai-T $Ctx 'HOKA' ($list.Count - 1))
      if (Dodai-Send $Ctx $title $p '' ([string]$first.Detail)) {
        foreach ($x in $list) { $act[$x.k] = $kind + "`t" + $Ctx.NowEpoch; $cnt.Remove($x.k) }
      }
    }
  }
  # which role said each Key (so a role resting this round, see kankaku.txt, does not lose its counts)
  $roleF = Join-Path $Ctx.DodaiState 'key-yaku.txt'
  $kr = Dodai-ReadKv $roleF
  foreach ($it in $items) { if ($it -and $it.Key -and $it.Role) { $kr[(([string]$it.Key) -replace '[=\r\n\t]', '_')] = [string]$it.Role } }
  $rest = @{}; if ($Ctx.Resting) { foreach ($r in $Ctx.Resting) { $rest[[string]$r] = $true } }
  # a Key seen in a row but missing this round starts again from 0 (unless its role rested this round)
  foreach ($k in @($cnt.Keys)) { if (-not $seen.ContainsKey($k) -and -not $rest.ContainsKey([string]$kr[$k])) { $cnt.Remove($k) } }
  # rung Keys no role reports any more: tomari waits for its own modori; the others are let go after
  # 3 quiet rounds, so the same trouble can ring again another time
  foreach ($k in @($act.Keys)) {
    if ($seen.ContainsKey($k)) { continue }
    if ($rest.ContainsKey([string]$kr[$k])) { continue }
    $kind = ($act[$k] -split "`t")[0]
    if ($kind -eq 'tomari') { continue }
    $n = 0; if ($quiet[$k] -match '^[0-9]+$') { $n = [int]$quiet[$k] }
    $n++
    if ($n -ge 3) { $act.Remove($k); $quiet.Remove($k) } else { $quiet[$k] = [string]$n }
  }
  foreach ($k in @($kr.Keys)) { if (-not $act.ContainsKey($k) -and -not $cnt.ContainsKey($k)) { $kr.Remove($k) } }
  Dodai-WriteKv $actF $act; Dodai-WriteKv $cntF $cnt; Dodai-WriteKv $qF $quiet; Dodai-WriteKv $roleF $kr
}

function Dodai-Self($Ctx, $ds) {
  # The third machine's own troubles, told after they end (they cannot be told while they last).
  $lastRound = 0L; if ($ds.lastRound -match '^[0-9]+$') { $lastRound = [long]$ds.lastRound }
  # 1) it stood still itself (power cut, sleep, the task not running). Rounds are every 5 minutes; 15 = 3 missed.
  if ($lastRound -gt 0 -and ($Ctx.NowEpoch - $lastRound) -gt 900 -and -not $ds.gapFrom) {
    $ds.gapFrom = [string]$lastRound; $ds.gapTo = [string]$Ctx.NowEpoch
    # w1063: what the gap was measured from, with dates, so the reason can be read later in mihari.log
    try {
      $srv = 'no'; if ($Ctx.ServerUtc) { $srv = 'yes' }
      Dodai-Log $Ctx.Root ('gap found: last round ' + $script:Epoch0.AddSeconds($lastRound).AddHours(9).ToString('yyyy-MM-dd HH:mm:ss') +
        ' now ' + $Ctx.Now.ToString('yyyy-MM-dd HH:mm:ss') + ' server-time=' + $srv + ' skew=' + $Ctx.SkewSec + ' kidou=' + [bool]$Ctx.Kidou)
    } catch {}
  }
  # 0) a start-up (power on, restart): told once per start, waiting for the net if it is not up yet.
  #    It carries the gap, so the gap line is not sent again for the same stop.
  if ($Ctx.Kidou) { $ds.kidouAt = [string]$Ctx.NowEpoch; if ($lastRound -gt 0) { $ds.kidouPrev = [string]$lastRound } }
  if ($ds.kidouAt -and $Ctx.NetOk) {
    $prev = '?'; if ($ds.kidouPrev -match '^[0-9]+$') { $prev = Dodai-HMs $ds.kidouPrev }
    $kAt = Dodai-HMs $ds.kidouAt
    if (Dodai-Send $Ctx (Dodai-T $Ctx 'SAN_KIDOU' $kAt $prev) 3 '') {
      $ds.Remove('kidouAt'); $ds.Remove('kidouPrev'); $ds.Remove('gapFrom'); $ds.Remove('gapTo')
    }
  }
  if ($ds.gapFrom -and $Ctx.NetOk) {
    $gF = Dodai-HMs $ds.gapFrom; $gT = Dodai-HMs $ds.gapTo
    if (Dodai-Send $Ctx (Dodai-T $Ctx 'SAN_GAP' $gF $gT) 3 '') { $ds.Remove('gapFrom'); $ds.Remove('gapTo') }
  }
  # 2) its own net was cut. That is not the first or second machine stopping: while cut, the roles get
  #    NetOk=false and say nothing. Rung once after it comes back, only when it lasted 10 minutes or more.
  if (-not $Ctx.NetOk) {
    if (-not $ds.netFrom) { $ds.netFrom = [string]$Ctx.NowEpoch }
    $ds.netTo = [string]$Ctx.NowEpoch
  } elseif ($ds.netFrom) {
    $from = [long]$ds.netFrom; $to = $Ctx.NowEpoch
    if (($to - $from) -ge 600) {
      $nF = Dodai-HMs $from; $nT = Dodai-HMs $to
      if (Dodai-Send $Ctx (Dodai-T $Ctx 'SAN_NET' $nF $nT) 3 '') { $ds.Remove('netFrom'); $ds.Remove('netTo') }
    } else { $ds.Remove('netFrom'); $ds.Remove('netTo') }
  }
  # the clock: one notice per drift (the hourly re-set attempts above do not ring again), one when it is right again
  if ($Ctx.NetOk -and $Ctx.ClockOff -and -not $ds.tokeiNoted) {
    if (Dodai-Send $Ctx (Dodai-T $Ctx 'SAN_TOKEI' $Ctx.SkewSec) 2 '') { $ds.tokeiNoted = [string]$Ctx.NowEpoch }
  } elseif ($Ctx.NetOk -and $Ctx.ClockOk -and $ds.tokeiNoted) {
    if (Dodai-Send $Ctx (Dodai-T $Ctx 'SAN_TOKEI_MODORI' $Ctx.SkewSec) 2 '') { $ds.Remove('tokeiNoted') }
  }
  # 3) "alive" for the cloud bell: a quiet topic (<saki>-iki), every 30 min, priority 1. The phone does not
  #    subscribe to it, so nothing rings; the cloud stall-ring can read it with the topic it already holds.
  $ikiAt = 0L; if ($ds.ikiAt -match '^[0-9]+$') { $ikiAt = [long]$ds.ikiAt }
  if ($Ctx.NetOk -and ($Ctx.NowEpoch - $ikiAt) -ge 1800) {
    # w1087: the set's number and when it was put in follow the time (readers match only '^sandaime ')
    # w1199 ban 9: the tail says when the first / second machine's own sheet was last read with its time
    #   (roles\tomari.ps1 keeps mita1 / mita2 in state\tomari\tomari.txt; never read = 0). The head is unchanged.
    $m1 = '0'; $m2 = '0'
    try {
      $tk = Dodai-ReadKv (Join-Path (Join-Path (Join-Path $Ctx.Root 'state') 'tomari') 'tomari.txt')
      if ([string]$tk['mita1'] -match '^[0-9]+$') { $m1 = [string]$tk['mita1'] }
      if ([string]$tk['mita2'] -match '^[0-9]+$') { $m2 = [string]$tk['mita2'] }
    } catch { $m1 = '0'; $m2 = '0' }
    if (Dodai-Send $Ctx ('sandaime ' + $Ctx.Now.ToString('yyyy-MM-dd HH:mm') + ' ban ' + $Ctx.Ban + ' kae ' + $Ctx.Kae + ' mita1 ' + $m1 + ' mita2 ' + $m2) 1 '-iki') { $ds.ikiAt = [string]$Ctx.NowEpoch }
  }
  $ds.lastRound = [string]$Ctx.NowEpoch
}

# ---------------------------------------------------------------- a role that falls (an exception out of Invoke-Role_<name>)
# The waker treats a fallen role like a resting one (its counts and rung Keys stay in the ledger, Dodai-Deliver).
# Here: state\dodai\yaku-ochi.txt   <name>=<falls in a row>   <name>.told=<epoch the "keeps falling" notice went>
#   * the 3rd fall in a row: ONE notice "role <name> keeps falling" (a failed send is tried again next round)
#   * the first round it runs again: ONE notice "role <name> works again", only if the first one went out
#   * a role that rests (kankaku.txt, the time line) changes nothing here
#   $fell: name -> the exception text; $ran: name -> $true (ran and came back without an exception)
function Dodai-YakuOchi($Ctx, $fell, $ran) {
  $f = Join-Path $Ctx.DodaiState 'yaku-ochi.txt'
  $h = Dodai-ReadKv $f
  foreach ($name in @($fell.Keys)) {
    $n = 0; if ($h[$name] -match '^[0-9]+$') { $n = [int]$h[$name] }
    $n++
    $h[$name] = [string]$n
    if ($n -ge 3 -and -not $h.ContainsKey($name + '.told')) {
      $why = Dodai-Mask ([string]$fell[$name])
      if ($why.Length -gt 200) { $why = $why.Substring(0, 200) }
      if (Dodai-Send $Ctx (Dodai-T $Ctx 'SAN_YAKU_OCHI' $name $n) 4 '' $why) { $h[$name + '.told'] = [string]$Ctx.NowEpoch }
    }
  }
  foreach ($name in @($ran.Keys)) {
    if ($h.ContainsKey($name + '.told')) {
      if (Dodai-Send $Ctx (Dodai-T $Ctx 'SAN_YAKU_MODORI' $name $Ctx.Now.ToString('HH:mm')) 3 '') { $h.Remove($name + '.told'); $h.Remove($name) }
    } else { $h.Remove($name) }
  }
  Dodai-WriteKv $f $h
}
# ---------------------------------------------------------------- w1115: the rest mark ("yasumi")
# While the plan is out (Claude Code answers "no plan / sign in again"), the first and second machines put ONE signed
# line in their public state: first = koushu-state main state.json "yasumi", second = nidaime iki/iki.json "yasumi".
#   * line: "yasumi1 <from> <until> <nonce16hex> <hmac64hex>", hmac = HMAC-SHA256 over "yasumi1|<from>|<until>|<nonce>"
#     (the same shape as the aizu signal). Keys, never kept in a file for the first machine (set 4a):
#       first  = HMAC-SHA256(key = UTF-8 bytes of the saki.txt text, "yasumi1-kagi-ichi") as 64 hex -> 32 bytes
#                (the first machine makes the same from its own copy of the same name, rc-ntfy-topic.txt)
#       second = aizu-kagi-ni.txt (64 hex, next to saki.txt), unchanged by set 4a.
#     Fake: saki.txt / aizu-kagi-ni.txt in FakeDir. Neither the name nor a key is ever logged.
#     The public text is only the word "yasumi1" and numbers.
#   * Taken only when: the shape is right, until > from, until - from <= 12 h (+60 s), from is not more than 5 min
#     ahead, the signature is right (no good signature = not taken, only logged), now < until (a mark past its end
#     does nothing), AND the sheet that carries it is fresh (first: state.json "at" within aliveSec + 600 s, second:
#     iki.json "t" within 1500 s, the same lines as the aizu role). A machine that stopped with a mark on its last
#     sheet is NOT kept quiet: its old sheet does not count and has no 30 min tail either, so tomari tells the stop
#     from that very round.
#   * Could not read (no net, 404, bad JSON) = do not know: the last good mark of that machine still counts, up to its
#     own until and at most 30 min after the round that last read it good (kept in state\dodai\yasumi.txt). A kept
#     mark does not move the tail, so the quiet ends 30 min after the last good read, not later.
#   * Effect, for each machine on its own ($Ctx.YasumiIchi / $Ctx.YasumiNi): every role still runs (counts go on), but
#     before the delivery the items about a resting machine are dropped (Dodai-YasumiWho: tomari.ichi.* / tomari.ni.*,
#     aizu.ni.*, hen-ichidai-* / hen-doudou* / hen-nidaime-*, mio-stale-* / mio-kekka-*, sumi-*), and roles\aizu.ps1
#     sends no signal to a resting machine. The other machine's tomari and aizu go on as always. Each machine stays
#     quiet 30 min after the last round that read its mark good (YasumiTailSec) so counts made while resting do not
#     ring at once; no tail when its sheet went old.
#     The beat (iki.txt), Dodai-Self, the net mending, the hourly fetch and the other items go on as always.
#   * The second machine coming back (its mark was good and is now taken away on a fresh sheet, not run out) = one
#     line to the phone (YASUMI_NI_MODORI). The first machine tells the phone itself.
$script:YasumiMaxSec = 43200
$script:YasumiTailSec = 1800
$script:YasumiKeepSec = 1800
function Dodai-HexOf([byte[]]$b) { $s = New-Object Text.StringBuilder; foreach ($x in $b) { [void]$s.Append($x.ToString('x2')) }; return $s.ToString() }
function Dodai-YasumiKey($Ctx, [string]$who) {
  $kdir = $Ctx.Root; if ($Ctx.Fake) { $kdir = $Ctx.FakeDir }
  $h = ''
  if ($who -eq 'ichi') {
    $saki = Dodai-Saki $kdir
    if (-not $saki) { return $null }
    $m = New-Object System.Security.Cryptography.HMACSHA256
    $m.Key = $script:U8.GetBytes($saki)
    $h = Dodai-HexOf ($m.ComputeHash($script:U8.GetBytes('yasumi1-kagi-ichi')))
    $m.Clear(); $saki = ''
  } else {
    $p = Join-Path $kdir ('aizu-kagi-' + $who + '.txt')
    try { if (Test-Path -LiteralPath $p) { $h = ([IO.File]::ReadAllText($p)).Trim().TrimStart([char]0xFEFF).Trim() } } catch { $h = '' }
  }
  if ($h -notmatch '^[0-9a-f]{64}$') { return $null }
  $b = New-Object byte[] 32
  for ($i = 0; $i -lt 32; $i++) { $b[$i] = [Convert]::ToByte($h.Substring($i * 2, 2), 16) }
  return ,$b
}
# returns @{ Ok; Until; Why }. Why is one of: none, shape, span, ahead, nokey, sign, past, ok
function Dodai-YasumiCheck($Ctx, [string]$line, [string]$who) {
  $r = @{ Ok = $false; Until = 0L; Why = 'none' }
  if (-not $line) { return $r }
  if ($line -cnotmatch '^yasumi1 ([0-9]{9,11}) ([0-9]{9,11}) ([0-9a-f]{16}) ([0-9a-f]{64})$') { $r.Why = 'shape'; return $r }
  $from = [long]$Matches[1]; $until = [long]$Matches[2]; $nonce = $Matches[3]; $sig = $Matches[4]
  $NE = [long]$Ctx.NowEpoch
  if ($until -le $from -or ($until - $from) -gt ($script:YasumiMaxSec + 60)) { $r.Why = 'span'; return $r }
  if ($from -gt ($NE + 300)) { $r.Why = 'ahead'; return $r }
  $key = Dodai-YasumiKey $Ctx $who
  if ($null -eq $key) { $r.Why = 'nokey'; return $r }
  $m = New-Object System.Security.Cryptography.HMACSHA256
  $m.Key = $key
  $want = Dodai-HexOf ($m.ComputeHash($script:U8.GetBytes('yasumi1|' + $from + '|' + $until + '|' + $nonce)))
  $m.Clear()
  if ($want -cne $sig) { $r.Why = 'sign'; return $r }
  if ($NE -ge $until) { $r.Why = 'past'; $r.Until = $until; return $r }
  $r.Ok = $true; $r.Until = $until; $r.Why = 'ok'
  return $r
}
# is the sheet fresh (the same lines as roles\aizu.ps1). $null = could not tell
function Dodai-YasumiFresh($Ctx, $j, [string]$who) {
  $NE = [long]$Ctx.NowEpoch
  try {
    if ($who -eq 'ichi') {
      if (-not $j.ContainsKey('at') -or $null -eq $j['at']) { return $false }
      $al = 1080L; if ($j.ContainsKey('aliveSec') -and $null -ne $j['aliveSec']) { $al = [long]$j['aliveSec'] }
      return (($NE - [long]$j['at']) -le ($al + 600))
    }
    if (-not $j.ContainsKey('t') -or -not $j['t']) { return $false }
    $t = [DateTime]::ParseExact(([string]$j['t']).Substring(0, 19), 'yyyy-MM-ddTHH:mm:ss', [Globalization.CultureInfo]::InvariantCulture)
    $tE = [long](($t.AddHours(-9) - $script:Epoch0).TotalSeconds)
    return (($NE - $tE) -le 1500)
  } catch { return $false }
}
function Dodai-Yasumi($Ctx) {
  $Ctx.Yasumi = $false; $Ctx.YasumiIchi = $false; $Ctx.YasumiNi = $false
  $f = Join-Path $Ctx.DodaiState 'yasumi.txt'
  $st = Dodai-ReadKv $f
  $NE = [long]$Ctx.NowEpoch
  $places = @(@('ichi', 'main', 'state.json'), @('ni', 'nidaime', 'iki/iki.json'))
  foreach ($pl in $places) {
    $who = $pl[0]
    $good = $false
    $txt = $null
    if ($Ctx.NetOk) { $txt = & $Ctx.GetPublic 'kfsr148-art/koushu-state' $pl[1] $pl[2] }
    $j = $null; if ($txt) { $j = & $Ctx.FromJson $txt }
    $read = ($j -is [Collections.IDictionary] -and -not (Dodai-Yomenai $j))
    $kept = 0L; if ($st[$who + 'Until'] -match '^[0-9]+$') { $kept = [long]$st[$who + 'Until'] }
    $seen = 0L; if ($st[$who + 'SeenAt'] -match '^[0-9]+$') { $seen = [long]$st[$who + 'SeenAt'] }
    if (-not $read) {
      # do not know: the last good mark counts up to its own end, and at most 30 min after it was last read good
      if ($st[$who + 'On'] -eq '1' -and $kept -gt $NE -and ($NE - $seen) -lt $script:YasumiKeepSec) { $good = $true }
    } else {
      $line = ''; try { if ($j.ContainsKey('yasumi') -and $null -ne $j['yasumi']) { $line = [string]$j['yasumi'] } } catch { $line = '' }
      $fresh = Dodai-YasumiFresh $Ctx $j $who
      $c = Dodai-YasumiCheck $Ctx $line $who
      if ($c.Ok -and -not $fresh) { $c = @{ Ok = $false; Until = $c.Until; Why = 'stale' } }
      # an old sheet (that machine may have stopped): no tail, so tomari tells its stop from this round
      if (-not $fresh) { $st.Remove($who + 'LastOk') }
      if ($c.Ok) {
        if ($st[$who + 'On'] -ne '1') { Dodai-Log $Ctx.Root ('yasumi: ' + $who + ' mark taken (until ' + (Dodai-HMs $c.Until) + ')') }
        $st[$who + 'On'] = '1'; $st[$who + 'Until'] = [string]$c.Until; $st[$who + 'SeenAt'] = [string]$NE; $st.Remove($who + 'Bad')
        $st[$who + 'LastOk'] = [string]$NE   # only a mark read good and taken moves the tail; a kept mark (not read) never does
        $good = $true
      } else {
        if ($line) {
          # a mark that is not taken: logged once for the same line and reason (no repeat every round)
          $tag = $c.Why + ':' + $line.Length + ':' + $line.Substring([Math]::Max(0, $line.Length - 8))
          if ($st[$who + 'Bad'] -ne $tag) { Dodai-Log $Ctx.Root ('yasumi: ' + $who + ' mark not taken (' + $c.Why + ')'); $st[$who + 'Bad'] = $tag }
        } else { $st.Remove($who + 'Bad') }
        if ($st[$who + 'On'] -eq '1') {
          # it was good last time. Taken away (empty) on a fresh sheet before its end = that machine came back.
          if (-not $line -and $fresh -and $kept -gt $NE) {
            if ($who -eq 'ni') { [void](Dodai-Send $Ctx (Dodai-T $Ctx 'YASUMI_NI_MODORI' $Ctx.Now.ToString('HH:mm')) 3 '') }
            Dodai-Log $Ctx.Root ('yasumi: ' + $who + ' mark taken away (came back)')
          } else { Dodai-Log $Ctx.Root ('yasumi: ' + $who + ' mark ended (' + $(if ($line) { $c.Why } elseif (-not $fresh) { 'stale sheet' } else { 'gone' }) + ')') }
          $st.Remove($who + 'On'); $st.Remove($who + 'Until'); $st.Remove($who + 'SeenAt')
        }
      }
    }
    $quiet = $good
    if (-not $quiet -and $st[$who + 'LastOk'] -match '^[0-9]+$' -and ($NE - [long]$st[$who + 'LastOk']) -lt $script:YasumiTailSec) { $quiet = $true }
    $was = ($st[$who + 'Quiet'] -eq '1')
    if ($quiet -ne $was) { Dodai-Log $Ctx.Root ('yasumi: ' + $who + ' quiet ' + $quiet) }
    if ($quiet) { $st[$who + 'Quiet'] = '1' } else { $st.Remove($who + 'Quiet') }
    if ($who -eq 'ichi') { $Ctx.YasumiIchi = $quiet } else { $Ctx.YasumiNi = $quiet }
  }
  Dodai-WriteKv $f $st
  $Ctx.Yasumi = ($Ctx.YasumiIchi -or $Ctx.YasumiNi)
}
# which machine an item is about: 'ichi', 'ni' or '' (not about either: never dropped)
function Dodai-YasumiWho([string]$key) {
  if ($key -like 'tomari.ichi.*' -or $key -like 'hen-ichidai-*' -or $key -like 'hen-doudou*' -or $key -like 'mio-stale-*' -or $key -like 'sumi-*') { return 'ichi' }
  if ($key -like 'tomari.ni.*' -or $key -like 'aizu.ni.*' -or $key -like 'hen-nidaime-*' -or $key -like 'mio-kekka-*') { return 'ni' }
  return ''
}
function Dodai-YasumiDrop($Ctx, $items) {
  $keep = @(); $n = 0
  foreach ($x in @($items)) {
    $w = ''; try { $w = Dodai-YasumiWho ([string]$x.Key) } catch { $w = '' }
    if (($w -eq 'ichi' -and $Ctx.YasumiIchi) -or ($w -eq 'ni' -and $Ctx.YasumiNi)) { $n++; continue }
    $keep += ,$x
  }
  if ($n -gt 0) { Dodai-Log $Ctx.Root ('yasumi: ' + $n + ' item(s) about a resting machine not delivered') }
  return ,$keep
}
# ---------------------------------------------------------------- w1229: the third machine's own rest (the panel button "yasumi3")
# The first machine's button puts {"on":true|false,"at":<epoch>} at koushu-state sandaime-oki iki/yasumi-san.json
# (yoshi-btn-recv.js, the same shape as yasumi2 for the second machine). Read EVERY round (no time limit: the rest
# lasts until the button is pressed again).
#   * 200 + {"on": true}  = resting: $Ctx.YasumiSan = $true (Dodai-Send sends nothing but the -iki alive line)
#   * 200 + {"on": false} or 404 (no file) = not resting
#   * could not read (no net, other code, bad JSON) = do not know: the last state read good stays (state\dodai\yasumi-san.txt)
#   Fake: <FakeDir>\kfsr148-art\koushu-state\sandaime-oki\iki\yasumi-san.json (GetPublicStatus).
function Dodai-YasumiSan($Ctx) {
  $f = Join-Path $Ctx.DodaiState 'yasumi-san.txt'
  $st = Dodai-ReadKv $f
  $was = ($st['on'] -eq '1')
  $on = $was
  if ($Ctx.NetOk) {
    $res = & $Ctx.GetPublicStatus 'kfsr148-art/koushu-state' 'sandaime-oki' 'iki/yasumi-san.json'
    if ($res.Code -eq 404) { $on = $false; $st.Remove('at') }
    elseif ($res.Code -eq 200 -and $res.Body) {
      $j = & $Ctx.FromJson $res.Body
      if ($j -is [Collections.IDictionary] -and $j.ContainsKey('on') -and $j['on'] -is [bool]) {
        $on = [bool]$j['on']
        $at = ''; try { $at = [string]([long]$j['at']) } catch { $at = '' }
        if ($at -match '^[0-9]+$') { $st['at'] = $at }
      } else { Dodai-Log $Ctx.Root 'yasumi3: the sheet is not read (kept as it was)' }
    }
  }
  if ($on -ne $was) { Dodai-Log $Ctx.Root ('yasumi3: resting ' + $on) }
  if ($on) { $st['on'] = '1' } else { $st['on'] = '0' }
  Dodai-WriteKv $f $st
  $Ctx.YasumiSan = $on
}
