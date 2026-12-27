# kekka 0881-okoshikata-yomu.md

2026-12-27 14:20 / machine: second

済み

# 0881 二代目の Claude の起こし方（読むだけ）

この機械で、黒い窓の Claude が止まった時は ClaudeRevive が1分ごとに見張っています。止まっていれば ClaudeCodeAtLogon を走らせ直す、という形です。一つだけ走らせるなら ClaudeCodeAtLogon です。

道は `<使う人>` で書きます。書き換え・起こし直し・予定の仕事の変更はしていません。走らせたのは `Get-ScheduledTask`・`Get-ScheduledTaskInfo` での読み取りと、ファイルの読み取り・検索だけです。

## 1. 名に Claude を含む予定の仕事（全部で 25）

どれも `\` の直下にあります。表の「台本」は、`wscript.exe //B //Nologo C:\Users\<使う人>\.claude\run-hidden.vbs` を通して隠れて走る中身です（ClaudeCodeAtLogon だけは除く）。ps1 はすべて `powershell.exe -NoProfile -ExecutionPolicy Bypass -File` で走ります。

| 名 | 状態 | 何を走らせるか（台本・引数） | いつ走るか | 前回／結果／次回 |
|---|---|---|---|---|
| ClaudeAfterReboot | Ready | `.claude\after-reboot.ps1` | 毎日 5:40 | 12/27 5:40／1／12/28 5:40 |
| ClaudeBoard | Disabled | `.claude\board-emit.ps1` | 10分ごと | 12/24 12:20／0／— |
| **ClaudeCodeAtLogon** | Ready | `cmd.exe /c start "Claude Code nidaime" /D "C:\Users\<使う人>\Downloads\taba" cmd.exe /k "C:\Users\<使う人>\.claude\claude-loop.cmd"`（run-hidden を通さず、見える窓で開く） | 入った時（ログオン） | 12/27 5:03／0／— |
| ClaudeDailyReboot | Disabled | `.claude\daily-reboot.ps1` | 毎日 5:30、30分ごとに繰り返し | 12/24 8:20／0／— |
| ClaudeEdgeSweep | Disabled | `.claude\edge-sweep.ps1` | 毎日 5:30 | 12/24 8:20／0／— |
| ClaudeHomeBackup | Ready | `.claude\home-backup.ps1` | 毎日 4:30 | 12/27 4:30／0／12/28 4:30 |
| ClaudeHomeBackupCheck | Ready | `.claude\home-backup-check.ps1` | 毎日 5:45 | 12/27 5:45／0／12/28 5:45 |
| ClaudeHomeBackupRetry | Ready | `.claude\home-backup.ps1 -Retry` | 一度だけ（2026-12-23 5:15） | 未実行（267011）／次回なし |
| ClaudeHookHeartbeat | Ready | `.claude\heavy-beat.ps1` | 10分ごと | 12/27 14:18／0／14:28 |
| ClaudeJamWatch | Ready | `.claude\jam-watch.ps1` | 1分ごと | 14:20／0／14:21 |
| ClaudeMimawari-w953 | Ready | `node.exe .claude\mimawari-w953.js` | 10分ごと | 14:19／0／14:29 |
| ClaudeNidaime | **Running** | `.claude\nidaime-shigoto.ps1` | 3分ごと | 14:20／267009（走っている最中）／14:23 |
| ClaudeNidaimeReboot | Ready | `.claude\nidaime-reboot.ps1` | 毎日 3:30、30分ごとに繰り返し | 12/27 5:00／0／12/28 3:30 |
| ClaudeOskAtLogon-w963 | Ready | `.claude\osk-at-logon-w963.ps1` | 入った時 | 12/27 5:03／267014（途中で止められた）／— |
| ClaudeRevive | Ready | `.claude\revive-claude.ps1` | 1分ごと | 14:20／0／14:21 |
| ClaudeShadowRun | Disabled | `node.exe .claude\shadow-run.js` | 3分ごと | 12/24 8:44／0／— |
| ClaudeShiyouGendo | Disabled | `.claude\shiyou-gendo.ps1` | 10分ごと | 12/24 12:18／0／— |
| ClaudeSweepChecks | Disabled | `.claude\sweep-checks.ps1` | 20分ごと | 12/24 8:31／0／— |
| ClaudeUpdate | Ready | `.claude\claude-update.ps1` | 毎日 5:10 と 14:40 | 12/27 5:10／0／14:40 |
| ClaudeWatchNotify | Ready | `.claude\heavy-gate.ps1 -Run ".claude\watch-notify.ps1" -EverySec 300 -Tag watch` | 2分ごと | 14:19／0／14:21 |
| ClaudeWindowUnstick | Ready | `node.exe .claude\window-unstick.js` | 2分ごと | 14:19／0／14:21 |
| ClaudeYtList | Disabled | `node.exe .claude\yt-list.js` | 5分ごと | 12/24 12:15／0／— |
| ClaudeYtShinchaku-w958 | Ready | `node.exe .claude\yt-shinchaku.js` | 毎日 7:00 | 12/27 7:00／0／12/28 7:00 |
| ClaudeYtShinchakuNotify-w958 | Ready | `node.exe .claude\yt-shinchaku.js --notify` | 毎日 9:30 | 12/27 9:30／0／12/28 9:30 |
| ClaudeYume | Disabled | `powershell.exe … -File .claude\yume\yume-run.ps1` | 毎日 4:10 | 12/24 8:20／0／— |

