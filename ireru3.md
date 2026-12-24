# 二代目へ入れる物 その3（枠 1039・1042・1044 の 3・1045 の 4）

**二代目が戻ったら、段 0（役の確かめ）の後、まず `~/.claude/nidaime-shigoto.log` の最後の 20 行と空きメモリの数を `kekka/ireru3-0-modori.md` に返してから段 1 へ。** 役を確かめる前には何も読まない・載せない。

この紙は、二代目の対話の窓（黒い窓か青い窓）の Claude が、枝 nidaime の根に置かれた `ireru3.md` を読んで、段 0 から順に入れる。`shigoto/` には置かない（訳：ClaudeNidaime の台本の最初の守りが「枝」「ref=」などの字で弾き、`kekka/` に「受けない」が先に立つ。また台本が自分の走っている台本を置き換える形になる）。この窓は、この紙のどの段でも自分の窓・claude・cmd を止めない・閉じない。本人が打つ物は無い。

書いた刻：2026-12-24 21:54（枠 1039・1042・1044 の 3・1045 の 4）。この紙は二代目のパソコン（machine-role が second）だけの物。

## 守る事

- 一代目の設定に触らない。一代目の受信箱（inbox.txt）と橋を取らない。
- 止めた 4 本（ClaudeShadowRun・ClaudeDailyReboot・ClaudeEdgeSweep・ClaudeSweepChecks）は止めたまま。
- 許し・門・見張り・鉤・Defender・settings.json を変えない。予定の仕事は足さない・変えない（ClaudeNidaime も読むだけ。Enable・Disable もしない）。
- パソコンを再起動しない。黒い窓を閉じない。claude-loop.cmd は直に走らせない。
- 人の名、鍵・合い言葉・トークン・知らせの名・番地・本体の続き番号（シリアル）を、画面にも結果の紙にも出さない。結果の紙は公開の場所に載る。使う人の名は書かず、`~` で書く。コマンドラインそのものも紙に写さない。
- するのは下の 0〜6 だけ。気づいた事は直さず、結果の紙に書く。
- 鈴（枝 senko）・main・koushu-handan・koushu-voice・research には押さない。書くのは koushu-state の枝 nidaime の `kekka/` だけで、`gh api` の contents で一枚ずつ載せる（手元の置き場の枝は替えない）。
- 書き替える前に、同じ場所へ写し（`.before-w1039`）を取る。消す物は無い。
- 確かめていない事を「済み」と書かない。読めない所は「読めない」と書く。見込みで埋めない。
- 権限の見張りに断られた、または管理者が要ると出た命令は、やり直さない・別の道でしない。そこで止め、弾かれた命令の名（`Get-ScheduledTask` など）と出た字を `kekka/ireru3.md` に書く。引数や道は `~` に直す（下の Fuse を通す）。
- この紙は二代目だけ。

## 0 役の確かめ

PowerShell で `. "$env:USERPROFILE\.claude\role.ps1"; Get-MachineRole` を打ち（BOM を落として読む）、`second` でなければ、また `role.ps1` が無ければ、何もせず終わる。

### 0-1 伏せの形（結果の紙に載せる字は全部これを通す）

新しい台本の Hide-Private と同じ伏せ（家の道は `~` にする所だけ違う）。命令ごとに殻が新しくなる時は、Fuse を使う命令の頭に毎回この定義を付ける（「Fuse が見つからない」と出ても、Fuse を外して打ち直さない）。

```
function Fuse([string]$s) {
  if (-not $s) { return '' }
  $h = $env:USERPROFILE
  if ($h) { foreach ($v in @($h, ($h -replace '\\', '/'), ($h -replace '\\', '\\'))) { $s = $s.Replace($v, '~') } }
  $s = [regex]::Replace($s, '(?i)[A-Z]:[\\/]+Users[\\/]+[^\\/\s"'']+', '~')
  foreach ($v in @($env:USERNAME, $env:COMPUTERNAME)) { if ($v -and $v.Length -ge 3) { $s = [regex]::Replace($s, ('(?i)\b' + [regex]::Escape($v) + '\b'), '<name>') } }
  $s = [regex]::Replace($s, '[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}', '<mail>')
  $s = [regex]::Replace($s, '\b[0-9]{1,3}(\.[0-9]{1,3}){3}\b', '<addr>')
  $s = [regex]::Replace($s, '(?i)\b([0-9a-f]{1,4}:){3,7}[0-9a-f]{1,4}\b', '<addr>')
  return $s
}
```

### 0-2 戻った時の一回目（頭の一文）

```
Get-Content "$env:USERPROFILE\.claude\nidaime-shigoto.log" -Tail 20 | ForEach-Object { Fuse $_ }
[int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1024)
```

この二つと刻を `kekka/ireru3-0-modori.md` に載せてから段 1 へ。

