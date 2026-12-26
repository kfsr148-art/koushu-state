# 二代目へ入れる物 その6（枠 1052：生きている印から会話の番号と動画のリンクを伏せる）

この紙は、二代目の対話の窓（黒い窓か青い窓）の Claude が、枝 nidaime の根に置かれた `ireru6.md` を読んで、段 0 から順にする。その5 を入れた後に入れる。`shigoto/` には置かない（訳は その3・その4・その5 と同じ：ClaudeNidaime の台本の最初の守りが「枝」「ref=」などの字で弾き、`kekka/` に「受けない」が先に立つ。また台本が自分の走っている台本を置き換える形になる）。この窓は、この紙のどの段でも自分の窓・claude・cmd を止めない・閉じない。本人が打つ物は無い。

書いた刻：2026-12-26（枠 1052）。この紙は二代目のパソコン（machine-role が second）だけの物。

**どの段も、合わなければ何も変えずに、訳を `kekka/ireru6.md` に書いて止める。**

## 守る事

- その4・その5 の「守る事」を全部そのまま守る（一代目の設定・受信箱・橋に触らない／止めた 4 本は止めたまま／許し・門・見張り・鉤・Defender・settings.json・予定の仕事を変えない／再起動しない・黒い窓を閉じない・claude-loop.cmd を直に走らせない／名・鍵・番地を出さない（Fuse を通す）／書くのは枝 nidaime の `kekka/` だけ／写しを取る・消さない／断られた命令はやり直さず書く／一つの命令は 1 分以内）。
- ページファイルなど Windows の設定は変えない。
- この紙で置き換えるのは `nidaime-iki.ps1` の一本だけ。`nidaime-shigoto.ps1` と `revive-claude.ps1` は変えない（その5 の物のまま）。
- 会話の番号（`session_…`・`cse_…`）と動画のリンクを、画面にも結果の紙にも写さない。段 4 で見るのは「在るか無いか」と数だけ。
- するのは下の 0〜6 だけ。

## 0 役の確かめと伏せ

その4 の段 0 と同じ（`second` でなければ、また `role.ps1` が無ければ、何もせず終わる。伏せは その3 の段 0-1 の `Fuse`。命令ごとに殻が新しくなる時は、Fuse を使う命令の頭に毎回その定義を付ける）。

## 1 今の台本を確かめる（読むだけ）

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'nidaime-shigoto.ps1','nidaime-iki.ps1') { "$n " + (Get-FileHash "$c\$n" -Algorithm SHA256).Hash }
```

`nidaime-iki.ps1` が `4BB6A284DE5381CAF5F14FD0FD8CA3ECF84DDD4F9674EB48A2F3CBC167C40EA1`（その5 で置いた物）でなければ、ここで止める（その5 が済んでいないか、別の物に替わっている）。shigoto は `208A4CC6D3D2BBAD192D3C7306502961A83A7B349E2BF7B79BEE27AF1C830121`（その5 の物）のはず。違っても この紙では直さず、出た値の頭 16 字を結果に書く（iki が合っていれば先へ進む）。止める時は、出た値の頭 16 字を `kekka/ireru6.md` に書いて終わる。

## 2 写しを取る

その4 の段 4 の 2・その5 の段 2 と同じく、ClaudeNidaime が Running でなく、`nidaime-shigoto.lock` が無いのを見る（1 分おき・25 分まで。待ちが弾かれたら写さずに止める）。25 分のうちにそうならなければ、何もせず、その訳を結果に書いて止める。そうなったら写す（既に在れば上書きしない）：

```
$c = "$env:USERPROFILE\.claude"
$p = Join-Path $c 'nidaime-iki.ps1'
if ((Test-Path $p) -and -not (Test-Path "$p.before-w1052")) { Copy-Item $p "$p.before-w1052" }
Get-ChildItem "$c\nidaime-iki.ps1.before-w1052" | Select Name,Length
(Get-FileHash "$c\nidaime-iki.ps1.before-w1052" -Algorithm SHA256).Hash
```

写しの SHA256 が `4BB6A284…` でなければ（前から別の写しが在った時など）、置かずに止める。

## 3 枝から新しい iki を取って置く

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| nidaime-iki.ps1 | `nidaime-iki.ps1` | `A3BCEC844B3A34C96151B7C07BAA01B5EC90775224BBB4E431A007744342317C` |

1. その3 の段 3 の 1 と同じ形で `.new` の名で下ろす（PowerShell の `>` は使わない。中身は ASCII だけで BOM 無し）。この紙では iki の一本だけ：

```
$c = "$env:USERPROFILE\.claude"
$n = 'nidaime-iki.ps1'
$b = gh api "repos/kfsr148-art/koushu-state/contents/$n`?ref=nidaime" --jq .content
if ($LASTEXITCODE -ne 0) { throw "get failed $n" }
[IO.File]::WriteAllBytes("$c\$n.new", [Convert]::FromBase64String((($b -join '') -replace '\s','')))
```

2. `.new` の SHA256 が表と同じかを見る。違えば置かない。出た値の頭 16 字を結果に書いて止める（`.new` は残す・消さない）。

```
$c = "$env:USERPROFILE\.claude"
"nidaime-iki.ps1 " + (Get-FileHash "$c\nidaime-iki.ps1.new" -Algorithm SHA256).Hash
```

3. 構文を見る。何も出さずに通る事。通らなければ置かずに止める（`.new` は残す）。

```
$c = "$env:USERPROFILE\.claude"
$null = [scriptblock]::Create((Get-Content -Raw "$c\nidaime-iki.ps1.new")); "nidaime-iki.ps1 ok"
```

4. 段 2 の二つ（Running でない・錠が無い）をもう一度見てから置く（名を替えるだけ）。下の塊は、Running でなく錠も無い時だけ置き、そうでなければ `not now` と出して何も置かない。`not now` が出たら段 2 の待ちへ戻る（25 分の残りまで）。置いた刻を控える。

```
$c = "$env:USERPROFILE\.claude"
if ((Get-ScheduledTask -TaskName ClaudeNidaime).State -ne 'Running' -and -not (Test-Path "$c\nidaime-shigoto.lock")) {
  Move-Item -Force "$c\nidaime-iki.ps1.new" "$c\nidaime-iki.ps1"
  "nidaime-iki.ps1 " + (Get-FileHash "$c\nidaime-iki.ps1" -Algorithm SHA256).Hash
  Get-Date -Format 'yyyy-MM-dd HH:mm:ss'
} else { 'not now' }
```

新しい iki でする事が変わる所（下の二つだけ。ほかは頭の注釈の言い直しのほか、その5 の物と一字も違わない）：

- 伏せ（Mask）に三つ足した。生きている印の紙（`iki.json` の `log_tail`・`last_skip` など）に、`claude.ai/code/session_…`（`cse_…` も）が出たら番号を落として `claude.ai/code` だけにする。むき出しの `session_…`・`cse_…`（8 字以上で数字を含む物。和字や `_` の直後でも拾う）は `session_~`・`cse_~` にする。動画のリンク（youtube.com・youtu.be・youtube-nocookie.com。`https://` の無い形や `www.`・`music.` などの頭も拾い、和字の手前で止まる）は伏せの印にする。一代目の知らせの記録（notify-record.ps1）の形に、`cse_` と動画を足した物。
- `iki.json` の `rc` から `bridge`（会話の番号）を外した。代わりに、会話の番号が `session_` の形で取れた時だけ `url = 'https://claude.ai/code'`（番号なし）を足す（パネルは `rc.url` か `rc.bridge` で「つながっている」を決めるので、`url` があれば今まで通り「つながっている」と出る）。手元の `nidaime-iki.json`（パネルの形）の `rc.url` も、番号なしの `https://claude.ai/code` にした。

