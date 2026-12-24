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
#   * If claude fails / gives nothing, kekka/<name> says "ochita" (in Japanese). Not so (w1039):
#     a time-out leaves NO kekka (the retake takes it, see (1)), and a usage-limit / network
#     fall leaves NO kekka and does not use the paper up (see (7)).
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
#   * w1039 (#116):
#     (3) finally lets go of the lock ONLY when the lock still holds this run's $PID.
#     (4) every gh api call (list x2 kinds, read, sha, PUT) and the boot-time CIM read are cut
#         by time (Invoke-GhCut -GhSec 120 s / Invoke-CimCut -CutSec 60 s, taken from w1038).
#         A cut is an "outside fall" (soto-ochi, same as 7 below). The free memory is read
#         without WMI (Microsoft.VisualBasic ComputerInfo), so a stuck CIM cannot hold it.
#     (1) claude timed out: kekka is NOT written, the name stays in done, so the w1036 retake
#         (one more time, then "ochita (ran twice, nothing came back)") takes it. A part answer
#         is moved to out.txt.cut and nidaime-jobs/<name>/timeout.txt is written (6 reads it).
#     (7) outside fall -> kekka is NOT written, the name is taken out of done (and retry), the
#         log says soto-ochi. Two shapes:
#           exit not 0 / empty answer: a word of $SOTO_WORDS (wide) in out.txt or err.txt;
#           exit 0 with an answer: ONLY $SOTO_HEAD (narrow, at the head of out.txt / err.txt).
#         Why two: a clean research answer can say "rate limit", "preset" or "network".
#         Each fall adds one line '#soto <name>' to nidaime-retry.txt (no new record file; the
#         retry list is matched by exact name, so these lines never match a paper). The 3rd one
#         for the same paper writes kekka "ochita".
#     (6) on a retake, or for a paper that had an outside fall: if nidaime-jobs/<name>/out.txt
#         has text, err.txt is there and empty, out.txt is not an outside fall by Test-Soto
#         (the head shapes AND the wide words of $SOTO_WORDS), and there is
#         no timeout.txt newer than out.txt, that text is PUT without starting claude.
#     (1042-2) a time-out or a stall also leaves nidaime-jobs/<name>/partial.md: why, when, the
#         last 2000 chars of the part answer and the last 500 of err.txt, with the user name,
#         machine name, home path, mail and IP addresses masked (Hide-Private). When the paper
#         is written "ochita" at last (ran twice / 3rd outside fall), partial.md is added to kekka.
#         Stall cut: claude is killed (Stop-Tree: claude and only the children that started
#         after claude, leaves first, one by one; never taskkill /T) when, for -StallMin
#         (12) minutes, out.txt and err.txt did not grow AND claude.exe plus all its children
#         (found by parent PID, IkiPar as in nidaime-iki.ps1) used under 2 s of CPU (so one
#         command that never comes back does not hold the run for the whole 20 minutes). CPU is
#         looked at too because with --output-format text, out.txt is written only at the end.
#         The 2 s line was measured only with fake programs (proof run), not with a real claude.
#         A run that fell outside (7) has its out.txt moved to out.txt.soto, so (6) never puts it.
#         The last command claude ran is not seen (text output does not show it): partial.md says so.
#     Fake values: env NIDAIME_FAKE_GH (a ps1 that stands for gh; gh is never called then),
#     env NIDAIME_FAKE_CIM_SEC (seconds a CIM read stands still).
param(
  [string]$FakeBranch = '',
  [string]$FakeClaude = '',
  [string]$Root = (Join-Path $env:USERPROFILE '.claude'),
  [string]$ClaudeExe = (Join-Path $env:USERPROFILE '.local\bin\claude.exe'),
  [int]$TimeoutMin = 20,
  [int]$TimeoutSec = 0,        # proof run only: >0 overrides TimeoutMin
  [int]$CutSec = 60,           # w1038: a CIM read is cut after this many seconds
  [int]$GhSec = 120,           # w1038: a gh call is cut after this many seconds
  [int]$StallMin = 12,         # w1039 (1042-2): claude is cut when nothing moved for this many minutes
                               #   (12 > the 10-minute cap of one Bash tool command)
  [int]$StallSec = 0,          # proof run only: >0 overrides StallMin
  [int]$RunMaxMin = 0,         # w1042 tashi 3-1: the whole run ends itself after this many minutes
                               #   (0 = TimeoutMin + 2 gh cuts + 2 = 26 with the defaults)
  [int]$RunMaxSec = 0,         # proof run only: >0 overrides RunMaxMin
  [switch]$SkipRole
)
# w1039 (7): words of an outside fall (usage limit / network). Case-insensitive regex. ONE place.
$SOTO_WORDS = @('limit', 'reset', 'ECONN', 'ETIMEDOUT', 'network', 'getaddrinfo', 'ENOTFOUND',
                'EAI_AGAIN', 'socket hang up', 'overloaded', '\b429\b', '\b529\b',
                'Connection error', 'timed out')
# Narrow form: what a limit / network failure looks like at the HEAD of the answer. Used when
#   claude ended with exit 0 and an answer (the wide words above would hit a real answer there).
#   Also used first in the wide check (exit not 0 / empty). Matches claude's own shapes such as
#   "API Error: Connection error." / "API Error: Request timed out." / "API Error: 500 ...".
$SOTO_HEAD = '(?i)^\s*(Claude AI usage limit reached|.*limit reached.*reset|API Error:\s*(\d{3}|Connection error|Request timed out)|Request timed out|Connection error)'
$SOTO_MAX = 3                 # the 3rd outside fall in a row for one paper writes "ochita"
$ErrorActionPreference = 'Continue'
$Repo   = 'kfsr148-art/koushu-state'
$Branch = 'nidaime'          # the ONLY branch this script ever writes to
$U8     = New-Object System.Text.UTF8Encoding($false)
function J([string]$s) { return [regex]::Unescape($s) }
$W_OCHITA = J '\u843d\u3061\u305f'          # ochita
$W_UKENAI = J '\u53d7\u3051\u306a\u3044'    # ukenai
$W_SUMI   = J '\u6e08\u307f'                # sumi
$W_NIDO   = J '\uff08\u4e8c\u5ea6\u56de\u3057\u3066\u8fd4\u3089\u306a\u304b\u3063\u305f\uff09'   # (ran twice, nothing came back)
$W_SOTO   = J '\u5916\u306e\u843d\u3061'    # soto no ochi (outside fall)

