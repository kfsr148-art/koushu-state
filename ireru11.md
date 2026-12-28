# 二代目へ入れる物 その11（枠 1147 の 二：60 分の仕事が最後まで通るように、三つの切りを揃えて伸ばす）

この紙は、二代目の対話の窓（黒い窓か青い窓）の Claude が、枝 nidaime の根に置かれた `ireru11.md` を読んで、段 0 から順にする。`shigoto/` には置かない（訳は その3〜その8 と同じ：ClaudeNidaime の台本の最初の守りが「枝」「ref=」などの字で弾き、`kekka/` に「受けない」が先に立つ。また台本が自分の走っている台本を置き換える形になる）。この窓は、この紙のどの段でも自分の窓・claude・cmd を止めない・閉じない。本人が打つ物は、この紙を読ませる一行だけ。

書いた刻：2026-12-28（枠 1147）。この紙は二代目のパソコン（machine-role が second）だけの物。

**どの段も、合わなければ何も変えずに、訳を `kekka/ireru11.md` に書いて止める。**

## 中身（これだけ）

二代目の三つの切りを、60 分の仕事が最後まで通る長さに揃えて伸ばす。動きが無い時の切り（StallMin 12 分）はそのまま。

| 切り | 今 | この紙の後 | 場所 |
|---|---|---|---|
| 一枚の claude を待つ長さ（TimeoutMin） | 20 分 | 60 分 | `nidaime-shigoto.ps1` の 105 行 |
| 回全体の切り（RunMaxMin が 0 の時の既定） | 23 分 | 70 分 | 同 280 行（注は 113・269 行） |
| 予定 ClaudeNidaime の ExecutionTimeLimit | PT25M | PT75M | 予定の仕事の設定（段 4） |
| 錠と枠の札の古さ（これより古ければ残り物と見る） | 60 分 | 80 分 | 同 907 行・1062 行（注は 31 行） |
| 動きが無い時の切り（StallMin） | 12 分 | 12 分（変えない） | 同 109 行 |

## なぜ

- 今は一枚を 20 分で切り、回は 23 分で自分を切り、予定の仕事は 25 分で止める。60 分の仕事はどれでも途中で切られる。
- 70 分の訳：一枚 60 分 ＋ 書き戻しの取り置き 4 分（TailSec 240）＋ 親から子へ引かれる 1 分 ＋ 取りかかる前の準備 2〜3 分（見積り）で約 68 分。それに 2 分の余りを足した。
- PT75M の訳：今の「回 23 分 → 予定 25 分」と同じ形で、台本自身の切りが予定の切りより先に来るように 5 分空ける。
- 80 分の訳：錠・枠の札は回の途中で書き直されない。60 分のままだと、一枚目の子が 60 分を超えた所で同じ回の親が「その枠は空いた」と見て、同じ枠にもう一人を出せる。回全体の 70 分より長くした。
- **30 分の見回り（nidaime-jibun-saiki）と取り違えないか**：見回りは 1 分おきに走り、仕事が残っているのに `~/.claude/projects` の下の .jsonl が 30 分どれも書かれていない時だけ再起動する（nidaime-jibun-saiki.ps1 の 20 行 `StillMin = 30`・73 行・90 行）。見ているのは「.jsonl が一度も書かれない長さ」で、仕事全体の長さではない。claude -p は言葉や道具の出入りの区切りごとに .jsonl を書くので、60 分の仕事でも途中で書いていれば取り違えない。取り違えるのは一つの区切りの中で 30 分黙った時だけで、これは伸ばす長さとは別の事。だから伸ばす長さは 60 分（回 70 分）のままでよく、`nidaime-jibun-saiki.ps1` と予定 ClaudeNidaimeJibunSaiki は変えない（再起動の決めは変えない）。
- 毎朝の再起動（nidaime-reboot.ps1）は ClaudeNidaime が Running の間は落とさないので、長い回でも困らない。
- MinLeftSec 480 のままなので、60 分をまるごと使えるのは回の始めの数分で取られた紙だけ。後から取られた紙は回の残りで短く切られる（今と同じ形）。

## 守る事

- その4〜その10 の「守る事」を全部そのまま守る（一代目の設定・受信箱・橋に触らない／止めた 4 本は止めたまま／許し・門・見張り・鉤・Defender・settings.json を変えない／再起動しない・黒い窓を閉じない・claude-loop.cmd を直に走らせない／名・鍵・番地を出さない（Fuse を通す）／書くのは枝 nidaime の `kekka/` だけ／写しを取る・消さない／断られた命令はやり直さず書く／一つの命令は 1 分以内）。
- やらない事：上に無い働きを足さない。門の字の表（`$deny`）は減らさない・弱めない。二代目が触ってよい所は広げない。
- 新しい台本で変わるのは上の表の 7 行だけ（105・113・269・280・907・1062・31 行）。StallMin・MinLeftSec・TailSec・`$deny` の表・紙の最初の守り（照合の字）・claude に渡す決まりの文・`--permission-mode auto`・役（second）の確かめは一字も変わっていない。
- この紙で置き換えるのは段 3 の `nidaime-shigoto.ps1` だけ。`nidaime-jibun-saiki.ps1`・`nidaime-reboot.ps1`・`nidaime-iki.ps1` は変えない。
- 予定の仕事を変えないの例外は、段 4 で ClaudeNidaime の ExecutionTimeLimit を PT25M から PT75M にする事だけ（引き金・繰り返し・動き・引数・名・LogonType・RunLevel・ほかの設定と、ほかの仕事は一つも変えない）。
- 会話の番号（`session_…`・`cse_…`）と動画のリンクを、画面にも結果の紙にも写さない。
- するのは下の 0〜6 だけ。

