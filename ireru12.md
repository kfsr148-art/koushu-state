# 二代目へ入れる物 その12（枠 1151：門の字の表から「本体」と「パネル」の二つだけを抜く）

この紙は、二代目の対話の窓（黒い窓か青い窓）の Claude が、枝 nidaime の根に置かれた `ireru12.md` を読んで、段 0 から順にする。`shigoto/` には置かない（訳は その3〜その11 と同じ：ClaudeNidaime の台本の最初の守りが「枝」「ref=」などの字で弾き、`kekka/` に「受けない」が先に立つ。また台本が自分の走っている台本を置き換える形になる）。この窓は、この紙のどの段でも自分の窓・claude・cmd を止めない・閉じない。本人が打つ物は、この紙を読ませる一行だけ。

書いた刻：2026-12-28（枠 1151）。この紙は二代目のパソコン（machine-role が second）だけの物。

**どの段も、合わなければ何も変えずに、訳を `kekka/ireru12.md` に書いて止める。**

## 中身（これだけ）

本人の決め（12-28 18:39）：二代目の門の字の表（`nidaime-shigoto.ps1` の最初の守りの `$deny`）から、**本体（ゲームの書き物）とパネルの二種類の字だけ**を抜く。抜くのは次の 5 行だけ。

| 今の行（その11 で置いた台本） | 抜く字 | 種類 |
|---|---|---|
| 1307 | `'koushu-handan'` | 本体 |
| 1308 | `'panel[-A-Za-z0-9_]*\.(html|js|css)'` | パネル |
| 1309 | `'parts[/\\]panel'` | パネル |
| 1313 | `(J '\u672c\u4f53')`（本体） | 本体 |
| 1314 | `(J '\u30d1\u30cd\u30eb')`（パネル） | パネル |

これで、本体・パネルを**読む・考える・下書きして kekka に返す**紙は、二代目が受けられる。本体・パネルへ**書き込む・入れる・押す・出す**のは今までどおり一代目だけ。

## 変えない物

- 門の字の表の残りは一字も変えない：`\bgit\b`・`\bcommit`・`\bpush`・`\bstable\b`・`\bmerge\b`・`\brebase\b`・書く手立て（`-X PUT|POST|PATCH|DELETE`・`--method …`）・`\bbranch\b`・`ref=`・`heads/`・プッシュ・コミット・枝・安定版。
- claude に渡す決まりの文（`$rules`：本体とパネルを書き替えない・どこへも押さない、ほか）は一字も変えない。
- 読むだけの印（yomu-dake）の扱い・StallMin・MinLeftSec・TailSec・TimeoutMin（60 分）・回の切り（70 分）・錠の古さ（80 分）・`--permission-mode auto`・役（second）の確かめは一字も変えない。
- 断る時の結果の一文（`the paper names the game file / panel / git …`）も変えない（抜くのは表の 5 行だけ）。
- **予定の仕事は変えない**：ClaudeNidaime の ExecutionTimeLimit は その11 で既に `PT75M`（1 時間 15 分）になっており、この紙では触らない。ほかの予定の仕事も一つも変えない。
- `nidaime-jibun-saiki.ps1`・`nidaime-reboot.ps1`・`nidaime-iki.ps1` は変えない。

## 守る事

- その4〜その11 の「守る事」を全部そのまま守る（一代目の設定・受信箱・橋に触らない／止めた 4 本は止めたまま／許し・門・見張り・鉤・Defender・settings.json を変えない／再起動しない・黒い窓を閉じない・claude-loop.cmd を直に走らせない／名・鍵・番地を出さない（Fuse を通す）／書くのは枝 nidaime の `kekka/` だけ／写しを取る・消さない／断られた命令はやり直さず書く／一つの命令は 1 分以内）。
- やらない事：上に無い働きを足さない。門の字の表から上の 5 行のほかは抜かない・弱めない。
- 会話の番号（`session_…`・`cse_…`）と動画のリンクを、画面にも結果の紙にも写さない。
- するのは下の 0〜6 だけ。

## 0 役の確かめと伏せ

その4 の段 0 と同じ（`second` でなければ、また `role.ps1` が無ければ、何もせず終わる。伏せは その3 の段 0-1 の `Fuse`。命令ごとに殻が新しくなる時は、Fuse を使う命令の頭に毎回その定義を付ける）。

