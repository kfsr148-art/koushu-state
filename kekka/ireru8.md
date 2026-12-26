# ireru8 の結果（二代目・2026-12-26 19:31〜20:01）

| 段 | 様子 |
|---|---|
| 0 役 | 済み（second・role.ps1 在る） |
| 1 確かめ | 済み：shigoto `4F432A62B8A58C15`（gh の切り 240 秒の物）、iki `4BB6A284DE5381CA`、revive `81EC978BC0576D91` → 表の一行目（段 2・段 3・段 4〜）。PowerShell 5.1.19041.6456。メモリ全体 12162 MB・空き 6882 MB |
| 2 その6 | 済み：19:35:18 に iki `A3BCEC84…` を置いた。結果は kekka/ireru6.md |
| 3 その7 | 済み：19:40:16 に iki `4DB2DE40…`・revive `6ED701C1…` を置いた。戻さず。結果は kekka/ireru7.md |
| 4 写し | 済み：`nidaime-shigoto.ps1.before-w1111` 74017 バイト `4F432A62B8A58C15` |
| 5 置く | 済み：`.new` 102084 バイト・SHA が表と合った・構文 ok。一度 `not now`（回が走っていた）の後、2026-12-26 19:46:35 に置いた。置いた後 `B10C78E4E66FD6FF`（合う） |
| 6 一回目 | 済み（下） |
| 7 二回目 | 済み（下） |
| 8 結果 | 済み（この紙） |
| 9 戻す | しない（三つの訳のどれにも当たらない） |
| 10 再起動の仕事 | 済み（下） |

## 段 6：置いた後の一回目（ClaudeNidaime 19:47 の回・Fuse 通し）

- `pool: 12 paper(s) waiting, up to 2 at once (max 4, slot 1000 MB)`（19:47:37）
- 働き手を 12 本立て、同時は 2 本まで。`[s1]`・`[s2]` の take 12 枚・sumi 12 枚（0964〜0975）。どれも 1.16〜2.53 分・exit 0
- `pool: listed again, 0 waiting`（19:57:47）
- `pool: done, 12 worker(s), 12 good, 0 bad, next run 3 at once (up: papers waited with all 2 busy, free min 6361, median 1.45 min)`（19:58:18）
- heiretsu: n=3。heiretsu.tsv：`2026-12-26T19:58:18 2→3 launched 12 max_at_once 2 good 12 bad 0 free_min 6361 median 1.45 pool_s 641`
- slot 1：sumi|0975…|1.45|6456、slot 2：sumi|0974…|1.16|6404
- take の名の二度出：無し。retake 0・claim lost 0。marks left 0
- 落ちの行は、新しい kekka の名の `gh sha … Not Found (HTTP 404)`（載せる前の在るかの確かめ・在ってよい）だけ。時間切れ・回の切り・休み・409 は無し
- 空き 6789 MB。LastTaskResult 0

## 段 7：二回目（ClaudeNidaime 19:59 の回）

- iki.json・iki-log.tsv を載せた後 `pool: no paper waiting`（19:59:36）。紙が無く、働き手は立たなかった
- LastTaskResult 0、NextRunTime 20:02:02、NumberOfMissedRuns 0、marks left 0
- 二回とも 0。同じ紙の名が take に二度出ていない

## 段 10：ClaudeNidaimeReboot（枠 1116）

- 同じ名の仕事は無かった。`nidaime-reboot.ps1` も無かった
- 台本の SHA `41299AC0E9D4252F`（表と合う）・構文 ok・2954 バイト。中身を全部読んだ（03:25〜05:15 の外は落とさない・その日一度・Running／60 分より新しい錠で見送り・`shutdown /r /t 60`）。置いた
- 仕事：State **Disabled**、引き金 毎日 03:30 から PT30M おきに PT1H30M、LogonType Interactive / RunLevel Limited、IgnoreNew・StartWhenAvailable・電池でも止めない、包みは run-hidden.vbs 越し
- 有効にするのは本人（自動のサインインを整えた後）。この窓は有効にしていない・走らせていない

## 覚え

- この窓で同じ日 17:06 に ClaudeNidaime の繰り返しを本人の言いつけで PT10M → PT3M に変えた（ほかの設定はそのまま）。段 7 の「10 分後」は 3 分後になった。段 10 の後も PT3M・Ready のまま
- 段 10 の後に ireru8.md を読み直した：段 11 から先は無かった（枝の最後の手は 106ed086d のまま）

断られた命令・管理者が要ると出た命令：無し。

## 段 11〜14（枠 1113・ireru8-tsuika.md・書いた刻 2026-12-26 21:37）

| 段 | 結果 |
|---|---|
| 0 役 | `second`（role.ps1 を点で読んで確かめた） |
| 11 iki | 済み：写し `nidaime-iki.ps1.before-w1113` `4DB2DE40931812CB`（合う）。`.new` 28585 バイト・SHA が表と合った・構文 ok・前の行は一行も消えず足すだけ。21:30:07〜21:32:12 は回が走っていて三度見送り、21:33:14 に置いた。置いた後 `F87DCB0F8F9DAB92`（合う） |
| 12 合図の受け手 | 止めた：`aizu-kagi-ni.txt` も `aizu-saki.txt` も無い（形の確かめ以前に在らず）。台本は置かず・`.new` も取らず・仕事 ClaudeNidaimeAizuUke は作っていない。この窓では鍵も話題の名も作っていない |
| 13 置いた後 | 済み（下） |
| 14 再起動の台本 | 済み：写し `nidaime-reboot.ps1.before-w1113g` `41299AC0E9D4252F`（合う）。`.new` の SHA が表と合った・構文 ok・違いは `/r`→`/g` の三行だけ。21:36:23 に置いた。置いた後 `1FA98F69F3615BDC`（合う）・`shutdown.exe /g /t 60` は 40 行目・ClaudeNidaimeReboot は **Disabled** のまま（触っていない）。台本は走らせていない・試しの再起動もしていない |

## 段 13：段 11 の後の iki.json（ClaudeNidaime 21:35 の回・Fuse 通し）

- 置いた後に一覧を読んだ回：`t` 2026-12-26T21:35:31+09:00・matsu 0
- `win_busy=True`・`win_at=1798288482`（読んだ刻 1798288553 の 71 秒前。20 分より新しいので固まりではない）
- `floor={"floor":4,"run":4,"m":0}`
- null_why：三つとも空（どれも値が出た）
- `iki-err.txt`：無い
- `aizu-uke.log`：無い（段 12 で止めたため）
- ClaudeNidaimeAizuUke：無い（段 12 で止めたため）

断られた命令・管理者が要ると出た命令：無し（段 11〜14）。
