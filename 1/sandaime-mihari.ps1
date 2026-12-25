# sandaime-mihari.ps1 (w1043) -- the waker: one round of the third machine's watch.
#   * Run by the task "SandaimeMihari" every 5 minutes as SYSTEM (no log-in needed, no window on the screen),
#     and once at start-up by "SandaimeMihariKidou". The lid stays closed and the screen off; notices go to the phone only.
#   * Reads sandaime-dodai.ps1, then calls roles\<name>.ps1 (tomari first, then name order): Invoke-Role_<name> -Ctx <ctx>.
#   * ASCII only, no BOM. PowerShell 2.0 only (see the forbidden list in sandaime-dodai.ps1).
#   * Switches:  -Tameshi  one test notice now (install, step 2)
#                -Futa     the lid test: run once 2 minutes after install; it rings "lid closed, still awake"
#                -Kidou    start-up run: let w32time start by itself and resync, then a normal round
#                -Ie <dir> w1087: the data place (state\, saki.txt, mihari.log, iki.txt). Given by the starter
#                          (kosin\hajime.ps1) when this set lives in <dir>\ban\<n>\; without it, data = this folder.
param([switch]$Tameshi, [switch]$Futa, [switch]$Kidou, [string]$Ie = '')
$ErrorActionPreference = 'Continue'
$Code = Split-Path -Parent $MyInvocation.MyCommand.Path
$Root = $Code; if ($Ie) { $Root = $Ie }
. (Join-Path $Code 'sandaime-dodai.ps1')

