# ireru5 結果（二代目）

書いた刻：2026-12-25 02:46

## 段ごと

| 段 | 様子 |
|---|---|
| 0 役と伏せ | 済み（second・02:34:41） |
| 1 今の台本 | 済み。shigoto `E9D4C0E0611B21FC`・iki `C51F88ACAB9314E6`（どちらも合った）。revive `81EC978BC0576D91`（変えていない） |
| 2 写し | 済み。02:34:41 に Ready・錠なしを見た（待ちは要らなかった）。`nidaime-iki.ps1.before-w1042c`（16995 バイト）・`nidaime-shigoto.ps1.before-w1042c`（51183 バイト） |
| 3 二本を置く | 済み。`.new` の SHA は二本とも表と合った（iki `4BB6A284DE5381CA`・shigoto `208A4CC6D3D2BBAD`）。構文も通った。置く直前に Ready・錠なしをもう一度見てから、iki → shigoto の順に置いた。置いた刻：**2026-12-25 02:35:19**。置いた後の SHA も表と同じ |
| 4 置いた後の一回目 | 済み。下に書く |
| 5 結果 | 済み（この紙） |
| 6 戻し方 | しない（この紙では戻さない）。写しは残してある |

権限の見張りに断られた命令・管理者が要ると出た命令は無かった。

## 段 4

置いた後の回：2026-12-25 02:42:42 に始まり、02:44:26 に Ready で終わったのを見た。

### 1 nidaime-shigoto.log の最後の 30 行（Fuse 通し）

```
2026-12-25 02:32:50 gh put iki/iki-log.tsv done (exit 0)
2026-12-25 02:32:51 put iki/iki-log.tsv (37 rows)
2026-12-25 02:42:57 gh list shigoto begin (cut after 120 s)
2026-12-25 02:43:02 gh-split gh list shigoto: dns 240 ms, tcp 2563 ms, spawn 133 ms, whole call 1351 ms
2026-12-25 02:43:02 gh list shigoto done (exit 0)
2026-12-25 02:43:02 gh list kekka begin (cut after 120 s)
2026-12-25 02:43:03 gh list kekka done (exit 0)
2026-12-25 02:43:04 gh sha iki/iki.json begin (cut after 120 s)
2026-12-25 02:43:05 gh sha iki/iki.json done (exit 0)
2026-12-25 02:43:06 put overwrites existing iki/iki.json
2026-12-25 02:43:06 gh put iki/iki.json begin (cut after 120 s)
2026-12-25 02:43:08 gh put iki/iki.json done (exit 0)
2026-12-25 02:43:08 put iki/iki.json
2026-12-25 02:43:08 gh sha iki/iki-log.tsv begin (cut after 120 s)
2026-12-25 02:43:10 gh sha iki/iki-log.tsv done (exit 0)
2026-12-25 02:43:10 put overwrites existing iki/iki-log.tsv
2026-12-25 02:43:10 gh put iki/iki-log.tsv begin (cut after 120 s)
2026-12-25 02:43:12 gh put iki/iki-log.tsv done (exit 0)
2026-12-25 02:43:12 put iki/iki-log.tsv (39 rows)
2026-12-25 02:43:12 free-mem 717MB (line here 540)
2026-12-25 02:43:12 take 0033-kidou-yomu.md
2026-12-25 02:43:12 gh read shigoto/0033-kidou-yomu.md begin (cut after 120 s)
2026-12-25 02:43:14 gh read shigoto/0033-kidou-yomu.md done (exit 0)
2026-12-25 02:43:15 claude wait 1118 s (run-cut at 1380 s, 240 s kept for the put)
2026-12-25 02:44:15 sumi 0033-kidou-yomu.md
2026-12-25 02:44:16 gh sha kekka/0033-kidou-yomu.md begin (cut after 120 s)
2026-12-25 02:44:18 gh sha kekka/0033-kidou-yomu.md done (exit 1)
2026-12-25 02:44:18 gh sha kekka/0033-kidou-yomu.md fell: exit 1, free 722MB, err: gh: Not Found (HTTP 404)
2026-12-25 02:44:18 gh put kekka/0033-kidou-yomu.md begin (cut after 120 s)
2026-12-25 02:44:20 gh put kekka/0033-kidou-yomu.md done (exit 0)
```

### 2 iki/iki-log.tsv の見出しと最後の 6 行・iki.json

```
t	free_mb	loop	paper	claude_n	matsu	ms	stage	free_start	free_min	run_min	outcome	rest_n
2026-12-25T02:22:41+09:00	791	True		2	1	92
2026-12-25T02:32:34+09:00	720	True		2		5484
2026-12-25T02:32:39+09:00	746	True		2	0	87
2026-12-25T02:42:57+09:00	628	True		2		3323	head					0
2026-12-25T02:43:04+09:00	717	True		2	1	98	list					0
2026-12-25T02:44:20+09:00	717						end	606	567	1.7	sumi	0
```

iki.json：list_state = ok・rest_n = 0・push_pending = 0

### 3 nidaime-rest.txt・iki/iki-pending.txt

- nidaime-rest.txt：0
- iki/iki-pending.txt：0

### 4 空きメモリと予定の様子

- 空きメモリ：737 MB（02:44:42）
- LastRunTime 2026-12-25 02:42:42・LastTaskResult 0・NextRunTime 2026-12-25 02:52:52・NumberOfMissedRuns 0

### 5 起こし方

LogonType は Interactive、操作は包み（wscript と .vbs）越しで、引数に nidaime-shigoto.ps1 の名が入っている（引数そのものは写さない）。

## 残り・気づいた事（直していない）

- 置いた後の一回目で、紙 0033-kidou-yomu.md を取って済ませた（claude は約 1 分）。kekka の載せも通った。空きは始め 606 MB・一番少ない時 567 MB だった。頭で線（570）の上だったので、claude の前の線は 540 MB になっている（log の `line here 540`）。
- kekka を新しく載せる時、まだ無いファイルを sha で読んだ 404 が `fell: exit 1 … Not Found` として log に出る。載せは通っているので、新しい名の時の当たり前の 404 が「落ち」の書き方で出ているだけと見る（台本は読んでいない）。
- gh-split：dns 240 ms・tcp 2563 ms・spawn 133 ms・全体 1351 ms。tcp が全体より長い（測り方の違いかは分からない）。
- この窓の守りの外れ：段 4 で回を待つ時、6 分余り待つ命令を一度打った（「一つの命令は 1 分以内」に外れた）。その間に変えた物は無い。その後の見る命令は 1 分以内にした。
