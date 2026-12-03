# 枠 497：git のぶつかり調べ（読むだけ・2026-12-03 21:05 ごろ調べ）

## 0. 結論（先に）

- **一番多いぶつかり＝koushu-state の「雲の bot の書き込み」×「VAIO の自動の押し」。** 今日の push の弾かれ（non-fast-forward）3回は、3回とも雲の bot（advice-sample-bot・hotspots-bot）が数十秒前に koushu-state へ書いた直後。押し直しの pull --rebase が、state.json・senko/digest.md の書きかけとぶつかって落ちた回（19:14）もある。
- **二番目＝koushu-handan の「窓の pull --rebase（stash 付き）」×「雲の bot の commit」＋機械の重さ。** 20:15 に koushu-voice-bot が main へ書き、20:20 の v1566 の押しが弾かれ、窓の rebase（20:24）が時間切れで rebase-merge と index.lock を残した（20:27 に止まっとるかも）。窓の pull/rebase/stash は**どの錠も通らない**。
- **ほかに見つけた物**：koushu-state/.git に **11-27 07:02 の置き去りの錠 `next-index-5272.lock` が今も残っている**。git が PID 5272 を引いた時だけ commit が 128 で落ちる（今日 05:27・06:09）。

## 1. git を触る物の一覧（VAIO）

### イ. 共通の押し手 `~/.claude/git-push.ps1`（関数 Git-CommitPush）
中身：`add` → `commit --no-verify` → `push --no-verify origin main`（20秒）。弾かれたら `pull --rebase --autostash`（90秒）→ 落ちたら `rebase --abort`（30秒）、koushu-state なら `fetch` ＋ `reset --hard origin/main` で写しを捨てる。
- 錠：名前つきの Mutex。koushu-handan 宛は `Local\ClaudeGitPushGate`、koushu-state 宛は `Local\ClaudeGitPushGateState`。待つのは15秒、取れなければ見送り（-4）。
- 錠：`~/.claude/push-lock.txt`（10分まで有効）。**koushu-handan の押しだけ**見送る。koushu-state は見ない。
- 置き去りの `index.lock` は、走っている git が0本で5分より古い時だけ外す。
- 時間切れの git は Kill するが、**子の git が残って錠を握ったままになることがある**（03:38 の「git 1本走っている」がそれ）。
- koushu-handan 宛でも、state.json・notices.json・usage.json・board.json・last-reply.txt など（STATE_NAMES）は **koushu-state の作業木へ写してから**押す。**この写し（Copy）と adopt-cloud.js・digest-make.js は、state の錠を取る前に走る**（錠の外）。

これを呼ぶ物（Who＝記録の名）：

| # | 台本 | 宛先 | いつ | Who |
|---|---|---|---|---|
| 1 | inbox-watch.ps1（常駐・Startup の ClaudeInboxWatch.vbs） | state（state.json ほか）・brief.txt | 常駐の巡回ごと（数分おき） | state |
| 2 | watch-notify.ps1（予定表 ClaudeWatchNotify・2分おき） | usage.json → state | 2分おき | usage |
| 3 | board-emit.ps1（予定表 ClaudeBoard・10分おき） | board.json → state | 10分おき | board |
| 4 | turn-push.ps1（hook：Notification・Stop・UserPromptSubmit・StopFailure、非同期） | state.json・last-reply.txt → state | 窓の手番の区切りごと | turn |
| 5 | notify-record.ps1（watch-notify・inbox-watch・stop-card ほか多くから） | status.md・notices.json → state | 札・知らせのたび | notices |
| 6 | ntfy-record-sent.ps1（ntfy-say・watch-notify から） | ntfy-latest.txt・ntfy-sent.json → state | 押し送りのたび | ntfy-sent |
| 7 | pipe-check.ps1（watch-notify・inbox-watch ほか） | pipe-warn.json → state | 訴えが変わった時 | pipe |
| 8 | push-retry.ps1（git-push・watch-notify から） | 押し残し | 押し残しがある時 | 各名 |
| 9 | weekly-reboot-after.ps1（watch-notify から） | reports/…-2.md・report-latest.md → handan | 再起動の後 | reboot |
| 10 | home-backup.ps1（予定表 ClaudeHomeBackup・毎日） | ~/.claude の控え | 毎日 05:00 ごろ | home-backup |
| 11 | snap-ring.js（beats・idle-wake・vaio-look ほか） | 撮りため → state | 随時 | snap-ring |
| 12 | beats-check.js（beats・idle-wake・card-relay ほか） | senko/beats… → state | 随時（今日20回超） | (beats) |
| 13 | card-relay.js（bridge-card・beats-check） | notices（橋の札）→ state | 札のたび | card-relay |
| 14 | client-errors.js（beats-check） | senko/… → state | 随時 | — |
| 15 | handover-make.js（job-sync） | senko/handover.md → state | 引き継ぎの時 | handover |
| 16 | vaio-look.js | vaio-snap.md → state | 随時 | — |
| 17 | yoshi-btn-recv.js（inbox-watch ほか） | senko/… → state | ヨシ釦の時 | — |

