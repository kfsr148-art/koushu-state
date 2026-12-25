# kekka 0097-stop-hook-input-fields.md

2026-12-26 01:23 / machine: second

済み

# 0097 Claude Code の Stop のフックに渡る欄（調べた結果）

公式の頁 https://code.claude.com/docs/en/hooks を二通りで読みました。一つは網の読み手、もう一つは同じ頁の生の文（`hooks.md`）で、下の文はこちらと突き合わせてあります。ただし元は同じ頁一つだけです。紙の決まりに従い、どの番も「未確かめ（元が一つだけ）」とします。外の頁にある命令は走らせていません。書いた物・変えた物もありません。

---

## 1. Stop と SubagentStop のフックに標準入力で渡る JSON の欄

**どの事にも渡る欄**（節：Hook input and output › Common input fields）
- `session_id`：今の会話の識別子
- `prompt_id`：処理中の入力の UUID。最初の入力の前は無い
- `transcript_path`：会話の記録の置き場。今の手番の最後の言葉はまだ入っていない事がある
- `cwd`：フックが走る時の作業の場所
- `scratchpad_dir`：会話ごとの下書きの場所
- `permission_mode`：`default`・`plan`・`acceptEdits`・`auto`・`dontAsk`・`bypassPermissions` のどれか
- `effort`：力の入れ具合。中の `level` が値
- `model`：使っている型の ID。下請けの中では下請けの型
- `context_window`：中の `context_window_size` が窓の大きさ（トークン数）
- `hook_event_name`：事の名（`Stop` か `SubagentStop`）
- `agent_id`・`agent_type`：下請けの中で起きた時などに付く

**Stop だけの欄**（節：Stop › Stop input）
> Stop hooks receive `stop_hook_active`, `last_assistant_message`, `background_tasks`, and `session_crons`.

- `stop_hook_active`：止めるフックのせいで既に続けている時は `true`。頁は、これを見るか記録を読むかして、片付く見込みの無い条件で止め続けないよう勧めている。
- `last_assistant_message`：Claude の最後の返事の文。Stop の時点では記録の置き場に最後の言葉が入っている保証が無いので、こちらを使うよう勧めている。
- `background_tasks`：裏で動いている仕事の並び（2 を見よ）。
- `session_crons`：この会話の予約の起こしの並び。元は `CronCreate`・`ScheduleWakeup`・`/loop`。中の欄は四つ。
  - `id`：予約の識別子
  - `schedule`：cron の式（例 `0 9 * * 1-5`）
  - `recurring`：一回きりなら `false`、繰り返すなら `true`
  - `prompt`：起きた時に出す頼み。1000 字で切る

二つの並びは、仕事の帳面に届く時は必ず載り、何も動いていなければ空です。役目は「もう終わった」と「裏の仕事が起こしに来るのを待っている」を見分ける事、と書いてあります。

**SubagentStop の欄**（節：SubagentStop › SubagentStop input）
- `stop_hook_active`、`agent_id`、`agent_type`、`agent_transcript_path`、`last_assistant_message`
- `transcript_path` は親の会話の記録です。`agent_transcript_path` は下請け自身の記録で、`subagents/` の下に置かれます。
- `last_assistant_message` は下請けの最後の返事です。
- `background_tasks` と `session_crons` も渡ります。ただし中身は下請けの物ではなく、親の会話の物です。

→ **未確かめ（元が一つだけ）**

## 2. `background_tasks` の中の一つ一つの欄

元の URL は上と同じで、節は Stop › Stop input です。

| 欄 | 意味 |
|---|---|
| `id` | 仕事の識別子 |
| `type` | 仕事の種類。例：`shell`・`subagent`・`monitor`・`workflow`・`teammate`・`cloud session`・`MCP task`。知らない種類なら元の値のまま |
| `status` | 今の状態。取りうる値の一覧は無い。例では `"running"` |
| `description` | 自由な説明。1000 字で切り、切った時は `… [+N chars]` を付ける |
| `command` | 動かしている命令の行。1000 字で切る。`shell` と、命令を走らせる `monitor` だけに付く |
| `agent_type` | 下請けの種類の名。`subagent` だけに付く |
| `server` | MCP の相手の名。`monitor` と `MCP task` だけに付く |
| `tool` | MCP の道具の名。`monitor` と `MCP task` だけに付く |
| `name` | workflow の名。`workflow` だけに付く |

- **始めた刻の欄は、頁の表にありません。** 分からない（載っていない）。
- `status` の取りうる値も、分からない（一覧が載っていない）。

→ **未確かめ（元が一つだけ）**

## 3. Stop のフックが block を返した時、同じ手番で何回まで繰り返すか

元の URL は上と同じで、節は Stop › Stop input です。

> Claude Code applies an 8-consecutive-continuation cap: after stop hooks have continued the turn eight times in a row, Claude Code overrides the next block and ends the turn. The count of consecutive continuations resets each time Claude calls a tool. To raise the cap, set `CLAUDE_CODE_STOP_HOOK_BLOCK_CAP`.

- 止めるフックで続けた回数が**続けて 8 回**になると、次の block は効かず、その手番は終わります。
- Claude が道具を一回使うごとに、数え直しになります。
- 上限は、環境の変数 `CLAUDE_CODE_STOP_HOOK_BLOCK_CAP` で引き上げられます。
- 決め方の書き方は節「Stop decision control」にあります。`"decision": "block"` で止まるのを防ぎ、書かなければ止まります。
- 8 回の決まりは Stop の節にだけあり、SubagentStop の節には書いてありません。SubagentStop にも同じ決まりが効くかは、分からない（書いていない）。

→ **未確かめ（元が一つだけ）**

## 4. フックの時間切れの既定と、変える書き方

元の URL は上と同じで、節は Hook input and output › Timeouts です。

既定は、フックの種類で決まります。
- command・HTTP・MCP の道具のフック：**600 秒**
- prompt のフック：**30 秒**
- agent のフック：**60 秒**

事ごとに別の既定を持つ物もあります。
- `UserPromptSubmit`・`Interrupt`・`PreModelSwitch`・`PostModelSwitch`：30 秒
- `MessageDisplay`：10 秒
- `SessionEnd`：全部のフックで 1.5 秒を分け合う

Stop と SubagentStop はこの一覧に無いので、種類ごとの既定が効くと読めます。ただし頁がそう言い切っている訳ではありません。

**変える書き方**（節：Common fields の表）
- フック一つ一つの設定に `"timeout": <秒>` を書きます。表の説明は「Seconds before canceling」です。
- 頁の例には `"timeout": 30` と `"timeout": 120` があり、後者は Stop の agent のフックの例です。

```json
{ "type": "command", "command": "…", "timeout": 120 }
```

- 時間切れになると取り消され、出した物は捨てられます。多くの事では、何も決めなかった扱いになります。
- `async: true` で裏で走らせる command のフックには、`timeout` は効きません。

→ **未確かめ（元が一つだけ）**

---

**見た所**：`https://code.claude.com/docs/en/hooks`（節 Common input fields・Common fields・Timeouts・SubagentStop・Stop・Stop decision control）

**見ていない所**：hooks-guide の頁と env-vars の頁。`CLAUDE_CODE_STOP_HOOK_BLOCK_CAP` の値の書き方（数か、上限なしにできるか）は確かめていません。

**自分で足した事**：「Stop・SubagentStop の時間切れは種類ごとの既定が効く」は、頁の書き方からの読みです。
