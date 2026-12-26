# roles\more.ps1 -- "more" (leak watch) for sandaime. PowerShell 2.0 / .NET 3.5. ASCII only, no BOM.
# Looks at text NEWLY added to public places since the last look:
#   koushu-handan main, koushu-state main / senko / nidaime  (added lines of files, and commit titles).
# Shapes: key shapes (sk- ghp_ github_pat_ xox AKIA AIza JWT PRIVATE KEY, token= / password= values),
#         user-named paths (C:\Users\<name>\, C:/Users/<name>/, /c/Users/<name>/, Documents and Settings\<name>\;
#         <name> other than Public / Default / All Users / Default User),
#         the notice-target name (the exact text in saki.txt).
# The found text itself is NEVER returned, written or logged: only repo / branch / file / line / shape / commit.
# Why the key shapes overlap the first machine's secret-gate (pre-push, w954): koushu-state has no gate at all,
#   and a reader from outside cannot tell a commit that went through the gate from one that did not.
#
# Known names (state\more\shitte.txt, one per line; local only, never published, put there by the owner):
#   a path with a known name -> Key ...|user-path-known, never rung (Need 1000000); an unknown name -> user-path-new.
#   So the everyday paths do not hide a real leak. Known by default: 'user' (already on public cards, not a
#   secret); shitte.txt adds to it. The name is cleaned before the compare (trailing ) , . ; and non-ASCII dropped).
# A branch whose diff has files without a patch (too big; media files are not counted) gives one item
#   more|<repo>|<branch>|unseen with the count (Need 2 like the rest).
#
# Rate (api.github.com without a key: 60 per hour per address). GetCommits is NOT used.
#   - per branch ONE call: compare/<last head>...<branch> gives the new commits (the last sha = head) and the
#     diff of all of them. First time (no last head): commits/<branch> (the head commit only).
#   - every ask first takes one from the base's hour budget ($Ctx.ApiTake; $false -> skip:cap), and from the
#     own cap MoreCap (state\more\budget.txt). A 304 is counted too (same as the base).
#   - If-None-Match with the ETag of the same question (less to read when nothing changed).
#   - a branch is asked at most once in MoreGapMin minutes less 30 s (kankaku.txt runs more every 15 min;
#     the 30 s keeps a few seconds of drift from making it every 30 min).
#     Over a cap or on failure the head is not advanced: the next look catches up.
#   - whole role keeps to 18 s: each ask has a time limit of min(15 s, what is left - 2 s), and reading the
#     answer and matching its lines watch the clock too. At most MoreMaxLines diff lines are matched a round.
#     A pass cut by time or lines does not advance the head: it keeps state\more\cont-<repo>_<branch>.txt
#     (the fixed question + file / line to go on from) and the next round goes on from there, never from the
#     top again. While cut, one item more|<repo>|<branch>|cut is returned (Need 2: rings only if still cut
#     on the next round of more). A pass that has not moved for MoreStallMax (3) rounds gives up: the file it
#     stops in and the files after it count as unseen and the head moves on (Key ...|stalled|<head 7>).
#     Rounds that could not read the branch (skip:readtime / skip:fetch; NOT skip:time, as the branches
#     take turns to go first) are counted (state\more\fail-<repo>_<branch>.txt). From the 3rd in a row the
#     round starts with a sha-only ask instead of the heavy question and gives up (Key ...|unread|<head 7>);
#     if not even the sha comes, one item ...|unread|<last head 7> is returned each round (never quiet).
#     The give-ups that did not read the answer say unseen=? (the number of files is not known). Every branch gets at least MoreMinLines (500) lines a
#     round, and the first branch looked at turns round by round (state\more\turn.txt).
#   - an answer is read in pieces (never ReadToEnd), watching the clock; one over MoreMaxChars (1 MB, by
#     Content-Length or while reading) is not read or parsed: the head moves on by a sha-only ask
#     (Accept: application/vnd.github.sha) and the branch says so (Key ...|unseen-big|<head 7>).

$script:MoreCap = 20
$script:MoreGapMin = 15
$script:MoreHoldHours = 24
$script:MoreKnownNeed = 1000000
$script:MoreMaxLines = 3000
$script:MoreMinLines = 500        # every branch gets at least this many lines a round, even after others used the 3000
$script:MoreMaxChars = 1048576    # an answer over 1 MB is not read: the head moves on and the branch says unseen
$script:MoreStallMax = 3          # a cut pass that has not moved for 3 rounds gives up: the stuck file counts as unseen
$script:MoreLinesLeft = 3000
$script:MoreOwner = 'kfsr148-art'

function More-DefaultTargets {
  $o = $script:MoreOwner
  return @(
    @{ Repo = "$o/koushu-handan"; Branch = 'main' },
    @{ Repo = "$o/koushu-state";  Branch = 'main' },
    @{ Repo = "$o/koushu-state";  Branch = 'senko' },
    @{ Repo = "$o/koushu-state";  Branch = 'nidaime' }
  )
}

