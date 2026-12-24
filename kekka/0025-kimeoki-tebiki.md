# kekka 0025-kimeoki-tebiki.md

2026-12-25 00:42 / machine: second

済み

# 0025 Claude Code の手引きの下調べ：決めの置き場とフック（結果）

手元は何も変えていません。読んだのは手引きの「フック」「記憶」「下請け（サブエージェント）」の三つの頁で、関わる節は原文をそのまま読みました。下請けに読まれるかどうかは「記憶」の頁にほとんど書かれていないため、「下請け」の頁の節も合わせて読みました。

## 1. InstructionsLoaded の入力の欄（節「InstructionsLoaded」→「InstructionsLoaded input」、「Common input fields」）

**この出来事だけの欄**

| 欄の名 | 一言の意味 |
|---|---|
| `file_path` | 読み込まれた決めの書き物の絶対の置き場 |
| `memory_type` | 書き物の置き場の種類。値は `"User"`・`"Project"`・`"Local"`・`"Managed"` のどれか |
| `load_reason` | 読み込まれた訳。値は `"session_start"`・`"nested_traversal"`・`"path_glob_match"`・`"include"`・`"compact"` のどれか（`compact` は会話を縮めた後の読み直し） |
| `globs` | 書き物の頭書き `paths:` の型。`path_glob_match` で読まれた時だけ付く |
| `trigger_file_path` | 後から読まれた時に、きっかけになった書き物の置き場 |
| `parent_file_path` | 取り込み（`include`）で読まれた時に、取り込んだ親の書き物の置き場 |

**どの出来事にも共通の欄**（この出来事の例に載っているもの）

| 欄の名 | 一言の意味 |
|---|---|
| `session_id` | 今の会話の識別子 |
| `transcript_path` | 会話の記録の置き場（書き込みが遅れることがある） |
| `cwd` | フックが動いた時の作業の置き場 |
| `hook_event_name` | 出来事の名。ここでは `"InstructionsLoaded"` |

**共通の欄だが、この出来事に付くかは書かれていないもの**
- `prompt_id`、`scratchpad_dir`、`permission_mode`、`effort`、`model`、`context_window`、`agent_id`、`agent_type`（`agent_id` と `agent_type` は、下請けの中でフックが動いた時に付く欄）
- `permission_mode` には「Not all events receive this field」とあります。`effort`・`model`・`context_window` は道具を使う系の出来事に付くと書かれています。この出来事の例の JSON には、どれも載っていません。

**付け足し（同じ節）**
- 絞り込み（matcher）は `load_reason` に当てて選びます。
- 止めたり変えたりはできず、出力は捨てられます。「audit logging, compliance tracking, or observability」（記録・見張り）向けです。

## 2. 置き場ごとの決めの書き物は下請けにも読まれるか

一行目の答えは、手伝いを頼む時の下請けの種類で分かれます。

- **自作の下請け（普通の起こし方）：読まれる** — 節「What loads at startup」。「every level of the CLAUDE.md hierarchy the main conversation loads, including `~/.claude/CLAUDE.md`, project rules, `CLAUDE.local.md`, managed policy files」
- **組み込みの Explore・Plan・web-fetch：最初は読まれない** — 同じ節。「The built-in Explore, Plan, and `web-fetch` agents skip this.」
- **`omitClaudeMd` を付けた下請け：管理の置き場の分だけ読まれる** — 同じ節。「loads only the managed policy files, or none at all when the definition comes from managed settings」
- **入れ物の中の下の置き場の書き物（下の置き場の CLAUDE.md と、置き場を絞った決め）：その場所の書き物を触った時に読まれる** — 同じ節。Explore・Plan・`omitClaudeMd` の下請けについて「a subdirectory's `CLAUDE.md` and matching path-scoped rules still load when the subagent works with files there」。普通の下請けにも同じように読まれるという、はっきりした一文は見つけられませんでした。
- **本人用の決め（`~/.claude/rules/`）：記載なし** — 同じ節の並びには `~/.claude/CLAUDE.md` と project rules しか名が挙がっていません。
- **記憶の頁の側：記載なし** — 節「When Claude Code reads AGENTS.md」に「subagents that start without project instructions start without these files too」とあるだけで、CLAUDE.md の置き場ごとの扱いは書かれていません。
- **手引きが勧めるやり方** — 同じ節。「If a rule must … restate it in the prompt you give Claude when delegating.」（どうしても届けたい決めは、頼み書きに書き直して渡す）

## 3. 下の置き場の書き物が読まれる時の順と、食い違った時の扱い

- **順** — 節「How CLAUDE.md files load」。
  - 起動の時は、一番上の置き場から作業の置き場へ下りながら読みます。「instructions closer to where you launched Claude are read last」
  - 同じ置き場の中では `CLAUDE.local.md` を `CLAUDE.md` の後に読みます。
  - 作業の置き場より下にある書き物は、起動の時には読みません。「loads each one once Claude reads, writes, or edits another file in that subdirectory」（その場所の書き物を読む・書く・直す時に、初めて読む）
  - 置き場を絞った決めは、合う書き物を読み書きした時に読みます（節「Path-specific rules」）。
- **食い違い** — 「All discovered files are concatenated into context rather than overriding each other.」（同じ節。上書きはせず、全部つないで入れる）
  - 「if two instructions contradict each other, Claude may pick one arbitrarily」（節「Write effective instructions」。どちらを取るかは決まらない）
  - 本人用と入れ物の決めについても「Neither set overrides the other … Claude may follow either one」（節「User-level rules」）
  - 「下の置き場の方が勝つ」という決まりは、手引きのどこにも書かれていません。
- **付け足し** — 後から読まれる下の置き場の書き物が一つの大きさの上限を超えると、頭の部分しか入りません。上限は 200K の窓で 40,000 字です（節「Claude ignores the end of my subdirectory CLAUDE.md」）。

---
読み方の控え：最初の下読みは手伝いの読み取りで、一部が要約されて返ってきました。そのため、表と引いた言葉はすべて、元の頁をもう一度読んで本文で確かめました。読んでいない所は、三つの頁のうちこの問いに関わらない節です。
