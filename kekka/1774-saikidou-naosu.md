# kekka 1774-saikidou-naosu.md

2026-12-29 12:02 / machine: second

済み

# 1774 再起動の後に自動でサインインさせる直し

台本は直しました。これからの自分での再起動は `/g` になり、紙を見に行くだけの回で再起動することもなくなります。本物の再起動はさせていません。

## 3 の訳（03:39 に「止まり」と見た訳）
- `nidaime-jibun-saiki.log` の 03:39:04 の行は `saiki	live lock 1, still 31 min` でした。`matsu` は無く、効いていたのは lock だけです。
- 同じ時の `nidaime-shigoto.log` では、03:38:31 に始まった回が `gh list shigoto` / `kekka` と `iki.json` の put だけをして、03:39:27 に `pool: no paper waiting` で終わっています。これは紙を見に行くだけの回で、約 3 分ごとに 1 分ほど `nidaime-shigoto.lock` を握ります。
- 古い台本は、生きている pid の入った `nidaime-shigoto.lock` / `nidaime-slot-*.lock` があれば「仕事が残っている」と数えていました。そのため 03:07 からの手が空いた 31 分を「止まり」と取り違えました。記録でも 03:10〜03:37 は `ugoite-iru(live lock 1)` と `shigoto-nashi` が交互に出ています。
- 見込みどおり、紙を見に行くだけの回の lock を「仕事の最中」と数えていたのが訳です。

## 変えたこと（`~/.claude/nidaime-jibun-saiki.ps1` だけ）
1. 写し：`nidaime-jibun-saiki.ps1.backup-w1774` を作りました（元と同じ字であることを cmp と sha256 で確かめました）。
2. 90 行目（今は 98 行目）
   - 前：`& shutdown.exe /r /t 60 /c "nidaime-jibun-saiki: Claude Code stopped 30 min" | Out-Null`
   - 後：`& shutdown.exe @sdA /c "nidaime-jibun-saiki: Claude Code stopped 30 min" | Out-Null`
   - `$sdA = @('/g', '/t', '60')` を一つ置き、本物の呼び出しと空打ちの行で同じものを使います。待ちの 60 秒とコメントはそのままです。
   - 空打ちの行に `would run shutdown.exe /g /t 60` と出すようにしました。5 を記録の字で見るためで、紙の言葉より一つ多い手です。
3. 11 行目（今は 15 行目）の説明
   - 前：`shutdown.exe /r /t 60 and one row.`
   - 後：`shutdown.exe /g /t 60 and one row (w1774: /g = restart and sign in again by itself).`
4. 「仕事が残っている」の数え方（62〜71 行目 → 66〜77 行目）
   - 前：生きている pid の入った lock を `live lock N` と数えていました。
   - 後：lock は見ません。仕事と数えるのは次の二つだけです。
     - 待ちが 1 以上（`matsu`、今まで通り）
     - 手に取った紙がある：`nidaime-run\<名>.md.txt`（`pid|始まりの時`）の pid が生きていて、始まりの時も同じもの（`paper in hand N`）。読み方は `nidaime-shigoto.ps1` の `Test-LiveMark` と同じです。
   - 7 行目の説明も、そう読めるように書き直しました。
- パスワードを置く形（AutoAdminLogon）は使っていません。ほかの台本・予定・設定・hooks には触れていません。

## 4・5 確かめ
- 構文の誤りは 0 です（PowerShell の Parser.ParseFile）。
- BOM 無し・LF・ASCII だけで、前と同じです（CR 0 行、ASCII でない字 0）。
- 空打ちは、捨ててよい仮の Root で `-Karauchi` を付けて回しました。本物の記録と印には触れていません。

| 場合 | 新しい台本 | 古い台本 |
|---|---|---|
| ① 手が空いて 31 分（生きた lock 2 つ、待ち 0） | `shigoto-nashi no work, still 31 min` → **出ない** | `karauchi-saiki live lock 2`（03:39 と同じ取り違え） |
| ② 紙の途中で 31 分 | `karauchi-saiki paper in hand 1, still 31 min, would run shutdown.exe /g /t 60` → **出る** | 仮の Root に lock が無いので出ない（本物では slot lock で出ていた） |
| ③ 待ち 1 で 31 分 | `karauchi-saiki matsu 1, still 31 min, would run shutdown.exe /g /t 60` → **出る** | 出る |
| ④（足した場合）始まりの時が違う、残った印 | `shigoto-nashi` → 出ない | 出ない |

- 5：出る時の命令が `/g /t 60` であることを、②と③の空打ちの記録の字で見ました。
- 毎分の予定 ClaudeNidaimeJibunSaiki は、直した後の 12:05:05 にも動いて結果は 0 でした。今は `ugoite-iru` です。

## 門・commit・版
- 直したのは repo の外の `~/.claude` の台本だけです。koushu-handan には何も変えていないので、commit・push・版はありません（commit hash も無し）。
- 動いた門：
  - core.hooksPath を確かめて `.githooks` でした。
  - `.js` を変えていないので node --check は無し、parts と台詞にも触れていないので split-build と serifu-extract も無しです。
  - pre-commit と push-mine.ps1 は、commit が無いので回していません。
- 待つための `Start-Sleep` と、timeout の前置きが無い `git status` は hook に断られました。直して打ち直したのは git status の方で、待ちはやめて予定の最後の実行を見ました。
- 空打ちの台本 `karauchi.ps1` は仕事の場所に残してあります。

MARK: OWARI