function More-Shapes {
  # Each: Id (ascii) / Re / Name: 0 = plain, 1 = group 1 is a user name, -1 = group 1 is a value
  $o = [Text.RegularExpressions.RegexOptions]::IgnoreCase
  $n = [Text.RegularExpressions.RegexOptions]::None
  return @(
    @{ Id = 'key-sk';      Re = (New-Object Text.RegularExpressions.Regex '(?<![A-Za-z0-9])sk-(?:ant-|proj-|live-|test-)?[A-Za-z0-9_\-]{20,}', $n); Name = 0 },
    @{ Id = 'key-ghp';     Re = (New-Object Text.RegularExpressions.Regex '(?<![A-Za-z0-9])gh[pousr]_[A-Za-z0-9]{30,}', $n); Name = 0 },
    @{ Id = 'key-ghpat';   Re = (New-Object Text.RegularExpressions.Regex 'github_pat_[A-Za-z0-9_]{20,}', $n); Name = 0 },
    @{ Id = 'key-slack';   Re = (New-Object Text.RegularExpressions.Regex '(?<![A-Za-z0-9])xox[abposr]-[A-Za-z0-9\-]{10,}', $n); Name = 0 },
    @{ Id = 'key-aws';     Re = (New-Object Text.RegularExpressions.Regex '(?<![A-Z0-9])(?:AKIA|ASIA)[0-9A-Z]{16}(?![0-9A-Z])', $n); Name = 0 },
    @{ Id = 'key-google';  Re = (New-Object Text.RegularExpressions.Regex 'AIza[0-9A-Za-z_\-]{35}', $n); Name = 0 },
    @{ Id = 'key-jwt';     Re = (New-Object Text.RegularExpressions.Regex 'eyJ[A-Za-z0-9_\-]{8,}\.eyJ[A-Za-z0-9_\-]{8,}\.[A-Za-z0-9_\-]{8,}', $n); Name = 0 },
    @{ Id = 'key-privkey'; Re = (New-Object Text.RegularExpressions.Regex '-----BEGIN [A-Z ]*PRIVATE KEY-----', $n); Name = 0 },
    @{ Id = 'value-token';    Re = (New-Object Text.RegularExpressions.Regex '(?<![A-Za-z0-9_])(?:access_token|api_?key|token)\s*[=:]\s*[''"]?([^\s''"&;,<>`)\]]{8,})', $o); Name = -1 },
    @{ Id = 'value-password'; Re = (New-Object Text.RegularExpressions.Regex '(?<![A-Za-z0-9_])(?:password|passwd|pwd|secret)\s*[=:]\s*[''"]?([^\s''"&;,<>`)\]]{6,})', $o); Name = -1 },
    @{ Id = 'user-path';   Re = (New-Object Text.RegularExpressions.Regex '(?:(?<![A-Za-z0-9])[a-z]:(?:\\{1,2}|/)|(?<![A-Za-z0-9_.\-])/[a-z]/)Users(?:\\{1,2}|/)([^\\/\s"''`<>|:*?%$]+)', $o); Name = 1 },
    @{ Id = 'user-path';   Re = (New-Object Text.RegularExpressions.Regex '(?<![A-Za-z0-9])[a-z]:\\{1,2}Documents and Settings\\{1,2}([^\\/\s"''`<>|:*?%$]+)', $o); Name = 1 }
  )
}

function More-NameIsGeneric([string]$name) {
  $x = $name.Trim().ToLowerInvariant()
  foreach ($g in @('public', 'default', 'all users', 'default user', 'defaultuser0', 'desktop.ini', '...', 'xxx', 'name', 'username', 'user_name')) {
    if ($x -eq $g) { return $true }
  }
  if ($x.StartsWith('{') -or $x.StartsWith('[') -or $x.StartsWith('(')) { return $true }
  return $false
}

