# kekka 0025-kimeoki-tebiki
始めた刻 2026-12-24 15:28:58・終えた刻 2026-12-24 15:32:42・machine: first（もう一台が止まっていた間にこちらで済ませた）

元は Claude Code の公の手引き（code.claude.com の docs）の Hooks・Memory・Subagents の三頁。同じ作り手の手引きなので、どれも「元一つ」（頁をまたいで合う所はその旨を書く）。手元の設定は変えず、実地の試しもしていない。

## 1. InstructionsLoaded の入力の欄（Hooks「InstructionsLoaded input」「Common input fields」・元一つ）

| 欄 | 意味 |
| :- | :- |
| `file_path` | 読み込まれた決めの書き物の絶対の道 |
| `memory_type` | 範囲：User／Project／Local／Managed |
| `load_reason` | 読まれた訳：session_start／nested_traversal／path_glob_match／include／compact |
| `globs` | 書き物の `paths:` の型（path_glob_match の時だけ） |
| `trigger_file_path` | 後から読み込むきっかけになったファイルの道 |
| `parent_file_path` | include で取り込んだ親の書き物の道 |
| `session_id` | 今の会話の識別子（共通） |
| `prompt_id` | 処理中の指示の識別子（共通・最初の入力の前は無い） |
| `transcript_path` | 会話の記録の道（共通） |
| `cwd` | フックが呼ばれた時の作業の置き場（共通） |
| `scratchpad_dir` | 作業用の一時の置き場（共通・無い事がある） |
| `hook_event_name` | 起きた出来事の名（共通） |
| `agent_id` | 下請けの中で起きた時の識別子（条件つき） |
| `agent_type` | 下請けの種類の名（`--agent` か下請けの中の時） |

共通の欄の表には `permission_mode`・`effort`・`model`・`context_window` もあるが、どれも「全部の出来事に来るわけではない」欄で、この出来事に来るという記載はない（この節の入力の例にも無い）。飾りの扱い：このフックは止めたり変えたりできない（「InstructionsLoaded decision control」）。

## 2. 下の置き場の決めは下請けにも読まれるか
**読まれる（下請けがその置き場のファイルを扱った時に後から）**。"a subdirectory's `CLAUDE.md` and matching path-scoped rules still load when the subagent works with files there"（Subagents「What loads at startup」・元一つ。この文は Explore・Plan・omitClaudeMd の下請けについての物）。ほかの下請けが起こる時に持つのは "every level of the CLAUDE.md hierarchy the main conversation loads"（同じ節）で、下の置き場の後読みについてこの下請けを名指しした文はない（上の文からの見込みでは同じく読まれる）。親の会話が先に読み込んだ下の置き場の分を、起こす時に引き継ぐかは記載なし。

## 3. 順と食い違い
順：起動時の分は上の置き場から作業の置き場へ順につなぎ（上書きでなく足す。同じ置き場では CLAUDE.local.md が後）、下の置き場の分は起動時には入らず、その中のファイルを読む・書く・直す時に後から入る（Memory「How CLAUDE.md files load」・元一つ）。食い違い：どちらが勝つという決まりはなく "if two instructions contradict each other, Claude may pick one arbitrarily"（Memory「Write effective instructions」、同じ趣旨が「Claude isn't following my CLAUDE.md」にもある。前の節は下の置き場の書き物を名指しで含む・元一つ）。

補足（同じ頁）：下の置き場の書き物には一枚ごとの字数の上限があり超えた分は読み込まれない（「Claude ignores the end of my subdirectory CLAUDE.md」）。`/compact` の後は、その置き場のファイルにまた触れるまで戻らない（「Instructions seem lost after /compact」）。

結び：下の置き場の決めは下請けもそこのファイルを扱えば読むが、上との食い違いに優先の決まりはないので、食い違わせないのが唯一の手。
