# 二代目へ入れる物 その7（枠 1066：送る口が黙って落ちる所を直す）

この紙は、二代目の対話の窓（黒い窓か青い窓）の Claude が、枝 nidaime の根に置かれた `ireru7.md` を読んで、段 0 から順にする。その6 を入れた後に入れる。`shigoto/` には置かない（訳は その3〜その6 と同じ：ClaudeNidaime の台本の最初の守りが「枝」「ref=」などの字で弾き、`kekka/` に「受けない」が先に立つ。また台本が自分の走っている台本を置き換える形になる）。この窓は、この紙のどの段でも自分の窓・claude・cmd を止めない・閉じない。本人が打つ物は無い。

書いた刻：2026-12-26（枠 1066）。この紙は二代目のパソコン（machine-role が second）だけの物。

**どの段も、合わなければ何も変えずに、訳を `kekka/ireru7.md` に書いて止める。**

## なぜ（直す所）

- 二代目の `revive-claude.ps1`（その4 で置いた物・`81EC978B…`）の `Say` は、知らせを `ntfy-say.ps1` に渡すだけで、何が起きたかを見ていない。
  - `ntfy-say.ps1` が無ければ、何も書かずに戻る。
  - `ntfy-say.ps1` は二代目では役の守り（枠 1008：二台目は知らせを書かない）で、送らずに `exit 0` で終わる。一代目でも、一日の上限・札だけの題・送りが投げた時に、送らずに 0 で終わる。
  - 出た字は `Out-Null` に捨て、誤りは `catch { }` で飲む。
- そのため、二代目の「🪟 固まった窓を落としました」「🪟 止まっています」「🪟 窓を起こし直しました」は、一通も届かず、`revive.log` にも一行も残らない。一代目の作り値の試しで一度起こした（古い Say に二代目の形の `ntfy-say.ps1`（`exit 0`・字なし）を渡すと、`revive.log` も控えも一つも増えない：`tameshi-mae-kekka.txt`）。

## 直し方（二つの案を比べて選んだ物）

- 案 1：`ntfy-say.ps1` の役の守りを外して、二代目からも送る。→ 取らない。枠 1008 の決め（二台目は知らせを書かない）を崩し、一代目の札と知らせの数（上限）にも二代目の分が混ざる。
- 案 2：`Say` が結果を見て、送れなかった物を二代目の手元に控え、生きている印（`iki/iki.json`・枝 nidaime に載る）に数と最後の一件を出す。→ 取る。知らせの決めを変えず、元に戻せる（写しから戻すだけ）。一代目は枝の `iki/iki.json` で見られる。

## 守る事

- その4・その5・その6 の「守る事」を全部そのまま守る（一代目の設定・受信箱・橋に触らない／止めた 4 本は止めたまま／許し・門・見張り・鉤・Defender・settings.json・予定の仕事を変えない／再起動しない・黒い窓を閉じない・claude-loop.cmd を直に走らせない／名・鍵・番地を出さない（Fuse を通す）／書くのは枝 nidaime の `kekka/` だけ／写しを取る・消さない／断られた命令はやり直さず書く／一つの命令は 1 分以内）。
- この紙で置き換えるのは `revive-claude.ps1` と `nidaime-iki.ps1` の二本だけ。`nidaime-shigoto.ps1` と `ntfy-say.ps1` は変えない。
- 会話の番号（`session_…`・`cse_…`）と動画のリンクを、画面にも結果の紙にも写さない。
- するのは下の 0〜6 だけ。

## 0 役の確かめと伏せ

その4 の段 0 と同じ（`second` でなければ、また `role.ps1` が無ければ、何もせず終わる。伏せは その3 の段 0-1 の `Fuse`。命令ごとに殻が新しくなる時は、Fuse を使う命令の頭に毎回その定義を付ける）。

