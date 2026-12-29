# kekka 1781-saiki-uwagaki.md

2026-12-29 15:11 / machine: second

済み

再起動の台本は上書きされていません。三つとも今も在るのを見ました。読んだだけで、何も変えていません。commit・push はなく、版も上がっていません。

## 1. 台本の今の中身（`~/.claude/nidaime-jibun-saiki.ps1`）
- **再起動の命令が `/g`：在ります。**
  - 94行目：`$sdA = @('/g', '/t', '60')`
  - 96行目の後の本番の呼び出し：`& shutdown.exe @sdA /c "nidaime-jibun-saiki: Claude Code stopped 30 min"`
  - 15行目の説明：`Stopped -> shutdown.exe /g /t 60 ... (w1774: /g = restart and sign in again by itself)`
- **仕事を「待ち」か「手に取った紙」だけで数える（1774 の直し）：在ります。**
  - 63行目（待ち）：`if ($null -ne $ij.matsu -and [int]$ij.matsu -gt 0) { $work += ('matsu ' + [int]$ij.matsu) }`。iki.json が書かれて60分以内の時だけ数えます（57行目）。
  - 77行目（手に取った紙）：`if ($handN) { $work += ('paper in hand ' + $handN) }`。`nidaime-run\*.md.txt` に書かれた pid のプロセスが、同じ起動時刻で生きている時だけ数えます。
  - 錠（lock）はもう数えていません。説明の行に `Locks are not looked at.` と書かれています。

## 2. 最後に書かれた刻と、backup-w1774 との違い
- 今の台本は 2026/12/29 12:04:19 に最後に書かれました（6756 バイト）。backup-w1774 は 2026/12/28 10:33:52 です（5966 バイト）。
- 違いの行（`<=` は backup にだけある行、`=>` は今の台本にだけある行）：
  - `<= OR nidaime-shigoto.lock / nidaime-slot-*.lock holds a pid that is alive`
    `=> OR a paper is in hand: nidaime-run\<name>.md.txt ("pid|start ticks") whose process is alive with the same start time (w1774)`
  - `=> w1774: a live nidaime-shigoto.lock / nidaime-slot-*.lock alone is NOT work ... restarted the PC at 03:39 with nothing to do.`
  - `<= shutdown.exe /r /t 60 and one row.`
    `=> shutdown.exe /g /t 60 and one row (w1774: /g = restart and sign in again by itself).`
  - 錠を数える塊（`$lk` / `$liveN` / `live lock`）が無くなりました。代わりに、手に取った紙を数える塊（`$handN` / `$rd = Join-Path $Root 'nidaime-run'` / 起動時刻の突き合わせ / `paper in hand`）が入っています。
  - `<= if ($Karauchi) { Write-Row 'karauchi-saiki' $why; exit 0 }`
    `=> $sdA = @('/g','/t','60')` と `if ($Karauchi) { Write-Row 'karauchi-saiki' ($why + ', would run shutdown.exe ' + ($sdA -join ' ')); exit 0 }`
  - `<= & shutdown.exe /r /t 60 /c ...`
    `=> & shutdown.exe @sdA /c ...`
- 違いはすべて 1774 の直しの中身で、昼の錠に戻された所はありません。

## 3. 毎分の予定 ClaudeNidaimeJibunSaiki
- 有効です（State: Ready）。1分ごとに動き（PT1M）、`run-hidden.vbs` 経由で `nidaime-jibun-saiki.ps1` を動かしています。
- 最後に動いたのは 15:11:11 で、結果は 0 です。次は 15:12:12 です。
- 予定表の履歴には 13:40 の後の行がありませんでした。そこで台本の記録で確かめました。記録の `nidaime-jibun-saiki.log` は、結果が変わった時だけ行を足します。13:40 の後にも行が続いています：13:42 ugoite-iru、14:06 shigoto-nashi、14:09 ugoite-iru、14:15 shigoto-nashi、14:45 ugoite-iru、15:00 shigoto-nashi、15:06 ugoite-iru。
- 毎回書き換わる `nidaime-jibun-saiki-last.txt` は 15:12:04 に書かれていて、今も毎分動いています。
- 記録の中で、待ちは `matsu N`、手に取った紙は `paper in hand N` として出ています。1774 の数え方で動いている証です。

## 関門
読むだけの紙なので、node --check・split-build check・serifu-extract --check・pre-commit・push-mine.ps1 は、どれも動かしていません。

MARK: OWARI
