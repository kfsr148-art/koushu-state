# nidaime-shigoto.ps1 (w1019) -- second machine only. Take ONE new paper from
#   koushu-state branch 'nidaime' folder shigoto/, run it with claude -p
#   (--permission-mode auto, no extra permissions), write the result to kekka/<same name>.
#   * KEEP THIS FILE ASCII-ONLY. Japanese words are built with \u escapes.
#   * Runs only when machine-role.txt says second (role.ps1). First machine: exit 0.
#   * No new paper -> exit without starting claude (same account as the first machine).
#   * The only place it writes outside ~/.claude is branch 'nidaime' (hard-coded, gh api contents).
#     It never pushes to main, senko, koushu-handan or any other repo.
#   * The name goes into nidaime-done.txt BEFORE claude starts, and a paper whose kekka/<name>
#     already exists is skipped.
#   * Power loss (w1036): a paper in nidaime-done.txt with no kekka/<same name> in the kekka/
#     listing (only the same name counts as a result) is taken ONE more time
#     (its name goes into nidaime-retry.txt before that run). If it is in nidaime-retry.txt
#     and still has no result, kekka/<name> says "ochita (ran twice, nothing came back)" and
#     the script goes on. "Not running now" = this run holds the lock (one at a time).
#   * If claude fails / times out / gives nothing, kekka/<name> says "ochita" (in Japanese).
#   * First guard only: a paper whose TEXT contains words for the game file / panel / push /
#     commit / stable / another branch is refused (kekka/<name> says so, claude is not started).
#     This is a plain word match and can be slipped past by other wording. The last guard is
#     the rules text given to claude ($rules below) plus --permission-mode auto.
#   * Read-only papers (w1035): if the FIRST line of the paper is exactly <!-- yomu-dake -->,
#     the first guard matches COMMAND shapes (git commit, git push, gh api ... -X PUT, ...) and
#     the game file / panel file names, instead of bare words like "git" or "branch", so a
#     paper that only asks to read and look things up is not refused for naming git.
#     Why this shape: the guard still runs on every paper (never skipped by the mark), and the
#     rules text gets one more line "this paper is read-only". Only the first machine writes
#     this mark when it writes a paper; a paper without the mark gets the full word match.
#   * If listing shigoto/ or kekka/ fails (gh error other than 404), exit without starting claude.
#   * Lock: a lock whose PID is alive is honored only if it is younger than 60 minutes;
#     an older lock is treated as left over (killed run, PID reused) and taken over.
#     Without waiting 60 minutes (w1036): a lock whose PID is gone, or whose time is before
#     the machine's last boot (Win32_OperatingSystem LastBootUpTime), is taken over at once.
#   * Fake values for the proof run: -FakeBranch <dir> (a folder that stands for the branch:
#     reads and writes go there, gh is never called; a file <dir>/<list>.fail makes that
#     listing fail), -FakeClaude <ps1> (stands for claude),
#     -Root <dir> (where done/retry/lock/log live), -SkipRole,
#     env NIDAIME_FAKE_BOOT (a time, stands for LastBootUpTime).
param(
  [string]$FakeBranch = '',
  [string]$FakeClaude = '',
  [string]$Root = (Join-Path $env:USERPROFILE '.claude'),
  [string]$ClaudeExe = (Join-Path $env:USERPROFILE '.local\bin\claude.exe'),
  [int]$TimeoutMin = 20,
  [int]$TimeoutSec = 0,        # proof run only: >0 overrides TimeoutMin
  [switch]$SkipRole
)
$ErrorActionPreference = 'Continue'
$Repo   = 'kfsr148-art/koushu-state'
$Branch = 'nidaime'          # the ONLY branch this script ever writes to
$U8     = New-Object System.Text.UTF8Encoding($false)
function J([string]$s) { return [regex]::Unescape($s) }
$W_OCHITA = J '\u843d\u3061\u305f'          # ochita
$W_UKENAI = J '\u53d7\u3051\u306a\u3044'    # ukenai
$W_SUMI   = J '\u6e08\u307f'                # sumi
$W_NIDO   = J '\uff08\u4e8c\u5ea6\u56de\u3057\u3066\u8fd4\u3089\u306a\u304b\u3063\u305f\uff09'   # (ran twice, nothing came back)

