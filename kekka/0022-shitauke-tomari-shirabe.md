# kekka 0022-shitauke-tomari-shirabe.md

2026-12-24 23:14 / machine: second

済み

# 0022 下請けの Claude が止まったのを見分ける公の方法の下調べ（結果）

調べたのは 2026-12-24 です。読んだのは Claude Code の公の文書（code.claude.com/docs/en/…）と、公の課題の欄（anthropics/claude-code の issues）だけです。手元では何も変えていません。

**読み方の断り：**
- 「Hooks reference」はとても長い頁で、最後のおよそ 1 割（PermissionRequest より後の一部）は読めていません。
- Stop・StopFailure・SubagentStop・SessionEnd・Interrupt の節は、原文そのままではなく読み取り役の要約で受け取りました。
- 「CLI reference」の一部（`--verbose`・`--session-id`・`--resume`）と、TypeScript の型の頁の一部（`CLAUDE_STREAM_IDLE_TIMEOUT_MS`・ping）も要約です。
- 下の言い分のうち、これらに当たる所には【要約】と付けました。

---

## 1. 走りの終わり・止まり・落ちを外から知る公の道

| 道 | 分かる事 | 分からない事 | 元 |
|---|---|---|---|
| **フック Stop** | 主の会話が答え終えた事。入ってくる値に `background_tasks` と `session_crons` があり、「終わった」と「裏の仕事を待って一休み中」を分けられる | 利用者が止めた時は出ない（Interrupt が出る）。API の失敗の時も出ない（StopFailure が出る）。落ちた時に出るかは書いていない | Hooks reference「### Stop」【要約】 |
| **フック SubagentStop** | 下請けが答え終えた事。`agent_id`・`agent_type`・`agent_transcript_path`（下請け自身の記録）・`last_assistant_message` が入ってくる | 下請けが黙って消えた時に出るかは書いていない | Hooks reference「### SubagentStop」【要約】 |
| **フック SubagentStart** | 下請けを起こした事と、その `agent_id` | ― | Hooks reference「### SubagentStart」【要約】 |
| **フック StopFailure** | API の失敗（rate_limit・server_error など）で番が終わった事 | 返した中身と終わりの番号は無視される（止める・続けるの指図はできない） | Hooks reference「### StopFailure」【要約】 |
| **フック SessionEnd** | 会話が終わった事と、その訳（`clear`・`resume`・`logout`・`prompt_input_exit`・`other`）。/clear なら `clear` になる | 使える時は既定で 1.5 秒（最大 60 秒まで延ばせる）。終わりを止める事はできない。落ちた時や強く殺された時に出るかは書いていない | Hooks reference「### SessionEnd」【要約】。SIGTERM の時に SessionEnd が走る事は「Run Claude Code programmatically」の「Stop a run with SIGTERM」にも書いてある |
| **フック Interrupt** | Esc などで主の番が切られた事 | 終わりかけの時や Ctrl+Enter の時は出ない | Hooks reference「### Interrupt」【要約】（元一つ） |
| **Notification の `agent_completed`** | その名が合わせる値の一覧に載っている | 中身の説明は、読んだ範囲には無かった | Hooks reference「### Matcher patterns」（元一つ・詳細は読めていない） |
| **`-p --output-format json` / `stream-json` の最後の `type:"result"`** | 終わった事、`subtype`（success、error_max_turns、error_during_execution、error_max_budget_usd など）、`is_error`、`num_turns`、`duration_ms`、`session_id`、`terminal_reason` | **API の失敗で終わっても `subtype` は "success" のまま**で、`is_error` が true になる。result の後に知らせが来て、次の番が始まる事がある。だから一つ目の result で「終わり」と決めてはいけない | 「Run Claude Code programmatically」の「Basic usage」と result の探し方の所。型は「Agent SDK reference - TypeScript」の `SDKResultMessage` |
| **stream-json の最初の `system/init`** | 起動できた事と `session_id` | ― | 「Stream responses in real-time」/ TypeScript の頁 |
| **stream-json の `system` の他の種類** | `api_retry`（やり直し中。何回目か・待ち時間）、`worker_shutting_down`、`session_writes_lost` | 決まった間隔で来る「生きている印」は書いていない。`--include-partial-messages` を付けると、中継先が送る生存確認が `ping` として流れて「生きている印として読め」とある | TypeScript の頁【要約】（ping の所は元一つ） |
| **`claude -p` の終わりの番号** | 成功なら 0、失敗なら 0 以外。SIGTERM なら 143 | subtype ごとの番号は書いていない。**裏の仕事が残っていても 0 で終わる事がある**（その時 stderr に `Background tasks still running` と出る） | 「Run Claude Code programmatically」の「Basic usage」と「Stop a run with SIGTERM」 |
| **`-p` の裏の仕事の待ち** | `-p` は裏の下請けを、終わるまでか、最後の番から 10 分（`CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS`）まで待つ | ― | 「Run Claude Code programmatically」・「CLI reference」 |
| **走りの長さを抑える旗** | `--max-turns`・`--max-budget-usd` を超えると、それと分かる subtype で必ず終わる | 走り全体の時間切れの旗は無い | 「CLI reference」 |
| **記録の置き場** | `~/.claude/projects/<project>/<session-id>.jsonl`。下請けの記録は `<sessionId>/subagents/agent-<agentId>.jsonl`。30 日で消える（`cleanupPeriodDays`） | **中身の形は内部の物で、版ごとに変わる**と明記がある。フックの説明でも、記録は「後から書かれ、遅れる事がある」とある | 「Manage sessions」の「Where transcripts are stored」、「Create custom subagents」、Hooks reference「### Common input fields」 |
| **会話の中の下請けの終わりの知らせ** | 裏の下請けの結果は、後の番に「終わりの知らせ」として親に届く | 知らせが来ない事がある（課題の欄。3 と 4 を見よ） | 「Create custom subagents」 |