## 1 今の台本を確かめる（読むだけ）

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'revive-claude.ps1','nidaime-iki.ps1','nidaime-shigoto.ps1') { "$n " + (Get-FileHash "$c\$n" -Algorithm SHA256).Hash }
'ntfy-say.ps1 here: ' + (Test-Path "$c\ntfy-say.ps1")
```

`revive-claude.ps1` が `81EC978BC0576D9133EC8C6ED5F8AFF0D0A1118AF39A8B66695FCDDEC002D323`（その4 で置いた物）、`nidaime-iki.ps1` が `A3BCEC844B3A34C96151B7C07BAA01B5EC90775224BBB4E431A007744342317C`（その6 で置いた物）でなければ、ここで止める（その6 が済んでいないか、別の物に替わっている）。止める時は、出た値の頭 16 字を `kekka/ireru7.md` に書いて終わる。shigoto は控えるだけ（違っても この紙では直さない）。`ntfy-say.ps1` が在るかも結果に書く。

## 2 写しを取る

その6 の段 2 と同じく、ClaudeNidaime が Running でなく、`nidaime-shigoto.lock` が無いのを見る（1 分おき・25 分まで。待ちが弾かれたら写さずに止める）。25 分のうちにそうならなければ、何もせず、その訳を結果に書いて止める。そうなったら写す（既に在れば上書きしない）：

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'revive-claude.ps1','nidaime-iki.ps1') {
  $p = Join-Path $c $n
  if ((Test-Path $p) -and -not (Test-Path "$p.before-w1066")) { Copy-Item $p "$p.before-w1066" }
  "$n.before-w1066 " + (Get-Item "$p.before-w1066").Length + ' ' + (Get-FileHash "$p.before-w1066" -Algorithm SHA256).Hash
}
```

写しの SHA256 が段 1 の二つ（`81EC978B…`・`A3BCEC84…`）でなければ（前から別の写しが在った時など）、置かずに止める。

## 3 枝から新しい二本を取って置く

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| revive-claude.ps1 | `revive-claude-w1066.ps1` | `6ED701C1C89D5EE345FC0EAA850574E9272193319B10FA977E3C81D0B20B302C` |
| nidaime-iki.ps1 | `nidaime-iki-w1066.ps1` | `4DB2DE40931812CB3FE6B3A9711A91625E1DB5FAC11F180991C88581B44E3EAB` |

1. その6 の段 3 の 1 と同じ形で `.new` の名で下ろす（PowerShell の `>` は使わない。中身は ASCII だけで BOM 無し）：

```
$c = "$env:USERPROFILE\.claude"
$m = @{ 'revive-claude-w1066.ps1' = 'revive-claude.ps1'; 'nidaime-iki-w1066.ps1' = 'nidaime-iki.ps1' }
foreach ($k in $m.Keys) {
  $b = gh api "repos/kfsr148-art/koushu-state/contents/$k`?ref=nidaime" --jq .content
  if ($LASTEXITCODE -ne 0) { throw "get failed $k" }
  [IO.File]::WriteAllBytes("$c\$($m[$k]).new", [Convert]::FromBase64String((($b -join '') -replace '\s','')))
}
```

2. `.new` の SHA256 が表と同じかを見る。一本でも違えば、どちらも置かない。出た値の頭 16 字を結果に書いて止める（`.new` は残す・消さない）。

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'revive-claude.ps1','nidaime-iki.ps1') { "$n.new " + (Get-FileHash "$c\$n.new" -Algorithm SHA256).Hash }
```

