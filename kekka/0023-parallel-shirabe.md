# kekka 0023-parallel-shirabe.md

2026-12-24 23:45 / machine: second

済み

「Parallel for Claude Code」（コマンド名 cc-parallel、最新の版 v0.2.47）の説明の頁と docs の節を原文で読みました。手元には何も入れておらず、何も打っていません。

1. **要る環境**：書いてある言葉「You need bash 4+, tmux 3+, git, and Claude Code installed and signed in (`claude` on your PATH). Parallel runs on Linux, on macOS and on Windows inside WSL2」（頁「Parallel for Claude Code」の節「Install」）
2. **Windows で動くか**：WSL2 の中でだけ動きます。書いてある言葉「tmux needs a Unix terminal, so on Windows Parallel runs inside WSL2.」、Git Bash については「These are not supported: Git Bash has no tmux, and Parallel is tested only inside WSL.」（頁「Parallel for Claude Code」の節「Windows」、手引き「Parallel on Windows (WSL2)」の節「Git Bash, MSYS2 and Cygwin」）
3. **許しの扱い**：初めは普段の Claude Code と同じで、許しを広げる作りではありません。広げるかどうかは使う人が自分で決めます。書いてある言葉「By default each lane asks for permission as Claude Code normally does.」「You may set `CLAUDE_FLAGS="--dangerously-skip-permissions"` so lanes run unattended. That gives every agent full command access inside its worktree and beyond.」、勧めているのは「A safer way to run lanes with few prompts is Claude Code's auto mode (`CLAUDE_FLAGS="--permission-mode auto"`)」（頁「Parallel for Claude Code」の節「Permissions: read this」、手引き「Fewer prompts, leaner lanes: auto mode and skills」の節「1. Auto mode instead of yes/no prompts」）
4. **空きメモリで止める・数を絞る仕掛け**：あります。どれも初めは切ってあり、設定で入れます。書いてある言葉「the relay also holds launches while available RAM is under `HOLD_MIN_FREE_MB` MB」（`HOLD_MIN_FREE_MB` は空きメモリがこの値を下回ると新しい起動を止める設定）、重い作業の数を絞るのは「At most this many heavy builds or test runs at once on this machine (`auto`: by its CPU and RAM)…and only with enough RAM available.」、並べる数の上限は「`PLAN_MAX_LANES` | `8`」と「tiles up to nine lanes on one screen」（頁「Parallel for Claude Code」の節「Configuration」と「What it does」、手引き「Build slots: not every lane building at once」と「Lanes that follow capacity」）

一つ書き添えます。この手元は Windows の Git Bash なので、そのままでは動きません。WSL2 を入れる必要があり、その時には管理者の PowerShell で `wsl --install -d Ubuntu` を打つことになります。
