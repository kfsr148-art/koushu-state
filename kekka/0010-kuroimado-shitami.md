# 0010 黒い窓の下見 — 結果

- 始めた刻：2026-12-24 11:31（待ちの台本が見つけた）
- 終えた刻：2026-12-24 11:34
- した事：読んだだけ。claude-loop.cmd は走らせていない。予定の仕事は回していない。何も変えていない。
- 道の使う人の部分は `~` に替えて書いた（それ以外の字はそのまま）。

## 1 ~/.claude/claude-loop.cmd（全部で 45 行）

CLAUDE_EXE を決める行：
```
 14: if not defined CLAUDE_EXE set "CLAUDE_EXE=~\.local\bin\claude.exe"
```
`--remote-control` の行：
```
 35: call "%CLAUDE_EXE%" %RESUME% --permission-mode auto --remote-control koushu-handan "%BOOT_PROMPT%"
```
作業の場所（cd）の行：**この台本の中には無い**。場所は呼ぶ側（ClaudeCodeAtLogon）の `start … /D "~\Desktop\mahjong\koushu-handan"` で決まる（下の 2）。

落ちた後に起こし直す行：
```
 22: :loop
 36: powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%GUARD%" -Tag "%LOOP_TAG%"
 37: if errorlevel 2 goto stop
 39: echo [claude-loop] restarting in %LOOP_SLEEP% seconds ... (Ctrl-C to stop)
 40: timeout /t %LOOP_SLEEP% /nobreak >nul
 41: goto loop
```
参考（同じ輪の中の行）：
```
 15: if not defined LOOP_SLEEP set "LOOP_SLEEP=10"
 21: if not defined GUARD set "GUARD=~\.claude\loop-guard.ps1"
 28: for /f "usebackq delims=" %%a in (`powershell.exe -NoProfile -ExecutionPolicy Bypass -File "%PICK%"`) do set "RESUME=%%a"
 32: if not defined BOOT_PROMPT set "BOOT_PROMPT=boot: read ~/.claude/inbox.txt and take every unprocessed [ ] item oldest first, then proceed with each one (do not stop after reading)"
 34: echo %date% %time% call claude %RESUME%>>"~\.claude\claude-loop-start.log"
```

## 2 予定の仕事

| | ClaudeCodeAtLogon | ClaudeRevive |
|---|---|---|
| 有効か | 有効（Ready） | 有効（Ready） |
| 起こす物 | `cmd.exe /c start "麻雀 攻守判断 (Claude Code)" /D "~\Desktop\mahjong\koushu-handan" cmd.exe /k ~\.claude\claude-loop.cmd` | `wscript.exe //B //Nologo "~\.claude\run-hidden.vbs" "…\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "~\.claude\revive-claude.ps1"` |
| きっかけ | ログオンの時 | 2026-09-11 19:58:25 から 1 分おき |
| 最後に回った刻・結果 | 12-24 08:28:28・0 | 12-24 11:31:31・0 |
| 次に回る刻 | 無し（ログオンの時だけ） | 12-24 11:32:32 |
| 電池の時は始めない | 無し（False） | 無し（False） |
| 電池になったら止める | 無し（False） | 無し（False） |
| 使う人がログインしている時だけ | はい（LogonType = Interactive・権限 Limited） | はい（同じ） |
| ほか | 重ねて起こさない（IgnoreNew）・時間の上限なし | IgnoreNew・上限 2 分 |

ClaudeRevive の revive-claude.ps1 は、claude が 0 本の時に ClaudeCodeAtLogon の形で起こす作り（台本の中の書き添えより）。claude-loop の cmd が生きていれば起こさない（195・202 行）。

## 3 版と claude --help

- `~/.claude/bin`：claude の本体は**無い**。在るのは `rtk`・`skill-doctor`（どちらも 1 バイト・12-24 00:29）だけ。
- `~/.local/bin/claude.exe`：**2.1.357**（nidaime.md の 1 で 08:4x に入れた物）
- 参考：winget の claude.exe は 2.1.356。今この会話で動いているのはこちら。
- `claude --help`（~/.local/bin の 2.1.357）で字がある行：
```
  -n, --name <name>                     Set a display name for this session
                                        (shown in the prompt box, /resume
  --remote-control [name]               Start an interactive session with Remote
                                        Control enabled (optionally named)
  --remote-control-session-name-prefix <prefix>
      Prefix for auto-generated Remote Control session names (default: hostname)
```
`remote-control` という下の指令（行の頭が `remote-control`）は help に**無い**。

## 4 cd する場所

`~\Desktop\mahjong\koushu-handan`：**在る**。

## 5 ~/.claude.json

- `~\Desktop\mahjong\koushu-handan`：projects に**無い**（hasTrustDialogAccepted が無い）
- `~`：projects に**無い**（hasTrustDialogAccepted が無い）
- projects に在るのは `~/Downloads/taba` の 2 つ（大文字と小文字のドライブ名で重なっている）だけで、どちらも true。
- `remoteControlAtStartup`：**無い**
- 参考：この .claude.json は、Windows PowerShell の ConvertFrom-Json では読めない（大文字と小文字だけが違う同じ道が二つあるため）。node では読めた。

## 6 今動いている claude.exe（11:3x）

| pid | 起きた刻 | 親 | 親の起きた刻 |
|---|---|---|---|
| 7588 | 08:41:00 | powershell.exe | 08:40:23 |
| 9676 | 08:42:41 | claude.exe（7588） | 08:41:00 |

- 2 本ともこの会話の claude（winget の物）。黒い窓（claude-loop）から起きた claude は**無い**。
- claude-loop の cmd（pid 9052・08:29:36 に起きた）は残っているが、子は conhost だけで、claude も loop-guard も動いていない。輪は止まった後で `cmd /k` の窓だけが開いている見込み。今日 claude-loop-start.log に「call claude」が 15 回あり、最後は 08:35:39（.local の claude を入れる前）。
- 空きメモリ：942 MB（全部 3,970 MB）

## 7 簡易編集モード（QuickEdit）

- `HKCU\Console`：QuickEdit = **1**（オン）
- 窓ごと：
  - `%SystemRoot%_System32_WindowsPowerShell_v1.0_powershell.exe`：1
  - `%SystemRoot%_SysWOW64_WindowsPowerShell_v1.0_powershell.exe`：1
  - `Git Bash`：無い
  - `Git CMD`：無い
- cmd.exe の窓ごとの値は無いので、`HKCU\Console` の 1 が効く見込み。

## 気づいた事（直していない）

- 黒い窓を今起こすと、`~\Desktop\mahjong\koushu-handan` は信じる場所として通っていないので、初めに「このフォルダーを信じますか」の問いで止まる見込み（確かめていない）。
- 簡易編集モードがオンなので、黒い窓の中を一度押すと、選んだ形のまま claude の出力が止まる見込み（確かめていない）。
- claude-loop の窓（pid 9052）が開いたままなので、ClaudeRevive は「輪の窓が生きている」と見て起こさない見込み（revive-claude.ps1 の 186〜202 行の作りから読んだ・ログは見ていない）。

## 出来なかった事

無し。
