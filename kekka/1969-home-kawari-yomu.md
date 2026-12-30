# kekka 1969-home-kawari-yomu.md

2026-12-31 04:40 / machine: second

済み

# 紙 1969 の答え：12-28 から 12-31 までの `~/.claude` の台本の変わり方（読むだけ）

**三日の commit は 3 つ。変わった台本は 230 本（頂の階に 132 本、下の器に 98 本）。一番多く変わったのは `shelf-tag.js`（2 回・+247／-17）。**

同じ 2 回で `block-wait.js` と `git-push.ps1` が並んでいます。shelf-tag.js を一番にしたのは、変わった行が最も多いからです。

先に一つ断りがあります。`99f3b7800`（控え: 2026-12-30）は毎日の控えの一枚で、親の `436fde289` は 12-22 12:47 の控えです。そのため、この commit の中身は 12-22 から 12-29 までの一週間分の変化がまとまった物で、三日の中だけの変化ではありません。

## 1. commit の表（刻は日本時間）

| 刻 | 印 | 題（頭 80 字） |
|---|---|---|
| 12-31 02:28 | 3e2f9f3e0 | 枠 1243：一代目に秒を足す見張り（block-wait.js・byou-tasu.js）と途中で切らない git（git-heavy.sh・git-push.ps1）を w1946-ichi |
| 12-31 02:01 | b6362b3b4 | 枠 1233：shelf-tag.js --mita（見終わった案を棚-控えへ）に、重ならない錠・速さの断り以外の落ちの記録・書く直前の読み直し・--dry |
| 12-30 02:31 | 99f3b7800 | 控え: 2026-12-30（4109件の変更） |

## 2. 台本ごとの表

元にした物：
- `3e2f9f3e0` と `b6362b3b4` は commit の files の数をそのまま使いました。
- `99f3b7800` は API の files が 3000 件で切れていて、`pick-resume.ps1` より後ろが出てきませんでした。そこで足りない 126 本は、木（`436fde289` と `99f3b7800`）の blob を比べて拾いました。行の数は二つの blob を `git diff --no-index --numstat` で数えた物です。
- この数え方の確かさは block-wait.js で確かめました。API の数（+76／-2）と同じでした。
- 消えた台本は 0 本です。「新」は新しく足された台本、「改」は前からある台本の直しです。
- 「枠」の欄は題に出る枠の番号です。99f3b7800 の題には枠の番号がありません。

**頂の階（132 本）**