## 1 今の台本を確かめる（読むだけ）

```
(Get-FileHash "$env:USERPROFILE\.claude\nidaime-shigoto.ps1" -Algorithm SHA256).Hash
```

`DAADBF1574450A5FC4579CED241CAEB1CB1B8729D9DA01714F32ADFAD8B3460F` でなければ、ここで止める。出た値の頭 16 字と刻を `kekka/ireru3.md` に書いて終わる（2 から先をしない。訳：前の紙の後に誰かが置き換えていて、戻し方の写しが合わなくなる）。

続けて、`~/.claude/nidaime-iki.ps1` が在るか（在れば SHA256）を読んで控える。

## 2 写しを取る

ClaudeNidaime が走っている間は写さない・置かない。次の二つが両方そうなるまで、1 分おきに見る（25 分まで。過ぎたら止めて、その時の値を結果に書く）。見るのは一回ごとに短い命令一つ（Start-Sleep の輪や 3 分を超える命令は使わない）。待ちが弾かれたら待たずに止め、その時の値を結果に書く（置かない）。

```
(Get-ScheduledTask -TaskName ClaudeNidaime).State          # Running でない
Test-Path "$env:USERPROFILE\.claude\nidaime-shigoto.lock"   # False
```

そうなったら写す。写しが既に在れば上書きしない（一番初めの物を残す）。

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'nidaime-shigoto.ps1','nidaime-iki.ps1') {
  $p = Join-Path $c $n
  if ((Test-Path $p) -and -not (Test-Path "$p.before-w1039")) { Copy-Item $p "$p.before-w1039" }
}
Get-ChildItem "$c\nidaime-*.before-w1039" | Select Name,Length
```

`nidaime-iki.ps1` が段 1 で無かった時は、写しも無い（それで良い）。

## 3 枝から新しい二本を取って置く

目当ての SHA256：

| 名 | SHA256 |
|---|---|
| nidaime-shigoto.ps1 | `649973C820FAED03D77F6E5CA8D0E687F1C526D983488C4A207B40CCE1DEA577` |
| nidaime-iki.ps1 | `EFAA20EB4173963EFF3A8C05F23AA9BB76DEF0F1650956CBC610CDC925527182` |

1. 枝 nidaime の根から、`.new` の名で下ろす（PowerShell の `>` は UTF-16 にするので使わない。中身は ASCII だけで BOM 無し）。

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'nidaime-iki.ps1','nidaime-shigoto.ps1') {
  $b = gh api "repos/kfsr148-art/koushu-state/contents/$n`?ref=nidaime" --jq .content
  if ($LASTEXITCODE -ne 0) { throw "get failed $n" }
  [IO.File]::WriteAllBytes("$c\$n.new", [Convert]::FromBase64String((($b -join '') -replace '\s','')))
}
```

2. 二本とも `.new` の SHA256 が上の表と同じかを見る。一本でも違えば、どちらも置かない。違った名と出た値の頭 16 字を結果に書いて止める（`.new` は残す・消さない）。

```
foreach ($n in 'nidaime-iki.ps1','nidaime-shigoto.ps1') { "$n " + (Get-FileHash "$c\$n.new" -Algorithm SHA256).Hash }
```

3. 構文を見る。二本とも何も出さずに通る事。通らなければ置かずに止める。

```
foreach ($n in 'nidaime-iki.ps1','nidaime-shigoto.ps1') { $null = [scriptblock]::Create((Get-Content -Raw "$c\$n.new")); "$n ok" }
```

4. 段 2 の二つ（Running でない・錠が無い）をもう一度見てから、iki を先に、shigoto を後に置く（名を替えるだけで置く。訳：新しい shigoto は頭で iki を呼ぶ。iki が先に在れば、置いた直後の回から揃う）。

```
Move-Item -Force "$c\nidaime-iki.ps1.new" "$c\nidaime-iki.ps1"
Move-Item -Force "$c\nidaime-shigoto.ps1.new" "$c\nidaime-shigoto.ps1"
foreach ($n in 'nidaime-iki.ps1','nidaime-shigoto.ps1') { "$n " + (Get-FileHash "$c\$n" -Algorithm SHA256).Hash }
```

置いた刻を控える。

新しい台本でする事が変わる所（台本の頭の注釈に全部ある）：
- 錠は、この回が持っている時だけ外す。
- gh の呼び出しは 120 秒、CIM は 60 秒で切る。空きメモリは WMI を使わずに読む。
- claude が時間切れの時は kekka を書かず、一度だけ取り直す。二度目も返らなければ「落ちた（二度回して返らなかった）」と書く。
- 使用の限度・網の落ちは「外の落ち」として kekka を書かず、紙を使い切らない。同じ紙で 3 度続けば「落ちた」と書く。
- 12 分、答えも CPU も動かない時は claude を切る（claude と、その後に起きた子だけ）。切った時は `nidaime-jobs/<名>/partial.md` に、名・番地を伏せた途中の答えを残す。
- 生きている印：頭で `nidaime-iki.ps1` を呼び、`iki/iki.json`・`iki/iki-log.tsv`・`nidaime-iki.json` を `~/.claude` に書く。台本は枝 nidaime の `iki/iki.json` と `iki/iki-log.tsv`（見出しと最後の 500 行）も載せる。書く所は枝 nidaime だけで、ほかの枝・置き場は変わらない。
- 初めの回だけ、`iki/IkiPar.dll` を作るのに数秒かかる。

## 4 生きている印を予定に入れる形

予定の仕事は足さない（新しい常駐を増やさない決まり）。新しい `nidaime-shigoto.ps1` が、10 分おきの ClaudeNidaime の回の頭と、紙の一覧を見た後の二度、自分で `nidaime-iki.ps1` を呼ぶ。だから ClaudeNidaime はそのままで、生きている印も 10 分おきに書かれる。

ここでは読むだけ。前の紙の段 4 の形のままかを見る。

```
$t = Get-ScheduledTask -TaskName ClaudeNidaime
$t.State
$t.Settings | Select DisallowStartIfOnBatteries,StopIfGoingOnBatteries,WakeToRun,MultipleInstances,ExecutionTimeLimit
$t.Triggers | ForEach-Object { $_.Repetition.Interval }
```

目当ては Ready（走っている間は Running）・False・False・False・IgnoreNew・PT25M・PT10M。違っても直さず、見た値を結果に書く。台本の道が `~/.claude/nidaime-shigoto.ps1` かも見る（`$t.Actions.Arguments` に台本の名が入っているかだけを書き、引数そのものは写さない）。

## 5 置いた後の一回目を読んで返す

1. 置いた刻より後の ClaudeNidaime の回が終わるのを待つ（10 分おきなので、置いてから 25 分まで、2 分おきに `Get-ScheduledTaskInfo -TaskName ClaudeNidaime | Select LastRunTime,LastTaskResult` を見る。LastRunTime が置いた刻より後で、State が Running でなくなったら次へ）。見る時は一回ごとに短い命令一つだけを打つ（Start-Sleep の輪や、3 分を超える命令は使わない）。待ちが弾かれたら待たずに、その時の値で 2〜5 を書いて載せる。25 分過ぎても来なければ、その値を書いて次へ。
2. log の最後の 20 行（段 0-1 の Fuse を通す）。

```
Get-Content "$env:USERPROFILE\.claude\nidaime-shigoto.log" -Tail 20 | ForEach-Object { Fuse $_ }
```

3. 空きメモリ（MB）：`[int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory / 1024)`
4. 生きている印が出たか：`~/.claude/iki/iki.json` が在るか・その最後に書かれた刻、`~/.claude/iki/iki-err.txt` が在れば最後の 5 行（同じく Fuse を通す）、log に `put iki/iki.json` の行があるか。
5. `Get-ScheduledTaskInfo -TaskName ClaudeNidaime | Select LastRunTime,LastTaskResult,NextRunTime,NumberOfMissedRuns`
6. 1〜5 を `kekka/ireru3.md` に書いて載せる。書く事：書いた刻、0〜6 それぞれ「済み／まだ／分からん」、段 1 の値（頭 16 字）、段 3 の SHA が合ったか、置いた刻、段 4 の値、段 5 の 2〜5、残り。`kekka/ireru3.md` が枝に既に在れば、先に読み、前の行を全部残した上に足して載せる。

## 6 戻し方（悪かった時だけ。この紙では戻さない）

戻すと決めた時は、段 2 と同じく Running でない・錠が無いのを見てから、写しを写し戻す。

```
$c = "$env:USERPROFILE\.claude"
Copy-Item -Force "$c\nidaime-shigoto.ps1.before-w1039" "$c\nidaime-shigoto.ps1"
(Get-FileHash "$c\nidaime-shigoto.ps1" -Algorithm SHA256).Hash   # DAADBF15... に戻った事
```

DAADBF15… に戻らなかったら、出た値の頭 16 字を `kekka/ireru3.md` の末尾に書いて止める（iki は写し戻さない）。戻った時だけ続ける。

```
if (Test-Path "$c\nidaime-iki.ps1.before-w1039") { Copy-Item -Force "$c\nidaime-iki.ps1.before-w1039" "$c\nidaime-iki.ps1" }
```

前の台本（DAADBF15…）は `nidaime-iki.ps1` を呼ばないので、iki に写しが無い時は置いたままで良い（消さない）。`iki/` も消さない。戻した刻と、戻した後の最初の回の log の最後 20 行を `kekka/ireru3.md` の末尾に足す。
