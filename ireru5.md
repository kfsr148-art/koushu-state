# 二代目へ入れる物 その5（枠 1042 の足し 6・7・8・急ぎ）

この紙は、二代目の対話の窓（黒い窓か青い窓）の Claude が、枝 nidaime の根に置かれた `ireru5.md` を読んで、段 0 から順にする。その4 を入れた後に入れる。`shigoto/` には置かない（訳は その3・その4 と同じ）。この窓は、この紙のどの段でも自分の窓・claude・cmd を止めない・閉じない。本人が打つ物は無い。

書いた刻：2026-12-25 00:2x（枠 1042 の足し 6・7・8）、01:2x 直し（裏取りの直し 1a〜6・足し 9）。この紙は二代目のパソコン（machine-role が second）だけの物。

## 守る事

- その4 の「守る事」を全部そのまま守る（一代目の設定・受信箱・橋に触らない／止めた 4 本は止めたまま／許し・門・見張り・鉤・Defender・settings.json・予定の仕事を変えない／再起動しない・黒い窓を閉じない・claude-loop.cmd を直に走らせない／名・鍵・番地を出さない（Fuse を通す）／書くのは枝 nidaime の `kekka/` だけ／写しを取る・消さない／断られた命令はやり直さず書く／一つの命令は 1 分以内）。
- ページファイルなど Windows の設定は変えない。
- するのは下の 0〜6 だけ。

## 0 役の確かめと伏せ

その4 の段 0 と同じ（`second` でなければ何もせず終わる。伏せは その3 の段 0-1 の `Fuse`）。

## 1 今の台本を確かめる（読むだけ）

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'nidaime-shigoto.ps1','nidaime-iki.ps1','revive-claude.ps1') { "$n " + (Get-FileHash "$c\$n" -Algorithm SHA256).Hash }
```

`nidaime-shigoto.ps1` が `E9D4C0E0611B21FC27216E2137BD08D66F54A3C58ECB0FDB211788E1887104A2`、`nidaime-iki.ps1` が `C51F88ACAB9314E6944C29CD368C5D8D41224FEE35105B60DBFA7DF2A599E268`（どちらも その4 で置いた物）でなければ、ここで止める（その4 が済んでいない）。出た値の頭 16 字を `kekka/ireru5.md` に書いて終わる。revive は この紙では変えない（その4 の物のまま）。

## 2 写しを取る

その4 の段 4 の 2 と同じく、ClaudeNidaime が Running でなく、`nidaime-shigoto.lock` が無いのを見る（1 分おき・25 分まで。待ちが弾かれたら置かずに止める）。そうなったら写す（既に在れば上書きしない）：

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'nidaime-shigoto.ps1','nidaime-iki.ps1') {
  $p = Join-Path $c $n
  if ((Test-Path $p) -and -not (Test-Path "$p.before-w1042c")) { Copy-Item $p "$p.before-w1042c" }
}
Get-ChildItem "$c\*.before-w1042c" | Select Name,Length
```

## 3 枝から新しい二本を取って置く

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| nidaime-shigoto.ps1 | `nidaime-shigoto.ps1` | `208A4CC6D3D2BBAD192D3C7306502961A83A7B349E2BF7B79BEE27AF1C830121` |
| nidaime-iki.ps1 | `nidaime-iki.ps1` | `4BB6A284DE5381CAF5F14FD0FD8CA3ECF84DDD4F9674EB48A2F3CBC167C40EA1` |

1. その3 の段 3 の 1 と同じ形で `.new` の名で下ろす（PowerShell の `>` は使わない）。
2. 二本とも SHA256 が表と同じか、構文が通るか（`[scriptblock]::Create`）を見る。一本でも違えば、どちらも置かない（`.new` は残す）。
3. もう一度 段 2 の二つを見てから、iki を先に、shigoto を後に置く（`Move-Item -Force`）。置いた刻を控える。

新しい台本でする事が変わる所（台本の頭の注釈に全部ある）：

- 空きメモリが 600 MB 未満という訳だけでは回を終わらせない。
  - 先に空きを作る：閉じるのは、**窓が一つも無い時の Edge** と、**この台本が前に起こして、その回がもう居ない claude -p とその子**（`nidaime-children.txt` に起きた刻ごと控えてある物）だけ。黒い窓・リモート画面・Defender・McAfee・窓のある物・控えに無い claude には触らない（名の並びでも弾く）。
  - 30 秒おきに 3 回測り直す。570 MB（600 − 30）以上に戻れば全部の紙を取る。戻らなくても 250 MB 以上なら軽い紙（頭の三行に `<!-- karui -->` か `<!-- yomu-dake -->` がある紙）を取る。ほかの紙は重い紙として列に残す（済みの印を付けない）。
  - 250 MB 未満なら、空きを作って測り直すのを 2 巡まで同じ回の中でする。それでも足りない時だけ休む。続けて休んだ回の数は `nidaime-rest.txt` と `iki.json` の `rest_n` に出る。
  - 600・250・30 は `nidaime-shigoto.ps1` の 589〜591 行（`$MEM_GATE_MB`・`$MEM_HARD_MB`・`$MEM_SLACK_MB`）。`~/.claude/nidaime-mem.txt` に一行（例 `gate=500 hard=250 slack=30`）を置けば、台本に触らずに変えられる（この紙では置かない）。
  - 線の前後の揺れには幅を持たせる。回の頭では 570 MB（600 − 30）以上を「線の上」と見る。頭で線の上だった回は、claude の前の線を 540 MB（570 − 30）に下げる。だから「頭 605 → 598」も「頭 575 → 566」も、空き作り・測り直し・軽い紙だけ・休みのどれにもならずに紙を取る。頭で 570 未満だった回は、claude の前も 570 で見る。休む決め（250 MB 未満が 2 巡続く）は変えない。
  - 休んだ回も、生きている印（iki.json・iki-log.tsv）を書き直して枝に載せる（gh だけで claude は使わない）。休んだ数 `rest_n` は休んだ後の数で載る。載らなければ `iki/iki-pending.txt` に数え、次に通った時にまとめて載る。
  - claude の前で 250〜570 MB に下がり（頭で線の上だった回は 250〜540 MB）、選んだ紙が重い時は、休まずに軽い紙だけで選び直す（重い紙は列に残る）。待っている紙が一つも無い回は休みに数えず、`rest_n` を 0 に戻す。
  - 空きを作る時の Edge は、この回と同じセッションの物だけ（予定の仕事が別のセッションで動くと、本人の Edge も窓が無いように見えるため）。居残りの子・孫は「自分の親より後に起きた物」だけを辿り、閉じる直前にもう一度起きた刻を見て、違えば閉じない。