## 1 今の台本を確かめる（読むだけ）

```
$c = "$env:USERPROFILE\.claude"
'nidaime-shigoto.ps1 ' + (Get-FileHash "$c\nidaime-shigoto.ps1" -Algorithm SHA256).Hash
'ps ' + $PSVersionTable.PSVersion.ToString()
'Limit ' + (Get-ScheduledTask -TaskName ClaudeNidaime).Settings.ExecutionTimeLimit
```

| 見る物 | 合う値 |
|---|---|
| nidaime-shigoto.ps1 の SHA256 | `CB9A4C2E4EC0FD753A58212778BFC31D7AAFE8730E045E58993D4978D3FC03C9`（その11 で置いた物・枝 nidaime の根の `nidaime-shigoto-w1147.ps1`） |
| PowerShell の版 | 5.1 |
| ClaudeNidaime の Limit | `PT75M`（読むだけ・変えない） |

一つでも合わなければ、ここで止め、何も変えずに、出た値（SHA は頭 16 字）を `kekka/ireru12.md` に書いて終わる。

## 2 写しを取る

ClaudeNidaime が Running でなく、`nidaime-shigoto.lock` が無く、`nidaime-slot-1.lock`〜`nidaime-slot-4.lock` のどれも中の番号の手順が生きていないのを見る（1 分おき・75 分まで。待ちが弾かれたら写さずに止める）。75 分のうちにそうならなければ、何もせず、その訳を結果に書いて止める。そうなったら写す（既に在れば上書きしない）：

```
$c = "$env:USERPROFILE\.claude"
$p = Join-Path $c 'nidaime-shigoto.ps1'
if ((Test-Path $p) -and -not (Test-Path "$p.before-w1151")) { Copy-Item $p "$p.before-w1151" }
Get-ChildItem "$p.before-w1151" | Select Name,Length
(Get-FileHash "$p.before-w1151" -Algorithm SHA256).Hash
```

写しの SHA256 が段 1 の値（`CB9A4C2E4EC0FD75…`）でなければ、置かずに止める。

## 3 枝から新しい台本を取って置く

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| nidaime-shigoto.ps1 | `nidaime-shigoto-w1151.ps1` | `39FA102BB62872083FAB38EB3EC8B44300062C313146F5AB42EE077E3F06B366` |

1. `.new` の名で下ろす（PowerShell の `>` は使わない。中身は ASCII だけで BOM 無し）：