| 台本 | 種 | 回 | 足 | 消 | 題の枠 |
|---|---|---|---|---|---|
| shelf-tag.js | 改 | 2 | +247 | -17 | 1233 |
| block-wait.js | 改 | 2 | +89 | -3 | 1243 |
| git-push.ps1 | 改 | 2 | +49 | -5 | 1243 |
| backup-w1221-inbox-watch.ps1 | 新 | 1 | +3705 | -0 | — |
| kakari.js | 新 | 1 | +716 | -0 | — |
| yt-shinchaku.js | 新 | 1 | +443 | -0 | — |
| job-sync.js | 改 | 1 | +347 | -51 | — |
| inbox-watch.ps1 | 改 | 1 | +343 | -22 | — |
| yt-sagasu.js | 新 | 1 | +318 | -0 | — |
| home-backup.ps1 | 改 | 1 | +293 | -22 | — |
| aizu-ban.ps1 | 新 | 1 | +299 | -0 | — |
| kumo-wait.ps1 | 改 | 1 | +277 | -15 | — |
| jibun-saiki.ps1 | 新 | 1 | +292 | -0 | — |
| idle-wake.js | 改 | 1 | +278 | -5 | — |
| yasumi-ichi.ps1 | 新 | 1 | +278 | -0 | — |
| mimawari-w953.js | 新 | 1 | +274 | -0 | — |
| yoshi-btn-recv.js | 改 | 1 | +255 | -7 | — |
| narabi.js | 新 | 1 | +259 | -0 | — |
| tsumari-ban.js | 改 | 1 | +227 | -28 | — |
| sumi-tsukiawase.js | 新 | 1 | +238 | -0 | — |
| mimawari-w953-test.js | 新 | 1 | +237 | -0 | — |
| heiretsu-check.js | 新 | 1 | +232 | -0 | — |
| stall-auto.js | 新 | 1 | +217 | -0 | — |
| seesaw-kou.js | 新 | 1 | +213 | -0 | — |
| uketori.js | 新 | 1 | +212 | -0 | — |
| kami-wake.js | 新 | 1 | +194 | -0 | — |
| bridge-ledger.js | 改 | 1 | +180 | -6 | — |
| kiji-mita.js | 新 | 1 | +175 | -0 | — |
| secret-gate.js | 新 | 1 | +174 | -0 | — |
| turn-mark.js | 改 | 1 | +161 | -9 | — |
| push-mine.ps1 | 改 | 1 | +156 | -6 | — |
| ura-pick.js | 新 | 1 | +155 | -0 | — |
| frame-owner.js | 改 | 1 | +127 | -22 | — |
| yurushi-hata.js | 新 | 1 | +139 | -0 | — |
| ura.js | 改 | 1 | +110 | -28 | — |
| nozoku.js | 新 | 1 | +137 | -0 | — |
| aizu-uke.js | 新 | 1 | +134 | -0 | — |
| naoshi-suru.ps1 | 新 | 1 | +132 | -0 | — |
| kanri-ichido.ps1 | 新 | 1 | +128 | -0 | — |
| kumo-set.ps1 | 改 | 1 | +119 | -7 | — |
| yomu-kami.js | 新 | 1 | +124 | -0 | — |
| okiba.js | 改 | 1 | +105 | -18 | — |
| te.js | 新 | 1 | +123 | -0 | — |
| tashikame-make.js | 新 | 1 | +120 | -0 | — |
| shirushi-naoshi.ps1 | 新 | 1 | +115 | -0 | — |
| mae-timeout.js | 新 | 1 | +114 | -0 | — |
| queue-next.js | 改 | 1 | +105 | -5 | — |
| jou.js | 新 | 1 | +110 | -0 | — |
| yt-sagasu-test.js | 新 | 1 | +109 | -0 | — |
| sandaime-iki.js | 新 | 1 | +107 | -0 | — |
| seesaw-oshi-mon.ps1 | 新 | 1 | +107 | -0 | — |
| yt-list.js | 改 | 1 | +85 | -20 | — |
| kurabe-check.js | 新 | 1 | +102 | -0 | — |
| byou-tasu.js | 新 | 1 | +96 | -0 | 1243 |
| wake-one.js | 新 | 1 | +96 | -0 | — |
| te-auto.js | 新 | 1 | +95 | -0 | — |
| foot-stats.js | 改 | 1 | +86 | -5 | — |
| saiki-mark.js | 新 | 1 | +91 | -0 | — |
| stale-locks.ps1 | 新 | 1 | +90 | -0 | — |
| hori-nokori.js | 新 | 1 | +81 | -0 | — |
| bell-claim.ps1 | 新 | 1 | +80 | -0 | — |
| furikaeri.js | 新 | 1 | +79 | -0 | — |
| osk-at-logon-w963.ps1 | 新 | 1 | +78 | -0 | — |
| seesaw-kou-oshi.sh | 新 | 1 | +77 | -0 | — |
| docs-result.js | 新 | 1 | +76 | -0 | — |
| reboot-hold.js | 改 | 1 | +67 | -8 | — |
| job-order.js | 改 | 1 | +59 | -3 | — |
| kumo-run.ps1 | 新 | 1 | +57 | -0 | — |
| yt-shinchaku-test.js | 新 | 1 | +56 | -0 | — |
| te-hiraku.ps1 | 新 | 1 | +53 | -0 | — |
| ochita.js | 改 | 1 | +35 | -15 | — |
| nidaime-hojuu.js | 新 | 1 | +48 | -0 | — |
| yt-yoten.js | 改 | 1 | +33 | -7 | — |
| zenken-stop.js | 新 | 1 | +40 | -0 | — |
| zero-gate.js | 新 | 1 | +40 | -0 | — |
| watch-notify.ps1 | 改 | 1 | +26 | -12 | — |
| senko-peek.js | 改 | 1 | +28 | -8 | — |
| sub-queue.js | 新 | 1 | +35 | -0 | — |
| ura-sub.js | 改 | 1 | +35 | -0 | — |
| okoshi-kimari.ps1 | 新 | 1 | +34 | -0 | — |
| reboot-soon.js | 新 | 1 | +34 | -0 | — |
| git-heavy.sh | 改 | 1 | +30 | -2 | 1243 |
| helper-watch.js | 改 | 1 | +16 | -13 | — |
| bridge-pick.js | 改 | 1 | +26 | -3 | — |
| ledger-close.js | 改 | 1 | +29 | -0 | — |
| push-plan.ps1 | 改 | 1 | +24 | -2 | — |
| digest-make.js | 改 | 1 | +16 | -9 | — |
| handover-make.js | 改 | 1 | +18 | -6 | — |
| kiru.ps1 | 新 | 1 | +23 | -0 | — |
| shadow-run.js | 改 | 1 | +19 | -3 | — |
| daily-reboot.ps1 | 改 | 1 | +21 | -1 | — |
| role.js | 新 | 1 | +22 | -0 | — |
| yt-fetch.js | 改 | 1 | +15 | -6 | — |
| tomari.js | 改 | 1 | +17 | -2 | — |
| stall-heavy.js | 改 | 1 | +11 | -7 | — |
| shelf-run.js | 改 | 1 | +13 | -5 | — |
| vaio-look.js | 改 | 1 | +17 | -1 | — |
| heavy-gate.ps1 | 改 | 1 | +18 | -0 | — |
| jibun-saiki-ireru.ps1 | 新 | 1 | +18 | -0 | — |
| sandaime-damari.ps1 | 新 | 1 | +16 | -0 | — |
| notify-record.ps1 | 改 | 1 | +14 | -1 | — |
| role.ps1 | 新 | 1 | +15 | -0 | — |
| local-run.ps1 | 改 | 1 | +7 | -4 | — |
| stop-steps.js | 改 | 1 | +6 | -4 | — |
| panel-ask.js | 改 | 1 | +8 | -2 | — |
| pick-resume.ps1 | 改 | 1 | +8 | -2 | — |
| trouble-check.js | 改 | 1 | +7 | -2 | — |
| human-op.js | 改 | 1 | +6 | -2 | — |
| window-unstick.js | 改 | 1 | +8 | -0 | — |
| stop-gate.js | 改 | 1 | +6 | -1 | — |
| heavy-push.ps1 | 改 | 1 | +7 | -0 | — |
| hayaku-ban.js | 改 | 1 | +3 | -3 | — |
| jam-watch.ps1 | 改 | 1 | +4 | -2 | — |
| card-gate.js | 改 | 1 | +2 | -2 | — |
| daily-notice.ps1 | 改 | 1 | +2 | -1 | — |
| beats-check.js・cloud-route.js・frame-work.ps1・heavy-local.js・home-backup-check.ps1・weekly-reboot-after.ps1 | 改 | 各1 | 各+1 | 各-1 | — |
| stop-continue.js | 改 | 1 | +2 | -0 | — |
| bridge-card.js・card-outbox.js・card-relay.js・compare-dest.js・frame-in.ps1・hook-notice.ps1・idle-card.js・ntfy-record-sent.ps1・ntfy-say.ps1・turn-push.ps1 | 改 | 各1 | 各+1 | 各-0 | — |

