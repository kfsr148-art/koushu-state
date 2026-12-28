# kekka 1757-nani-ga-tarinai.md

2026-12-28 21:17 / machine: second

済み

# 1757 二代目を一代目と同じ扱いにするのに何が足りないか（読むだけ・二代目で調べた）

何も書き替えず、何も入れず、何も走らせっぱなしにしていません。調べるのに走らせた命令は二つで、どちらも読むだけです。

## 1. ホームの `.claude` のすぐ下にある台本・文字のファイル
全部で 215 個あります（`.js`・`.ps1`・`.sh`・`.txt`・`.cmd` だけを数えました）。中身は開いていません。

adopt-cloud.js, after-reboot.ps1, beats-check.js, beats.js, bell-claim.ps1, block-wait.js, block-wait.ps1, board-emit.ps1, bridge-card.js, bridge-ledger.js, bridge-pick-test.js, bridge-pick.js, brief-make.ps1, budget-watch.js, buhin-ichimai.js, card-gate.js, card-lock.ps1, card-none.js, card-outbox.js, card-proof.sh, card-proof2.sh, card-proof3.sh, card-relay.js, card-rescue.js, chain-next.sh, claude-loop-koushu.txt, claude-loop.cmd, claude-update.ps1, client-errors.js, cloud-queue.js, cloud-route.js, cmd-watch.ps1, compare-dest.js, daily-notice.ps1, daily-reboot.ps1, denial-scan.js, digest-make.js, edge-sweep.ps1, enable-tasklog.ps1, fable-frac.js, foot-stats.js, frame-gate.js, frame-in.ps1, frame-measure.js, frame-owner.js, frame-work.ps1, free-mem-read.ps1, free-mem.txt, genjou-make.js, git-ask-no.sh, git-heavy.sh, git-push.ps1, handover-make.js, hayaku-ban.js, heavy-beat.ps1, heavy-gate.ps1, heavy-life.ps1, heavy-local.js, heavy-off.ps1, heavy-on.ps1, heavy-push.ps1, heiretsu-check.js, helper-watch.js, home-backup-check.ps1, home-backup-rung.txt, home-backup.ps1, hook-notice.ps1, hotspots-card.js, human-op.js, idle-card.js, idle-log.js, idle-wake.js, inbox-feed.ps1, inbox-watch.ps1, inbox.txt, input-stall.ps1, jam-watch.ps1, job-order.js, job-steps-migrate.js, job-sync.js, kagi-watch.ps1, kansuji.js, key-watch.js, kiji-mita.js, kumo-run.ps1, kumo-set.ps1, kumo-wait.ps1, kurabe-check.js, later-wait.js, ledger-close.js, ledger-close.ps1, ledger-expire.js, ledger-pickup.ps1, local-run.ps1, look.js, loop-guard.ps1, machine-role.txt, mem-orphan.ps1, mimawari-w953-test.js, mimawari-w953.js, mix18.js, mode-check.ps1, naoshi-add.js, naoshi-bag-hook.js, naoshi-fill.js, nidaime-children.txt, nidaime-closed-loop.txt, nidaime-done.txt, nidaime-fin.txt, nidaime-heiretsu.txt, nidaime-iki.ps1, nidaime-jibun-saiki-last.txt, nidaime-jibun-saiki.ps1, nidaime-list-kekka.txt, nidaime-list-shigoto.txt, nidaime-list-state.txt, nidaime-otoshi-tameshi.ps1, nidaime-otoshi-tameshi.txt, nidaime-power-before.txt, nidaime-quickedit-before.txt, nidaime-reboot.ps1, nidaime-rest.txt, nidaime-retry.txt, nidaime-shigoto.ps1, note-baseline.ps1, notice-daily.js, notify-record.ps1, ntfy-budget.ps1, ntfy-record-sent.ps1, ntfy-say.ps1, ochita.js, okiba.js, oldest-wait.js, omoide.js, osk-at-logon-w963.ps1, osk-w963-state.txt, pages-watch.js, panel-ask.js, pc-capture.ps1, pc-local.sh, pick-resume.ps1, pipe-check.ps1, push-measure.ps1, push-mine.ps1, push-plan.ps1, push-retry.ps1, queue-next.js, quick-measure.ps1, quiet-band.ps1, quiet-band.txt, reboot-done-2026-12-24-05.txt, reboot-done-nidaime-2026-12-27.txt, reboot-done-nidaime-2026-12-28.txt, reboot-hold.js, reboot-pending.txt, reboot-resume.txt, reboot-soon.js, restart-proof.ps1, restore-two-services.cmd, resume-note.js, revive-claude.ps1, revive-test.ps1, revive-tick.txt, rewake-limit.js, rewake.js, role.js, role.ps1, screen-tail.ps1, secret-gate.js, send-esc-front.ps1, send-esc.ps1, send-text.ps1, senko-peek.js, shadow-run.js, shelf-close.js, shelf-measure.js, shelf-run.js, shelf-tag.js, shirushi-done-ni.txt, shirushi-naoshi.ps1, shiyou-docs.js, shiyou-gendo.ps1, snap-ring.js, stall-heavy.js, statusline-usage.js, stop-card.js, stop-continue.js, stop-gate.js, stop-guard.ps1, stop-steps.js, stop-two-services.cmd, sub-queue.js, subject.ps1, sumi-tsukiawase.js, sweep-checks.ps1, tashikame-make.js, tasks-to-0320.ps1, todoke.js, tomari.js, tool-mark.ps1, trouble-check.js, tsumari-ban.js, tsumari-draft.txt, turn-mark.js, turn-push.ps1, uketori.js, ura-pick.js, ura-sub.js, ura.js, usage-frac.js, usage-ledger.js, use-estimate.js, use-rate.js, use-snap.js, use-where.js, user-path.bak-20261224.txt, vaio-look.js, w728-tameshi.js, watch-frame-read.js, watch-notify.ps1, weekly-reboot-after.ps1, window-unstick.js, yoshi-btn-recv.js, yoshi-grant-test.js, yoshi-grant.js, yoshi-shown.js, yoshi-sweep.js, yt-fetch.js, yt-list.js, yt-sagasu-test.js, yt-sagasu.js, yt-shinchaku-test.js, yt-shinchaku.js, yt-yoten.js, yurushi-hata.js, zan-pick.js

## 2. `.claude/settings.json` の hooks
`settings.json` はありますが、hooks は一つもありません。催しの名も、呼んでいる台本の名もありません。`settings.local.json` は頼まれていないので見ていません。

## 3. `CLAUDE.md`
ホームの `.claude` には無いので、行の数もありません。

## 4. 版
- node：v26.15.1
- python：3.14.11
- claude：2.1.356（Claude Code）
- gh：2.108.0（2026-12-16）

## 5. `gh auth status`
はい（サインイン済み）。

## 6. 作業場の手元の写し
- koushu-handan：ある
- koushu-state：ある
- koushu-ops：無い（ホームから三段下まで探しても見つかりませんでした）

## 7. 空き
- 空きメモリ：約 8.1GB（全部で約 12.2GB）
- C ドライブの空き：約 829GB

## 一代目と同じ直しをするのに、今この台に無い物
- `settings.json` の hooks が一つも無い。台本は 1 にある通り置いてありますが、どれも催しに繋がっていません。
- ホームの `.claude` に `CLAUDE.md` が無い。
- koushu-ops の手元の写しが無い。
- 一代目の hooks の中身と、台本の名や版の違い：この台からは一代目が見えないので、見られなかった。