```
$c = "$env:USERPROFILE\.claude"
$b = gh api "repos/kfsr148-art/koushu-state/contents/nidaime-shigoto-w1151.ps1`?ref=nidaime" --jq .content
if ($LASTEXITCODE -ne 0) { throw 'get failed' }
[IO.File]::WriteAllBytes("$c\nidaime-shigoto.ps1.new", [Convert]::FromBase64String((($b -join '') -replace '\s','')))
(Get-FileHash "$c\nidaime-shigoto.ps1.new" -Algorithm SHA256).Hash
```

   出た値が表と違えば置かない。頭 16 字を結果に書いて止める（`.new` は残す・消さない）。

2. 構文を見る。何も出さずに通る事。通らなければ置かずに止める（`.new` は残す）。

```
$c = "$env:USERPROFILE\.claude"
$null = [scriptblock]::Create((Get-Content -Raw "$c\nidaime-shigoto.ps1.new")); 'ok'
```

3. 段 2 の三つ（Running でない・錠が無い・枠の錠の手順が生きていない）をもう一度見てから置く（名を替えるだけ）：

```
$c = "$env:USERPROFILE\.claude"
if ((Get-ScheduledTask -TaskName ClaudeNidaime).State -ne 'Running' -and -not (Test-Path "$c\nidaime-shigoto.lock")) {
  Move-Item -Force "$c\nidaime-shigoto.ps1.new" "$c\nidaime-shigoto.ps1"
  'nidaime-shigoto.ps1 ' + (Get-FileHash "$c\nidaime-shigoto.ps1" -Algorithm SHA256).Hash
  Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
} else { 'not now' }
```

   `not now` が出たら段 2 の待ちへ戻る（75 分の残りまで）。置いた刻を控える。75 分のうちに置けなければ、置かずに、その訳を結果に書いて止める（`.new` は残す）。

   置いた後の SHA256 が表と違えば、頭 16 字を結果に書き、段 6 で戻す。

## 4 予定の仕事（この紙ではしない）

予定 ClaudeNidaime の限りは その11 で既に `PT75M`（1 時間 15 分）。この紙では予定の仕事を一つも変えない。段 1 で読んだ Limit を結果に書くだけ。

## 5 確かめて結果を書く

```
$c = "$env:USERPROFILE\.claude"
'Limit ' + (Get-ScheduledTask -TaskName ClaudeNidaime).Settings.ExecutionTimeLimit
'nidaime-shigoto.ps1 ' + (Get-FileHash "$c\nidaime-shigoto.ps1" -Algorithm SHA256).Hash
$s = Get-Content -Raw "$c\nidaime-shigoto.ps1"
'koushu-handan in deny ' + ($s -match "'koushu-handan',")
'u672c in deny ' + ($s -match [regex]::Escape("(J '\u672c\u4f53')"))
'u30d1 in deny ' + ($s -match [regex]::Escape("(J '\u30d1\u30cd\u30eb')"))
'push in deny ' + ($s -match [regex]::Escape("'\bpush'"))
'u679d in deny ' + ($s -match [regex]::Escape("(J '\u679d')"))
```

- Limit が `PT75M`（変わっていない）、台本の SHA256 が `39FA102BB6287208…` である事。
- `koushu-handan`・`u672c`・`u30d1` の三行が `False`、`push`・`u679d` の二行が `True` である事（抜いたのは本体とパネルだけで、押す・枝の字は残っている）。
- 置いた刻より後の ClaudeNidaime の回が一つ終わるのを待つ（75 分まで。一つの命令は 1 分以内で、見るのを繰り返す）。その回の `nidaime-shigoto.log` の最後の 40 行（Fuse 通し）と `Get-ScheduledTaskInfo -TaskName ClaudeNidaime | Select LastRunTime,LastTaskResult,NextRunTime` を読む。見る所：`LastTaskResult` が 0 か 3（3 は回の切り）。待っている紙が無い回は、働き手を立てずにすぐ終わるので「紙が無く、働き手は立たなかった」と書いてよい。75 分のうちに終わらなければ、走っている途中として分からんと書く。

`kekka/ireru12.md` に、段 0〜6 それぞれ「済み／まだ／分からん」、段 1 の値（SHA は頭 16 字・PowerShell の版・Limit）、段 2 の写しの大きさと SHA（頭 16 字）、段 3 の SHA が合ったかと置いた刻、段 5 で読んだ物（Fuse 通し）、残りを書いて載せる（在れば前の行を全部残して足す）。権限の見張りに断られた命令・管理者が要ると出た命令があれば、その命令の名と出た字（Fuse 通し）も書く。枝 nidaime へ押すのは今までの紙と同じ道で。

## 6 戻す（次のどれかの時だけ）

- 段 3 の 3 で、置いた後の SHA256 が表と違った。
- 段 5 で、`koushu-handan`・`u672c`・`u30d1` のどれかが `True`、または `push`・`u679d` のどれかが `False` だった。
- 段 5 で、`LastTaskResult` が 0 でも 3 でもなく、`nidaime-shigoto.log` に置いた刻より後の行が一つも無い。

戻す前に、ClaudeNidaime が Running でなく、`nidaime-shigoto.lock` が無く、`nidaime-slot-1.lock`〜`nidaime-slot-4.lock` のどれも、中の番号の手順が生きていない事を見る（75 分まで待つ）。戻す命令（消さない・写しから戻すだけ）。予定の仕事は戻さない（この紙で変えていない）：

```
$c = "$env:USERPROFILE\.claude"
Copy-Item -Force "$c\nidaime-shigoto.ps1.before-w1151" "$c\nidaime-shigoto.ps1"
'nidaime-shigoto.ps1 ' + (Get-FileHash "$c\nidaime-shigoto.ps1" -Algorithm SHA256).Hash
```

段 2 の写しの SHA（`CB9A4C2E4EC0FD75…`）に戻った事を見る。戻した刻を `kekka/ireru12.md` の末尾に足す。
