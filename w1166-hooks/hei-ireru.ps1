# hei-ireru.ps1 - frame 1166 (hand hei): give the second PC the same gate hooks the first PC runs.
#   What it does, in order. Any failure before step 4 changes nothing.
#     1) fetch the bundle files from -BaseUrl (or copy from -LocalDir) into a temp folder and check each SHA256
#     2) check node is there
#     3) place the scripts in <home>\.claude\hooks-w1166 (an existing file that differs is first copied to <name>.backup-w1166)
#     4) copy settings.json to settings.json.backup-w1166 (only if that backup does not exist yet, so the first original is kept)
#     5) merge the hooks with merge-hooks.js: adds and keeps existing, never removes.
#        permissions, auto mode, skillOverrides and every other key are left as they are.
#     6) print what was added
#   Running it again adds nothing (idempotent).
#   ASCII only on purpose (PowerShell 5.1 reads a BOM-less file as the ANSI code page).
param(
  [string]$BaseUrl = '',
  [string]$LocalDir = '',
  [string]$HomeDir = $env:USERPROFILE
)
$ErrorActionPreference = 'Stop'
try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch { }

$files = [ordered]@{
  'block-wait.js'       = 'C4CE4D9E50BF399640E22FE899A3E40068F40D299148AFBDF25C7ED0422E93AE'
  'mae-timeout.js'      = '014411334D2D7F8BD8E8C1F8617CB958F9AA52DF17E8A1E0414C43D69963E074'
  'heavy-local.js'      = '0793989CA352ACE24BECCE08B510764E1B4F3F9413F8CBFD6C887385865D2C91'
  'grep-gate.js'        = 'A97BB32DE8613F3728904518ADF1E6972C38C01A66A2D7E0B13187238EDFD850'
  'merge-hooks.js'      = '5A957EA69372CD019ED0FC160D415873686EBBFC3C8110AAFBBF648C160925B9'
  'hooks-fragment.json' = 'AE88B0F29F025F65A943FED8DFFF535F10450905900810574F521C6A3422F110'
}

if (-not $BaseUrl -and -not $LocalDir) { Write-Output 'stop: give -BaseUrl <url of the hooks-w1166 folder> (or -LocalDir for a test). Nothing changed.'; exit 2 }
$claude = Join-Path $HomeDir '.claude'
if (-not (Test-Path $claude)) { Write-Output ('stop: no folder ' + $claude + '. Nothing changed.'); exit 2 }

# 1) fetch and check
$tmp = Join-Path ([IO.Path]::GetTempPath()) ('hei-w1166-' + [Guid]::NewGuid().ToString('N').Substring(0, 8))
New-Item -ItemType Directory -Path $tmp | Out-Null
foreach ($n in $files.Keys) {
  $dst = Join-Path $tmp $n
  if ($LocalDir) { Copy-Item -LiteralPath (Join-Path $LocalDir $n) -Destination $dst }
  else { Invoke-WebRequest -UseBasicParsing -Uri ($BaseUrl.TrimEnd('/') + '/' + $n) -OutFile $dst -TimeoutSec 30 }
  $h = (Get-FileHash -LiteralPath $dst -Algorithm SHA256).Hash
  if ($h -ne $files[$n]) { Write-Output ('stop: ' + $n + ' SHA256 ' + $h.Substring(0, 16) + ' is not ' + $files[$n].Substring(0, 16) + '. Nothing changed. Fetched copies left in ' + $tmp); exit 3 }
}
Write-Output ('fetched and checked: ' + $files.Count + ' files')

# 2) node
$node = Get-Command node -ErrorAction SilentlyContinue
if (-not $node) { Write-Output 'stop: node is not on PATH. Nothing changed.'; exit 2 }

# 3) place scripts
$dir = Join-Path $claude 'hooks-w1166'
if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Path $dir | Out-Null }
foreach ($n in $files.Keys) {
  $src = Join-Path $tmp $n; $dst = Join-Path $dir $n
  if (Test-Path $dst) {
    if ((Get-FileHash -LiteralPath $dst -Algorithm SHA256).Hash -eq $files[$n]) { Write-Output ('script kept (same): ' + $n); continue }
    if (-not (Test-Path ($dst + '.backup-w1166'))) { Copy-Item -LiteralPath $dst -Destination ($dst + '.backup-w1166') }
  }
  Copy-Item -LiteralPath $src -Destination $dst -Force
  Write-Output ('script placed: hooks-w1166/' + $n)
}

# 4) back up settings.json
$set = Join-Path $claude 'settings.json'
$bak = $set + '.backup-w1166'
if (Test-Path $set) {
  if (Test-Path $bak) { Write-Output 'backup kept (already there): settings.json.backup-w1166' }
  else { Copy-Item -LiteralPath $set -Destination $bak; Write-Output 'backup made: settings.json.backup-w1166' }
}

# 5) and 6) merge and print
& $node.Source (Join-Path $dir 'merge-hooks.js') $set (Join-Path $dir 'hooks-fragment.json') $HomeDir
$rc = $LASTEXITCODE
if ($rc -ne 0) { Write-Output ('stop: merge-hooks.js exit ' + $rc + '. settings.json was not written. Backup: ' + $bak); exit $rc }
Write-Output 'done. Open /hooks in a new Claude window to see them (a running window may need a restart to load them).'
exit 0