function More-ValueIsPlaceholder([string]$v) {
  if ($v.Length -lt 6) { return $true }
  # values are printable ASCII only: a Japanese sentence after "token:" is not a value
  if ($v -cnotmatch '^[!-~]+$') { return $true }
  $c = $v.Substring(0, 1)
  if ('$%{(<[*.#@/\'.IndexOf($c) -ge 0) { return $true }
  $low = $v.ToLowerInvariant()
  foreach ($p in @('xxxx', '****', 'your_', 'your-', '<', 'example', 'placeholder', 'dummy', 'changeme', 'null', 'none', 'undefined', 'true', 'false', 'process.env', 'env:', 'secrets.', 'getenv', 'readfile', 'string')) {
    if ($low.Contains($p)) { return $true }
  }
  # code, not a value: name( / obj.field / a bare identifier without digits
  if ($v -match '^[A-Za-z_$][A-Za-z0-9_$.]*\(') { return $true }
  if ($v -match '^[A-Za-z_$][A-Za-z0-9_$]*(\.[A-Za-z_$][A-Za-z0-9_$]*)+$') { return $true }
  if ($v -match '^[A-Za-z_][A-Za-z0-9_]*$' -and $v -cmatch '[a-z]' -and $v -notmatch '[0-9]') { return $true }
  return $false
}

# Scan one added line. Returns array of shape ids (unique). user-path becomes user-path-known / user-path-new.
function More-ScanLine([string]$line, $shapes, $sakiWords, $known) {
  $found = @()
  foreach ($s in $shapes) {
    $ms = $s.Re.Matches($line)
    foreach ($m in $ms) {
      $id = $s.Id
      if ($s.Name -eq 1) {
        # cut at the first non-ASCII char, then drop trailing ) , . ;  ("<name>)" / "<name><jp text>")
        $nm = [regex]::Replace([regex]::Replace($m.Groups[1].Value, '[^\x00-\x7F].*$', ''), '[\),\.;]+$', '')
        if (-not $nm -or (More-NameIsGeneric $nm)) { continue }
        $isKnown = $false
        foreach ($k in $known) { if ([string]::Equals($k, $nm.Trim(), [StringComparison]::OrdinalIgnoreCase)) { $isKnown = $true } }
        if ($isKnown) { $id = 'user-path-known' } else { $id = 'user-path-new' }
      } elseif ($s.Name -eq -1) {
        if (More-ValueIsPlaceholder $m.Groups[1].Value) { continue }
      }
      if ($found -notcontains $id) { $found += $id }
    }
  }
  foreach ($w in $sakiWords) {
    if ($line.IndexOf($w, [StringComparison]::OrdinalIgnoreCase) -ge 0) { $found += 'saki-name'; break }
  }
  return ,$found
}

# ms left of the role's 18 s (t0 = UtcNow at the start of the role)
function More-Left($t0) { if (-not $t0) { return 999999 }; return 18000 - [int]([DateTime]::UtcNow - $t0).TotalMilliseconds }

# Scan part of one unified patch, from line index $from. Stops when the round's line budget
# ($script:MoreLinesLeft, MoreMaxLines a round) is used up or the role's time is nearly out.
# Returns @{ Hits = @(@{File; Line; Shape}); Next = <line index to go on from, -1 = done> }.
# Lines before $from are only walked for the hunk headers (no shape matching), so going on is cheap.
function More-ScanPatchPart([string]$patch, [string]$file, $shapes, $sakiWords, $known, [int]$from, $t0) {
  $res = @{ Hits = @(); Next = -1 }
  if (-not $patch) { return $res }
  $lines = $patch -split "`n"
  $n = 0; $read = 0
  # file headers (diff --git / index / --- / +++) only count outside a hunk: an added line "++ x" shows as "+++ x"
  $inHunk = $false
  for ($i = 0; $i -lt $lines.Length; $i++) {
    $l = $lines[$i].TrimEnd("`r")
    if ($l.StartsWith('diff --git')) { $inHunk = $false; continue }
    if (-not $inHunk) {
      if ($l.StartsWith('+++ ')) { if ($l.StartsWith('+++ b/')) { $file = $l.Substring(6) }; continue }
      if ($l.StartsWith('--- ') -or $l.StartsWith('index ')) { continue }
    }
    if ($l.StartsWith('@@')) {
      $m = [regex]::Match($l, '^@@ -[0-9]+(?:,[0-9]+)? \+([0-9]+)(?:,[0-9]+)? @@')
      if ($m.Success) { $n = [int]$m.Groups[1].Value; $inHunk = $true; continue }
    }
    if ($l.StartsWith('\')) { continue }
    if ($i -ge $from) {
      if ($script:MoreLinesLeft -le 0) { $res.Next = $i; return $res }
      if (($read % 100) -eq 0 -and (More-Left $t0) -lt 1000) { $res.Next = $i; return $res }
      $read++; $script:MoreLinesLeft--
      if ($l.StartsWith('+')) {
        $ids = More-ScanLine $l.Substring(1) $shapes $sakiWords $known
        foreach ($id in $ids) { $res.Hits += @{ File = $file; Line = $n; Shape = $id } }
      }
    }
    if ($l.StartsWith('+')) { $n++ } elseif ($l.StartsWith('-')) { } else { $n++ }
  }
  return $res
}

# Scan one whole patch with no line or time limit (tests and one-off checks). Returns array of @{File; Line; Shape}.
function More-ScanPatch([string]$patch, [string]$file, $shapes, $sakiWords, $known) {
  $keep = $script:MoreLinesLeft
  $script:MoreLinesLeft = [int]::MaxValue
  $r = More-ScanPatchPart $patch $file $shapes $sakiWords $known 0 $null
  $script:MoreLinesLeft = $keep
  return ,$r.Hits
}

# Scan a commit message (every line counts as added). File = 'commit-msg'.
function More-ScanMessage([string]$msg, $shapes, $sakiWords, $known) {
  $hits = @()
  if (-not $msg) { return ,$hits }
  $n = 0
  foreach ($raw in ($msg -split "`n")) {
    $n++
    $ids = More-ScanLine $raw.TrimEnd("`r") $shapes $sakiWords $known
    foreach ($id in $ids) { $hits += @{ File = 'commit-msg'; Line = $n; Shape = $id } }
  }
  return ,$hits
}

function More-ReadText([string]$path) {
  if (-not (Test-Path -LiteralPath $path)) { return $null }
  try { return [IO.File]::ReadAllText($path, (New-Object Text.UTF8Encoding $false)) } catch { return $null }
}
function More-WriteText([string]$path, [string]$text) {
  try { [IO.File]::WriteAllText($path, $text, (New-Object Text.UTF8Encoding $false)) } catch { }
}

function More-Words([string]$path) {
  $w = @()
  $t = More-ReadText $path
  if ($t) {
    foreach ($l in ($t -split "`n")) {
      $v = $l.Trim().TrimStart([char]0xFEFF)
      if ($v.Length -ge 3 -and -not $v.StartsWith('#')) { $w += $v }
    }
  }
  return ,$w
}

# hide saki words and known names inside a file name before it goes to Key / Detail
function More-Mask([string]$s, $words) {
  # $words come longest first (sorted once by the caller), so a name that contains another is hidden whole
  foreach ($w in $words) {
    if ($w) { $s = [regex]::Replace($s, [regex]::Escape($w), '***', [Text.RegularExpressions.RegexOptions]::IgnoreCase) }
  }
  return $s
}

function More-Parse($Ctx, [string]$text) {
  try {
    if (-not $script:MoreJsLoaded) { Add-Type -AssemblyName System.Web.Extensions -ErrorAction Stop; $script:MoreJsLoaded = $true }
    $js = New-Object System.Web.Script.Serialization.JavaScriptSerializer
    $js.MaxJsonLength = [int]::MaxValue
    $js.RecursionLimit = 200
    return $js.DeserializeObject($text)
  } catch {
    # no fall back to $Ctx.FromJson: the size check (More-Api, MoreMaxChars) must stay the only way in
    return $null
  }
}

# GET from api.github.com without a key (or a fake file). Returns @{ code; text; etag; big; slow }.
#   big  = $true: the answer is over MoreMaxChars (by Content-Length, or while reading): text is NOT kept
#   slow = $true: the role's time ran out while reading (text not kept)
#   $sha = $true: ask only the commit sha of a ref (Accept: application/vnd.github.sha; a few bytes)
# The body is read in pieces, watching More-Left $t0 and the size, never with ReadToEnd.
function More-Api($Ctx, [string]$repo, [string]$path, [int]$timeoutMs, [string]$etag, $t0, [bool]$sha) {
  $r = @{ code = 0; text = $null; etag = $null; big = $false; slow = $false }
  # the round's role line (base Dodai-NetCap): past it nothing is read (code 0 = no answer); before it the
  # read never takes longer than the time left
  if (Get-Command Dodai-NetCap -CommandType Function -ErrorAction SilentlyContinue) {
    $timeoutMs = Dodai-NetCap $timeoutMs
    if ($timeoutMs -le 0) { return $r }
  }
  if ($Ctx.Fake) {
    # the fake place is the base's (SANDAIME_FAKE_DIR, $Ctx.FakeDir), as for the other roles; else <Root>\fake
    $fd = $Ctx.FakeDir; if (-not $fd) { $fd = Join-Path $Ctx.Root 'fake' }
    $fp = 'api\' + $repo.Replace('/', '\') + '\' + $path.Replace('/', '\') + '.json'
    if ($sha) { $fp = 'api\' + $repo.Replace('/', '\') + '\sha\' + $path.Replace('/', '\') + '.txt' }
    $f = Join-Path $fd $fp
    if (-not (Test-Path -LiteralPath $f)) { $r.code = 404; return $r }
    $fi = Get-Item -LiteralPath $f
    $r.etag = '"' + $fi.Length + '-' + $fi.LastWriteTimeUtc.Ticks + '"'
    if ($etag -and $etag -eq $r.etag) { $r.code = 304; return $r }
    $r.code = 200
    if ($fi.Length -gt $script:MoreMaxChars) { $r.big = $true; return $r }
    $r.text = More-ReadText $f
    # test only: a fake answer "SLOW" stands for one whose reading ran out of the role's time
    if ($r.text -and $r.text.Trim() -eq 'SLOW') { $r.text = $null; $r.slow = $true; return $r }
    if ($sha -and $r.text) { $r.text = $r.text.Trim() }
    return $r
  }
  $resp = $null
  try {
    [Net.ServicePointManager]::SecurityProtocol = 3072
    $req = [Net.HttpWebRequest]::Create('https://api.github.com/repos/' + $repo + '/' + $path)
    $req.Method = 'GET'
    $req.UserAgent = 'sandaime-mihari'
    if ($sha) { $req.Accept = 'application/vnd.github.sha' } else { $req.Accept = 'application/vnd.github+json' }
    $req.Timeout = $timeoutMs
    $req.ReadWriteTimeout = $timeoutMs
    if ($etag) { $req.Headers.Add('If-None-Match', $etag) }
    $resp = $req.GetResponse()
  } catch [Net.WebException] {
    $resp = $_.Exception.Response
  } catch { }
  if ($resp) {
    try {
      $r.code = [int]$resp.StatusCode
      $r.etag = $resp.Headers['ETag']
      if ($r.code -eq 200) {
        if ($resp.ContentLength -gt $script:MoreMaxChars) { $r.big = $true }
        else {
          $sr = New-Object IO.StreamReader($resp.GetResponseStream(), (New-Object Text.UTF8Encoding $false))
          $sb = New-Object Text.StringBuilder
          $buf = New-Object char[] 16384
          while ($true) {
            if ((More-Left $t0) -lt 1000) { $r.slow = $true; break }
            $k = $sr.Read($buf, 0, $buf.Length)
            if ($k -le 0) { break }
            [void]$sb.Append($buf, 0, $k)
            if ($sb.Length -gt $script:MoreMaxChars) { $r.big = $true; break }
          }
          $sr.Close()
          if (-not $r.big -and -not $r.slow) { $r.text = $sb.ToString(); if ($sha) { $r.text = $r.text.Trim() } }
        }
      }
    } catch { } finally { $resp.Close() }
  }
  return $r
}

function More-BudgetMove($Ctx, [int]$d) {
  # $d = 1: take one (false when at the cap) / $d = -1: give one back (only when the base's budget refused after the own take; a 304 is NOT given back)
  $p = Join-Path $Ctx.State 'budget.txt'
  $hour = $Ctx.Now.ToString('yyyyMMddHH')
  $cnt = 0
  $t = More-ReadText $p
  if ($t) { $a = $t.Trim().Split(' '); if ($a.Length -ge 2 -and $a[0] -eq $hour) { $cnt = [int]$a[1] } }
  if ($d -gt 0 -and $cnt -ge $script:MoreCap) { return $false }
  $cnt += $d; if ($cnt -lt 0) { $cnt = 0 }
  More-WriteText $p ($hour + ' ' + $cnt)
  return $true
}

function More-Text($Ctx, [string]$key, [string]$fallback) {
  if ($Ctx.Texts -and $Ctx.Texts.ContainsKey($key) -and $Ctx.Texts[$key]) { return [string]$Ctx.Texts[$key] }
  return $fallback
}

function More-Epoch($dt) { return [long]($dt - (New-Object DateTime 1970, 1, 1)).TotalSeconds }

function More-Short([string]$sha) { if (-not $sha) { return '' }; return $sha.Substring(0, [Math]::Min(7, $sha.Length)) }

# Take one ask from the own cap, then from the base's hour budget. $null = ok, else the reason.
function More-Take($Ctx) {
  # own cap first: a refusal here does not use the base's hour budget
  if (-not (More-BudgetMove $Ctx 1)) { return 'skip:cap' }
  if ($Ctx.ApiTake) {
    if (-not (& $Ctx.ApiTake)) { [void](More-BudgetMove $Ctx -1); return 'skip:cap(base)' }
  }
  return $null
}

# Give up on what is not read: move the head on (the fixed head of a cut pass, else a sha-only ask),
# clear the cut pass and the failure count, and return one item of its own kind ($kind: unseen-big /
# stalled / unread) with $count files not seen. $null = the sha could not be had (try again next round).
function More-GiveUp($Ctx, [string]$repo, [string]$br, $t0, $cont, $P, [string]$last, [string]$kind, [string]$count) {
  $h = $null
  if ($cont) { $h = $cont.Head }
  else {
    $tmo = [Math]::Min(15000, (More-Left $t0) - 2000)
    if ($tmo -lt 1000) { return $null }
    if (More-Take $Ctx) { return $null }
    $rs = More-Api $Ctx $repo ('commits/' + $br) $tmo $null $t0 $true
    if ($rs.code -eq 200 -and $rs.text -match '^[0-9a-f]{7,64}$') { $h = $rs.text }
  }
  if (-not $h) { return $null }
  More-WriteText $P.Chk ([string](More-Epoch $Ctx.Now))
  More-WriteText $P.Cont ''
  More-WriteText $P.Fail '0'
  More-WriteText $P.Head $h
  return @{ Hits = @(@{ File = ''; Line = 0; Shape = 'unseen'; Kind2 = $kind; Sha = $h; Repo = $repo; Branch = $br; Unseen = $count })
            Log = "$repo $br $(More-Short $last)..$(More-Short $h) gave-up:$kind unseen=$count" }
}

# A round that could not read the branch (time / reading time / fetch). Counted per branch
# (state\more\fail-<repo>_<branch>.txt); after MoreStallMax in a row it gives up like a stalled pass,
# so a branch whose answer never comes is not silently lost.
function More-Failed($Ctx, [string]$repo, [string]$br, $t0, $cont, $P, [string]$last, [string]$log) {
  $n = 0; $t = More-ReadText $P.Fail; if ($t -and $t.Trim() -match '^[0-9]+$') { $n = [int]$t.Trim() }
  $n++
  More-WriteText $P.Fail ([string]$n)
  if ($n -ge $script:MoreStallMax) {
    $g = More-GiveUp $Ctx $repo $br $t0 $cont $P $last 'unread' '?'
    if ($g) { $g.Log = $log + ' fail=' + $n + ' -> ' + $g.Log; return $g }
    # not even the sha this round: say so (Key with the last head seen), never go quiet
    return @{ Hits = @(@{ File = ''; Line = 0; Shape = 'unseen'; Kind2 = 'unread'; Sha = $last; Repo = $repo; Branch = $br; Unseen = '?' })
              Log = ($log + ' fail=' + $n + ' unread (no sha)') }
  }
  return @{ Hits = @(); Log = ($log + ' fail=' + $n) }
}

# Look at one branch. Returns @{ Hits; Log }. Writes head / etag / check time for that branch.
function More-LookBranch($Ctx, [string]$repo, [string]$br, $t0, $shapes, $saki, $known) {
  $res = @{ Hits = @(); Log = '' }
  $tag = ($repo + '_' + $br).Replace('/', '_')
  $headF = Join-Path $Ctx.State ('head-' + $tag + '.txt')
  $etagF = Join-Path $Ctx.State ('etag-' + $tag + '.txt')
  $chkF  = Join-Path $Ctx.State ('chk-' + $tag + '.txt')
  $contF = Join-Path $Ctx.State ('cont-' + $tag + '.txt')
  $P = @{ Head = $headF; Chk = $chkF; Cont = $contF; Fail = (Join-Path $Ctx.State ('fail-' + $tag + '.txt')) }
  $nowE = More-Epoch $Ctx.Now
  # a cut pass left "<path>`t<head>`t<file index>`t<line index>`t<rounds not moved>": go on with the same fixed question
  $cont = $null
  $ct = More-ReadText $contF
  if ($ct) {
    $cp = $ct.Trim().Split("`t")
    if ($cp.Length -ge 4 -and $cp[2] -match '^[0-9]+$' -and $cp[3] -match '^[0-9]+$') {
      $cont = @{ Path = $cp[0]; Head = $cp[1]; FileI = [int]$cp[2]; LineI = [int]$cp[3]; Stall = 0 }
      if ($cp.Length -ge 5 -and $cp[4] -match '^[0-9]+$') { $cont.Stall = [int]$cp[4] }
    }
  }
  $last = More-ReadText $headF; if ($last) { $last = $last.Trim() }
  # a branch that already failed MoreStallMax rounds in a row: do NOT ask the heavy question again (it used up
  # the time before). Ask the sha only, first thing in the round, and give up on what was not read.
  $nf = 0; $ft0 = More-ReadText $P.Fail; if ($ft0 -and $ft0.Trim() -match '^[0-9]+$') { $nf = [int]$ft0.Trim() }
  if ($nf -ge $script:MoreStallMax) {
    $g = More-GiveUp $Ctx $repo $br $t0 $cont $P $last 'unread' '?'
    if ($g) { $g.Log = "$repo $br fail=$nf -> " + $g.Log; return $g }
    # not even the sha: say so (Key with the last head seen), never go quiet
    $res.Hits = @(@{ File = ''; Line = 0; Shape = 'unseen'; Kind2 = 'unread'; Sha = $last; Repo = $repo; Branch = $br; Unseen = '?' })
    $res.Log = "$repo $br fail=$nf unread (no sha)"
    return $res
  }
  $chk = More-ReadText $chkF
  if (-not $cont -and $chk -and $chk.Trim() -match '^[0-9]+$' -and ($nowE - [long]$chk.Trim()) -lt ($script:MoreGapMin * 60 - 30)) { $res.Log = "$repo $br wait:gap"; return $res }
  $last = More-ReadText $headF; if ($last) { $last = $last.Trim() }
  $paths = @()
  if ($cont) { $paths += $cont.Path }
  else {
    if ($last) { $paths += ('compare/' + $last + '...' + $br) }
    $paths += ('commits/' + $br)
  }
  $et = More-ReadText $etagF
  $data = $null; $usedPath = $null; $code = 0
  foreach ($path in $paths) {
    $left = More-Left $t0
    # time limit of the ask: at most 15 s, and 2 s short of what is left of the role's 18 s
    $tmo = [Math]::Min(15000, $left - 2000)
    # not counted: the branches take turns to go first, so every branch is first once in a few rounds
    if ($tmo -lt 1000) { $res.Log = "$repo $br skip:time"; return $res }
    $why = More-Take $Ctx
    if ($why) { $res.Log = "$repo $br $why"; return $res }
    $sendEt = $null
    if (-not $cont -and $et) { $p = $et.Trim().Split("`t"); if ($p.Length -ge 2 -and $p[0] -eq $path) { $sendEt = $p[1] } }
    $r = More-Api $Ctx $repo $path $tmo $sendEt $t0 $false
    $code = $r.code
    if ($r.code -eq 304) {
      More-WriteText $chkF ([string]$nowE); More-WriteText $P.Fail '0'
      $res.Log = "$repo $br same:304"; return $res
    }
    if ($r.slow) { return (More-Failed $Ctx $repo $br $t0 $cont $P $last "$repo $br skip:readtime") }
    if ($r.big) {
      # over 1 MB: not read, not parsed. Move the head on (the fixed head of a cut pass, else ask the sha only)
      $g = More-GiveUp $Ctx $repo $br $t0 $cont $P $last 'unseen-big' '?'
      if ($g) { return $g }
      return (More-Failed $Ctx $repo $br $t0 $cont $P $last "$repo $br skip:fetch(big,nosha)")
    }
    if ($r.code -eq 200 -and $r.text) {
      $data = More-Parse $Ctx $r.text
      if ($data) { $usedPath = $path; if ($r.etag -and -not $cont) { More-WriteText $etagF ($path + "`t" + $r.etag) }; break }
    }
    # 404 on compare (the last head is gone, e.g. a forced push) -> fall back to the head commit
    if ($r.code -ne 404) { break }
  }
  if (-not $data) {
    # the fixed question of a cut pass is gone (forced push): drop it, the next round starts from the head again
    if ($cont -and $code -eq 404) { More-WriteText $contF ''; $res.Log = "$repo $br skip:fetch($code) cont-dropped"; return $res }
    return (More-Failed $Ctx $repo $br $t0 $cont $P $last "$repo $br skip:fetch($code)")
  }
  More-WriteText $chkF ([string]$nowE); More-WriteText $P.Fail '0'
  $msgs = @(); $head = $null
  if ($cont) {
    $head = $cont.Head
  } elseif ($usedPath.StartsWith('compare/')) {
    $cs = @(); if ($data.ContainsKey('commits') -and $data['commits']) { $cs = @($data['commits']) }
    if ($cs.Count -eq 0) { $res.Log = "$repo $br same"; return $res }
    $head = [string]$cs[$cs.Count - 1]['sha']
    foreach ($c in $cs) { if ($c['commit']) { $msgs += @{ Sha = [string]$c['sha']; Msg = [string]$c['commit']['message'] } } }
  } else {
    $head = [string]$data['sha']
    if ($last -eq $head) { $res.Log = "$repo $br same"; return $res }
    if ($data['commit']) { $msgs += @{ Sha = $head; Msg = [string]$data['commit']['message'] } }
  }
  if (-not $head) { $res.Log = "$repo $br skip:nohead"; return $res }
  # a later pass asks the same fixed question (the branch name may have moved on meanwhile)
  $fixedPath = $usedPath
  if (-not $cont) {
    if ($usedPath.StartsWith('compare/')) { $fixedPath = 'compare/' + $last + '...' + $head } else { $fixedPath = 'commits/' + $head }
  }
  $files = @(); if ($data.ContainsKey('files') -and $data['files']) { $files = @($data['files']) }
  $unseen = 0
  $hits = @()
  $fi0 = 0; $li0 = 0; if ($cont) { $fi0 = $cont.FileI; $li0 = $cont.LineI }
  $cutAt = $null
  # commit titles first (short), only on the first pass
  foreach ($m in $msgs) {
    foreach ($h in (More-ScanMessage $m.Msg $shapes $saki $known)) { $h.Sha = $m.Sha; $hits += $h }
  }
  for ($fi = $fi0; $fi -lt $files.Count; $fi++) {
    $f = $files[$fi]
    # cut before this file: keep the line index of the pass we went on from (never back to 0 in that file)
    $keepLine = 0; if ($fi -eq $fi0) { $keepLine = $li0 }
    if ((More-Left $t0) -lt 1000) { $cutAt = @{ FileI = $fi; LineI = $keepLine; Why = 'time' }; break }
    if ($script:MoreLinesLeft -le 0) { $cutAt = @{ FileI = $fi; LineI = $keepLine; Why = 'lines' }; break }
    if ([string]$f['status'] -eq 'removed') { continue }
    if (-not $f.ContainsKey('patch') -or -not $f['patch']) {
      if ([string]$f['filename'] -notmatch '\.(m4a|mp3|wav|ogg|png|jpe?g|webp|gif|ico|woff2?|ttf|zip|gz|pdf)$') { $unseen++ }
      continue
    }
    $from = 0; if ($fi -eq $fi0) { $from = $li0 }
    $pr = More-ScanPatchPart ([string]$f['patch']) ([string]$f['filename']) $shapes $saki $known $from $t0
    foreach ($h in $pr.Hits) { $h.Sha = $head; $hits += $h }
    if ($pr.Next -ge 0) {
      $why = 'lines'; if ($script:MoreLinesLeft -gt 0) { $why = 'time' }
      $cutAt = @{ FileI = $fi; LineI = $pr.Next; Why = $why }; break
    }
  }
  $gaveUp = $false
  if ($cutAt) {
    # rounds in a row the pass has not moved
    $stall = 0
    if ($cont -and $cutAt.FileI -eq $cont.FileI -and $cutAt.LineI -eq $cont.LineI) { $stall = $cont.Stall + 1 }
    if ($stall -ge $script:MoreStallMax) {
      # stuck: the file it stops in and every file after it count as unseen, the head moves on
      $unseen += ($files.Count - $cutAt.FileI); $gaveUp = $true; $cutAt = $null
    }
  }
  if ($unseen -gt 0) { $k2 = ''; if ($gaveUp) { $k2 = 'stalled' }; $hits += @{ File = ''; Line = 0; Shape = 'unseen'; Sha = $head; Kind2 = $k2 } }
  if ($cutAt) {
    # not done: the head is NOT advanced; the next round goes on from here (never from the top again)
    More-WriteText $contF ($fixedPath + "`t" + $head + "`t" + $cutAt.FileI + "`t" + $cutAt.LineI + "`t" + $stall)
    $hits += @{ File = ''; Line = 0; Shape = 'cut'; Sha = $head; Cut = ('file ' + ($cutAt.FileI + 1) + '/' + $files.Count + ' line ' + $cutAt.LineI + ' ' + $cutAt.Why) }
  } else {
    if ($cont) { More-WriteText $contF '' }
    More-WriteText $headF $head
  }
  foreach ($h in $hits) { $h.Repo = $repo; $h.Branch = $br; $h.Unseen = $unseen }
  $res.Hits = $hits
  $state = 'done'; if ($cutAt) { $state = 'cut:' + $cutAt.Why } elseif ($gaveUp) { $state = 'gave-up:stalled' }
  $res.Log = "$repo $br $(More-Short $last)..$(More-Short $head) files=$($files.Count) from=$fi0/$li0 unseen=$unseen msgs=$($msgs.Count) hits=$($hits.Count) $state"
  return $res
}

function Invoke-Role_more { param($Ctx)
  $out = @()
  $hitsAll = @()
  $log = @()
  $saki = @(); $known = @()
  try {
    if (-not $Ctx.NetOk) { return @() }
    if (-not (Test-Path -LiteralPath $Ctx.State)) { New-Item -ItemType Directory -Path $Ctx.State | Out-Null }
    $t0 = [DateTime]::UtcNow
    $script:MoreLinesLeft = $script:MoreMaxLines
    $shapes = More-Shapes
    $saki = More-Words (Join-Path $Ctx.Root 'saki.txt')
    # More-Words returns ,$w (one array object): add word by word, never @(...) + @(More-Words ...)
    $known = @('user'); foreach ($w in (More-Words (Join-Path $Ctx.State 'shitte.txt'))) { $known += $w }
    $targets = $Ctx.MoreTargets
    if (-not $targets) { $targets = More-DefaultTargets }
    # start from a different branch each round, so a slow branch does not always leave the last ones no time
    $targets = @($targets)
    $turnF = Join-Path $Ctx.State 'turn.txt'
    $turn = 0; $tt = More-ReadText $turnF; if ($tt -and $tt.Trim() -match '^[0-9]+$') { $turn = [int]$tt.Trim() % $targets.Count }
    More-WriteText $turnF ([string](($turn + 1) % $targets.Count))
    $order = @(); for ($q = 0; $q -lt $targets.Count; $q++) { $order += ,$targets[($turn + $q) % $targets.Count] }
    foreach ($tg in $order) {
      # every branch gets at least MoreMinLines lines, even after the ones before used the round's lines
      if ($script:MoreLinesLeft -lt $script:MoreMinLines) { $script:MoreLinesLeft = $script:MoreMinLines }
      try {
        $r = More-LookBranch $Ctx ([string]$tg.Repo) ([string]$tg.Branch) $t0 $shapes $saki $known
        $hitsAll += $r.Hits; $log += $r.Log
      } catch { $log += ([string]$tg.Repo + ' ' + [string]$tg.Branch + ' error:' + $_.Exception.GetType().Name) }
    }
  } catch {
    $log += ('error:' + $_.Exception.GetType().Name)
  }
  # Report (its own try): Key = repo + file + shape only; branch / line / commit / unseen go to Detail.
  # The base rings a Key only after Need (2) rounds in a row, but a hit is found only in the round its commit
  # arrived, so found Keys are kept in state\more\found.txt (places only, never the text) and reported again
  # every round for MoreHoldHours after last found; then they drop and the base lets them go.
  try {
    # mask saki words and shitte names in file names (not the default 'user': it is public and too common)
    $mask = @()
    foreach ($w in $saki) { $mask += $w }
    foreach ($w in $known) { if ($w -ne 'user') { $mask += $w } }
    $mask = @($mask | Sort-Object -Property Length -Descending)
    $foundF = Join-Path $Ctx.State 'found.txt'
    $found = @{}
    $ft = More-ReadText $foundF
    if ($ft) {
      foreach ($fl in ($ft -split "`n")) {
        $p = $fl.TrimEnd("`r").Split("`t")
        if ($p.Length -ge 3 -and $p[1] -match '^[0-9]+$') {
          # 4th field: which words to use (found / unseen / unread). A line without it (older) or with a
          # word not known goes by the end of its Key: |unseen / |unseen-big| / |stalled| -> unseen,
          # |unread| -> unread, else found.
          $tk = ''; if ($p.Length -ge 4) { $tk = $p[3].Trim() }
          # -cne: only the exact words more writes count as known (PowerShell -ne ignores case)
          if ($tk -cne 'found' -and $tk -cne 'unseen' -and $tk -cne 'unread') {
            if ($p[0] -match '\|unseen$' -or $p[0] -match '\|(unseen-big|stalled)\|') { $tk = 'unseen' }
            elseif ($p[0] -match '\|unread\|') { $tk = 'unread' }
            else { $tk = 'found' }
          }
          $found[$p[0]] = @{ At = [long]$p[1]; Detail = $p[2]; T = $tk }
        }
      }
    }
    $nowE = More-Epoch $Ctx.Now
    $direct = @()
    foreach ($h in $hitsAll) {
      if ($h.Shape -eq 'cut') {
        # only while the pass is cut (not kept in found.txt)
        $direct += @{ Key = ('more|' + $h.Repo + '|' + $h.Branch + '|cut'); Kind = 'more'
          Text = (More-Text $Ctx 'MORE_CUT' 'more: a big diff in a public place is read over several rounds')
          Detail = ($h.Repo + ' ' + $h.Branch + ' cut at ' + $h.Cut + ' (' + (More-Short $h.Sha) + ')') }
        continue
      }
      if ($h.Shape -eq 'unseen') {
        # plain unseen (files without a patch): one Key per branch. The give-ups (unseen-big / stalled / unread)
        # get their own Key with the head, so each push that is given up on rings once, even while the
        # plain unseen Key of the branch is still rung.
        $k = 'more|' + $h.Repo + '|' + $h.Branch + '|unseen'
        # a branch never read yet has no head: 'none' in its place
        $s7 = More-Short $h.Sha; if (-not $s7) { $s7 = 'none' }
        if ($h.Kind2) { $k = 'more|' + $h.Repo + '|' + $h.Branch + '|' + $h.Kind2 + '|' + $s7 }
        $d = $h.Repo + ' ' + $h.Branch + ' unseen=' + $h.Unseen + ' (' + $s7 + ')'
        if ($h.Kind2) { $d += ' ' + $h.Kind2 }
        # the words go by Kind2, never by the look of the Key
        $tk = 'unseen'; if ($h.Kind2 -eq 'unread') { $tk = 'unread' }
        $found[$k] = @{ At = $nowE; Detail = $d; T = $tk }
        continue
      }
      $fn = More-Mask ([string]$h.File) $mask
      $k = 'more|' + $h.Repo + '|' + $fn + '|' + $h.Shape
      $d = $h.Repo + ' ' + $h.Branch + ' ' + $fn + ':' + $h.Line + ' ' + $h.Shape + ' (' + (More-Short $h.Sha) + ')'
      if ($h.Unseen -gt 0) { $d += ' unseen=' + $h.Unseen }
      $found[$k] = @{ At = $nowE; Detail = $d; T = 'found' }
    }
    $text = More-Text $Ctx 'MORE_FOUND' 'more: secret-shaped text is in a public place'
    $textU = More-Text $Ctx 'MORE_UNSEEN' 'more: files too big to read were added to a public place'
    $textR = More-Text $Ctx 'MORE_UNREAD' 'more: a public branch could not be read for rounds'
    $keep = @()
    foreach ($k in @($found.Keys | Sort-Object)) {
      if (($nowE - $found[$k].At) -gt ($script:MoreHoldHours * 3600)) { continue }
      $tx = $text
      if ($found[$k].T -ceq 'unseen') { $tx = $textU } elseif ($found[$k].T -ceq 'unread') { $tx = $textR }
      $it = @{ Key = $k; Kind = 'more'; Text = $tx; Detail = $found[$k].Detail }
      if ($k.EndsWith('|user-path-known')) { $it.Need = $script:MoreKnownNeed }
      $out += $it
      $keep += ($k + "`t" + $found[$k].At + "`t" + $found[$k].Detail + "`t" + $found[$k].T)
    }
    More-WriteText $foundF (($keep -join "`r`n") + "`r`n")
    foreach ($it in $direct) { $out += $it }
    $lines = @($Ctx.Now.ToString('yyyy-MM-dd HH:mm') + ' new-hits=' + $hitsAll.Count + ' reported=' + $out.Count + ' saki=' + $saki.Count + ' known=' + $known.Count)
    $lines += $log
    More-WriteText (Join-Path $Ctx.State 'last.txt') (($lines -join "`r`n") + "`r`n")
  } catch {
    try { More-WriteText (Join-Path $Ctx.State 'error.txt') ($Ctx.Now.ToString('yyyy-MM-dd HH:mm') + ' report ' + $_.Exception.GetType().Name + "`r`n") } catch { }
  }
  # plain return: the caller wraps with @() (an empty result arrives as nothing)
  return $out
}