3. 構文を見る。何も出さずに通る事。通らなければ置かずに止める（`.new` は残す）。

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'revive-claude.ps1','nidaime-iki.ps1') { $null = [scriptblock]::Create((Get-Content -Raw "$c\$n.new")); "$n ok" }
```

4. 段 2 の二つ（Running でない・錠が無い）をもう一度見てから置く（名を替えるだけ）。iki → revive の順。下の塊は、Running でなく錠も無い時だけ置き、そうでなければ `not now` と出して何も置かない。`not now` が出たら段 2 の待ちへ戻る（25 分の残りまで）。置いた刻を控える。revive は毎分 ClaudeRevive から呼ばれるが、一回ごとに台本を読み直すので、置いた次の分から新しい物が走る。

```
$c = "$env:USERPROFILE\.claude"
if ((Get-ScheduledTask -TaskName ClaudeNidaime).State -ne 'Running' -and -not (Test-Path "$c\nidaime-shigoto.lock")) {
  foreach ($n in 'nidaime-iki.ps1','revive-claude.ps1') { Move-Item -Force "$c\$n.new" "$c\$n"; "$n " + (Get-FileHash "$c\$n" -Algorithm SHA256).Hash }
  Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
} else { 'not now' }
```

置いた後に出た二つの SHA256 を、上の表と一本ずつ比べる。一本でも違えば、出た値の頭 16 字を `kekka/ireru7.md` に書き、段 4・段 5 を飛ばして段 6 で二本とも戻す（合っていると書かない）。段 6 で戻した時も、段 5 と同じく kekka/ireru7.md を枝に載せる。

新しい二本でする事が変わる所（下の二つだけ。ほかは その4・その6 の物と一字も違わない）：

- `revive-claude.ps1` の `Say`：知らせを渡した後、`ntfy-say.ps1` の出した字と終わりの番号を見る。`ntfy-say.ps1` 自身の「一通だけ送った」の行で、その後の最初の数が 200 の時だけ「送れた」とし（行ごとに見る。同じ行の「本文 200 バイト」や、別の行の題の「200 分」では送れたと言わない）、`revive.log` に `say sent` を一行。それ以外（`ntfy-say.ps1` が無い・字なしで終わった（二代目の役の守り）・送らなかった・状態が 200 でない・投げた）は `say held (<訳>)` を一行書き、`revive-say-held.tsv` に「刻（epoch 秒）・訳・題」の一行を足す（64KB を超えたら最後の 200 行だけ残す）。読めない字は「送れなかった」の側に数える（取り違えても、送れたと言わない）。
- `nidaime-iki.ps1`：生きている印（`iki/iki.json`）に `say_held` を足す。`n24`（この 24 時間の数）・`n`（控えにある数）・`last`（最後の一件の刻・訳・題。題は伏せを通して 80 字まで）。控えが無ければ `n24 = 0`・`n = 0`・`last = null`。

## 4 置いた後の一回目を読んで返す

置いた刻より後の ClaudeNidaime の回が終わるのを待つ（その6 の段 4 と同じ形・25 分まで。一つの命令は 1 分以内で、見るのを繰り返す）。25 分のうちに回が来なければ、何も変えず、その訳を結果に書く（段 6 の戻しはしない）。その後、次を読む（字を写す物は Fuse を通す）。

1. `revive.log` の最後の 10 行と `revive-tick.txt`。置いた後に知らせが出る場面が無ければ `say` の行は無くてよい（無い事をそのまま書く）。

2. `iki/iki.json` の `say_held` と、書いた刻：

```
$c = "$env:USERPROFILE\.claude"
$j = Get-Content -Raw "$c\iki\iki.json" | ConvertFrom-Json
(Get-Item "$c\iki\iki.json").LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss')
if ($j.PSObject.Properties.Name -contains 'say_held') { 'say_held: ' + ($j.say_held | ConvertTo-Json -Compress -Depth 3) } else { 'say_held: missing' }
if ($j.null_why -and ($j.null_why.PSObject.Properties.Name -contains 'say_held')) { 'say_held why: ' + $j.null_why.say_held }
'session ids: ' + ([regex]::Matches((Get-Content -Raw "$c\iki\iki.json"), '(session|cse)_(?=[A-Za-z0-9_-]*[0-9])[A-Za-z0-9_-]{8,}')).Count
```

  `iki.json` の書いた刻が置いた刻より前なら、まだ新しい iki が回っていないので、「分からん」と書く（合っているとは書かない）。`say_held: missing` か、数が 0 でない `session ids` が出たら、何も変えず、それを結果に書く（戻すかは一代目が決める。この紙では戻さない）。
3. `revive-say-held.tsv` が在れば、行の数と、最後の 3 行の「刻・訳」だけ（題は写さない）。
4. `iki/iki-err.txt` の最後の 3 行（在れば）。
5. 空きメモリ（MB）と `Get-ScheduledTaskInfo -TaskName ClaudeNidaime | Select LastRunTime,LastTaskResult,NextRunTime,NumberOfMissedRuns`、同じく `ClaudeRevive`。

## 5 結果を書く

1〜5 と、段 0〜6 それぞれ「済み／まだ／分からん」、段 1 の SHA（頭 16 字）と `ntfy-say.ps1` が在るか、段 2 の写しの大きさと SHA（頭 16 字）、段 3 の SHA が合ったか、置いた刻、残りを `kekka/ireru7.md` に書いて載せる（在れば前の行を全部残して足す）。権限の見張りに断られた命令・管理者が要ると出た命令があれば、その命令の名と出た字（Fuse 通し）も書く。

## 6 戻す（置いた後の SHA が表と違った時か、段 4 で ClaudeRevive か ClaudeNidaime が落ち続けた時だけ）

次の三つのどれかの時だけ、写しから戻す（消さない・名を替えるだけ）：

- 段 3 の 4 で、置いた後の SHA256 が表と違った。
- （段 4 の 5 で `LastTaskResult` が 0 でない）かつ（`revive-tick.txt` が置いた後に一度も書かれていない）。
- `iki/iki-err.txt` に、置いた刻より後の新しい行が出た。

戻す命令：

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'revive-claude.ps1','nidaime-iki.ps1') { if (Test-Path "$c\$n.before-w1066") { Copy-Item -Force "$c\$n.before-w1066" "$c\$n"; "$n " + (Get-FileHash "$c\$n" -Algorithm SHA256).Hash } }
```

`81EC978B…`・`A3BCEC84…` に戻った事を見る。`revive-say-held.tsv` は消さない。戻した刻を `kekka/ireru7.md` の末尾に足す。