**下の器（98 本・どれも 99f3b7800 の 1 回だけ・題に枠の番号なし）**

| 器 | 本数 | 足 | 消 |
|---|---|---|---|
| skills/（synced と .trash の道の名は伏せた） | 61 | +5729 | -37 |
| backup-w1008/（写しを新しく置いた物） | 22 | +12335 | -0 |
| hayami/（hayami-kakitashi.js +365・hiku.js +203・mae-w1089b/hiku.js +185・hayami-junkai.js +68） | 4 | +821 | -0 |
| yume/（yume.js +121・yume-run.ps1 +52・yume-register.ps1 +11） | 3 | +184 | -0 |
| yokei/（yokei.js +58・surinuke.js +34・yokei-tameshi.js +28） | 3 | +120 | -0 |
| hairu/（hairu-wake.ps1 +172・hairu-yobu.ps1 +25） | 2 | +197 | -0 |
| backup-w1144/jibun-saiki.ps1 | 1 | +102 | -0 |
| mimawari-w953-test/t1/redThree-patched.js | 1 | +49 | -0 |
| scratchpad/push-w1050.sh | 1 | +7 | -0 |

三つの commit を合わせると、台本の行は +35724／-483 でした。

## 3. 一番多く変わった 5 本の要

選び方：まず回数で並べ、2 回の 3 本を取りました。残りの 2 本は、1 回だけの物のうち前からある台本（「改」）で変わった行が多い物から取りました。新しく足された台本と写しは「変わった」とは言いにくいので外しました。外した中で一番大きいのは `kakari.js`（新・716 行）です。

最初と最後の差は `436fde289` → `3e2f9f3e0` で取りました。compare API は 300 ファイルで切れ、この 5 本が入らなかったので、木の blob 同士を比べています。