- 一覧（shigoto/・kekka/）の gh が切れても、回を捨てない。同じ回の中で一度やり直し、駄目なら前に取れた一覧の控え（`nidaime-list-shigoto.txt`・`nidaime-list-kekka.txt`）から取る。控えから取る時は、`nidaime-done.txt` にある紙は取らない（二重に回さない）。
- 生きている印（iki）は、一覧が切れた回でも載せる。載せる gh が切れても回は続き、`iki/iki-pending.txt` に通らなかった数を数える。次に通った時、手元の `iki-log.tsv` の行がまとめて載る。`iki.json` の `list_state` に「ok／kept（控えを使った）／failed」が出る。
- `iki-log.tsv` の列が六つ増える（stage・free_start・free_min・run_min・outcome・rest_n）。回の終わりに `end` の行：始めの空き・一番少ない時の空き・掛かった分・済んだか落ちたか（sumi・ochita・timeout・soto・refuse・rest・list-failed・none）。前のファイルの見出しは一度だけ広げる（行は消さない）。
- 回の初めの一つ目の gh は、`gh-split` の行に 名前引き（dns）・つなぎ（tcp）・起動（spawn）・全体 の時間を分けて書く（記録だけ。直しは後）。
- 回の全体の切りは 26 分から **23 分の固定**になった（予定の仕事の上限 PT25M より前に、台本が自分で終わる）。claude の待ちは「20 分」と「23 分 − 経った分 − 4 分」の短い方。残しの 4 分（240 秒）は、kekka を載せる二つの gh（sha の読みと PUT。どちらも 120 秒で切る）の最悪の長さと同じなので、載せの途中で 23 分の切りに当たらない（数秒の余りで当たっても、名は `nidaime-done.txt` に残り、次の回が取り直して out.txt の答えを claude 無しで載せる）。残りが 8 分未満なら紙を取らず、`nidaime-done.txt` にも付けずに終える（end 行の outcome は `no-time`）。
- 紙を取る前に、`nidaime-children.txt` にある前の回の居残りの claude -p（起こした回がもう居ない物）を、空きメモリに関わらず先に閉じる。
- 23 分の切り（run-cut）で終わった回も、`iki-log.tsv` に 13 列の `end` 行（outcome `run-cut`）が残る。起動の刻の読み（CIM）が切れた回も `end` 行（outcome `cim-cut`）が残る。切りの仕組みは新しい名 `iki/NidaimeCut2.dll` に一度だけ作られる（その4 の `iki/NidaimeCut.dll` は使わなくなるが消さない）。

## 4 置いた後の一回目を読んで返す

置いた刻より後の ClaudeNidaime の回が終わるのを待つ（その3 の段 5 の 1 と同じ形・25 分まで）。その後、次を Fuse を通して読む。

1. `nidaime-shigoto.log` の最後の 30 行。
2. `iki/iki-log.tsv` の見出しと最後の 6 行、`iki/iki.json` の `list_state`・`rest_n`・`push_pending`。
3. `nidaime-rest.txt`・`iki/iki-pending.txt` の中身（数）。
4. 空きメモリ（MB）と `Get-ScheduledTaskInfo -TaskName ClaudeNidaime | Select LastRunTime,LastTaskResult,NextRunTime,NumberOfMissedRuns`。
5. ClaudeNidaime の起こし方（読むだけ・何も変えない）：`$t = Get-ScheduledTask -TaskName ClaudeNidaime; $t.Principal.LogonType; $t.Actions | Select Execute,Arguments`。結果に一行で「LogonType は ○○、操作は powershell を直に起こす／包み（wscript と run-hidden.vbs など）越し」と書く（道の中の名は Fuse を通す）。

## 5 結果を書く

1〜4 と、段 0〜6 それぞれ「済み／まだ／分からん」、段 3 の SHA が合ったか、置いた刻、残りを `kekka/ireru5.md` に書いて載せる（在れば前の行を全部残して足す）。

## 6 戻し方（悪かった時だけ。この紙では戻さない）

Running でない・錠が無いのを見てから、写しを写し戻す。

```
$c = "$env:USERPROFILE\.claude"
foreach ($n in 'nidaime-shigoto.ps1','nidaime-iki.ps1') { if (Test-Path "$c\$n.before-w1042c") { Copy-Item -Force "$c\$n.before-w1042c" "$c\$n"; "$n " + (Get-FileHash "$c\$n" -Algorithm SHA256).Hash } }
```

shigoto が `E9D4C0E0…` に戻った事を見る。新しく出来たファイル（`nidaime-children.txt`・`nidaime-rest.txt`・`nidaime-list-*.txt`・`iki/iki-pending.txt`・`iki/NidaimeCut2.dll`）は消さない（前の台本は読まない）。戻した刻を `kekka/ireru5.md` の末尾に足す。
