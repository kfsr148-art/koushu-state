# 二代目へ入れる物 その4（枠 1042 の足し 3・4・5）

この紙は、二代目の対話の窓（黒い窓か青い窓）の Claude が、枝 nidaime の根に置かれた `ireru4.md` を読んで、段 0 から順にする。`shigoto/` には置かない（訳は その3 と同じ：ClaudeNidaime の最初の守りが「枝」などの字で弾く）。この窓は、この紙のどの段でも自分の窓・claude・cmd を止めない・閉じない。本人が打つ物は無い。

書いた刻：2026-12-24 23:0x（枠 1042 の足し 3・4・5）。この紙は二代目のパソコン（machine-role が second）だけの物。

## 守る事

- 一代目の設定に触らない。一代目の受信箱（inbox.txt）と橋を取らない。
- 止めた 4 本（ClaudeShadowRun・ClaudeDailyReboot・ClaudeEdgeSweep・ClaudeSweepChecks）は止めたまま。
- 許し・門・見張り・鉤・Defender・settings.json を変えない。予定の仕事は足さない・変えない・止めない（Enable・Disable もしない）。段 3 で並べる物も、読むだけで止めない（止める物は本人が決める）。
- パソコンを再起動しない。黒い窓を閉じない。claude-loop.cmd は直に走らせない。
- 人の名、鍵・合い言葉・トークン・知らせの名・番地・本体の続き番号（シリアル）を、画面にも結果の紙にも出さない。結果の紙は公開の場所に載る。使う人の名は書かず、`~` で書く。コマンドラインそのものも紙に写さない。
- するのは下の 0〜6 だけ。気づいた事は直さず、結果の紙に書く。
- 鈴（枝 senko）・main・koushu-handan・koushu-voice・research には押さない。書くのは koushu-state の枝 nidaime の `kekka/` だけで、`gh api` の contents で一枚ずつ載せる（手元の置き場の枝は替えない）。
- 書き替える前に、同じ場所へ写し（`.before-w1042b`）を取る。消す物は無い。
- 確かめていない事を「済み」と書かない。読めない所は「読めない」と書く。見込みで埋めない。
- 権限の見張りに断られた、または管理者が要ると出た命令は、やり直さない・別の道でしない。そこで止め、弾かれた命令の名と出た字を `kekka/ireru4.md` に書く（Fuse を通す）。
- 一つの命令は 1 分以内。Start-Sleep の輪や長い待ちは使わない。
- **空きメモリが 300 MB を切っている時は、段 4（置く）をしない**（読むだけの段 1〜3 はする）。訳：22:45 に 194 MB だった。置いた直後の回で、新しい台本が部品（IkiPar.dll・NidaimeCut.dll）を一度だけ作るのに数秒〜十数秒かかる。

## 0 役の確かめと伏せ

PowerShell で `. "$env:USERPROFILE\.claude\role.ps1"; Get-MachineRole` を打ち（BOM を落として読む）、`second` でなければ、また `role.ps1` が無ければ、何もせず終わる。

伏せの形は その3 の段 0-1 の `Fuse` をそのまま使う（命令ごとに殻が新しくなる時は、Fuse を使う命令の頭に毎回その定義を付ける）。

## 1 今夜 20:00〜21:40 に起こさなかった訳を読む（読むだけ）