Disabled の仕事にも `Get-ScheduledTaskInfo` が次の時刻を返します。でも止まっているので、表では「—」にしました。

## 2. `revive-claude.ps1` の頭の説明（写し）

ファイルは `C:\Users\<使う人>\.claude\revive-claude.ps1` にあります。頭の説明の要の行を抜き出して写します（原文は英語、中略あり）。

```
# revive-claude.ps1 (second machine, w1042 tashi 3/4) -- bring the talk window (claude) back.
#   * Called every minute by the scheduled task ClaudeRevive (same as before).
#       - 0 talk claude for DEAD_MIN (2) minutes -> schtasks /End + /Run ClaudeCodeAtLogon.
#       - not twice within GAP_MIN (10) minutes; the boot wait (quiet band "reboot", 10 minutes).
#       - an idle claude-loop shell (no child) is closed before the task is run.
#       - Check-Stuck: one notice for a window that waits on a permission question / Interrupted.
#   * New in this version (w1042):
#     (A) HANG: busy なのに transcript が HANG_MIN (15) 分書かれず、番が model 側で、新しい子も無い
#         claude を、2回 (HANG_CONFIRM_MIN 2分空けて) 見て、その claude と子だけ深い順に
#         Stop-Process -Id で切る (taskkill /T は使わない)。loop がまた claude を起こす。
#     (B) START HANG: loop が起こした claude ("--remote-control" と "boot:") が START_HANG_MIN (15) 分超えて
#         busy・transcript 無しなら同じく切る。
#     (C) STUCK LOOP: 子はあるが claude の無い claude-loop.cmd 窓で、一番若い子が LOOP_STUCK_MIN (5) 分超え
#         → 閉じて task を走らせる。
#     (D) WMI CUT: Get-CimInstance を WMI_SEC (20) 秒で切り、.NET の一覧に切り替える。
#     (E) CAPS: loop-guard の "uchidome"（1時間に6回目の起こし直し）を revive.log と revive-cap.txt に書く。
#         1時間に REVIVE_MAX_HOUR (3) 回を超えたら、間を GAP_CAP_MIN (30) 分に延ばす。日単位では止めない。
#     (F) FOOTPRINT: 毎回 revive-tick.txt に、届いた段と ms を上書きする。
#   * Fake values (proof run): -FakeProcs <json>, -FakeRoot, -FakeWmiCut, -FakeLogonMin, -FakeSay
```

引数は次のとおりです。
```
param([string]$FakeProcs = '', [string]$FakeRoot = '', [switch]$FakeWmiCut, [int]$FakeLogonMin = -1,
      [string]$FakeSay = '', [string]$LoopTitleRx = 'claude-loop',
      [switch]$ProbeSnap, [switch]$ProbeNet)
```
どれも確かめ用です。ClaudeRevive は引数なしで走らせています。

## 3. `aizu-okoshi.json` を読む台本

**無い。** 次の5か所を探しましたが、`aizu-okoshi` を含む台本は一つもなく、`aizu-okoshi*` という名のファイルも見つかりませんでした。

- 探した場所：`<使う人>` の `.claude`・`Desktop`・`Downloads`・`research`・`Documents` の下
- 台本の種類：ps1・psm1・js・mjs・cjs・cmd・bat・vbs・py・sh・ts（node_modules は除く）

## 4. 一つ選ぶなら

**ClaudeCodeAtLogon**

訳：見張り役の `revive-claude.ps1` 自身が、止まった時に `schtasks /Run ClaudeCodeAtLogon` でこれを走らせます。これが `claude-loop.cmd` を「Claude Code nidaime」の見える窓で開くのが、ふつうの起こし方だからです。ClaudeRevive は見張って判断するだけの役です。
