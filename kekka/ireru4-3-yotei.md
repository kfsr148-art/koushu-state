# ireru4 段 3：Claude* の予定の仕事の今の形（読むだけ）

読んだ刻：2026-12-25 00:21。止めていない・変えていない。

「二代目で要るか」の列は、紙の目安と、`kekka/0015-tomaru-moto.md`・`kekka/0016-butsukaru-shigoto.md` の表で決めた。★は「一代目用」で、State が有効（Ready、または今走っている Running）、Every が 1〜10 分の物。

| Name | State | Every | Last | Result | 二代目で要るか |
|---|---|---|---|---|---|
| ClaudeAfterReboot | Ready | | 2026/12/24 8:20:20 | 0x1 | 目安に無い（0015：公開ページを見る・役を見ない） |
| ClaudeCodeAtLogon | Ready | | 2026/12/24 21:26:26 | 0x0 | 要る |
| ClaudeEdgeSweep | Disabled | | 2026/12/24 8:20:20 | 0x0 | 目安に無い（止めた 4 本の一つ） |
| ClaudeHomeBackup | Ready | | 2026/12/24 8:20:20 | 0x0 | 目安に無い（0015：役を見て止まる） |
| ClaudeHomeBackupCheck | Ready | | 2026/12/24 8:20:20 | 0x0 | 目安に無い |
| ClaudeHomeBackupRetry | Ready | | 1999/11/30 0:00:00 | 0x41303 | 目安に無い（一度も走っていない） |
| ClaudeOskAtLogon-w963 | Ready | | 2026/12/24 20:45:45 | 0x41306 | 要る |
| ClaudeUpdate | Ready | | 2026/12/24 14:40:40 | 0x41306 | 要る |
| ClaudeYtShinchakuNotify-w958 | Ready | | 2026/12/24 9:30:30 | 0x0 | 一代目用（毎日。分おきではない） |
| ClaudeYtShinchaku-w958 | Ready | | 2026/12/24 8:20:20 | 0x0 | 一代目用（毎日。分おきではない） |
| ClaudeYume | Disabled | | 2026/12/24 8:20:20 | 0x0 | 一代目用（無効） |
| ClaudeBoard | Disabled | PT10M | 2026/12/24 12:20:20 | 0x0 | 一代目用（無効） |
| ClaudeHookHeartbeat | Ready | PT10M | 2026/12/25 0:18:18 | 0x0 | 目安に無い（0015：一代目の置き場へは書かない） |
| ClaudeMimawari-w953 | Ready | PT10M | 2026/12/25 0:19:19 | 0x0 | 一代目用 ★ |
| ClaudeNidaime | Ready | PT10M | 2026/12/25 0:12:12 | 0x0 | 要る |
| ClaudeShiyouGendo | Disabled | PT10M | 2026/12/24 12:18:18 | 0x0 | 一代目用（無効） |
| ClaudeJamWatch | Running | PT1M | 2026/12/25 0:20:20 | 0x41301 | 一代目用 ★（読んだ時に走っていた。Ready ではないが有効） |
| ClaudeRevive | Ready | PT1M | 2026/12/25 0:20:20 | 0x0 | 要る |
| ClaudeSweepChecks | Disabled | PT20M | 2026/12/24 8:31:31 | 0x0 | 目安に無い（止めた 4 本の一つ） |
| ClaudeWatchNotify | Ready | PT2M | 2026/12/25 0:19:19 | 0x0 | 一代目用 ★（0015：台本の頭で役を見て、second なら止まる） |
| ClaudeWindowUnstick | Ready | PT2M | 2026/12/25 0:19:19 | 0x0 | 一代目用 ★ |
| ClaudeDailyReboot | Disabled | PT30M | 2026/12/24 8:20:20 | 0x0 | 目安に無い（止めた 4 本の一つ） |
| ClaudeShadowRun | Disabled | PT3M | 2026/12/24 8:44:44 | 0x0 | 目安に無い（止めた 4 本の一つ） |
| ClaudeYtList | Disabled | PT5M | 2026/12/24 12:15:15 | 0x0 | 一代目用（無効） |

★ は 4 本：ClaudeJamWatch（1 分）・ClaudeWatchNotify（2 分）・ClaudeWindowUnstick（2 分）・ClaudeMimawari-w953（10 分）。どれを止めるかは本人が決める。

## 気づいた事（直していない）

- ClaudeOskAtLogon-w963 と ClaudeUpdate の最後の結果は 0x41306（走りが途中で切られた）。
- ClaudeAfterReboot の最後の結果は 0x1。
- ClaudeHomeBackupRetry は一度も走っていない（0x41303）。
