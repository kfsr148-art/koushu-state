# nidaime-shigoto.ps1 (w1019) -- second machine only. Take ONE new paper from
#   koushu-state branch 'nidaime' folder shigoto/, run it with claude -p
#   (--permission-mode auto, no extra permissions), write the result to kekka/<same name>.
#   * KEEP THIS FILE ASCII-ONLY. Japanese words are built with \u escapes.
#   * Runs only when machine-role.txt says second (role.ps1). First machine: exit 0.
#   * No new paper -> exit without starting claude (same account as the first machine).
#   * The only place it writes outside ~/.claude is branch 'nidaime' (hard-coded, gh api contents).
#     It never pushes to main, senko, koushu-handan or any other repo.
#   * Same paper is never run twice: the name goes into nidaime-done.txt BEFORE claude starts,
#     and a paper whose kekka/<name> already exists is skipped.
#   * If claude fails / times out / gives nothing, kekka/<name> says "ochita" (in Japanese).
#   * A paper that names the game file / panel / a push / stable is refused and
#     kekka/<name> says so. claude is not started. (Papers are research / summary only.)
#   * Fake values for the proof run: -FakeBranch <dir> (a folder that stands for the branch:
#     reads and writes go there, gh is never called), -FakeClaude <ps1> (stands for claude),
#     -Root <dir> (where done/lock/log live), -SkipRole.
param(
  [string]$FakeBranch = '',
  [string]$FakeClaude = '',
  [string]$Root = (Join-Path $env:USERPROFILE '.claude'),
  [string]$ClaudeExe = (Join-Path $env:USERPROFILE '.local\bin\claude.exe'),
  [int]$TimeoutMin = 20,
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

$log  = Join-Path $Root 'nidaime-shigoto.log'
$done = Join-Path $Root 'nidaime-done.txt'
$lock = Join-Path $Root 'nidaime-shigoto.lock'
function Log([string]$m) { [IO.File]::AppendAllText($log, ((Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + ' ' + $m + "`r`n"), $U8) }

# ---- role: second machine only ----
if (-not $SkipRole) {
  $r = Join-Path $Root 'role.ps1'
  if (-not (Test-Path -LiteralPath $r)) { exit 0 }
  . $r
  if (-not (Test-SecondMachine)) { exit 0 }
}

# ---- branch access: real = gh api contents on branch nidaime / fake = a folder ----
function Get-Names([string]$dir) {
  if ($FakeBranch) {
    $p = Join-Path $FakeBranch $dir
    if (-not (Test-Path -LiteralPath $p)) { return @() }
    return @(Get-ChildItem -LiteralPath $p -File | ForEach-Object { $_.Name })
  }
  $out = & gh api ('repos/' + $Repo + '/contents/' + $dir + '?ref=' + $Branch) --jq '.[].name' 2>$null
  if ($LASTEXITCODE -ne 0) { return $null }
  return @($out | Where-Object { $_ })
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
    [IO.File]::WriteAllText($p, $text, $U8); return $true
  }
  $body = @{ message = $msg; branch = $Branch; content = [Convert]::ToBase64String($U8.GetBytes($text)) } | ConvertTo-Json -Compress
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
  if ($old -match '^[0-9]+$' -and (Get-Process -Id ([int]$old) -ErrorAction SilentlyContinue)) { exit 0 }
}
[IO.File]::WriteAllText($lock, [string]$PID, $U8)
try {
  $papers = Get-Names 'shigoto'
  if ($null -eq $papers) { Log 'list-failed (gh)'; exit 0 }
  $results = @(Get-Names 'kekka'); if ($null -eq $results) { $results = @() }
  $doneList = @(); if (Test-Path -LiteralPath $done) { $doneList = @(Get-Content -LiteralPath $done -Encoding UTF8) }
  $pick = $null
  foreach ($n in @($papers | Where-Object { $_ -like '*.md' } | Sort-Object)) {
    if ($results -contains $n) { continue }
    if ($doneList -contains $n) { continue }
    $pick = $n; break
  }
  if (-not $pick) { exit 0 }            # nothing new: claude is NOT started
  [IO.File]::AppendAllText($done, ($pick + "`r`n"), $U8)   # mark BEFORE running: never twice
  Log ('take ' + $pick)

  $paper = Get-Text ('shigoto/' + $pick)
  $stamp = Get-Date -Format 'yyyy-MM-dd HH:mm'
  $head  = '# kekka ' + $pick + "`n`n" + $stamp + ' / machine: second' + "`n`n"
  if ($null -eq $paper) {
    [void](Put-Text ('kekka/' + $pick) ($head + $W_OCHITA + ': paper could not be read' + "`n") ('kekka ' + $pick))
    Log ('ochita read ' + $pick); exit 0
  }
  $touch  = ($paper -match 'koushu-handan\.html|panel[-a-z]*\.html|parts/koushu-handan|git\s+push|stable')
  if ($touch) {
    [void](Put-Text ('kekka/' + $pick) ($head + $W_UKENAI + ': the paper names the game file / panel / push / stable' + "`n") ('kekka ' + $pick))
    Log ('refuse ' + $pick); exit 0
  }

  # ---- run claude -p in its own empty folder ----
  $job = Join-Path $Root ('nidaime-jobs\' + ($pick -replace '\.md$',''))
  New-Item -ItemType Directory -Force -Path $job | Out-Null
  $rules = 'Rules: this is the second machine. Only research / summary. Do not edit koushu-handan.html, the panel, or any repository you did not make for this paper. Do not git push anywhere. If the paper asks for an extra file under kekka/, put it ONLY under kekka/ of repo kfsr148-art/koushu-state branch nidaime with gh api contents (PUT), nothing else. Do not change settings, permissions, hooks, scheduled tasks or Defender. Never print keys, tokens, notice names or addresses. Your whole answer is printed to stdout and becomes the result paper. Answer in Japanese.'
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
    if (-not $p.WaitForExit($TimeoutMin * 60000)) { try { $p.Kill() } catch {} ; $why = 'timeout ' + $TimeoutMin + ' min' }
    else { $p.WaitForExit(); $code = $p.ExitCode }
  } catch { $why = 'start failed: ' + $_.Exception.Message }
  $ans = ''; if (Test-Path -LiteralPath $outFile) { $ans = [IO.File]::ReadAllText($outFile, $U8) }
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