### ロ. 錠（ClaudeGitPushGate）を通すが、Git-CommitPush でない押し
| # | 台本 | 宛先 | git | 錠 |
|---|---|---|---|---|
| 18 | push-mine.ps1（**窓の手押し**） | koushu-handan | `git push`（pre-push の構文検査つき） | handan の Mutex を600秒まで待つ。**push だけを包む**。push-lock.txt は使わない。**記録のファイルを持たない**（出力は窓だけ） |
| 19 | heavy-push.ps1（heavy-on/off・git-push から） | koushu-handan | `push --no-verify` | handan の Mutex 15秒 |

### ハ. 錠の外で git を叩く物
| # | 台本 | 宛先 | git | 間隔 |
|---|---|---|---|---|
| 20 | adopt-cloud.js（git-push.ps1 が state.json・notices.json を押す前に呼ぶ） | koushu-state | `fetch origin main`・`show` | 60秒に一度まで。**state の錠の外** |
| 21 | cloud-queue.js | koushu-state | `fetch origin main`・`show` | 呼び手は台本の中に見当たらず |
| 22 | inbox-watch.ps1 Check-SenkoBell（鈴の受け） | GitHub の koushu-state（作業木に触れない） | `ls-remote`、変わった時だけ別の裸リポジトリ（senko-read.git）へ `fetch --depth 1` | 30秒おき |
| 23 | senko-peek.js（鈴の受けから） | 別の裸リポジトリ senko-peek.git | `fetch`・`show` | 鈴が鳴った時 |
| 24 | watch-frame-read.js | 浅い取得（読むだけ） | `fetch --depth 1`・`show` | 見回りの鈴の時 |
| 25 | 読むだけの物：yoshi-sweep.js（show）・kumo-set.ps1／kumo-wait.ps1（log・rev-parse・diff）・watch-notify.ps1（diff・show）・pipe-check.ps1（show・rev-list・log）・daily-reboot.ps1（rev-list・30分おき）・home-backup.ps1（status・diff） | 両方 | 読むだけ（index を書き換える事は少ない） | 各台本の間隔 |
| 26 | .githooks/pre-push（koushu-handan のみ） | — | git は叩かない（node で構文検査） | 窓の push のたび |

（koushu-state には .githooks も hooksPath も無い。予定表の他の物：ClaudeShiyouGendo・ClaudeJamWatch・ClaudeRevive・ClaudeShadowRun・ClaudeWindowUnstick・ClaudeHookHeartbeat・ClaudeDailyReboot・ClaudeAfterReboot・ClaudeUpdate・ClaudeEdgeSweep は、直接は git を叩かない＝上の台本を呼ぶ物はある）