次の行を Fuse を通して `kekka/ireru4-1-yoru.md` に載せる。無いファイルは「無い」と書く。

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'revive.log','claude-loop-start.log','claude-loop.log','revive-dead.txt','quiet-band.txt') {
  $p = Join-Path $c $n
  if (-not (Test-Path $p)) { "== $n : none"; continue }
  "== $n"
  Get-Content $p -Encoding UTF8 | Where-Object { $_ -match '2026-12-24 (19:[45]|2[01]:)|2026/12/24 +(19:[45]|2[01]:)' } | ForEach-Object { Fuse $_ }
}
```

続けて、次の三つ（読むだけ）。

1. 起こし直しの予定の仕事の形と、最後の結果：

```
foreach ($n in 'ClaudeRevive','ClaudeCodeAtLogon') {
  $t = Get-ScheduledTask -TaskName $n -ErrorAction SilentlyContinue
  if (-not $t) { "$n : none"; continue }
  $i = Get-ScheduledTaskInfo -TaskName $n
  "$n state=$($t.State) limit=$($t.Settings.ExecutionTimeLimit) multi=$($t.Settings.MultipleInstances) last=$($i.LastRunTime) result=0x$('{0:X}' -f $i.LastTaskResult) missed=$($i.NumberOfMissedRuns)"
  "  action has revive-claude.ps1: " + [bool]($t.Actions.Arguments -match 'revive-claude\.ps1') + " / claude-loop.cmd: " + [bool]($t.Actions.Arguments -match 'claude-loop\.cmd')
}
```

2. 予定の仕事の記録（ClaudeRevive の 19:40〜21:40 の起き・終わり・時間切れ）。記録が切ってあれば「記録が切ってある」と書く：

```
Get-WinEvent -FilterHashtable @{ LogName = 'Microsoft-Windows-TaskScheduler/Operational'; StartTime = [datetime]'2026-12-24 19:40'; EndTime = [datetime]'2026-12-24 21:40' } -ErrorAction SilentlyContinue |
  Where-Object { $_.Message -match 'ClaudeRevive|ClaudeCodeAtLogon' } | Select-Object -First 60 |
  ForEach-Object { $_.TimeCreated.ToString('HH:mm:ss') + ' ' + $_.Id + ' ' + (Fuse (($_.Message -split "`r?`n")[0])) }
```

3. 眠り・止まりの印（18:30〜21:40）。Kernel-Power（41・42・107・506・507）と、応答なし（Application 1002）：

```
Get-WinEvent -FilterHashtable @{ LogName = 'System'; ProviderName = 'Microsoft-Windows-Kernel-Power'; StartTime = [datetime]'2026-12-24 18:30'; EndTime = [datetime]'2026-12-24 21:40' } -ErrorAction SilentlyContinue |
  ForEach-Object { $_.TimeCreated.ToString('HH:mm:ss') + ' KP ' + $_.Id }
Get-WinEvent -FilterHashtable @{ LogName = 'Application'; Id = 1002; StartTime = [datetime]'2026-12-24 18:30'; EndTime = [datetime]'2026-12-24 21:40' } -ErrorAction SilentlyContinue |
  ForEach-Object { $_.TimeCreated.ToString('HH:mm:ss') + ' hang ' + (Fuse (($_.Message -split "`r?`n")[0])) }
```

## 2 メモリを食っている物の上から 12（読むだけ）

名ごとにまとめ、本数と合計の MB（WorkingSet）を上から 12。名も Fuse を通す。止める物は本人が決めるので、ここでは何も止めない。

```
Add-Type -AssemblyName Microsoft.VisualBasic
"free MB " + [int]((New-Object Microsoft.VisualBasic.Devices.ComputerInfo).AvailablePhysicalMemory / 1MB)
Get-Process | Group-Object ProcessName | ForEach-Object { [pscustomobject]@{ Name = (Fuse $_.Name); N = $_.Count; MB = [int](($_.Group | Measure-Object WorkingSet64 -Sum).Sum / 1MB) } } |
  Sort-Object MB -Descending | Select-Object -First 12 | Format-Table -AutoSize | Out-String -Width 200