$log  = Join-Path $Root 'nidaime-shigoto.log'
$done = Join-Path $Root 'nidaime-done.txt'
$lock = Join-Path $Root 'nidaime-shigoto.lock'
$retry = Join-Path $Root 'nidaime-retry.txt'   # w1036: papers taken a second time
function Log([string]$m) { [IO.File]::AppendAllText($log, ((Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + ' ' + $m + "`r`n"), $U8) }

# ---- role: second machine only ----
if (-not $SkipRole) {
  $r = Join-Path $Root 'role.ps1'
  if (-not (Test-Path -LiteralPath $r)) { exit 0 }
  . $r
  if (-not (Test-SecondMachine)) { exit 0 }
}

# ---- branch access: real = gh api contents on branch nidaime / fake = a folder ----
# Returns an array (possibly empty, kept by the leading comma) or $null when the listing failed.
function Get-Names([string]$dir) {
  if ($FakeBranch) {
    if (Test-Path -LiteralPath (Join-Path $FakeBranch ($dir + '.fail'))) { return $null }
    $p = Join-Path $FakeBranch $dir
    if (-not (Test-Path -LiteralPath $p)) { return ,@() }
    return ,@(Get-ChildItem -LiteralPath $p -File | ForEach-Object { $_.Name })
  }
  $errs = @()
  $out = & gh api ('repos/' + $Repo + '/contents/' + $dir + '?ref=' + $Branch) --jq '.[].name' 2>&1 |
    ForEach-Object { if ($_ -is [System.Management.Automation.ErrorRecord]) { $errs += [string]$_ } else { $_ } }
  if ($LASTEXITCODE -ne 0) {
    if (($errs -join ' ') -match 'Not Found|HTTP 404') { return ,@() }   # folder not made yet = empty
    return $null
  }
  return ,@($out | Where-Object { $_ })
}
function Get-Text([string]$path) {
  if ($FakeBranch) { return [IO.File]::ReadAllText((Join-Path $FakeBranch $path), $U8) }
  $b64 = & gh api ('repos/' + $Repo + '/contents/' + $path + '?ref=' + $Branch) --jq '.content' 2>$null
  if ($LASTEXITCODE -ne 0) { return $null }
  return $U8.GetString([Convert]::FromBase64String((($b64 -join '') -replace '\s','')))
}
function Put-Text([string]$path, [string]$text, [string]$msg) {
  if ($FakeBranch) {
    $p = Join-Path $FakeBranch $path
    $d = Split-Path -Parent $p
    if (-not (Test-Path -LiteralPath $d)) { New-Item -ItemType Directory -Force -Path $d | Out-Null }
    if (Test-Path -LiteralPath $p) { Log ('put overwrites existing ' + $path) }   # stands for the sha path below
    [IO.File]::WriteAllText($p, $text, $U8); return $true
  }
  # GET the sha first: if the file is already there (e.g. claude put it), overwrite WITH the sha,
  # so the script's own record (ochita / sumi) always lands.
  $sha = & gh api ('repos/' + $Repo + '/contents/' + $path + '?ref=' + $Branch) --jq '.sha' 2>$null
  if ($LASTEXITCODE -ne 0) { $sha = '' }
  $obj = @{ message = $msg; branch = $Branch; content = [Convert]::ToBase64String($U8.GetBytes($text)) }
  $sha = (($sha -join '') -replace '\s','')
  if ($sha) { $obj.sha = $sha; Log ('put overwrites existing ' + $path) }
  $body = $obj | ConvertTo-Json -Compress
  $tmp = Join-Path $Root 'nidaime-put.json'
  [IO.File]::WriteAllText($tmp, $body, $U8)
  & gh api -X PUT ('repos/' + $Repo + '/contents/' + $path) --input $tmp 2>$null | Out-Null
  $ok = ($LASTEXITCODE -eq 0)
  Remove-Item -LiteralPath $tmp -ErrorAction SilentlyContinue
  return $ok
}

# ---- one at a time ----
if (Test-Path -LiteralPath $lock) {
  $old = ([IO.File]::ReadAllText($lock)).Trim()
  $lockTime = (Get-Item -LiteralPath $lock).LastWriteTime
  $age = ((Get-Date) - $lockTime).TotalMinutes
  # w1036: a lock written before the last boot is left over from a power loss (its PID may be
  # reused by another program after the boot), so it does not wait for 60 minutes.
  $boot = $null
  if ($env:NIDAIME_FAKE_BOOT) { try { $boot = [datetime]$env:NIDAIME_FAKE_BOOT } catch { $boot = $null } }
  else { try { $boot = (Get-CimInstance Win32_OperatingSystem -ErrorAction Stop).LastBootUpTime } catch { $boot = $null } }
  $alive = ($old -match '^[0-9]+$' -and (Get-Process -Id ([int]$old) -ErrorAction SilentlyContinue))
  if ($age -ge 60) { Log ('stale-lock taken (age ' + [int]$age + ' min, pid ' + $old + ')') }
  elseif ($boot -and $lockTime -lt $boot) { Log ('stale-lock taken (before boot ' + $boot.ToString('yyyy-MM-dd HH:mm') + ', pid ' + $old + ')') }
  elseif ($alive) { exit 0 }
  else { Log ('stale-lock taken (pid ' + $old + ' gone)') }
}
[IO.File]::WriteAllText($lock, [string]$PID, $U8)
try {
  $papers = Get-Names 'shigoto'
  if ($null -eq $papers) { Log 'list-failed shigoto'; exit 0 }
  $results = Get-Names 'kekka'
  if ($null -eq $results) { Log 'list-failed kekka'; exit 0 }   # cannot tell what is done: do not start claude
  $doneList = @(); if (Test-Path -LiteralPath $done) { $doneList = @(Get-Content -LiteralPath $done -Encoding UTF8) }
  $retryList = @(); if (Test-Path -LiteralPath $retry) { $retryList = @(Get-Content -LiteralPath $retry -Encoding UTF8) }
  # w1036: "a result came back" = kekka/<same name> only. No head-number match: extra files
  #   (kekka/<name>-<extra>.md, a "started" note) would look like a result and the paper that
  #   fell mid-run would never be taken again.
  $pick = $null; $isRetry = $false
  foreach ($n in @($papers | Where-Object { $_ -like '*.md' } | Sort-Object)) {
    if ($results -contains $n) { continue }
    if ($doneList -contains $n) {
      # taken before but no result came back (power loss / killed run)
      if ($retryList -contains $n) {
        # second time with nothing back: say so in kekka/<name> and go on to the next paper.
        # Look once more with a direct read first: the listing can be cut (1000 names), and a
        # result that did come back must not be overwritten with "ochita".
        $back = $null; try { $back = Get-Text ('kekka/' + $n) } catch { $back = $null }
        if ($null -ne $back) { Log ('result found by direct read ' + $n); continue }
        $st2 = Get-Date -Format 'yyyy-MM-dd HH:mm'
        $t2 = '# kekka ' + $n + "`n`n" + $st2 + ' / machine: second' + "`n`n" + $W_OCHITA + $W_NIDO + "`n"
        if (Put-Text ('kekka/' + $n) $t2 ('kekka ' + $n)) { Log ('ochita twice ' + $n) } else { Log ('put-failed ochita-twice ' + $n) }
        continue
      }
      $pick = $n; $isRetry = $true; break
    }
    $pick = $n; break
  }
  if (-not $pick) { exit 0 }            # nothing new: claude is NOT started
  # ---- free memory gate (w1030): under 600 MB -> claude is NOT started, the paper is NOT taken
  #      (not marked done; the lock is let go in finally), the next 10-minute run tries again.
  #      Proof run only: env NIDAIME_FAKE_FREE_MB stands for the free memory.
  $freeMb = -1
  if ($env:NIDAIME_FAKE_FREE_MB) { $freeMb = [int]$env:NIDAIME_FAKE_FREE_MB }
  else { try { $freeMb = [int]((Get-CimInstance Win32_OperatingSystem -ErrorAction Stop).FreePhysicalMemory / 1024) } catch { $freeMb = -1 } }
  if ($freeMb -lt 600) { Log ('low-mem ' + $freeMb + 'MB skip'); exit 0 }
  if ($isRetry) {
    [IO.File]::AppendAllText($retry, ($pick + "`r`n"), $U8)   # mark BEFORE running: one retry only
    Log ('retake ' + $pick + ' (in done, no result)')
  } else {
    [IO.File]::AppendAllText($done, ($pick + "`r`n"), $U8)    # mark BEFORE running
    Log ('take ' + $pick)
  }

  $paper = Get-Text ('shigoto/' + $pick)
  $stamp = Get-Date -Format 'yyyy-MM-dd HH:mm'
  $head  = '# kekka ' + $pick + "`n`n" + $stamp + ' / machine: second' + "`n`n"
  if ($null -eq $paper) {
    [void](Put-Text ('kekka/' + $pick) ($head + $W_OCHITA + ': paper could not be read' + "`n") ('kekka ' + $pick))
    Log ('ochita read ' + $pick); exit 0
  }
  # first guard only (plain word match, case-insensitive). Japanese words are \u escapes.
  $deny = @(
    'koushu-handan',                      # the game file, its parts, its repo / folder path
    'panel[-A-Za-z0-9_]*\.(html|js|css)', # panel.html, panel-core.js ...
    'parts[/\\]panel',
    '\bgit\b', '\bcommit', '\bpush', '\bstable\b', '\bmerge\b', '\brebase\b',
    '-X\s*(PUT|POST|PATCH|DELETE)', '--method\s+(PUT|POST|PATCH|DELETE)',
    '\bbranch\b', '\bref(s)?\b\s*[:=/]', 'heads/',
    (J '\u672c\u4f53'),                   # hontai (the game file)
    (J '\u30d1\u30cd\u30eb'),             # paneru (panel)
    (J '\u30d7\u30c3\u30b7\u30e5'),       # pusshu (push)
    (J '\u30b3\u30df\u30c3\u30c8'),       # komitto (commit)
    (J '\u679d'),                         # eda (branch)
    (J '\u5b89\u5b9a\u7248')              # anteiban (stable)
  )
  # w1035: read-only mark on the first line -> before matching, cut out of the text ONLY these
  #   six exact strings (backticks included, same case, ONE [regex]::Replace pass over the six, each escaped):
  #   `git status -uno --porcelain` `git status -uno` `git status --porcelain` `git status`
  #   `git version` `git ls-files | Measure-Object`. The rest is matched with the SAME full list
  #   above (nothing taken out, '\bgit\b' too) plus '(?i)\bgit_'. $rules gets a read-only line.
  #   Why: only six exact strings are cut, so on what is left the guard is as hard as for an
  #   unmarked paper (each cut span becomes one space, so the letters around it stay apart).
  #   The mark never skips the guard. Only the first machine writes this mark.
  $firstLine = (($paper -split "`n")[0]).TrimStart([char]0xFEFF).Trim()
  $yomuDake = ($firstLine -eq '<!-- yomu-dake -->')
  $checkText = $paper
  if ($yomuDake) {
    $bq = [string][char]96
    $allow = @('git status -uno --porcelain', 'git ls-files | Measure-Object', 'git status --porcelain',
               'git status -uno', 'git status', 'git version') |
             Sort-Object -Property Length -Descending
    # replace with ONE SPACE, not '': a space keeps the word edges the backticks made (no deny
    #   pattern can match a backtick), so no match outside the allowed span is lost (4th check).
    # ONE pass over the text (one regex of the six, each escaped, longest first, case-sensitive):
    #   cutting one by one let leftovers join into another allowed span and be cut too (5th check).
    $alt = (@($allow | ForEach-Object { [regex]::Escape($bq + $_ + $bq) }) -join '|')
    $checkText = [regex]::Replace($checkText, ('(?:' + $alt + ')'), ' ')
    $deny = @($deny) + @('(?i)\bgit_')
  }
  $hit = @($deny | Where-Object { $checkText -match $_ })
  if ($hit.Count -gt 0) {
    [void](Put-Text ('kekka/' + $pick) ($head + $W_UKENAI + ': the paper names the game file / panel / git / push / commit / stable / a branch (first guard, word match)' + "`n") ('kekka ' + $pick))
    Log ('refuse ' + $pick + $(if ($yomuDake) { ' (yomu-dake)' } else { '' }) + ' hit=' + ($hit -join ' ')); exit 0
  }

  # ---- run claude -p in its own empty folder ----
  $job = Join-Path $Root ('nidaime-jobs\' + ($pick -replace '\.md$',''))
  New-Item -ItemType Directory -Force -Path $job | Out-Null
  $rules = 'Rules: this is the second machine. Only research / summary. Do not edit koushu-handan.html, the panel, or any repository you did not make for this paper. Do not git push anywhere. Do NOT put kekka/' + $pick + ' yourself: write your whole answer to stdout and this script puts it there. If the paper asks for an extra file, put it ONLY as kekka/' + ($pick -replace '\.md$','') + '-<extra>.md of repo kfsr148-art/koushu-state branch nidaime with gh api contents (PUT), nothing else; never use the name of any other paper. Do not commit or PUT to any other branch or repository. Do not change settings, permissions, hooks, scheduled tasks or Defender. Never print keys, tokens, notice names or addresses. Your whole answer is printed to stdout and becomes the result paper. Answer in Japanese.'
  if ($yomuDake) { $rules += ' This paper is read-only (yomu-dake): only read and look things up. Do not run any command that writes or changes anything (no git commit / push, no gh api PUT / POST, no file edits), and do not put any extra file.' }
  $promptFile = Join-Path $job 'prompt.txt'
  [IO.File]::WriteAllText($promptFile, ($rules + "`n`n----- paper -----`n" + $paper), $U8)
  $outFile = Join-Path $job 'out.txt'; $errFile = Join-Path $job 'err.txt'
  if ($FakeClaude) {
    $exe = 'powershell.exe'; $args0 = @('-NoProfile','-ExecutionPolicy','Bypass','-File',$FakeClaude)
  } else {
    $exe = $ClaudeExe; $args0 = @('-p','--permission-mode','auto','--output-format','text')
  }
  $code = -1; $why = ''
  try {
    $p = Start-Process -FilePath $exe -ArgumentList $args0 -WorkingDirectory $job -NoNewWindow -PassThru `
         -RedirectStandardInput $promptFile -RedirectStandardOutput $outFile -RedirectStandardError $errFile
    $null = $p.Handle   # keep the handle, or ExitCode comes back empty (Start-Process -PassThru)
    $waitMs = $TimeoutMin * 60000; if ($TimeoutSec -gt 0) { $waitMs = $TimeoutSec * 1000 }
    if (-not $p.WaitForExit($waitMs)) {
      try { $p.Kill() } catch {}
      [void]$p.WaitForExit(15000)   # let the killed process let go of out.txt (proof run 6 F3: file was still held)
      $why = 'timeout ' + [int]($waitMs / 1000) + ' s'
    }
    else { $p.WaitForExit(); $code = $p.ExitCode }
  } catch { $why = 'start failed: ' + $_.Exception.Message }
  $ans = ''
  if (Test-Path -LiteralPath $outFile) {
    try { $ans = [IO.File]::ReadAllText($outFile, $U8) }
    catch { if (-not $why) { $why = 'answer file could not be read' }; Log ('read-out failed ' + $pick + ': ' + $_.Exception.Message) }
  }
  if ($why -or $code -ne 0 -or -not $ans.Trim()) {
    if (-not $why) { $why = 'exit ' + $code + $(if (-not $ans.Trim()) { ', empty answer' } else { '' }) }
    $text = $head + $W_OCHITA + ': ' + $why + "`n"
    Log ('ochita ' + $pick + ' ' + $why)
  } else {
    $text = $head + $W_SUMI + "`n`n" + $ans.TrimEnd() + "`n"
    Log ('sumi ' + $pick)
  }
  if (-not (Put-Text ('kekka/' + $pick) $text ('kekka ' + $pick))) { Log ('put-failed ' + $pick) }
} finally {
  Remove-Item -LiteralPath $lock -ErrorAction SilentlyContinue
}