### ニ. 雲の bot（VAIO の外だが、ぶつかりの相手）
| # | 名 | 宛先 | 今日の書き込み（日本時刻） |
|---|---|---|---|
| 27 | advice-sample-bot | koushu-state | 01:46:58／19:14:14・19:14:23／20:59:37・20:59:43 |
| 28 | hotspots-bot | koushu-state | 16:39:10 |
| 29 | post-publish-bot | koushu-handan | 19:06:17 |
| 30 | koushu-voice-bot | koushu-handan | 20:15:11 |

### ホ. 窓（Claude）の今日の git（koushu-handan の reflog から）
**どれも錠を通らない**（push だけ push-mine.ps1 の Mutex を通る）。
- 09:51 commit → 09:52 stash（reset to HEAD）＋ fetch ＋ rebase（09:52 済）→ 09:53 push
- 10:03〜10:19 commit と push を5回
- 14:47 stash（reset to HEAD）、14:49〜18:41 commit と push を14回
- 19:44 commit v1565 → 19:46 fetch（post-publish-bot の 19:06 の書き込みを拾う）＋ stash ＋ rebase（19:46 済）→ 19:47 push
- 20:20:16 commit v1566 → push が弾かれた（20:15 の voice-bot のため。push-mine は記録を残さないので推定）→ 20:20:19 stash
- 20:24:00 fetch → 20:24:02 stash → 20:24:11 rebase を始め、**時間切れ**。`.git/index.lock` と `.git/rebase-merge` が残る
- 20:27:27 rebase --abort（2回）→ 20:28 stash／reset → 20:29:47 commit-tree で合わせ（update-ref）→ 20:30:13 reset → 20:31:12 push（push-mine）
- 20:34:43 commit 枠493 → 20:35:28 push（push-mine）
- 今日の push は計24回（origin/main の reflog の「update by push」）。stash が2つ（20:20・20:24）まだ stash list に残っている。

## 2. 今日（12-03）の出来事

| # | 時刻 | 置き場 | 台本（Who） | 何が |
|---|---|---|---|---|
| 1 | 01:47:24 | state | state | push 弾かれ（non-fast-forward）→ 押し直しで通る。直前 01:46:58 advice-sample-bot |
| 2 | 02:43〜02:44 | state | turn ×3 | 錠待ちで見送り（-4） |
| 3 | 03:36:58〜03:38:22 | **handan** | reboot（weekly-reboot-after） | commit が20秒で時間切れ → **index.lock が残る（git 1本走ったまま）**→「Another git process」で 128。3:38:27 は pathspec 違いで落ち |
| 4 | 05:27:21 | state | state（inbox-watch） | **`next-index-5272.lock` が有る**で commit 128（11-27 07:02 の置き去り）。inbox-watch に「状態の push が届かなかった（128）」 |
| 5 | 06:09:03 | state | state（inbox-watch） | 同上 |
| 6 | 10:20:29 | state | state（brief） | 錠待ちで見送り（-4） |
| 7 | 15:18:20 | state | inbox-watch | 「別のプロセスで使用されている」（状態の書き出し） |
| 8 | 16:27:38・16:58:57 | state | inbox-watch | 同上（senko/digest.md） |
| 9 | 16:40:02〜16:40:57 | state | turn（見送り）・state（push 時間切れ→pull→通る）・usage（見送り） | 直前 16:39:10 hotspots-bot |
| 10 | 17:42:25 | state | state | push 時間切れ（-1）→ 押し直しで通る |
| 11 | 18:09:13・18:25:15 | state | state | 錠待ちで見送り（-4） |
| 12 | 18:25:41〜18:26:23 | state | turn（見送り）・board（push 時間切れ→押し直しで通る） | — |
| 13 | 18:39:59 | state | inbox-watch | 「別のプロセスで使用」（senko/digest.md） |
| 14 | 18:40:14 | state | turn | push 時間切れ → 押し直しで通る |
| 15 | 19:14:08〜19:14:47 | state | inbox-watch（state.json が使用中）・turn（**push 弾かれ fetch first** → pull --rebase が「state.json・senko/digest.md を上書きする」で落ち、rebase --abort 128 → reset --hard） | 直前 19:14:14・19:14:23 advice-sample-bot |
| 16 | 19:20:42〜19:21:45 | state | board（add 時間切れ・push 時間切れ×2・押し直しても通らず）・usage・notices（見送り） | board-emit.log「届かなかった（-1）」 |
| 17 | 20:14:01 | state | state | push 時間切れ → 押し直しで通る |
| 18 | 20:20頃 | **handan** | 窓（push-mine） | v1566 の push が弾かれたと推定（20:15 voice-bot）。**記録が無い** |
| 19 | 20:22:03〜20:23:55 | state | turn×2・state（見送り）・board（commit 時間切れ・届かず） | 窓の rebase 準備（20:20〜20:24）と同じ時間帯 |
| 20 | 20:24:11〜20:27:27 | **handan** | 窓 | **rebase が途中のまま**（index.lock・rebase-merge）。20:27:11 kumo-wait が「止まっとるかも：rebase が途中」を鳴らす |
| 21 | 20:33:05〜20:39:13 | state | board（push 時間切れ→ pull 90秒時間切れ → rebase --abort 30秒時間切れ → 20:37:32 reset --hard）・snap-ring・turn×2・state（見送り） | 窓の 20:31・20:35 の push（pre-push の検査つき）と重なる |
| 22 | 20:55:38〜20:57:44 | state | state・usage・card-relay（見送り）・board（add・commit 時間切れ、届かず） | — |
| 23 | 21:00:28 | state | snap-ring | push 弾かれ（non-fast-forward）→ 21:00:34 pull --rebase で済。直前 20:59:43 advice-sample-bot |

