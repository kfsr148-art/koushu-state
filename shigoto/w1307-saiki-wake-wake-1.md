# 紙 w1307-saiki-wake の分け 1：夜中の再起動3回の訳を調べる（枠 1307・する事1）

- 元の紙：kfsr148-art/koushu-state 枝 nidaime の shigoto/w1307-saiki-wake.md（見・本人の言葉・守る事はそちらを読む）
- 本人の言葉（1-2 10:17・声）：「ニンニクで。」

## する事
1. `~/.claude/job-stack.json` が在る台（一代目）の `~/.claude/jibun-saiki.log`・`~/.claude/jibun-saiki-done.txt` と Windows の記録（System ログの 1074・41・6008）で、1-2 の 2:03・2:52・3:38 の再起動を、誰が（どの台本・どの予定表・どの出来事）どの訳で掛けたかを一回ずつ調べる。
2. 0:50 の再起動（仕事が終わって30分の正しい一回か）も並べて見る。
3. 訳は三つそれぞれ一行で、元（ログの行・記録の刻と番号）付きで返す。元の紙の「する事2」（直し）はこの紙の後の紙（分け 2）がする。調べた訳を `~/.claude/w1307/shirabe-kekka.md` に書いて、分け 2 が読めるようにする。

## 触る物
- 読むだけ：jibun-saiki.log・jibun-saiki-done.txt・w1257-saiki の台本・Windows のイベントログ（Get-WinEvent -FilterHashtable @{LogName='System';Id=1074,41,6008}）。
- 書く：`~/.claude/w1307/shirabe-kekka.md` だけ。

## 守る事
- 読むだけ。再起動を掛けない。settings・hook・許し・門・署名・stable タグに触らない。ファイルを消さない。30分止まったら再起動する決めは変えない。git の書き込みをしない。