$log  = Join-Path $Root 'nidaime-shigoto.log'
$done = Join-Path $Root 'nidaime-done.txt'
$lock = Join-Path $Root 'nidaime-shigoto.lock'
$retry = Join-Path $Root 'nidaime-retry.txt'   # w1036: papers taken a second time
function Log([string]$m) { [IO.File]::AppendAllText($log, ((Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + ' ' + $m + "`r`n"), $U8) }

# w1039: not WMI / CIM (a stuck CIM read can hold the exit); ComputerInfo reads it directly.
#   Proof run only: env NIDAIME_FAKE_FREE_MB stands for the free memory. -1 = could not read.
function Get-FreeMb {
  if ($env:NIDAIME_FAKE_FREE_MB) { return [int]$env:NIDAIME_FAKE_FREE_MB }
  try {
    Add-Type -AssemblyName Microsoft.VisualBasic -ErrorAction Stop
    return [int]([double](New-Object Microsoft.VisualBasic.Devices.ComputerInfo).AvailablePhysicalMemory / 1MB)
  } catch { return -1 }
}

# ---- role: second machine only ----
if (-not $SkipRole) {
  $r = Join-Path $Root 'role.ps1'
  if (-not (Test-Path -LiteralPath $r)) { exit 0 }
  . $r
  if (-not (Test-SecondMachine)) { exit 0 }
}
# ---- w1042 tashi 3-1: the whole run ends itself (ClaudeNidaime is IgnoreNew) ----
#   Why: a run that stood still (18:36 take -> 19:54 timeout, lock 169 min) held the task, and the
#   60-minute stale-lock rule only helps a NEW run, which IgnoreNew does not start while the old one
#   holds the task. A .NET timer in this process (no extra powershell on the 4GB machine) fires after
#   RunMaxMin: it writes "run-cut" to the log and a "run-cut" row to iki/iki-omosa.tsv, stops claude
#   (its children started after claude first, deepest first, one at a time; never taskkill /T),
#   lets go of the lock if it still holds this PID, and ends this process (exit code 3).
#   Default 26 min = claude 20 + two gh cuts (2 x 120 s) + 2 (after claude: the kekka sha + PUT,
#   each cut at 120 s). The class is built once into iki/NidaimeCut.dll and loaded after that.
#   If it cannot be built or loaded, the run goes on as before (log: run-cut not armed).
$runT0 = Get-Date
$runSw = [Diagnostics.Stopwatch]::StartNew()
$runMaxMs = $(if ($RunMaxSec -gt 0) { $RunMaxSec * 1000 } elseif ($RunMaxMin -gt 0) { $RunMaxMin * 60000 } else { ($TimeoutMin + [int][Math]::Ceiling(2 * $GhSec / 60) + 2) * 60000 })
try {
  $cdll = Join-Path $Root 'iki\NidaimeCut.dll'
  if (-not ('NidaimeCut' -as [type]) -and (Test-Path -LiteralPath $cdll)) { try { Add-Type -Path $cdll -ErrorAction Stop } catch {} }
  if (-not ('NidaimeCut' -as [type])) {
    $cdir = Join-Path $Root 'iki'; if (-not (Test-Path -LiteralPath $cdir)) { New-Item -ItemType Directory -Force -Path $cdir | Out-Null }
    Add-Type -OutputAssembly $cdll -TypeDefinition @'
using System; using System.IO; using System.Threading; using System.Diagnostics; using System.Collections.Generic; using System.Runtime.InteropServices;
public static class NidaimeCut {
  [StructLayout(LayoutKind.Sequential)] struct PBI { public IntPtr a; public IntPtr b; public IntPtr c; public IntPtr d; public IntPtr id; public IntPtr parent; }
  [DllImport("ntdll.dll")] static extern int NtQueryInformationProcess(IntPtr h, int c, ref PBI p, int l, out int r);
  static int Parent(Process p) { try { PBI b = new PBI(); int r; if (NtQueryInformationProcess(p.Handle, 0, ref b, Marshal.SizeOf(b), out r) != 0) return -1; return b.parent.ToInt32(); } catch { return -1; } }
  static Timer t; static string logP, lockP, omP; static string shown;
  public static volatile int Child = 0;
  public static DateTime Since = DateTime.MinValue;
  public static DateTime T0 = DateTime.Now;
  public static void Arm(int ms, string log, string lk, string om, string shownMin) { logP = log; lockP = lk; omP = om; shown = shownMin; T0 = DateTime.Now; t = new Timer(Fire, null, ms, Timeout.Infinite); }
  static void W(string m) { try { File.AppendAllText(logP, DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss") + " " + m + "\r\n"); } catch {} }
  static void Stop(int top) {
    Process[] all = Process.GetProcesses();
    var kids = new Dictionary<int, List<Process>>();
    foreach (Process q in all) { if (q.Id == top) continue; int pp = Parent(q); if (pp <= 0) continue; DateTime st; try { st = q.StartTime; } catch { continue; } if (st < Since) continue; if (!kids.ContainsKey(pp)) kids[pp] = new List<Process>(); kids[pp].Add(q); }
    var order = new List<Process>(); var lvl = new List<int> { top }; var seen = new HashSet<int> { top };
    for (int d = 0; d < 20 && lvl.Count > 0; d++) { var nx = new List<int>(); foreach (int id in lvl) { if (!kids.ContainsKey(id)) continue; foreach (Process k in kids[id]) { if (seen.Add(k.Id)) { order.Add(k); nx.Add(k.Id); } } } lvl = nx; }
    order.Reverse();
    foreach (Process k in order) { if (k.ProcessName.ToLower() == "conhost") continue; try { k.Kill(); W("run-cut stopped " + k.ProcessName + " " + k.Id); } catch {} }
    // the top too only if it started after Since (claude's id may have been used again by another process)
    try { Process tp = Process.GetProcessById(top); if (tp.StartTime >= Since) { tp.Kill(); W("run-cut stopped claude " + top); } else { W("run-cut left pid " + top + " (started before this claude)"); } } catch {}
  }
  static void Fire(object o) {
    int me = Process.GetCurrentProcess().Id;
    W("run-cut after " + shown + ": this run ends itself (pid " + me + ")");
    int c = Child; if (c > 0) Stop(c);
    try { if (File.Exists(lockP) && File.ReadAllText(lockP).Trim() == me.ToString()) { File.Delete(lockP); W("run-cut let go of the lock"); } } catch {}
    try {
      double at = Math.Floor((DateTime.UtcNow - new DateTime(1970, 1, 1, 0, 0, 0, DateTimeKind.Utc)).TotalSeconds);
      double wall = Math.Floor((DateTime.Now - T0).TotalSeconds);
      if (File.Exists(omP)) File.AppendAllText(omP, at + "\t" + DateTime.UtcNow.AddHours(9).ToString("yyyy-MM-ddTHH:mm:ss") + "+09:00\trun-cut\t\t\t\t" + wall + "\t\t" + me + "\n");
    } catch {}
    Environment.Exit(3);
  }
}
'@ -ErrorAction Stop
    Add-Type -Path $cdll -ErrorAction Stop
  }
  [NidaimeCut]::Arm([int]$runMaxMs, $log, $lock, (Join-Path $Root 'iki\iki-omosa.tsv'), ([string][int]($runMaxMs / 1000) + ' s'))
} catch { Log ('run-cut not armed: ' + $_.Exception.Message) }

# w1042: the "alive" sheet (iki/iki.json + iki/iki-log.tsv), script only, never stops this run
try { & (Join-Path $Root 'nidaime-iki.ps1') -Root $Root } catch {}

# ---- w1042 tashi 5-2: free memory first, before any gh call ----
#   22:45 the second machine had 194 MB free and four runs in a row ended "list-failed shigoto" before
#   the 600 MB gate (which stood after the listings) was ever reached. Under 600 MB now: no gh, no
#   lock, no claude; one log line; the next 10-minute run looks again. -1 (could not read) goes on.
$headMb = Get-FreeMb
if ($headMb -ge 0 -and $headMb -lt 600) { Log ('low-mem ' + $headMb + 'MB skip (head, before gh)'); exit 0 }


# ---- w1039 (7): outside fall ----
$script:held = $null      # the paper this run marked in done / retry (set right after marking)
$script:inSoto = $false
function Remove-Name([string]$n) {
  # take the exact name out of done and retry ('#soto <name>' lines stay: they are the count)
  foreach ($f in @($done, $retry)) {
    if (-not (Test-Path -LiteralPath $f)) { continue }
    $keep = @(Get-Content -LiteralPath $f -Encoding UTF8 | Where-Object { $_ -ne $n })
    $body = ''; if ($keep.Count -gt 0) { $body = ($keep -join "`r`n") + "`r`n" }
    [IO.File]::WriteAllText($f, $body, $U8)
  }
}
function Soto-Ochi([string]$why) {
  $n = $script:held
  if (-not $n) { Log ('soto-ochi ' + $W_SOTO + ' (no paper held): ' + $why); exit 0 }
  if ($script:inSoto) { Log ('soto-ochi ' + $W_SOTO + ' again while writing ochita ' + $n + ': ' + $why); Remove-Name $n; exit 0 }
  $script:inSoto = $true
  [IO.File]::AppendAllText($retry, ('#soto ' + $n + "`r`n"), $U8)
  $cnt = @(Get-Content -LiteralPath $retry -Encoding UTF8 | Where-Object { $_ -eq ('#soto ' + $n) }).Count
  Log ('soto-ochi ' + $W_SOTO + ' ' + $n + ' (' + $cnt + '/' + $SOTO_MAX + '): ' + $why)
  if ($cnt -ge $SOTO_MAX) {
    $t = '# kekka ' + $n + "`n`n" + (Get-Date -Format 'yyyy-MM-dd HH:mm') + ' / machine: second' + "`n`n" + $W_OCHITA + ': ' + $W_SOTO + ' x' + $cnt + ' (' + (Hide-Private $why) + ')' + "`n" + (Get-Partial $n)
    if (Put-Text ('kekka/' + $n) $t ('kekka ' + $n)) { Log ('ochita soto ' + $n); exit 0 }
    Log ('put-failed ochita-soto ' + $n)
  }
  Remove-Name $n
  exit 0
}
function Hide-Private([string]$s) {
  # w1039 (1042-2): mask the home path, user / machine name, mail and IP addresses
  if (-not $s) { return '' }
  $h = $env:USERPROFILE
  if ($h) { foreach ($v in @($h, ($h -replace '\\', '/'), ($h -replace '\\', '\\'))) { $s = $s.Replace($v, '<home>') } }
  $s = [regex]::Replace($s, '(?i)[A-Z]:[\\/]+Users[\\/]+[^\\/\s"'']+', '<home>')
  foreach ($v in @($env:USERNAME, $env:COMPUTERNAME)) { if ($v -and $v.Length -ge 3) { $s = [regex]::Replace($s, ('(?i)\b' + [regex]::Escape($v) + '\b'), '<name>') } }
  $s = [regex]::Replace($s, '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}', '<mail>')
  $s = [regex]::Replace($s, '\b[0-9]{1,3}(\.[0-9]{1,3}){3}\b', '<addr>')
  $s = [regex]::Replace($s, '(?i)\b([0-9a-f]{1,4}:){3,7}[0-9a-f]{1,4}\b', '<addr>')
  return $s
}
function Get-TreeCpu([int]$top, [datetime]$since) {
  # w1039b: CPU seconds of process $top and all its live children (parent PID, IkiPar as in
  #   nidaime-iki.ps1: loaded there into this same process, else from iki/IkiPar.dll, else built).
  #   Only processes started after $since are looked at (a reused PID is not a child).
  if (-not ('IkiPar' -as [type])) {
    $dll = Join-Path $Root 'iki\IkiPar.dll'
    if (Test-Path -LiteralPath $dll) { try { Add-Type -Path $dll -ErrorAction Stop } catch {} }
  }
  if (-not ('IkiPar' -as [type])) {
    # build it ONCE into the same iki/IkiPar.dll nidaime-iki.ps1 uses; later runs only load it
    $idir = Join-Path $Root 'iki'
    if (-not (Test-Path -LiteralPath $idir)) { New-Item -ItemType Directory -Force -Path $idir | Out-Null }
    Add-Type -ErrorAction Stop -OutputAssembly $dll -TypeDefinition @'
using System; using System.Runtime.InteropServices;
public static class IkiPar {
  [StructLayout(LayoutKind.Sequential)] struct PBI { public IntPtr a; public IntPtr b; public IntPtr c; public IntPtr d; public IntPtr id; public IntPtr parent; }
  [DllImport("ntdll.dll")] static extern int NtQueryInformationProcess(IntPtr h, int c, ref PBI p, int l, out int r);
  public static int Parent(IntPtr h) { PBI p = new PBI(); int r; if (NtQueryInformationProcess(h, 0, ref p, Marshal.SizeOf(p), out r) != 0) return -1; return p.parent.ToInt32(); }
}
'@
    Add-Type -Path $dll -ErrorAction Stop
  }
  return (Get-Tree $top $since).Cpu
}
function Get-Tree([int]$top, [datetime]$since, [switch]$Keep) {
  # w1039c: the children of $top that started after $since, in BFS order (parents before
  #   children), and the CPU seconds of $top plus them. Every Process object is disposed,
  #   except with -Keep: then the tree's own objects come back in .Procs (not disposed; the
  #   caller kills them by these objects and disposes them after).
  #   This run ($PID) and its parents (the black window, the task that started it) are never
  #   in the list, even if a reused PID would make them look like children.
  #   w1039d: a child must have started at or after its parent (a process that started after
  #   $since but whose parent number was later reused by a tree member is not a child).
  $all = @([Diagnostics.Process]::GetProcesses())
  $mine = @{}
  try {
    $cur = $PID
    for ($k = 0; $k -lt 16 -and $cur -gt 0 -and -not $mine.ContainsKey($cur); $k++) {
      $mine[$cur] = $true
      $cp = $all | Where-Object { $_.Id -eq $cur } | Select-Object -First 1
      if (-not $cp) { break }
      $nx = -1; try { $nx = [IkiPar]::Parent($cp.Handle) } catch { $nx = -1 }
      $cur = $nx
    }
  } catch {}
  $kids = @{}   # parent -> list of processes
  $topP = $null; $seen = $null
  try {
    foreach ($q in $all) {
      if ($q.Id -eq $top) { $topP = $q; continue }
      if ($mine.ContainsKey($q.Id)) { continue }
      try { if ($q.StartTime -lt $since) { continue } } catch { continue }
      $pp = -1; try { $pp = [IkiPar]::Parent($q.Handle) } catch { continue }
      if (-not $kids.ContainsKey($pp)) { $kids[$pp] = New-Object System.Collections.ArrayList }
      [void]$kids[$pp].Add($q)
    }
    $sum = 0.0; $ids = New-Object System.Collections.ArrayList; $procs = New-Object System.Collections.ArrayList
    $startOf = @{}   # id -> StartTime of the tree members
    if ($topP) { try { $sum += $topP.TotalProcessorTime.TotalSeconds } catch {}; try { $startOf[$top] = $topP.StartTime } catch {} }
    $todo = New-Object System.Collections.Queue; $todo.Enqueue($top); $seen = @{ $top = $true }
    while ($todo.Count -gt 0) {
      $id = $todo.Dequeue()
      if (-not $kids.ContainsKey($id)) { continue }
      foreach ($c in $kids[$id]) {
        if ($seen.ContainsKey($c.Id)) { continue }
        # w1039d: child StartTime >= parent StartTime, else the parent number was reused
        $cs = $null; try { $cs = $c.StartTime } catch { continue }
        if ($startOf.ContainsKey($id) -and $cs -lt $startOf[$id]) { continue }
        $seen[$c.Id] = $true
        $startOf[$c.Id] = $cs
        try { $sum += $c.TotalProcessorTime.TotalSeconds } catch {}
        [void]$ids.Add($c.Id); [void]$procs.Add($c)
        $todo.Enqueue($c.Id)
      }
    }
    return @{ Cpu = $sum; Ids = @($ids); Procs = @($procs) }
  } finally {
    foreach ($q in $all) {
      if ($Keep -and $seen -and $seen.ContainsKey($q.Id) -and $q.Id -ne $top) { continue }   # kept for the caller
      try { $q.Dispose() } catch {}
    }
  }
}
function Stop-Tree($p, [datetime]$since) {
  # w1039c: cut claude and ONLY the children that started after $since, leaves first, one by
  #   one (no taskkill /T: a reused PID would take old processes such as the black window);
  #   the parent (Start-Process -PassThru) last.
  #   w1039d: killed through the Process objects Get-Tree held open (-Keep), not by number, and
  #   disposed only AFTER the kill: a number freed in between can not hit another process.
  $procs = @()
  try { $procs = @((Get-Tree $p.Id $since -Keep).Procs) } catch { Log ('tree list failed: ' + $_.Exception.Message) }
  for ($k = $procs.Count - 1; $k -ge 0; $k--) {
    try { if (-not $procs[$k].HasExited) { $procs[$k].Kill() } } catch {}
  }
  foreach ($q in $procs) { try { $q.Dispose() } catch {} }
  if (-not $p.HasExited) { try { $p.Kill() } catch {} }
  Log ('cut claude pid ' + $p.Id + ' and ' + $procs.Count + ' child(ren) started after ' + $since.ToString('HH:mm:ss'))
}
function Get-Tail([string]$s, [int]$n) { if (-not $s) { return '' }; if ($s.Length -le $n) { return $s }; return $s.Substring($s.Length - $n) }
function Get-Partial([string]$n) {
  # the partial.md of a paper (for the last "ochita"), or '' when there is none
  $pf = Join-Path $Root ('nidaime-jobs\' + ($n -replace '\.md$','') + '\partial.md')
  if (-not (Test-Path -LiteralPath $pf)) { return '' }
  try { return "`n" + [IO.File]::ReadAllText($pf, $U8) } catch { return '' }
}
function Test-Soto([string]$a, [string]$b) {
  # wide: the head shapes first, then any word of $SOTO_WORDS (only for a run that did not end
  #   with exit 0 and an answer)
  $h = Test-SotoHead $a $b; if ($h) { return $h }
  foreach ($w in $SOTO_WORDS) { if ($a -match ('(?i)' + $w) -or $b -match ('(?i)' + $w)) { return $w } }
  return ''
}
function Test-SotoHead([string]$a, [string]$b) {
  # narrow: the fixed failure shapes at the head of the text
  foreach ($x in @($a, $b)) { if ($x -match $SOTO_HEAD) { return 'head: ' + $Matches[1] } }
  return ''
}

# ---- w1038: cut by time (w1039: a cut is an outside fall) ----
# A CIM read runs in its own runspace (same process, no new powershell on the 4GB machine).
# Returns what the block returned, or $null when it threw. Not back after CutSec s -> CUT, exit.
function Invoke-CimCut([string]$what, [string]$code) {
  Log ($what + ' begin (cut after ' + $CutSec + ' s)')
  if ($env:NIDAIME_FAKE_CIM_SEC) { $code = 'Start-Sleep -Seconds ' + [int]$env:NIDAIME_FAKE_CIM_SEC + '; ' + $code }
  $ps = [powershell]::Create()
  [void]$ps.AddScript($code)
  $h = $ps.BeginInvoke()
  if (-not $h.AsyncWaitHandle.WaitOne($CutSec * 1000)) {
    Log ($what + ' CUT after ' + $CutSec + ' s: this run does nothing more')
    try { [void]$ps.BeginStop($null, $null) } catch {}
    Soto-Ochi ($what + ' CUT after ' + $CutSec + ' s')
  }
  $o = $null
  try { $o = @($ps.EndInvoke($h)) } catch { $o = $null }
  $bad = $ps.HadErrors
  $ps.Dispose()
  if ($null -eq $o -or $o.Count -eq 0 -or $bad) { Log ($what + ' done (no value)'); return $null }
  Log ($what + ' done')
  return $o[0]
}
# A gh call runs as its own process with stdout / stderr in files. Returns @{ Code; Out; Err }.
# Not back after GhSec s -> killed, CUT, exit.
function Invoke-GhCut([string]$what, [string[]]$a) {
  Log ($what + ' begin (cut after ' + $GhSec + ' s)')
  $q = @($a | ForEach-Object { if ($_ -match '[\s"]') { '"' + ($_ -replace '"', '\"') + '"' } else { $_ } })
  if ($env:NIDAIME_FAKE_GH) {   # proof run only: a ps1 stands for gh
    $ghFile = 'powershell.exe'; $q = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $env:NIDAIME_FAKE_GH) + $q
  } else {
    $gh = Get-Command gh -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
    if (-not $gh) { Log ($what + ' gh not found'); return @{ Code = 1; Out = @(); Err = 'gh not found' } }
    $ghFile = $gh.Source
  }
  # nidaime-gh.out / .err are left in place (not removed): the next call overwrites them, and the
  #   last pair shows what gh said when a run stood still or fell.
  $oF = Join-Path $Root 'nidaime-gh.out'; $eF = Join-Path $Root 'nidaime-gh.err'
  $p = Start-Process -FilePath $ghFile -ArgumentList $q -NoNewWindow -PassThru `
       -RedirectStandardOutput $oF -RedirectStandardError $eF
  $null = $p.Handle   # keep the handle, or ExitCode comes back empty
  if (-not $p.WaitForExit($GhSec * 1000)) {
    try { $p.Kill() } catch {}
    Log ($what + ' CUT after ' + $GhSec + ' s: this run does nothing more')
    Soto-Ochi ($what + ' CUT after ' + $GhSec + ' s')
  }
  $p.WaitForExit()
  $out = ''; $err = ''
  try { $out = [IO.File]::ReadAllText($oF, $U8) } catch {}
  try { $err = [IO.File]::ReadAllText($eF, $U8) } catch {}
  Log ($what + ' done (exit ' + $p.ExitCode + ')')
  # w1042 tashi 5-1: a gh that fell leaves its exit code, the free memory and the head of err (masked),
  #   so a fall from low memory can be told from a network fall
  if ($p.ExitCode -ne 0) {
    $eh = (Hide-Private $err) -replace "[`r`n`t]+", ' '
    if ($eh.Length -gt 200) { $eh = $eh.Substring(0, 200) }
    Log ($what + ' fell: exit ' + $p.ExitCode + ', free ' + (Get-FreeMb) + 'MB, err: ' + $(if ($eh.Trim()) { $eh.Trim() } else { '(empty)' }))
  }
  return @{ Code = $p.ExitCode; Out = @($out -split "`r?`n" | Where-Object { $_ }); Err = $err }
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
  $g = Invoke-GhCut ('gh list ' + $dir) @('api', ('repos/' + $Repo + '/contents/' + $dir + '?ref=' + $Branch), '--jq', '.[].name')
  if ($g.Code -ne 0) {
    if ($g.Err -match 'Not Found|HTTP 404') { return ,@() }   # folder not made yet = empty
    return $null
  }
  return ,@($g.Out | Where-Object { $_ })
}
function Get-Text([string]$path) {
  if ($FakeBranch) { return [IO.File]::ReadAllText((Join-Path $FakeBranch $path), $U8) }
  $g = Invoke-GhCut ('gh read ' + $path) @('api', ('repos/' + $Repo + '/contents/' + $path + '?ref=' + $Branch), '--jq', '.content')
  if ($g.Code -ne 0) { return $null }
  return $U8.GetString([Convert]::FromBase64String((($g.Out -join '') -replace '\s','')))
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
  $g = Invoke-GhCut ('gh sha ' + $path) @('api', ('repos/' + $Repo + '/contents/' + $path + '?ref=' + $Branch), '--jq', '.sha')
  $sha = $g.Out; if ($g.Code -ne 0) { $sha = '' }
  $obj = @{ message = $msg; branch = $Branch; content = [Convert]::ToBase64String($U8.GetBytes($text)) }
  $sha = (($sha -join '') -replace '\s','')
  if ($sha) { $obj.sha = $sha; Log ('put overwrites existing ' + $path) }
  $body = $obj | ConvertTo-Json -Compress
  $tmp = Join-Path $Root 'nidaime-put.json'
  [IO.File]::WriteAllText($tmp, $body, $U8)
  $g = Invoke-GhCut ('gh put ' + $path) @('api', '-X', 'PUT', ('repos/' + $Repo + '/contents/' + $path), '--input', $tmp)
  $ok = ($g.Code -eq 0)
  Remove-Item -LiteralPath $tmp -ErrorAction SilentlyContinue
  return $ok
}

# w1042: put iki/iki.json and iki/iki-log.tsv (only its header + last 500 lines) on branch nidaime
function Push-Iki {
  $ij = Join-Path $Root 'iki\iki.json'; $il = Join-Path $Root 'iki\iki-log.tsv'
  if (Test-Path -LiteralPath $ij) {
    $t = ''; try { $t = [IO.File]::ReadAllText($ij, $U8) } catch { $t = '' }
    if ($t) { if (Put-Text 'iki/iki.json' $t 'iki') { Log 'put iki/iki.json' } else { Log 'put-failed iki/iki.json' } }
  }
  if (Test-Path -LiteralPath $il) {
    $ls = @()
    try { $ls = @(Get-Content -LiteralPath $il -Encoding UTF8 -TotalCount 1) + @(Get-Content -LiteralPath $il -Encoding UTF8 -Tail 500) } catch { $ls = @() }
    if ($ls.Count -gt 1 -and $ls[1] -eq $ls[0]) { $ls = @($ls | Select-Object -Skip 1) }   # short file: header read twice
    if ($ls.Count -gt 0) { if (Put-Text 'iki/iki-log.tsv' (($ls -join "`n") + "`n") 'iki') { Log ('put iki/iki-log.tsv (' + ($ls.Count - 1) + ' rows)') } else { Log 'put-failed iki/iki-log.tsv' } }
  }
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
  else { try { $boot = Invoke-CimCut 'cim boot' '(Get-CimInstance Win32_OperatingSystem -ErrorAction Stop).LastBootUpTime'; if ($null -ne $boot) { $boot = [datetime]$boot } } catch { $boot = $null } }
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
  # w1042: the alive sheet once more with the number of waiting papers, then put iki/ on the
  #   branch (same Put-Text = gh with the time cut; a cut is an outside fall with no paper held)
  $matsuN = @($papers | Where-Object { $_ -like '*.md' -and ($results -notcontains $_) }).Count
  try { & (Join-Path $Root 'nidaime-iki.ps1') -Root $Root -Matsu $matsuN } catch {}
  Push-Iki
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
        $t2 = '# kekka ' + $n + "`n`n" + $st2 + ' / machine: second' + "`n`n" + $W_OCHITA + $W_NIDO + "`n" + (Get-Partial $n)   # w1039: how far it got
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
  $freeMb = Get-FreeMb   # read again here (the listings took time); the first look is at the head
  Log ('free-mem ' + $freeMb + 'MB')
  if ($freeMb -lt 600) { Log ('low-mem ' + $freeMb + 'MB skip'); exit 0 }
  if ($isRetry) {
    [IO.File]::AppendAllText($retry, ($pick + "`r`n"), $U8)   # mark BEFORE running: one retry only
    Log ('retake ' + $pick + ' (in done, no result)')
  } else {
    [IO.File]::AppendAllText($done, ($pick + "`r`n"), $U8)    # mark BEFORE running
    Log ('take ' + $pick)
  }
  $script:held = $pick   # w1039: from here a cut / outside fall takes the name out of done again

  # ---- w1039 (6): an answer from an earlier run of THIS paper is put without starting claude.
  #      Only on a retake, or when this paper had an outside fall before ('#soto <name>' in retry):
  #      then out.txt can only be from this paper (e.g. power loss / cut between claude and PUT).
  $job = Join-Path $Root ('nidaime-jobs\' + ($pick -replace '\.md$',''))
  $outFile = Join-Path $job 'out.txt'; $errFile = Join-Path $job 'err.txt'
  $toFile = Join-Path $job 'timeout.txt'   # written by (1); newer than out.txt -> out.txt is a cut-off run
  $hadSoto = $false
  if (Test-Path -LiteralPath $retry) { $hadSoto = (@(Get-Content -LiteralPath $retry -Encoding UTF8) -contains ('#soto ' + $pick)) }
  if (($isRetry -or $hadSoto) -and (Test-Path -LiteralPath $outFile) -and (Test-Path -LiteralPath $errFile)) {
    $o6 = ''; $e6 = 'x'
    try { $o6 = [IO.File]::ReadAllText($outFile, $U8); $e6 = [IO.File]::ReadAllText($errFile, $U8) } catch { $o6 = '' }
    # w1039c: wide check (head shapes + words): a limit / network note is not an answer. A real
    #   answer that says "limit" is not put from here either; claude simply runs again.
    $w6 = Test-Soto $o6 ''
    $cut6 = $false
    if (Test-Path -LiteralPath $toFile) {
      $cut6 = ((Get-Item -LiteralPath $toFile).LastWriteTimeUtc -ge (Get-Item -LiteralPath $outFile).LastWriteTimeUtc)
    }
    if ($cut6) { Log ('out.txt not used (timeout.txt is newer) ' + $pick) }
    if ($o6.Trim() -and -not $e6.Trim() -and -not $w6 -and -not $cut6) {
      $st6 = Get-Date -Format 'yyyy-MM-dd HH:mm'
      $t6 = '# kekka ' + $pick + "`n`n" + $st6 + ' / machine: second' + "`n`n" + $W_SUMI + "`n`n" + $o6.TrimEnd() + "`n"
      if (Put-Text ('kekka/' + $pick) $t6 ('kekka ' + $pick)) { Log ('sumi from out.txt, claude not started ' + $pick) }
      else { Soto-Ochi ('put failed (answer from out.txt) ' + $pick) }
      exit 0
    }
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
  New-Item -ItemType Directory -Force -Path $job | Out-Null   # $job / $outFile / $errFile: set above (w1039 6)
  $rules = 'Rules: this is the second machine. Only research / summary. Do not edit koushu-handan.html, the panel, or any repository you did not make for this paper. Do not git push anywhere. Do NOT put kekka/' + $pick + ' yourself: write your whole answer to stdout and this script puts it there. If the paper asks for an extra file, put it ONLY as kekka/' + ($pick -replace '\.md$','') + '-<extra>.md of repo kfsr148-art/koushu-state branch nidaime with gh api contents (PUT), nothing else; never use the name of any other paper. Do not commit or PUT to any other branch or repository. Do not change settings, permissions, hooks, scheduled tasks or Defender. Never print keys, tokens, notice names or addresses. Your whole answer is printed to stdout and becomes the result paper. Answer in Japanese.'
  if ($yomuDake) { $rules += ' This paper is read-only (yomu-dake): only read and look things up. Do not run any command that writes or changes anything (no git commit / push, no gh api PUT / POST, no file edits), and do not put any extra file.' }
  $promptFile = Join-Path $job 'prompt.txt'
  [IO.File]::WriteAllText($promptFile, ($rules + "`n`n----- paper -----`n" + $paper), $U8)
  if ($FakeClaude) {
    $exe = 'powershell.exe'; $args0 = @('-NoProfile','-ExecutionPolicy','Bypass','-File',$FakeClaude)
  } else {
    $exe = $ClaudeExe; $args0 = @('-p','--permission-mode','auto','--output-format','text')
  }
  $code = -1; $why = ''
  # w1039b: load / build IkiPar BEFORE claude starts (building it can take ~10 s on a busy machine,
  #   which must not eat the stall window)
  try { [void](Get-TreeCpu $PID (Get-Date)) } catch { Log ('tree cpu not ready: ' + $_.Exception.Message) }
  $since = (Get-Date).AddSeconds(-1)   # w1039c: children of claude are only processes started after this
  try {
    $p = Start-Process -FilePath $exe -ArgumentList $args0 -WorkingDirectory $job -NoNewWindow -PassThru `
         -RedirectStandardInput $promptFile -RedirectStandardOutput $outFile -RedirectStandardError $errFile
    $null = $p.Handle   # keep the handle, or ExitCode comes back empty (Start-Process -PassThru)
    try { [NidaimeCut]::Since = $since; [NidaimeCut]::Child = $p.Id } catch {}   # w1042 tashi 3-1
    if ($env:NIDAIME_FAKE_THROW_AFTER_START) { throw 'proof run: a throw after Start-Process' }   # proof run only
    $waitWall0 = Get-Date
    $waitMs = $TimeoutMin * 60000; if ($TimeoutSec -gt 0) { $waitMs = $TimeoutSec * 1000 }
    # w1039 (1042-2): wait in steps; cut when nothing moved (out/err size, CPU >= 2 s) for stallMs
    $stallMs = $StallMin * 60000; if ($StallSec -gt 0) { $stallMs = $StallSec * 1000 }
    $stepMs = [Math]::Min(15000, [Math]::Max(500, [int]([Math]::Min($stallMs, $waitMs) / 4)))
    $sw = [Diagnostics.Stopwatch]::StartNew()
    $lastSize = -1; $lastCpu = 0.0; $lastMove = 0; $ended = $false
    while ($true) {
      if ($p.WaitForExit($stepMs)) { $ended = $true; break }
      $ms = $sw.ElapsedMilliseconds
      $size = 0; foreach ($f in @($outFile, $errFile)) { try { $size += (Get-Item -LiteralPath $f -ErrorAction Stop).Length } catch {} }
      # w1039b: claude.exe AND its children (a tool command runs as a child)
      $cpu = $lastCpu; $cpuHow = 'tree'
      try { $cpu = Get-TreeCpu $p.Id $since } catch { $cpuHow = 'self (' + $_.Exception.Message + ')'; try { $p.Refresh(); $cpu = $p.TotalProcessorTime.TotalSeconds } catch {} }
      if ($StallSec -gt 0) { Log ('wait step ' + $ms + ' ms size ' + $size + ' cpu ' + [Math]::Round($cpu, 2) + ' ' + $cpuHow) }   # proof run only
      if ($cpu -lt $lastCpu) { $lastCpu = $cpu }   # a child ended and took its CPU time with it
      if ($size -ne $lastSize -or ($cpu - $lastCpu) -ge 2) { $lastSize = $size; $lastCpu = $cpu; $lastMove = $ms }
      if ($ms - $lastMove -ge $stallMs) { $why = 'timeout (stall: nothing moved for ' + [int]($stallMs / 1000) + ' s)'; break }
      if ($ms -ge $waitMs) { $why = 'timeout ' + [int]($waitMs / 1000) + ' s'; break }
    }
    if ($why) { $why += ' (wall ' + [int]((Get-Date) - $waitWall0).TotalSeconds + ' s)' }   # w1042 tashi 3-2: wall much over the cut = the machine stood still or slept
    if (-not $ended) {
      # w1039c: with its children started after $since only (a tool command left alone would
      #   hold out.txt / run on); never taskkill /T (see Stop-Tree)
      Stop-Tree $p $since
      try { [NidaimeCut]::Child = 0 } catch {}   # w1042b: claude is gone, its id may be used again
      [void]$p.WaitForExit(15000)   # let the killed process let go of out.txt (proof run 6 F3: file was still held)
    }
    else { $p.WaitForExit(); $code = $p.ExitCode }
    try { [NidaimeCut]::Child = 0 } catch {}   # w1042b: after claude, the run-cut timer stops nothing
  } catch {
    try { [NidaimeCut]::Child = 0 } catch {}   # w1042b: a throw after Start-Process must not leave an id for the run-cut timer
    $why = 'start failed: ' + $_.Exception.Message
  }
  if ($env:NIDAIME_FAKE_THROW_AFTER_START) { try { Log ('proof child=' + [NidaimeCut]::Child) } catch {} }   # proof run only
  $ans = ''
  if (Test-Path -LiteralPath $outFile) {
    try { $ans = [IO.File]::ReadAllText($outFile, $U8) }
    catch { if (-not $why) { $why = 'answer file could not be read' }; Log ('read-out failed ' + $pick + ': ' + $_.Exception.Message) }
  }
  # w1039 (1): timed out -> kekka is NOT written and the name stays in done (and retry), so the
  #   w1036 retake takes it once more and, if that times out too, writes "ochita (ran twice ...)".
  #   A cut-off part answer is moved to out.txt.cut so (6) never puts it as the answer.
  if ($why -like 'timeout*') {
    # w1039 (1042-2): how far it got -> partial.md (masked), added to kekka when it is "ochita" at last
    $e1 = ''; if (Test-Path -LiteralPath $errFile) { try { $e1 = [IO.File]::ReadAllText($errFile, $U8) } catch { $e1 = '' } }
    $pt = '## partial (' + (Get-Date -Format 'yyyy-MM-dd HH:mm') + ', ' + $why + ')' + "`n`n" +
          'last command: not seen (claude -p --output-format text does not show the commands it ran)' + "`n`n" +
          '### last 2000 chars of the answer so far' + "`n`n" + $(if ($ans.Trim()) { Get-Tail (Hide-Private $ans) 2000 } else { '(nothing written)' }) + "`n`n" +
          '### last 500 chars of err.txt' + "`n`n" + $(if ($e1.Trim()) { Get-Tail (Hide-Private $e1) 500 } else { '(empty)' }) + "`n"
    try { [IO.File]::WriteAllText((Join-Path $job 'partial.md'), $pt, $U8) } catch { Log ('partial.md write failed ' + $pick + ': ' + $_.Exception.Message) }
    if ($ans.Trim()) {
      try { [IO.File]::WriteAllText(($outFile + '.cut'), $ans, $U8); [IO.File]::WriteAllText($outFile, '', $U8) }
      catch { Log ('move part answer failed ' + $pick + ': ' + $_.Exception.Message) }
    }
    # written LAST, so it is newer than out.txt even when out.txt could not be emptied:
    #   (6) does not put an out.txt that is older than this file.
    try { [IO.File]::WriteAllText($toFile, ((Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + ' ' + $why + "`r`n"), $U8) }
    catch { Log ('timeout.txt write failed ' + $pick + ': ' + $_.Exception.Message) }
    Log ('timeout ' + $pick + ' ' + $why + ': kekka not written, left in done' + $(if ($isRetry) { ' (2nd time)' } else { ' (for the retake)' }))
    exit 0
  }
  # w1039 (7): outside fall. exit not 0 / empty answer -> wide words; exit 0 with an answer ->
  #   only the narrow head shapes (a real answer may say "rate limit", "preset", "network").
  $errTxt = ''
  if (Test-Path -LiteralPath $errFile) { try { $errTxt = [IO.File]::ReadAllText($errFile, $U8) } catch { $errTxt = '' } }
  $gotAnswer = ((-not $why) -and $code -eq 0 -and $ans.Trim())
  if ($gotAnswer) { $w7 = Test-SotoHead $ans $errTxt } else { $w7 = Test-Soto $ans $errTxt }
  if ($w7) {
    # w1039b: this out.txt is a failure note, not an answer: move it to out.txt.soto so (6) never
    #   puts it (a gh cut on the kekka PUT of a good answer does not come here: that out.txt stays)
    if ($ans) {
      try { [IO.File]::WriteAllText(($outFile + '.soto'), $ans, $U8); [IO.File]::WriteAllText($outFile, '', $U8) }
      catch {
        Log ('move soto answer failed ' + $pick + ': ' + $_.Exception.Message)
        # w1039c: same mark as a time-out: timeout.txt newer than out.txt -> (6) never puts it
        try { [IO.File]::WriteAllText($toFile, ((Get-Date -Format 'yyyy-MM-dd HH:mm:ss') + ' soto ' + $w7 + "`r`n"), $U8) }
        catch { Log ('timeout.txt write failed ' + $pick + ': ' + $_.Exception.Message) }
      }
    }
    Soto-Ochi ('word "' + $w7 + '" in out/err, ' + $(if ($why) { $why } else { 'exit ' + $code })) }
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
  # w1039 (3): let go of the lock only while it still holds THIS run's PID (another run may
  #   have taken it over as stale; its lock must stay).
  $mine = ''
  try { $mine = ([IO.File]::ReadAllText($lock)).Trim() } catch { $mine = '' }
  if ($mine -eq [string]$PID) { Remove-Item -LiteralPath $lock -ErrorAction SilentlyContinue }
  elseif ($mine) { Log ('lock left as is (holds pid ' + $mine + ', not mine ' + $PID + ')') }
  # w1042 tashi 3-2: how long this whole run took (wall clock and Stopwatch) -> iki/iki-omosa.tsv
  try { & (Join-Path $Root 'nidaime-iki.ps1') -Root $Root -Stage end -RunWallS ((Get-Date) - $runT0).TotalSeconds -RunSwS $runSw.Elapsed.TotalSeconds } catch {}
}