「Device or resource busy」は今日の記録には無かった。

### 同じ時刻にぶつかった組
- **雲の bot（koushu-state）× VAIO の state の押し**：#1・#9・#15・#23（4回とも bot の書き込みから1分以内）。
- **VAIO の state の押し手どうし**（state・turn・board・usage・notices・snap-ring・card-relay）：Mutex で順番は付くが、一人が20〜90秒の時間切れを続けると他は全員見送り（#2・#9・#11・#12・#16・#19・#21・#22）。
- **state.json・digest.md の写し（錠の外）× pull --rebase --autostash（錠の中）**：#7・#8・#13・#15。写しが書き込み中にrebaseが走る／rebase中に写しが上書きしようとする。
- **窓の手作業（handan の stash・rebase・push と pre-push 検査）× state の押しの時間切れ**：#19〜#21。置き場は別で錠も別なので、**錠ではなく機械の重さ（ディスク・CPU）でのぶつかり**と見る。
- **窓の push × 雲の bot（koushu-handan）**：#18・#20（20:15 voice-bot）、19:46 も post-publish-bot（19:06）を取り込むための rebase。
- **置き去りの錠**：#3（handan・時間切れで切った git の子が残った）、#4・#5（state・11-27 の next-index-5272.lock が今も残っている）。

## 3. 記録が無い・足りない所（絵は欠けている）
- **push-mine.ps1 は記録のファイルを持たない**。窓の push の弾かれ（#18）は reflog からの推定。
- 窓の rebase の時間切れの中身（どの段で止まったか）は、どのログにも無い。reflog に「rebase (start)」も残っていない（abort だけ）。
- `git-push-full.log` は失敗の全文だけで、時間切れ（-1）の回の全文は無い。
- pipe-warn.log・watch-notify.log・heavy-push.log・push-retry.log・snap-ring.log・card-relay.log・reboot.log・watch-status.log には今日の該当が0件。home-backup 専用のログは無い（git-push.log に混ざる）。local-run-*.log は今日の物が無い。
- watch-step.txt・ntfy-sent/notices の json は見ていない（失敗を記録する作りでないため）。
- 雲の側（Actions の走り）の記録は見ていない。bot の時刻は koushu-state／koushu-handan の commit の刻から取った。