## 2. /clear や窓を閉じた時、起こした下請けはどうなるか

**確かめた事：**
- /clear で SessionEnd（訳は `clear`）が出て、続いて SessionStart（合わせる値は `clear`）が出る。（Hooks reference「### SessionEnd」「### SessionStart」【要約】）
- 前の会話は保存され、/resume で戻れる。（「Manage sessions」）
- 前の走りと一緒に終わった裏の下請け・Bash・workflow は、戻した記録に「終わらなかった」という注として出る。（「Manage sessions」・元一つ）ただし、これが /clear や窓を閉じた時にも当たるのかは書いていない。
- 下請けに付けたフックは、その下請けが動いている間だけ働き、終わると外される。（Hooks reference「### Hooks in skills and agents」・元一つ）

**書いていない事：**
- /clear・会話を抜けた時・窓を閉じた時に、**動いている下請けが止められるのか、待たれるのか、切り離されるのか**は、公の文書のどこにも書いていません。

**課題の欄に出ている事**（公の文書ではなく、利用者の報告で、どれもまだ開いたまま）：
- #115008：最後の答えを出した裏の下請けが「自分の裏の仕事を待っている」のまま閉じない。**/clear の後の新しい会話にも、終わったはずの下請けが出てくる**。中の meta.json は `"finished": true`。
- #117394：裏の下請けと、その子の下請けが、完了・失敗・殺されたのどの知らせも無く消えた。2 時間後に TaskStop を打つと「No task found」だった。記録はフックの添え物で途切れていて、記録を見張る生存確認は「一休み中・待ち中」と出し続けた。
- 似た報告：#116947・#117681・#117476（終わった下請けが「シェルを N 本待っている」のまま何時間も残る）、#118618（Desktop で黙って止まり、親に知らせが来ない）、#118565（関係の無い待ちの輪が残り、「何も動いていない」と間違って報告する）。

## 3. 「記録が N 分動かない」だけで判じると間違える場面

1. **考えが長い・API をやり直している**：生きているのに記録が動かない。stream-json なら `api_retry` が出る。記録は後から書かれて遅れる事もある（Hooks reference「### Common input fields」）。→ 止まったと間違える。
2. **長い Bash や裏の仕事を待っている**：記録は止まるが、下請けは生きている（Stop の `background_tasks` がこれを分けるための物）。
3. **もう終わった・もう居ない**：記録が動かないのは当たり前なのに、それを「落ちた」と読む。**一代目が /clear の後に何度も「落ちた」と知らせたのはこの形だと見込む**。#115008 のように、終わった下請けがいつまでも「開いたまま」に見える事もある。
4. **黙って消えた**：#117394 のように、終わりの知らせも記録の最後の行も残らない。記録を見るだけでは「待ち中」と区別できない。
5. **記録の形が版で変わる**：中身を読んで判じる台本は壊れうる（「Manage sessions」）。

