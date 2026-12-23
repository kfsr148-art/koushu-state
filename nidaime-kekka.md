# 二代目の直しの結果（nidaime.md への返し）

書いた刻：2026-12-24 08:5x。役：machine-role.txt = second を確かめてから始めた。

## 0 止める 4 本 — 済み

Disable-ScheduledTask で無効にした（消していない）。管理者は要らなかった。
前はどれも Ready、後はどれも Disabled を見た。

- ClaudeShadowRun：Ready → Disabled
- ClaudeDailyReboot：Ready → Disabled
- ClaudeEdgeSweep：Ready → Disabled
- ClaudeSweepChecks：Ready → Disabled

## 1 自動の起動 — 済み（claude.exe を入れた。claude-loop.cmd は走らせていない）

- 元だった道：`~/.local/bin/claude.exe`（claude-loop.cmd 14 行目の `CLAUDE_EXE` の既定）。`Test-Path` は False、`~/.local/bin` のフォルダーそのものも無かった。見込みの通り。
- where claude の答え：`~/AppData/Local/Microsoft/WinGet/Packages/Anthropic.ClaudeCode_Microsoft.Winget.Source_8wekyb3d8bbwe/claude.exe`（winget の物）。
- `irm https://claude.ai/install.ps1 | iex` で入れた。`~/.local/bin/claude.exe --version` → `2.1.357 (Claude Code)` を見た。
- 台本は書き替えていない。在るのに起きない形ではなかったので、1〜5 の探しはしていない。
- 同じ道を字のまま持つ台本（~/.claude 直下の .ps1 / .cmd、直していない）：claude-loop.cmd 1、claude-update.ps1 1、inbox-watch.ps1 1。今は道が在るので、どれも当たる見込み（走らせては確かめていない）。
- daily-reboot.ps1 は在るが、`claude.exe` も `.local\bin` も字では持っていなかった（見込みは外れ）。

## 2 python — 済み

- 前：`python --version` は版を返さず、終了の番号 49。当たっていたのは `~/AppData/Local/Microsoft/WindowsApps/python.exe`（ストアを開くだけの物）。
- `winget install -e --id Python.Python.3.14` で 3.14.11 を入れた（`--scope user`）。
- 入れた後も、この窓から起こした PowerShell では偽物が先に当たったので、使う人の PATH の頭に `~/AppData/Local/Programs/Python/Python314` と `…/Python314/Scripts` を足した。残りは順を変えていない（同じ二つが後ろに在れば除いて重ねないようにした）。前の値の写し：`~/.claude/user-path.bak-20261224.txt`。
- Machine と User の PATH から組み直した新しい PowerShell で `python --version` → `Python 3.14.11`、当たるのは `…/Python314/python.exe` を見た。ログインし直した後の、まったく新しい窓ではまだ見ていない。

## 3 look.js — 済み

- koushu-handan は `~/Desktop/mahjong/koushu-handan` に在った。`.claude/look.js` も在った。
- `~/.claude/look.js` は無かったので写した。写した後、ハッシュが同じなのを見た。

## 終わりに：tashikame.ps1

`~/Downloads/taba/tashikame.ps1` を -WithClaude なしで回した（見るだけ）。通った 25 / 通らない 0。

## 残り（気づいた事・直していない）

- 入れた時の知らせ：`~/.local/bin` が使う人の PATH に無い。claude-loop.cmd などは道を字で持つので困らない見込みだが、画面で `claude` と打つと今も winget の物が当たる。
- 予定表：Claude* は 23 本登録、2 台目でも 19 本が有効のまま（ClaudeAfterReboot、ClaudeBoard、ClaudeCodeAtLogon、ClaudeHomeBackup、ClaudeHomeBackupCheck、ClaudeHomeBackupRetry、ClaudeHookHeartbeat、ClaudeJamWatch、ClaudeMimawari-w953、ClaudeOskAtLogon-w963、ClaudeRevive、ClaudeShiyouGendo、ClaudeUpdate、ClaudeWatchNotify、ClaudeWindowUnstick、ClaudeYtList、ClaudeYtShinchaku-w958、ClaudeYtShinchakuNotify-w958、ClaudeYume）。紙の決めにより 0 の 4 本の他は変えていない。2 台目で要るかは分からん。
- loop-guard が 6/5 で止めた状態を戻したかは、見ていない・触っていない。
- 書き替えた台本は無いので、.bak-20261224 の写しは PATH の分だけ。
