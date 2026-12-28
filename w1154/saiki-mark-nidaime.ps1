# saiki-mark-nidaime.ps1 (w1154 DRAFT for nidaime -- not installed, not run here). KEEP ASCII-ONLY. PowerShell 5.1.
#   Call Write-SaikiMarkNidaime just before shutdown.exe in nidaime's own restart script (its jibun-saiki copy).
#   It writes iki/saiki.json on the nidaime branch of koushu-state and pushes it, so ichidaime's panel-view.js
#   (nidaimeView: git show origin/nidaime:iki/saiki.json) shows "restarting, about N min left" for machine 2
#   and hides machine-2 anomalies while the mark is live (saiki-mark.js).
#   Form (same as machine 1): {"dai":2,"at":<epoch>,"min":12,"why":"<\u word>","backAt":0}
#     why: "\u6b62\u307e\u308a" (tomari, stall restart -> panel says manual restart) or "\u9045\u3055" (osoi, slow restart).
#     backAt: leave 0. Ichidaime finds "back" by itself (nidaime's iki/iki.json time 3 min or more after at).
#   Push is bounded (20 s). A failed write or push does not stop the restart (the panel then just shows the old box).
#   $Ks = nidaime's koushu-state work folder on the nidaime branch (fill in on nidaime; the path below is a placeholder).
param()
$SAIKI_USUAL_MIN_2 = 12          # usual restart time of nidaime (w1154: 12 min)
function Write-SaikiMarkNidaime([string]$Ks, [string]$whyEsc, [long]$nowE) {
  $U8 = New-Object System.Text.UTF8Encoding($false)
  $j = '{"dai":2,"at":' + $nowE + ',"min":' + $SAIKI_USUAL_MIN_2 + ',"why":"' + $whyEsc + '","backAt":0}'
  try {
    $d = Join-Path $Ks 'iki'
    if (-not (Test-Path $d)) { New-Item -ItemType Directory -Force $d | Out-Null }
    [IO.File]::WriteAllText((Join-Path $d 'saiki.json'), $j, $U8)
    & git -C $Ks add -- 'iki/saiki.json' | Out-Null
    & git -C $Ks commit -q -m 'nidaime saiki mark (w1154)' -- 'iki/saiki.json' | Out-Null
    $p = Start-Process -FilePath 'git' -ArgumentList @('-C', $Ks, 'push', '-q', 'origin', 'nidaime') -NoNewWindow -PassThru
    if (-not $p.WaitForExit(20000)) { try { $p.Kill() } catch {} }
  } catch {}
}
# Example (in nidaime's restart script, right before shutdown.exe):
#   Write-SaikiMarkNidaime 'C:/path/to/koushu-state-nidaime' '\u6b62\u307e\u308a' $NOW
#   & shutdown.exe /r /t 60 /c "jibun-saiki: ..." | Out-Null
#   if ($LASTEXITCODE -ne 0) { <write the same mark again with backAt = $NOW, or leave it: it expires at 2 x 12 min> }
