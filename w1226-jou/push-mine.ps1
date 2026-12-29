# push-mine.ps1 — **手で押すときも、常駐と同じ錠を通す**（2026-09-05・手押しの錠-1）。
#
# なぜ要るか
#   ＊常駐の押し（Git-CommitPush）は 2026-09-04 から名前つきの錠で一人ずつになった。
#     ところが**こちらが打つ `git push` は錠の外**で、しかも pre-push の検査が
#     この機械でいちばん重い（Edge を何枚も起こす）。
#     2026-09-04 12:24〜12:58、常駐の押しと重なって**24.7分の詰まり**を作った
#     （撮れた現場：ディスク 482.7%／msedge 5本／git 3本）。
#   ＊直しは「同じ錠を通す」だけ。**押しの中身は変えない**——`git push` をそのまま呼び、
#     pre-push の検査も今までどおり走る（`--no-verify` は付けない）。
#
# 使い方
#   powershell -NoProfile -ExecutionPolicy Bypass -File push-mine.ps1
#     -Repo <道>   … 既定は koushu-handan
#     -WaitSec <秒> … 錠を待つ上限（既定 600）。取れなければ押さずに終わる（次に押し直せばよい）
param(
  [string]$Repo = 'C:\Users\user\Desktop\mahjong\koushu-handan',
  [int]$WaitSec = 600
)
# 枠 1166：二代目でも ~/.claude/onaji.txt の一行目が on の時だけ、この止めを通り越して一代目と同じ道（錠・secret-gate・git push と pre-push）を走る。何も飛ばさない・緩めない。一代目は Test-SecondMachine が偽なので今のまま。
#   元の行（枠 1008）：$__rp = Join-Path $PSScriptRoot 'role.ps1'; if (Test-Path -LiteralPath $__rp) { . $__rp; if (Test-SecondMachine) { exit 0 } }
$__rp = Join-Path $PSScriptRoot 'role.ps1'; if (Test-Path -LiteralPath $__rp) { . $__rp; if ((Test-SecondMachine) -and -not ((Test-Path -LiteralPath (Join-Path $PSScriptRoot 'onaji.txt')) -and ([string](@(Get-Content -LiteralPath (Join-Path $PSScriptRoot 'onaji.txt') -TotalCount 1 -Encoding UTF8 -ErrorAction SilentlyContinue))[0]).Trim() -ceq 'on')) { exit 0 } }   # 枠 1008：二台目はmain へ押さない（番号 0 で戻る）。role.ps1 が無い時は first（今のまま）
$ErrorActionPreference = 'Continue'

$gate = $null; $got = $false
try {
  $gate = New-Object System.Threading.Mutex($false, 'Local\ClaudeGitPushGate')
  $t0 = Get-Date
  try { $got = $gate.WaitOne($WaitSec * 1000) }
  catch [System.Threading.AbandonedMutexException] { $got = $true }
  $waited = [Math]::Round(((Get-Date) - $t0).TotalSeconds, 1)
} catch { $gate = $null; $got = $true; $waited = 0 }

if (-not $got) {
  Write-Output ('錠が取れなかった（' + $WaitSec + '秒待った）。押していない。あとで押し直してください')
  exit 2
}
if ($waited -gt 1) { Write-Output ('錠を待った ' + $waited + '秒（常駐の押しが続いていた）') }

try {
  # 枠 954：pre-push の無い置き場（koushu-state など）でも、秘密の字と形を押す前に見る（字は出さない・場所だけ）。
  #   見つけた（1）時だけ押さずに終える。見張りが動かない（2）時は一行言って押す。
  $sg = Join-Path $PSScriptRoot 'secret-gate.js'
  if (Test-Path -LiteralPath $sg) {
    & node.exe $sg --unpushed $Repo
    $sgc = $LASTEXITCODE
    if ($sgc -eq 1) { Write-Output '秘密の字か形が押す commit に入っている。押していない（場所は上・記録は secret-gate.log）'; exit 3 }
    if ($sgc -ne 0) { Write-Output ('秘密の見張りが動かなかった（' + $sgc + '）。見ずに押す') }
  }
  # 枠 1173 ④：押す前に列で自分の印を見る（kakari.js oseru。見る枠＝KAKARI_WAKU と押す commit の題の「枠 N」「wN」）。
  #   外れていた（5）時だけ押さずに終える＝押さずに捨てて列に戻る。kakari.js が無い・見られない（5 以外）時は一行言って今まで通り押す。
  $kk = Join-Path $PSScriptRoot 'kakari.js'
  if (Test-Path -LiteralPath $kk) {
    & node.exe $kk oseru $Repo
    $kkc = $LASTEXITCODE
    if ($kkc -eq 5) { Write-Output '押す枠に自分の印が無い（もう一台が外した・取った）。押していない。押さずに捨てて列に戻る（kakari.js toru で取り直す）'; exit 5 }
    if ($kkc -ne 0) { Write-Output ('列の印が見られなかった（' + $kkc + '）。見ずに押す') }
  }
  Write-Output '押します（pre-push の検査は今までどおり走ります）'
  & git.exe -C $Repo push
  $code = $LASTEXITCODE
  Write-Output ('git push の終了コード ' + $code)
  exit $code
} finally {
  if ($gate -and $got) { try { $gate.ReleaseMutex() } catch { } }
  if ($gate) { try { $gate.Dispose() } catch { } }
}