## 4 置いた後の一回目を読んで返す

置いた刻より後の ClaudeNidaime の回が終わるのを待つ（その3 の段 5 の 1 と同じ形・25 分まで。一つの命令は 1 分以内で、見るのを繰り返す）。25 分のうちに回が来なければ、何も変えず、その訳を結果に書く（段 6 の戻しはしない）。その後、次を読む（字を写す物は Fuse を通す）。

1. `iki/iki.json` の `rc` に `bridge` が無いか。在るか無いかと、`rc` の鍵の並びだけを書く（値は写さない）：

```
$c = "$env:USERPROFILE\.claude"
$j = Get-Content -Raw "$c\iki\iki.json" | ConvertFrom-Json
(Get-Item "$c\iki\iki.json").LastWriteTime.ToString('yyyy-MM-dd HH:mm:ss')
if ($j.rc) { 'rc keys: ' + (($j.rc.PSObject.Properties | ForEach-Object Name) -join ',') } else { 'rc: null' }
'has bridge: ' + [bool]($j.rc -and ($j.rc.PSObject.Properties.Name -contains 'bridge'))
```

2. `iki/iki.json` 全体に会話の番号と動画のリンクが残っていないか。数だけを書く：

```
$c = "$env:USERPROFILE\.claude"
$t = Get-Content -Raw "$c\iki\iki.json"
'session ids: ' + ([regex]::Matches($t, '(session|cse)_(?=[A-Za-z0-9_-]*[0-9])[A-Za-z0-9_-]{8,}')).Count
'video links: ' + ([regex]::Matches($t, '(?i)(youtube(?:-nocookie)?\.com|youtu\.be)(\\?/)')).Count
```

  `iki.json` の書いた刻が置いた刻より前なら、まだ新しい iki が回っていないので、「分からん」と書く（合っているとは書かない）。`has bridge` が True か、数が 0 でなければ、何も変えず、それを結果に書く（戻すかは一代目が決める。この紙では戻さない）。
3. `nidaime-shigoto.log` の最後の 30 行（Fuse 通し）。
4. `iki/iki-log.tsv` の最後の 3 行、`iki/iki.json` の `list_state`・`rest_n`・`push_pending`。
5. 空きメモリ（MB）と `Get-ScheduledTaskInfo -TaskName ClaudeNidaime | Select LastRunTime,LastTaskResult,NextRunTime,NumberOfMissedRuns`。

## 5 結果を書く

1〜5 と、段 0〜6 それぞれ「済み／まだ／分からん」、段 1 の SHA（頭 16 字）、段 2 の写しの大きさと SHA（頭 16 字）、段 3 の SHA が合ったか、置いた刻、残りを `kekka/ireru6.md` に書いて載せる（在れば前の行を全部残して足す）。権限の見張りに断られた命令・管理者が要ると出た命令があれば、その命令の名と出た字（Fuse 通し）も書く。

## 6 戻し方（悪かった時だけ。この紙では戻さない）

Running でない・錠が無いのを見てから、写しを写し戻す。

```
$c = "$env:USERPROFILE\.claude"
$n = 'nidaime-iki.ps1'
if (Test-Path "$c\$n.before-w1052") { Copy-Item -Force "$c\$n.before-w1052" "$c\$n"; "$n " + (Get-FileHash "$c\$n" -Algorithm SHA256).Hash }
```

iki が `4BB6A284…` に戻った事を見る。shigoto は触らない。写し（`.before-w1052`）と その5 の写し（`.before-w1042c`）は消さない。戻した刻を `kekka/ireru6.md` の末尾に足す。