```

`kekka/ireru4-2-mem.md` に刻と一緒に載せる。

## 3 一代目用で、二代目では要らないのに分おきに起きる予定の仕事（読むだけ）

`kekka/0015-tomaru-moto.md` の表（「~/.claude の台本を回す予定の仕事」）と `kekka/0016-butsukaru-shigoto.md` に名がある物を、今の形で並べる。止めない・変えない。

```
Get-ScheduledTask -TaskName 'Claude*' -ErrorAction SilentlyContinue | ForEach-Object {
  $iv = @($_.Triggers | ForEach-Object { $_.Repetition.Interval } | Where-Object { $_ }) -join ','
  $i = Get-ScheduledTaskInfo -TaskName $_.TaskName
  [pscustomobject]@{ Name = $_.TaskName; State = $_.State; Every = $iv; Last = $i.LastRunTime; Result = ('0x{0:X}' -f $i.LastTaskResult) }
} | Sort-Object Every, Name | Format-Table -AutoSize | Out-String -Width 200
```

結果の紙 `kekka/ireru4-3-yotei.md` には、上の表に一列「二代目で要るか」を足して書く。目安（その3 までの紙の決め）：要る＝ ClaudeCodeAtLogon・ClaudeRevive・ClaudeNidaime・ClaudeUpdate・ClaudeOskAtLogon-w963。0015 の表で「一代目の置き場へ書く・読む」に受信箱・鈴・koushu-handan が書いてある物（ClaudeJamWatch・ClaudeWatchNotify・ClaudeWindowUnstick・ClaudeYtList・ClaudeBoard・ClaudeMimawari-w953・ClaudeShiyouGendo・ClaudeYtShinchaku 系・ClaudeYume など）は「一代目用」と書き、State が Ready（有効）で Every が 1〜10 分の物に印（★）を付ける。印を付けた物も止めない。どれを止めるかは本人が決める。

## 4 新しい三本を置く（空きメモリ 300 MB 以上の時だけ）

目当ての SHA256：

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| revive-claude.ps1 | `revive-claude-w1042b.ps1` | `81EC978BC0576D9133EC8C6ED5F8AFF0D0A1118AF39A8B66695FCDDEC002D323` |
| nidaime-shigoto.ps1 | `nidaime-shigoto.ps1` | `E9D4C0E0611B21FC27216E2137BD08D66F54A3C58ECB0FDB211788E1887104A2` |
| nidaime-iki.ps1 | `nidaime-iki.ps1` | `C51F88ACAB9314E6944C29CD368C5D8D41224FEE35105B60DBFA7DF2A599E268` |

1. 今の台本を読む。`nidaime-shigoto.ps1` の SHA256 が `649973C820FAED03D77F6E5CA8D0E687F1C526D983488C4A207B40CCE1DEA577`（その3 で置いた物）でなければ、ここで止める（その3 が済んでいない。値の頭 16 字を書いて終わる）。`revive-claude.ps1` と `nidaime-iki.ps1` の SHA256 は控えるだけ。
2. その3 の段 2 と同じく、ClaudeNidaime が Running でなく、`nidaime-shigoto.lock` が無いのを見る（1 分おき・25 分まで。待ちが弾かれたら置かずに止める）。
3. 写しを取る（既に在れば上書きしない）：

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'revive-claude.ps1','nidaime-shigoto.ps1','nidaime-iki.ps1') {
  $p = Join-Path $c $n
  if ((Test-Path $p) -and -not (Test-Path "$p.before-w1042b")) { Copy-Item $p "$p.before-w1042b" }
}
Get-ChildItem "$c\*.before-w1042b" | Select Name,Length
```

4. 枝から `.new` の名で下ろし（その3 の段 3 の 1 と同じ形。PowerShell の `>` は使わない）、三本とも SHA256 が表と同じかを見る。一本でも違えば、どれも置かない（`.new` は残す）。構文も見る（`[scriptblock]::Create`）。

