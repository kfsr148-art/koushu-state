# ireru4 結果（二代目）

書いた刻：2026-12-25 00:26

## 段ごと

| 段 | 様子 |
|---|---|
| 0 役と伏せ | 済み（second・00:19:31）。Fuse は その3 の 0-1 の形をそのまま使った |
| 1 夜の訳を読む | 済み。`kekka/ireru4-1-yoru.md`。予定の仕事の記録は切ってあって読めない |
| 2 メモリの上から 12 | 済み。`kekka/ireru4-2-mem.md`（00:20:33・空き 635 MB） |
| 3 予定の仕事の並べ | 済み。`kekka/ireru4-3-yotei.md`。★は 4 本（JamWatch・WatchNotify・WindowUnstick・Mimawari-w953）。どれも止めていない |
| 4 三本を置く | 済み。下に書く |
| 5 置いた後を読む | 済み。下に書く |
| 6 戻し方 | しない（この紙では戻さない）。写しは残してある |

権限の見張りに断られた命令・管理者が要ると出た命令は無かった。

## 段 4

- 置く前の空きメモリ：604 MB（00:21:25）。300 MB 以上なので置いた
- 置く前の SHA256（頭 16 字）：
  - nidaime-shigoto.ps1 `649973C820FAED03`（合った）
  - revive-claude.ps1 `64748F480CF5F61B`
  - nidaime-iki.ps1 `EFAA20EB4173963E`
- ClaudeNidaime：00:21:25 と 00:21:49 と置く直前に、Ready・錠なしを見た（待ちは要らなかった）
- 写し（`.before-w1042b`）：revive-claude.ps1（17181 バイト）・nidaime-shigoto.ps1（43527 バイト）・nidaime-iki.ps1（12873 バイト）
- `.new` の SHA256：三本とも表と合った。構文も三本とも通った
- 置いた順：iki → shigoto → revive。置いた刻：**2026-12-25 00:22:07**
- 置いた後の SHA256 も表と同じ（`C51F88ACAB9314E6`・`E9D4C0E0611B21FC`・`81EC978BC0576D91`）

## 段 5

### 1 revive（置いてから 3 分の 00:25）

revive.log の最後の 10 行（Fuse 通し）：

```
2026-12-24 21:22:26  dead    対話の claude が0本
2026-12-24 21:22:21  dead    対話の claude が0本
2026-12-24 21:26:10  loopok  claude-loop の窓が生きているので起こさない（cmd 19444）
2026-12-24 21:26:10  loopok  claude-loop の窓が生きているので起こさない（cmd 19444）
2026-12-24 21:26:10  loopok  claude-loop の窓が生きているので起こさない（cmd 19444）
2026-12-24 21:26:10  close   打ち止めの輪の窓を閉じた（cmd 19444）
2026-12-24 21:26:16  waking  起こしにかかる（0本が4分・入ってから5秒）
2026-12-24 21:26:10  revive  起こし直した（今日7回目・0本が4分続いた・落ちを見た刻 21:22:21）
2026-12-24 21:26:31  dead    対話の claude が0本
2026-12-24 21:28:29  alive   戻っていた（落ちを見た刻 2026-12-24 21:26:31）
```

（置いた後に新しい行は無い。落ちを見ていないので、行が無いのは作りの通りと見る。）

revive-tick.txt：

```
2026-12-25 00:24:29 stage end talk 2421 ms
```

### 2 置いた後の ClaudeNidaime の回

00:22:22 に始まり（置いた 15 秒後）、00:25 に見た時は Ready・結果 0 で終わっていた。

nidaime-shigoto.log の最後の 20 行（Fuse 通し）：

```
2026-12-25 00:13:56 gh put kekka/0024-orca-shirabe.md begin (cut after 120 s)
2026-12-25 00:13:57 gh put kekka/0024-orca-shirabe.md done (exit 0)
2026-12-25 00:22:41 gh list shigoto begin (cut after 120 s)
2026-12-25 00:22:42 gh list shigoto done (exit 0)
2026-12-25 00:22:43 gh list kekka begin (cut after 120 s)
2026-12-25 00:22:44 gh list kekka done (exit 0)
2026-12-25 00:22:44 gh sha iki/iki.json begin (cut after 120 s)
2026-12-25 00:22:45 gh sha iki/iki.json done (exit 0)
2026-12-25 00:22:45 put overwrites existing iki/iki.json
2026-12-25 00:22:45 gh put iki/iki.json begin (cut after 120 s)
2026-12-25 00:22:47 gh put iki/iki.json done (exit 0)
2026-12-25 00:22:47 put iki/iki.json
2026-12-25 00:22:48 gh sha iki/iki-log.tsv begin (cut after 120 s)
2026-12-25 00:22:49 gh sha iki/iki-log.tsv done (exit 0)
2026-12-25 00:22:49 put overwrites existing iki/iki-log.tsv
2026-12-25 00:22:49 gh put iki/iki-log.tsv begin (cut after 120 s)
2026-12-25 00:22:51 gh put iki/iki-log.tsv done (exit 0)
2026-12-25 00:22:51 put iki/iki-log.tsv (14 rows)
2026-12-25 00:22:51 free-mem 598MB
2026-12-25 00:22:51 low-mem 598MB skip
```

iki/iki-omosa.tsv の最後の 6 行（ファイルは見出しと 3 行だけ）：

```
at	t	stage	free_mb	gap_s	late_s	run_wall_s	run_sw_s	pid
1798125760	2026-12-25T00:22:40+09:00	head	605					12264
1798125764	2026-12-25T00:22:44+09:00	list	639	4				12264
1798125771	2026-12-25T00:22:51+09:00	end	598			24	24	12264
```

iki/iki-err.txt：無い。

### 3 空きメモリと予定の様子

- 空きメモリ：581 MB（00:25:38）
- LastRunTime 2026-12-25 00:22:22・LastTaskResult 0・NextRunTime 2026-12-25 00:32:32・NumberOfMissedRuns 0

## 残り・気づいた事（直していない）

- この回の頭の空きは 605 MB で、600 MB の線をわずかに越えていたので、頭では飛ばさなかった。gh の一覧と生きている印を載せた後、終わりの所で 598 MB になって `low-mem 598MB skip` で紙は取らなかった。空きは 600 MB の線のすぐ上と下を行き来している。
- 回の始まり（00:22:22）から log の初めの行（00:22:40）までは 18 秒。部品を作る初めの回の分かは分からない。
- 置く前の回（00:13）に、前の台本が `kekka/0024-orca-shirabe.md` を載せている（紙を取った回が一回あった）。
- 新しい revive の `cap`・`revive-cap.txt`・15 分の落としなどは、置いた後に起きる場面が無かったので、確かめていない。
- 段 1：19:40〜21:22 に起こし役が「0 本」を一度も書いていない訳は、予定の仕事の記録が切ってあるので分からない。20:39 の explorer の止まりと、20:42〜20:44 の Kernel-Power 109・172・521 が出ている。
