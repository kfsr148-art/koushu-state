# ireru3 結果（二代目）

書いた刻：2026-12-24 22:59

## 段ごと

| 段 | 様子 |
|---|---|
| 0 役の確かめ | 済み（second）。戻りの一回目は `kekka/ireru3-0-modori.md` に 22:45 に載せた |
| 1 今の台本 | 済み。nidaime-shigoto.ps1 = `DAADBF1574450A5F`（合った）。nidaime-iki.ps1 は無かった |
| 2 写し | 済み。22:47:25 は Running・錠あり → 22:48:41 に Ready・錠なしを見て写した。写しは `nidaime-shigoto.ps1.before-w1039`（17712 バイト）だけ（iki は無かったので写し無し） |
| 3 二本を置く | 済み。`.new` の SHA は二本とも表と合った（iki `EFAA20EB4173963E`・shigoto `649973C820FAED03`）。構文も二本とも通った。Ready・錠なしをもう一度見てから iki → shigoto の順に置いた。置いた刻：2026-12-24 22:49:25。置いた後の SHA も表と同じ |
| 4 予定の形 | 済み（読むだけ）。下に値 |
| 5 置いた後の一回目 | 済み。下に値 |
| 6 戻し方 | しない（この紙では戻さない）。写しは残してある |

## 段 4 の値

- State：Ready
- DisallowStartIfOnBatteries False・StopIfGoingOnBatteries False・WakeToRun False・MultipleInstances IgnoreNew・ExecutionTimeLimit PT25M
- 繰り返し：PT10M
- 目当てと全部同じ。Actions の引数に `~/.claude/nidaime-shigoto.ps1` が入っている（引数そのものは写さない）

## 段 5

### 1 待ち

置いた後の回：LastRunTime 2026-12-24 22:52:52 に始まり、22:57:59 に Ready で終わったのを見た。

### 2 log の最後の 20 行（Fuse 通し）

```
2026-12-24 21:52:58 list-failed shigoto
2026-12-24 22:05:36 list-failed shigoto
2026-12-24 22:13:46 list-failed shigoto
2026-12-24 22:47:54 low-mem 422MB skip
2026-12-24 22:56:24 gh list shigoto begin (cut after 120 s)
2026-12-24 22:56:30 gh list shigoto done (exit 0)
2026-12-24 22:56:30 gh list kekka begin (cut after 120 s)
2026-12-24 22:56:33 gh list kekka done (exit 0)
2026-12-24 22:56:34 gh sha iki/iki.json begin (cut after 120 s)
2026-12-24 22:56:35 gh sha iki/iki.json done (exit 1)
2026-12-24 22:56:35 gh put iki/iki.json begin (cut after 120 s)
2026-12-24 22:56:38 gh put iki/iki.json done (exit 0)
2026-12-24 22:56:38 put iki/iki.json
2026-12-24 22:56:38 gh sha iki/iki-log.tsv begin (cut after 120 s)
2026-12-24 22:56:40 gh sha iki/iki-log.tsv done (exit 1)
2026-12-24 22:56:40 gh put iki/iki-log.tsv begin (cut after 120 s)
2026-12-24 22:56:42 gh put iki/iki-log.tsv done (exit 0)
2026-12-24 22:56:42 put iki/iki-log.tsv (2 rows)
2026-12-24 22:56:42 free-mem 495MB
2026-12-24 22:56:42 low-mem 495MB skip
```

### 3 空きメモリ

405 MB（22:58）。戻りの時（22:45）は 194 MB。

### 4 生きている印

- `~/.claude/iki/iki.json`：在る。最後に書かれた刻 2026-12-24 22:56:33
- `~/.claude/iki/iki-err.txt`：無い
- log に `put iki/iki.json` の行：在る（22:56:38）。`iki/iki-log.tsv` も 2 行で載った
- sha の `exit 1` は二本とも枝にまだ無かった時の物と見る（確かめてはいない）

### 5 予定の様子

LastRunTime 2026-12-24 22:52:52・LastTaskResult 0・NextRunTime 2026-12-24 23:02:02・NumberOfMissedRuns 0

## 気づいた事（直していない）

- 紙を取らないのは、今は空きメモリが少ないから。22:47（前の台本）と 22:56（新しい台本）の回はどちらも `low-mem … skip` で、紙を見ずに飛ばしている。メモリ全体は約 3970 MB で、空きは 194〜507 MB を行き来している。21:42〜22:13 は `list-failed shigoto` が 4 回続いていた。
- 新しい回は 22:52:52 に始まったが、log の初めの行は 22:56:24。間の約 3.5 分は log に何も無い（紙の言う IkiPar.dll を初めて作る間か、空きメモリが少ないせいかは分からない）。
- 枝に載る `iki/iki.json` の `rc` に、Remote Control の窓の名とブリッジの session の名が出ている。紙の「名を出さない」の決まりに当たるかもしれないので、見ておいてほしい（値はここに写さない）。
- 段 2 で待ったのは 22:47〜22:48 の 1 回だけ。