## 0 役の確かめと伏せ

その4 の段 0 と同じ（`second` でなければ、また `role.ps1` が無ければ、何もせず終わる。伏せは その3 の段 0-1 の `Fuse`。命令ごとに殻が新しくなる時は、Fuse を使う命令の頭に毎回その定義を付ける）。

## 1 今の台本と予定を確かめる（読むだけ）

```
$c = "$env:USERPROFILE\.claude"
'nidaime-shigoto.ps1 ' + (Get-FileHash "$c\nidaime-shigoto.ps1" -Algorithm SHA256).Hash
'ps ' + $PSVersionTable.PSVersion.ToString()
$t = Get-ScheduledTask -TaskName ClaudeNidaime
'State ' + $t.State
'Limit ' + $t.Settings.ExecutionTimeLimit
'Args ' + (($t.Actions | ForEach-Object { $_.Arguments }) -join ' | ')
```

`Args` の行は Fuse を通して控える。

| 見る物 | 合う値 |
|---|---|
| nidaime-shigoto.ps1 の SHA256 | `B10C78E4E66FD6FFA0C900DB9F1167DF09FB28CCF2AC321634F10226CE51F4E0`（その8 で置いた物・枝 nidaime の根の `nidaime-shigoto-w1111.ps1`） |
| PowerShell の版 | 5.1 |
| ClaudeNidaime の Limit | `PT25M` |
| ClaudeNidaime の Args | `-RunMaxMin`・`-RunMaxSec`・`-TimeoutMin`・`-TimeoutSec` のどれも含まない（含めば、台本の既定を変えても効かないので止める） |

一つでも合わなければ、ここで止め、何も変えずに、出た値（SHA は頭 16 字）を `kekka/ireru11.md` に書いて終わる。

## 2 写しを取る

ClaudeNidaime が Running でなく、`nidaime-shigoto.lock` が無く、`nidaime-slot-1.lock`〜`nidaime-slot-4.lock` のどれも中の番号の手順が生きていないのを見る（1 分おき・25 分まで。待ちが弾かれたら写さずに止める）。25 分のうちにそうならなければ、何もせず、その訳を結果に書いて止める。そうなったら写す（既に在れば上書きしない）：

```
$c = "$env:USERPROFILE\.claude"
$p = Join-Path $c 'nidaime-shigoto.ps1'
if ((Test-Path $p) -and -not (Test-Path "$p.before-w1147")) { Copy-Item $p "$p.before-w1147" }
Get-ChildItem "$p.before-w1147" | Select Name,Length
(Get-FileHash "$p.before-w1147" -Algorithm SHA256).Hash
```

写しの SHA256 が段 1 の値（`B10C78E4E66FD6FF…`）でなければ、置かずに止める。

## 3 枝から新しい台本を取って置く

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| nidaime-shigoto.ps1 | `nidaime-shigoto-w1147.ps1` | `CB9A4C2E4EC0FD753A58212778BFC31D7AAFE8730E045E58993D4978D3FC03C9` |

1. `.new` の名で下ろす（PowerShell の `>` は使わない。中身は ASCII だけで BOM 無し）：

```
$c = "$env:USERPROFILE\.claude"
$b = gh api "repos/kfsr148-art/koushu-state/contents/nidaime-shigoto-w1147.ps1`?ref=nidaime" --jq .content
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

3. 段 2 の三つ（Running でない・錠が無い・枠の錠の手順が生きていない）をもう一度見てから、**先に段 4 をして**、その後に置く（名を替えるだけ）。先に予定の限りを伸ばす訳：新しい台本を置いた後、限りを伸ばす前に回が始まると、70 分の回が 25 分で予定に止められ、錠が残る。逆の順なら、古い台本は自分で 23 分で終わるので、限りが PT75M でも害は無い。

```
$c = "$env:USERPROFILE\.claude"
if ((Get-ScheduledTask -TaskName ClaudeNidaime).State -ne 'Running' -and -not (Test-Path "$c\nidaime-shigoto.lock")) {
  Move-Item -Force "$c\nidaime-shigoto.ps1.new" "$c\nidaime-shigoto.ps1"
  'nidaime-shigoto.ps1 ' + (Get-FileHash "$c\nidaime-shigoto.ps1" -Algorithm SHA256).Hash
  Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
} else { 'not now' }
```

   `not now` が出たら段 2 の待ちへ戻る（25 分の残りまで）。置いた刻を控える。25 分のうちに置けなければ、段 4 で伸ばした限りを段 4 の「戻す一行」で PT25M に戻し、その訳を結果に書いて止める。

   置いた後の SHA256 が表と違えば、頭 16 字を結果に書き、段 6 で戻す。

