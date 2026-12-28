# ireru12 の結果（二代目・枠 1151）

書いた刻：2026-12-28 19:45

- 段 0 済み：役は second（role.ps1 在り）。
- 段 1 済み：nidaime-shigoto.ps1 の SHA 頭 16 字 CB9A4C2E4EC0FD75（合う）・PowerShell 5.1.19041.6456・Limit は Windows の書き方で PT1H15M（= PT75M・75 分。その11 と同じで変えていない）。
- 段 2 済み：19:40:06 に Running でない・錠無し・枠の錠の手順で生きている物無し。写し nidaime-shigoto.ps1.before-w1151 は 102099 バイト、SHA 頭 16 字 CB9A4C2E4EC0FD75。
- 段 3 済み：.new の SHA 頭 16 字 39FA102BB6287208（表と同じ）・構文 ok・ASCII だけ。前の台本と比べ、違いは抜けた 5 行（'koushu-handan'・'panel[-A-Za-z0-9_]*\.(html|js|css)'・'parts[/\\]panel'・(J '\u672c\u4f53')・(J '\u30d1\u30cd\u30eb')）だけ（1492 行 → 1487 行、足された行は無し）。置いた刻 2026-12-28 19:40:07、置いた後の SHA 頭 16 字 39FA102BB6287208。
- 段 4 しない（紙のとおり）：予定の仕事は一つも変えていない。Limit PT1H15M（= 75 分）。
- 段 5 済み：Limit PT1H15M・台本 39FA102BB6287208…。koushu-handan False・u672c False・u30d1 False・push True・u679d True。置いた後の回 19:41:41 が終わり LastTaskResult 0、NextRunTime 19:44:44。その回は紙を一枚（0306-ss7-ni-ichimawari.md）回し、働き手 1 が 1.55 分で sumi（exit 0）、kekka へ載せた。kekka を載せる前の `gh sha … Not Found (HTTP 404)` は、まだ無い紙を見る時の形で、続く put は exit 0。nidaime-shigoto.log の最後の 40 行（Fuse 通し）：

    2026-12-28 19:41:29 gh list kekka done (exit 0)
    2026-12-28 19:41:30 gh sha iki/iki.json begin (cut after 240 s)
    2026-12-28 19:41:31 gh sha iki/iki.json done (exit 0)
    2026-12-28 19:41:31 put overwrites existing iki/iki.json
    2026-12-28 19:41:31 gh put iki/iki.json begin (cut after 240 s)
    2026-12-28 19:41:32 gh put iki/iki.json done (exit 0)
    2026-12-28 19:41:32 put iki/iki.json
    2026-12-28 19:41:32 gh sha iki/iki-log.tsv begin (cut after 240 s)
    2026-12-28 19:41:33 gh sha iki/iki-log.tsv done (exit 0)
    2026-12-28 19:41:33 put overwrites existing iki/iki-log.tsv
    2026-12-28 19:41:33 gh put iki/iki-log.tsv begin (cut after 240 s)
    2026-12-28 19:41:35 gh put iki/iki-log.tsv done (exit 0)
    2026-12-28 19:41:35 put iki/iki-log.tsv (500 rows)
    2026-12-28 19:41:35 pool: 1 paper(s) waiting, up to 4 at once (max 4, slot 1000 MB)
    2026-12-28 19:41:36 pool: worker 1 started (pid 11212, 1 running, free 8287 MB, 1 waiting)
    2026-12-28 19:41:37 [s1] free-mem 8190MB (line here 540)
    2026-12-28 19:41:37 [s1] take 0306-ss7-ni-ichimawari.md
    2026-12-28 19:41:37 [s1] gh read shigoto/0306-ss7-ni-ichimawari.md begin (cut after 240 s)
    2026-12-28 19:41:38 [s1] gh-split gh read shigoto/0306-ss7-ni-ichimawari.md: dns 19 ms, tcp 23 ms, spawn 57 ms, whole call 657 ms
    2026-12-28 19:41:38 [s1] gh read shigoto/0306-ss7-ni-ichimawari.md done (exit 0)
    2026-12-28 19:43:07 [s1] sumi 0306-ss7-ni-ichimawari.md
    2026-12-28 19:43:07 [s1] gh sha kekka/0306-ss7-ni-ichimawari.md begin (cut after 240 s)
    2026-12-28 19:43:08 [s1] gh sha kekka/0306-ss7-ni-ichimawari.md done (exit 1)
    2026-12-28 19:43:08 [s1] gh sha kekka/0306-ss7-ni-ichimawari.md fell: exit 1, free 8146MB, err: gh: Not Found (HTTP 404)
    2026-12-28 19:43:08 [s1] gh put kekka/0306-ss7-ni-ichimawari.md begin (cut after 240 s)
    2026-12-28 19:43:10 [s1] gh put kekka/0306-ss7-ni-ichimawari.md done (exit 0)
    2026-12-28 19:43:12 pool: worker 1 ended: sumi 0306-ss7-ni-ichimawari.md (1.55 min, exit 0)
    2026-12-28 19:43:13 pool: done, 1 worker(s), 1 good, 0 bad, next run 4 at once (same)
    2026-12-28 19:43:13 gh sha iki/iki.json begin (cut after 240 s)
    2026-12-28 19:43:13 gh sha iki/iki.json done (exit 0)
    2026-12-28 19:43:13 put overwrites existing iki/iki.json
    2026-12-28 19:43:13 gh put iki/iki.json begin (cut after 240 s)
    2026-12-28 19:43:15 gh put iki/iki.json done (exit 0)
    2026-12-28 19:43:15 put iki/iki.json
    2026-12-28 19:43:15 gh sha iki/iki-log.tsv begin (cut after 240 s)
    2026-12-28 19:43:15 gh sha iki/iki-log.tsv done (exit 0)
    2026-12-28 19:43:15 put overwrites existing iki/iki-log.tsv
    2026-12-28 19:43:15 gh put iki/iki-log.tsv begin (cut after 240 s)
    2026-12-28 19:43:17 gh put iki/iki-log.tsv done (exit 0)
    2026-12-28 19:43:17 put iki/iki-log.tsv (500 rows)

- 段 6 しない：戻す条件に当たらなかった。
- 権限の見張りに断られた命令・管理者が要ると出た命令は無い。