$sw = [Diagnostics.Stopwatch]::StartNew()
$script:RoundSw = $sw     # Dodai-Send stops sending after 210 s (task cut at 240 s)
$Ctx = Dodai-NewCtx $Root $Code
# the test notices do not take the lock (a round running at the same moment must not swallow the lid test)
$useLock = -not ($Tameshi -or $Futa)
if ($useLock -and -not (Dodai-TakeLock $Ctx.DodaiState)) { Dodai-Log $Root 'another round holds the lock: this one steps back'; exit 0 }
try {
  if ($Kidou -and -not $Ctx.Fake) {
    # after a power cut the clock may be off: make the time service start with Windows and ask it once
    # (the start type found before the first change is kept by yousu.ps1 -Fix in moto-w32time.txt;
    #  if that file is missing here, it is kept now, once, before changing)
    try {
      $mw = Join-Path $Root 'moto-w32time.txt'
      if (-not (Test-Path -LiteralPath $mw)) {
        $q0 = (& sc.exe qc w32time 2>&1 | Out-String)
        $ty = 'demand'
        if ($q0 -match 'START_TYPE\s*:\s*2\s+AUTO_START\s+\(DELAYED\)') { $ty = 'delayed-auto' }
        elseif ($q0 -match 'START_TYPE\s*:\s*2') { $ty = 'auto' }
        elseif ($q0 -match 'START_TYPE\s*:\s*4') { $ty = 'disabled' }
        elseif ($q0 -notmatch 'START_TYPE\s*:\s*3') { $ty = '' }
        [IO.File]::WriteAllText($mw, $ty, (New-Object System.Text.UTF8Encoding($false)))
      }
      & sc.exe config w32time start= auto 2>&1 | Out-Null; & net.exe start w32time 2>&1 | Out-Null; & w32tm.exe /resync /nowait 2>&1 | Out-Null
    } catch {}
    Dodai-Log $Root 'start-up: w32time set to auto and asked to resync'
  }
  $dsF = Join-Path $Ctx.DodaiState 'jotai.txt'
  $ds = Dodai-ReadKv $dsF

  # the net comes up late after a wake: wait for it a little (3 tries, 10 s apart) before calling it cut
  for ($i = 0; $i -lt 3; $i++) {
    Dodai-NetProbe $Ctx
    if ($Ctx.NetOk -or $Ctx.Fake) { break }
    Start-Sleep -Seconds 10
  }
  Dodai-Clock $Ctx $ds
  Dodai-AddReaders $Ctx
  if (-not $Ctx.TlsOk) { Dodai-Log $Root 'TLS 1.2 not available in .NET (see yousu.ps1)' }

  if ($Tameshi -or $Futa) {
    $key = 'TAMESHI'; if ($Futa) { $key = 'SAN_FUTA' }
    $ok = Dodai-Send $Ctx (Dodai-T $Ctx $key $Ctx.Now.ToString('HH:mm')) 4 ''
    Dodai-Log $Root ('test notice ' + $key + ' sent=' + $ok)
    if (-not $ok) { exit 2 }
    exit 0
  }

  $Ctx.Kidou = [bool]$Kidou
  Dodai-Self $Ctx $ds

  $items = @()
  # how often each role runs (kankaku.txt: name=minutes; missing or 0 = every round). Keeps the
  # api.github.com asks under 60 an hour; a resting role keeps its counts in the once-only ledger.
  $kan = Dodai-ReadKv (Join-Path $Code 'kankaku.txt')
  $ykF = Join-Path $Ctx.DodaiState 'yaku-kai.txt'
  $yk = Dodai-ReadKv $ykF
  $Ctx.Resting = @()
  $fell = @{}; $ran = @{}
  $rd = Join-Path $Code 'roles'
  # the order of the roles is a rule: tomari first (a stopped machine is the notice that matters most), then by name
  $script:RolePhase = $true      # role net reads end at the role line (Dodai-NetCap, sandaime-dodai.ps1)
  if (Test-Path -LiteralPath $rd) {
    foreach ($f in @(Get-ChildItem -LiteralPath $rd -Filter '*.ps1' | Sort-Object @{ Expression = { if ($_.Name -eq 'tomari.ps1') { 0 } else { 1 } } }, Name)) {
      $name = [IO.Path]::GetFileNameWithoutExtension($f.Name)
      if ($name -notmatch '^[A-Za-z0-9_]+$') { continue }
      $t0 = Dodai-ElapsedMs
      # the task is cut at 4 minutes: after RoleStartEnd (175 s) no role starts (it rests, counts kept);
      # a started role's net reads end at RoleEnd (195 s, Dodai-NetCap). See the time lines in sandaime-dodai.ps1.
      if ($t0 -gt $script:RoleStartEndMs) { $Ctx.Resting += $name; Dodai-Log $Root ('role ' + $name + ' rests: round over ' + [int]($script:RoleStartEndMs / 1000) + ' s'); continue }
      $every = 0; if ($kan[$name] -match '^[0-9]+$') { $every = [int]$kan[$name] }
      $lastRun = 0L; if ($yk[$name] -match '^[0-9]+$') { $lastRun = [long]$yk[$name] }
      # 30 s of slack: rounds start every 5 minutes, but not to the second
      if ($every -gt 0 -and $lastRun -gt 0 -and ($Ctx.NowEpoch - $lastRun) -lt ($every * 60 - 30)) { $Ctx.Resting += $name; continue }
      $yk[$name] = [string]$Ctx.NowEpoch
      try {
        $rc = $Ctx.Clone()
        $rc.State = Join-Path (Join-Path $Root 'state') $name
        if (-not (Test-Path -LiteralPath $rc.State)) { New-Item -ItemType Directory -Force -Path $rc.State | Out-Null }
        . $f.FullName
        $fn = 'Invoke-Role_' + $name
        if (Get-Command $fn -CommandType Function -ErrorAction SilentlyContinue) {
          $res = & $fn -Ctx $rc
          $n = 0
          foreach ($x in @($res)) { if ($x -is [hashtable] -and $x.Key) { $x.Role = $name; $items += ,$x; $n++ } }
          $ran[$name] = $true
          Dodai-Log $Root ('role ' + $name + ': ' + $n + ' item(s) ' + ((Dodai-ElapsedMs) - $t0) + ' ms')
        } else { Dodai-Log $Root ('role ' + $name + ': no function ' + $fn) }
      } catch {
        # a fallen role is treated as resting: its counts and rung Keys stay (no second ring when it is back);
        # 3 falls in a row are told once (Dodai-YakuOchi)
        $Ctx.Resting += $name
        $fell[$name] = [string]$_.Exception.Message
        Dodai-Log $Root ('role ' + $name + ' fell: ' + (Dodai-Mask $_.Exception.Message))
      }
      if (((Dodai-ElapsedMs) - $t0) -gt 20000) { Dodai-Log $Root ('role ' + $name + ' took over 20 s') }
    }
  }
  $script:RolePhase = $false
  Dodai-WriteKv $ykF $yk
  Dodai-Deliver $Ctx $items
  # its own catch: an exception here (yaku-ochi.txt read-only or locked) must not skip jotai.txt / iki.txt below
  try { Dodai-YakuOchi $Ctx $fell $ran } catch { Dodai-Log $Root ('yaku-ochi fell: ' + (Dodai-Mask $_.Exception.Message)) }
  Dodai-WriteKv $dsF $ds
  # w1087: which set is running (ban) and when it was last put in (kae); hajime.ps1 reads ban= to know the new set lives
  $line = $Ctx.Now.ToString('yyyy-MM-dd HH:mm:ss') + ' net=' + $Ctx.NetOk + ' tls=' + $Ctx.TlsOk + ' skew=' + $Ctx.SkewSec + ' items=' + $items.Count + ' ms=' + $sw.ElapsedMilliseconds + ' ban=' + $Ctx.Ban + ' kae=' + $Ctx.Kae
  [IO.File]::WriteAllText((Join-Path $Root 'iki.txt'), $line + "`r`n", (New-Object System.Text.UTF8Encoding($false)))
  Dodai-Log $Root ('round ' + $line)
} catch {
  Dodai-Log $Root ('round fell: ' + (Dodai-Mask $_.Exception.Message))
} finally {
  if ($useLock) { Dodai-DropLock $Ctx.DodaiState }
}
exit 0