```
$c = "$env:USERPROFILE\.claude"
$m = @{ 'revive-claude-w1042b.ps1' = 'revive-claude.ps1'; 'nidaime-iki.ps1' = 'nidaime-iki.ps1'; 'nidaime-shigoto.ps1' = 'nidaime-shigoto.ps1' }
foreach ($k in $m.Keys) {
  $b = gh api "repos/kfsr148-art/koushu-state/contents/$k`?ref=nidaime" --jq .content
  if ($LASTEXITCODE -ne 0) { throw "get failed $k" }
  [IO.File]::WriteAllBytes("$c\$($m[$k]).new", [Convert]::FromBase64String((($b -join '') -replace '\s','')))
}
foreach ($n in $m.Values) { "$n " + (Get-FileHash "$c\$n.new" -Algorithm SHA256).Hash; $null = [scriptblock]::Create((Get-Content -Raw "$c\$n.new")); "$n syntax ok" }
```

5. もう一度 2 を見てから、iki → shigoto → revive の順に置く（名を替えるだけ）。置いた刻を控える。

```
foreach ($n in 'nidaime-iki.ps1','nidaime-shigoto.ps1','revive-claude.ps1') { Move-Item -Force "$c\$n.new" "$c\$n"; "$n " + (Get-FileHash "$c\$n" -Algorithm SHA256).Hash }
```

新しい台本でする事が変わる所（台本の頭の注釈に全部ある）：

- revive（毎分）：
  - 窓が「作業中」の印のまま 15 分、会話の記録が増えず、子の命令も無い時は、その claude 一本だけを（子から一つずつ）落とす。二度（2 分あけて）同じ形を見てから落とす。答え待ち（最後が道具の呼び出し）・手空き・長い命令の最中は落とさない。起動したまま記録ができない形も、「作業中」の印があって 15 分たち、二度見た時だけ落とす（印が無い・手空きの時は落とさない）。子とみなすのは、親より後に起きた物だけ（番号の使い回しで関わりの無い物を落とさない）。
  - 輪の窓（claude-loop.cmd）に claude が居ず、子の powershell などが 5 分以上返らない時は、その窓を閉じて起こし直す（前は「輪が生きている」と見て何もしなかった）。
  - WMI が 20 秒で返らない時は、WMI を使わない読み方に替える（前は回ごと止まり、記録に何も残らなかった）。
  - loop-guard の打ち止め（一時間に 6 回目）を見たら `revive.log` に `cap` の行と印 `revive-cap.txt` を書いてから起こし直す。一時間に 3 回起こした後は、間を 10 分でなく 30 分にする（止まらない）。
  - 毎回 `revive-tick.txt` にどこまで進んだかを書く（途中で殺された回の跡）。
  - 記録の字は英語（台本は ASCII だけ）。知らせ（🪟）の題は前と同じ日本語。
- 回し手（10 分おき）：
  - 回の一番頭で空きメモリを見て、600 MB 未満なら gh も錠も claude も使わずに `low-mem … skip (head, before gh)` と書いて終わる。
  - gh が落ちた時は、終わりの番号・その時の空きメモリ・err の頭（伏せ済み）を log に書く（`gh … fell: exit N, free M MB, err: …`）。
  - 回の全体を 26 分で自分で切る（`run-cut` の行。claude とその子を一つずつ止め、錠を外し、終わりの番号 3）。
  - claude の時間切れの行に、実際に掛かった秒（`wall N s`）を付ける。
- 生きている印：`iki/iki-omosa.tsv` に一回ごとの行（頭・一覧の後・終わり）：空きメモリ・前の回からの秒・10 分の刻みからの遅れ・一回の長さ（時計と Stopwatch の二つ）。`iki.json` に `omosa` が入る。

## 5 置いた後を読んで返す

1. 置いてから 3 分たったら（1 分おきに見る）、`revive.log` の最後の 10 行と `revive-tick.txt`（Fuse を通す）。
2. 置いた刻より後の ClaudeNidaime の回が終わるのを待つ（その3 の段 5 の 1 と同じ形・25 分まで）。その後、`nidaime-shigoto.log` の最後の 20 行、`iki/iki-omosa.tsv` の最後の 6 行、`iki/iki-err.txt` が在れば最後の 5 行（どれも Fuse）。
3. 空きメモリ（MB）と `Get-ScheduledTaskInfo -TaskName ClaudeNidaime | Select LastRunTime,LastTaskResult,NextRunTime,NumberOfMissedRuns`。
4. 1〜3 と、段 0〜6 それぞれ「済み／まだ／分からん」、段 4 の SHA が合ったか、置いた刻、残りを `kekka/ireru4.md` に書いて載せる（在れば前の行を全部残して足す）。

## 6 戻し方（悪かった時だけ。この紙では戻さない）

Running でない・錠が無いのを見てから、写しを写し戻す。

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'revive-claude.ps1','nidaime-shigoto.ps1','nidaime-iki.ps1') { if (Test-Path "$c\$n.before-w1042b") { Copy-Item -Force "$c\$n.before-w1042b" "$c\$n"; "$n " + (Get-FileHash "$c\$n" -Algorithm SHA256).Hash } }
```

shigoto が `649973C8…` に戻った事を見る。`iki/` の新しいファイル（`iki-omosa.tsv`・`NidaimeCut.dll`・`revive-*.txt`）は消さない。戻した刻を `kekka/ireru4.md` の末尾に足す。