## 4 予定 ClaudeNidaime の限りを PT25M から PT75M にする

前の値は段 1 で控えた `PT25M`。変えるのは ExecutionTimeLimit だけ。

```
$t = Get-ScheduledTask -TaskName ClaudeNidaime
'before ' + $t.Settings.ExecutionTimeLimit
$t.Settings.ExecutionTimeLimit = 'PT75M'
Set-ScheduledTask -InputObject $t | Out-Null
$t = Get-ScheduledTask -TaskName ClaudeNidaime
'after ' + $t.Settings.ExecutionTimeLimit
'State ' + $t.State
'Every ' + $t.Triggers[0].Repetition.Interval
'Args ' + (($t.Actions | ForEach-Object { $_.Arguments }) -join ' | ')
```

`after` が `PT75M` で、`Every` と `Args` が段 1 で控えた物と同じ事を見る（Args は Fuse を通して比べる）。違えば、下の戻す一行で PT25M に戻し、台本は置かずに止める。管理者が要ると出たら、やり直さず、出た字（Fuse 通し）を結果に書いて止める（台本も置かない）。

戻す一行：

```
$t = Get-ScheduledTask -TaskName ClaudeNidaime; $t.Settings.ExecutionTimeLimit = 'PT25M'; Set-ScheduledTask -InputObject $t | Out-Null; 'Limit ' + (Get-ScheduledTask -TaskName ClaudeNidaime).Settings.ExecutionTimeLimit
```

## 5 確かめて結果を書く

```
$c = "$env:USERPROFILE\.claude"
'Limit ' + (Get-ScheduledTask -TaskName ClaudeNidaime).Settings.ExecutionTimeLimit
'nidaime-shigoto.ps1 ' + (Get-FileHash "$c\nidaime-shigoto.ps1" -Algorithm SHA256).Hash
'jibun-saiki ' + (Get-FileHash "$c\nidaime-jibun-saiki.ps1" -Algorithm SHA256).Hash
```

- Limit が `PT75M`、台本の SHA256 が `CB9A4C2E4EC0FD75…`、jibun-saiki が `09C8B3217BB30163…`（その9 の物・変わっていない）である事。
- 置いた刻より後の ClaudeNidaime の回が一つ終わるのを待つ（75 分まで。一つの命令は 1 分以内で、見るのを繰り返す）。その回の `nidaime-shigoto.log` の最後の 40 行（Fuse 通し）と `Get-ScheduledTaskInfo -TaskName ClaudeNidaime | Select LastRunTime,LastTaskResult,NextRunTime` を読む。見る所：`LastTaskResult` が 0 か 3（3 は回の切り）、紙を回した時は claude の待ちが 3600 秒相当（または回の残りで短くした値）で出ている事。待っている紙が無い回は、働き手を立てずにすぐ終わるので「紙が無く、働き手は立たなかった」と書いてよい。75 分のうちに終わらなければ、走っている途中として分からんと書く。
- その回の間の `nidaime-jibun-saiki.log` の行（Fuse 通し）に、落とす行が出ていない事。

`kekka/ireru11.md` に、段 0〜6 それぞれ「済み／まだ／分からん」、段 1 の値（SHA は頭 16 字・PowerShell の版・Limit・Args は Fuse 通し）、段 2 の写しの大きさと SHA（頭 16 字）、段 3 の SHA が合ったかと置いた刻、段 4 の before／after、段 5 で読んだ物（Fuse 通し）、残りを書いて載せる（在れば前の行を全部残して足す）。権限の見張りに断られた命令・管理者が要ると出た命令があれば、その命令の名と出た字（Fuse 通し）も書く。枝 nidaime へ押すのは今までの紙と同じ道で。

## 6 戻す（次のどれかの時だけ）

- 段 3 の 3 で、置いた後の SHA256 が表と違った。
- 段 5 で、`LastTaskResult` が 0 でも 3 でもなく、`nidaime-shigoto.log` に置いた刻より後の行が一つも無い。

戻す前に、ClaudeNidaime が Running でなく、`nidaime-shigoto.lock` が無く、`nidaime-slot-1.lock`〜`nidaime-slot-4.lock` のどれも、中の番号の手順が生きていない事を見る（75 分まで待つ）。戻す命令（消さない・写しから戻すだけ）。台本を戻してから、段 4 の戻す一行で限りを PT25M に戻す：

```
$c = "$env:USERPROFILE\.claude"
Copy-Item -Force "$c\nidaime-shigoto.ps1.before-w1147" "$c\nidaime-shigoto.ps1"
'nidaime-shigoto.ps1 ' + (Get-FileHash "$c\nidaime-shigoto.ps1" -Algorithm SHA256).Hash
```

段 2 の写しの SHA（`B10C78E4E66FD6FF…`）に戻った事と、Limit が `PT25M` に戻った事を見る。戻した刻を `kekka/ireru11.md` の末尾に足す。