| 台本 | 差 | 関数：何が変わったか |
|---|---|---|
| **shelf-tag.js** | +245／-15 | `nums`：文に棚の番号が出ただけでは拾わず、「棚 #N を起こす」「棚 #N に着手」や頭の一行が「棚 #N」で始まる時だけ拾うように狭めた（枠 965）。・`--remove`（印「棚-着手」を外す）を足した。・`stateOf`・`buildShelf`：棚の一件ずつの様子を組む関数を新しく足した。・`mitaSweep`・`mitaTargets`・`listIssues`・`readMita`：`--mita`（見終わった案を棚-控えへ）を新しく足した。二つの回が重ならない錠（`.lock` を wx で作る・20 分で古いとみなす）、書く直前の読み直し、`--dry` でも残りを数える直しを入れた（枠 1233・b6362b3b4）。 |
| **block-wait.js** | +89／-3 | `readsOnly`（新）：local-run.ps1 の名があっても、読むだけの単独の命令は弾かない（枠 1045）。・`stripHeredoc`（新）：ヒアドキュメントの中身は書く字として見ない（枠 1168）。・`jouO`（新）：「錠オ」。--no-verify、commit -n、core.hooksPath の書き換え、force の押し、push-mine を通らない押しを弾く（99f3b7800）。・stdin の手当て：遅くなりうる読むだけの命令に `timeout` の前置きが無い時、byou-tasu.js で頭に `timeout` を足して updatedInput で通すようにした（紙 1914・1946・3e2f9f3e0）。 |
| **git-push.ps1** | +49／-5 | `Git-Run`：push・pull・fetch に `http.lowSpeedLimit`／`lowSpeedTime=60` を渡す。書き込みの git（add・rm・commit・push・pull・rebase・fetch・reset）は時間で切らずに終わるまで待つ（紙 1909・3e2f9f3e0）。・`Git-CommitPush`：二台目なら押さない。commit の上限を 20 秒から 25 分に延ばした。押す前に secret-gate.js で見る（枠 954）。公開へ出す字の中の使う人の名の入った道を `~` に替える（枠 1071）。tashikame-make.js を呼ぶ。 |
| **job-sync.js** | +347／-51 | `step-hand`・`hand-end`（新）と `handMark`・`handEndMark`・`handStale` ほか：段を下請けに渡す印〔手：…〕と、終わった時の戻しを足した（枠 1002）。・`foModule`・`nrModule`：frame-owner.js と narabi.js を読む口を足した（枠 983・1123）。・`rdOnce`：読むだけのファイルは一度だけ開く。・`routeFrame`：cloud-route.js を子を起こさずに回す（枠 973）。・`sakiniFront`：「先に」と名指された枠を前へ寄せる（枠 996）。・`shirushi`（新）：「印：速さ」を付ける・外す（枠 1123）。 |
| **inbox-watch.ps1** | +343／-22 | `Wake-Claude`：`-Named` を足した（枠 1106）。窓が下請け待ちだけの時は止めない（`Test-WindowSubWaitOnly`・枠 1044）。・`Test-YasumiOn`・`Skip-Yasumi`（新）：契約の切れ目の「休み」（枠 1115）。・`Get-DoneJobSubj`（新）：済んだ枠の名札を残さない（枠 993）。・`Publish-Status`：〔手：〕の印を出す、horiNokori（枠 1222）、yasumi、比べ表が足りない枠の番号（枠 970）。rcUrl に会話の番号を入れない（枠 1052）。・`Check-UsageResume`：StopFailure の止まりも arm する（枠 1111）。・古い錠の片付け（枠 1155）。 |

## 4. 同じ台本を一日に 3 回以上変えた日

**ありませんでした。** 日ごとの数は次のとおりです。
- 12-31：block-wait.js・git-push.ps1・shelf-tag.js・git-heavy.sh・byou-tasu.js がどれも 1 回（3e2f9f3e0・b6362b3b4）。
- 12-30：控えの一枚の 99f3b7800 の中で、どの台本も 1 回。

ただ、99f3b7800 は一週間分をまとめた一枚なので、この置き場からは日ごとの回数に割れません。分けて数えたい時は、元の `~/.claude` の `*.bak-*` の写しや記録を数える必要があります。

## 何もしていない事・残した物
- 台本は走らせていません。commit・push もしていません（読むだけの紙なので、門の 1〜4 は使っていません）。
- 作業の途中で、一時の書き物がこの紙の置き場に残っています。`C:\Users\kokoa\.claude\nidaime-jobs\1969-home-kawari-yomu\` の中の `commits.tsv`・`files99.tsv`・`tree_*.tsv`・`chg99.tsv`・`unl*.tsv`・`u2.tsv`・`all99.tsv`・`allc.tsv`・`agg.tsv`・`top.md`・`listed.txt`・`unlisted.txt`・`shas.txt`・`s2.txt`・`tree_last.tsv`・`blobs/` です。ファイルを消さない決まりなので、消さずに残してあります。
- 一度、時間の前置きの見張り（block-wait.js）に弾かれました。timeout を 58 秒から 50 秒に下げて打ち直し、通りました。決まりは変えていません。
- 鍵・メール・会話の番号・知らせの宛先は書いていません。skills の synced と .trash の道に入っていた長い番号も伏せました。

MARK: OWARI