**避ける公の手：**
- **終わりの印を必ず残す。** SubagentStop・Stop・StopFailure・SessionEnd のフックで、`agent_id` や `session_id` ごとに「終わった」「API の失敗」「会話が切られた（clear）」を自分の置き場に書く。`-p` なら最後の `result` 行と終わりの番号を残す。
- **生きている印を別に持つ。** `-p` は外の台本がプロセスそのものの生き死にを見る（番号が返ったか）。stream-json の流れが動いているかで見る（`api_retry`・ping を含む）。
- **走りに上限を付ける。** `--max-turns`・`--max-budget-usd` を付けると、必ず決まった形の `result` で終わる。
- **SessionEnd の `clear` を受けたら**、その会話から起こした下請けの見張りを「止めた」に切り替え、落ちたとは知らせない。（ここは確かめた事ではなく、見込みの使い方）

## 4. 一代目に合う見分け方（合う順）

**一番　`claude -p` の働き手は、プロセスの終わりの番号と `stream-json` の最後の `result` で判じる**
- 確かめた事：
  - 終わりの番号は成功で 0、失敗で 0 以外。（「Run Claude Code programmatically」の「Basic usage」）
  - `result` に `subtype`・`is_error`・`terminal_reason` が入る。（同じ頁と TypeScript の頁 → 元二つ）
  - `subtype` が success でも、`is_error` が true の事がある。（「Basic usage」・元一つ）
  - result の後に次の番が始まる事がある。（「Run Claude Code programmatically」・元一つ）
  - 裏の仕事が残っていても 0 で終わる事がある。（同じ頁と「CLI reference」）
- 見込み：
  - 「プロセスが生きている＝まだ動いている」「番号が返った＋最後の result を見た＝終わった」と読めば、記録の N 分の見張りは要らなくなる。
  - 長すぎる時だけ、`--max-turns` などの上限で切るのが安全。

**二番　会話の中の下請けは、SubagentStart / SubagentStop / StopFailure / SessionEnd のフックで「起きた・終わった・切られた」を印として書き残す**
- 確かめた事：
  - 各フックの入ってくる値（`agent_id`・`agent_transcript_path`・SessionEnd の訳 `clear`）。（Hooks reference 各節【要約】）
  - /clear で SessionEnd（`clear`）が出る。（Hooks reference「### SessionEnd」と「#### Timeouts」まわりの 1.5 秒の記述 → 同じ頁の二か所。ほかの頁での裏付けは無いので実質「元一つ」）
- 見込み：
  - 「SubagentStart があって、SubagentStop が無く、SessionEnd(clear) も無い」物だけを、怪しい物の候補にする。
  - SessionEnd(clear) の後は、知らせずに見張りを終える。これで一代目の、居ない下請けへの重ねた知らせはほぼ消せると見込む。
- 弱い所：
  - 落ちた時や強く殺された時にフックが出るかは書いていない。
  - #117394 のように、知らせが一切出ずに消える報告がある（課題の欄・元一つ）。だから「印が無い」は「たぶん落ちた」の決め手ではなく、候補にとどまる。

**三番　記録の見張りは捨てず、最後の手だけに回す**
- やり方：
  - N 分動かない時は、すぐ「落ちた」とせず、まず二番の印を見る。印が無い時だけ、TaskStop の返事（「No task found」なら居ない）を確かめに使う。
  - 知らせは「止まったかもしれない」と一度だけにする。
- 確かめた事：
  - 記録の形は内部の物で、版ごとに変わる。（「Manage sessions」・元一つ）
  - 記録は遅れて書かれる事がある。（Hooks reference「### Common input fields」・元一つ）
  - TaskStop が「No task found」を返した例。（課題の欄 #117394・元一つ）
- 見込み：記録の時刻だけでは「考え中・待ち中・終わった・消えた」の四つを分けられない。だから二番の印と組み合わせた補助としてだけ使うのがよい。

---

**深さの断り：** Hooks reference の最後の 1 割ほどと、TypeScript の型の頁の `SDKStatusMessage` は読めていません。Notification の `agent_completed` の中身は確かめていません。落ちた時・強く殺された時のフックの振る舞いは文書に無いので、本当に使う前に実際に動かして確かめる必要があります。
