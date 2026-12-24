# kekka 0022-shitauke-tomari-shirabe
始めた刻 2026-12-24 15:28:53・終えた刻 2026-12-24 15:33:44・machine: first（もう一台が止まっていた間にこちらで済ませた）

読んだだけ。手元の物は変えていない。実地の試しはしていないので、動きは全部「文書にこう書いてある」まで。
「文書」は Claude Code の公の文書。「課題欄」は公の課題の欄（利用者の報告で、今の版で同じかは確かめていない）。

## 1. 終わった・止まった・落ちたを外から知る道

| 道 | 分かる事 | 分からない事 | 元 |
|---|---|---|---|
| SubagentStart／SubagentStop フック | 起きた・返し終えた。agent_id、下請けの記録の道、最後の字が来る | 途中で止められた下請けでは SubagentStop が出ないという報告がある。出ない＝まだ生きている、とは言えない | 文書 Hooks「SubagentStop」／課題欄「SubagentStop does not fire when a background subagent is killed via TaskStop…」 |
| Stop・SubagentStop の入力の background_tasks | 親の会話でまだ飛んでいる背後の仕事の一覧（id・type・status） | フックが走った時の写しだけ | 文書 Hooks「Stop input」（元一つ） |
| StopFailure フック | 番が API の誤りで終わった（rate_limit・server_error など） | 利用者の中断、プロセスの死 | 文書 Hooks「StopFailure」（元一つ） |
| SessionEnd フック | 会話の終わり。reason に clear・resume・prompt_input_exit・other | 既定の持ち時間は 1.5 秒。強制終了で走るかは読んだ範囲に無い | 文書 Hooks「SessionEnd」（元一つ） |
| stream-json の result | その番の終わり。is_error を見る（API 誤りでも subtype は success） | 背後の仕事の知らせで result の後に次の番が始まる事がある。最初の result＝終了ではない | 文書 Run Claude Code programmatically「Stream responses」「Get structured output」（元一つ） |
| stream-json の task_notification | 背後の仕事ごとに completed・failed・stopped。再開時に終わりの記録が無い仕事は reason: unfinished_at_resume | 親のプロセスが生きて出力を読める時だけ | 文書 Agent SDK TypeScript「SDKTaskNotificationMessage」（元一つ） |
| 終わりの番号（claude -p） | 0 は成功、非 0 は失敗。SIGTERM で止めると 143 | 0 でも背後の下請けが 10 分の上限で打ち切られている事がある（stderr に「Background tasks still running」） | 文書 Run Claude Code programmatically「Basic usage」「Background tasks at exit」「Stop a run with SIGTERM」（元一つ） |
| claude agents --json | 会話ごとの pid、busy・waiting・idle、背後の会話の state | 会話の中の下請けは別の行にならない | 文書 Agent view（元一つ） |
| 記録の置き場 | ~/.claude/projects/{project}/{sessionId}/subagents/agent-{agentId}.jsonl | 書き込みは遅れる事がある（非同期と明記されている）。既定 30 日で消える | 文書 Subagents（再開の節）・Hooks「Stop input」の注 |

## 2. /clear・窓を閉じた時、起こした下請けはどうなるか

- /clear の行には「空の文脈で新しい会話を始める」とあるだけで、下請けの扱いは読んだ範囲に書いていない（文書 Commands）。
- 終了の時は「背後の仕事は自動で片付ける」（文書 Interactive mode「How backgrounding works」・元一つ）。下請けを名指しした文ではない。
- 会話を背後へ回した（/background など）場合、プロセスが止まっても・起こし直しても背後の下請けは次のプロセスへ引き継ぐ（文書 Agent view「The supervisor process」・元一つ）。
- /clear を越えて残る仕事がある事は文書にも出る（下請けを起こせる workflow が残れば起こした数の数えを持ち越す。文書 Tools reference・元一つ）。
- 課題欄は食い違う：「/clear が背後の下請けを殺す」（2026-03。自動で閉じられ、直ったかは不明）、「答え終えた下請けが /clear を越えて残る」、「扱いを文書に書いてほしい」（反応なしで閉じ）。→ **今の版の動きは公には決まっていない。**
- -p の走り：背後の下請けは終わるまで待つが、直近の番から 10 分で打ち切る。上限は CLAUDE_CODE_PRINT_BG_WAIT_CEILING_MS（文書 Run Claude Code programmatically・元一つ）。

## 3. 「記録が N 分動かない」で間違える場面と避ける手

確かめた（文書にある）：
- 記録は非同期で遅れる（Hooks の注）。
- API の再試行待ち・使用限度の解除待ちは、長く黙るが生きている。stream-json なら system/api_retry で分かる（Run Claude Code programmatically「Handle API retries」・元一つ）。
- 下請けには元から見張りがある：出力の流れの出来事が途切れると下請けを打ち切り、親へ知らせ、背後なら failed にする。既定 600000ms（10 分）。CLAUDE_ASYNC_AGENT_STALL_TIMEOUT_MS で変える（Agent SDK の Python と TypeScript の「Handle slow or stalled API responses」・Workflows「When an agent stalls and restarts」。同じ公の文書の中の二つ以上の頁）。
- 全体の時間の上限は無い。maxTurns で番の数は抑えられる（文書 Agent SDK hosting「Known limitations」・元一つ）。

見込み（こちらの読み）：
- 長い道具の実行中（重い命令）は記録が動かないので、N 分の判じは誤る。
- /clear 後は「記録が動かない」と「もう居ない」が区別できない。一代目の繰り返しの知らせはこれが元と思われる（台本は見ていない）。

避ける手：
- 起こした時に「生きている一覧」へ書き、終わりの印（SubagentStop・result・終わりの番号）で消す。**SessionEnd（reason=clear を含む）で、その session_id の分を一覧から「打ち切り／不明」に移し、以後は知らせない。**
- 印が出ない止め方があるので、N 分の判じは最後の受け皿に残し、知らせは一件につき一回にする。
- Windows では SIGTERM の扱いが違いうるので、143 が返る前提は実地で確かめる（見込み）。

## 4. 一代目に合う順

1. **フックで生死の帳簿を付ける**：SubagentStart で足し、SubagentStop・StopFailure で締め、SessionEnd（clear を含む）でその会話の分をまとめて外す。確かめた：各フックと reason はある。見込み：/clear 後の誤報はこれで止まる。注意：/clear で下請けが本当に死ぬとは限らないので「落ちた」でなく「会話が切れた」と記す。
2. **claude -p の働き手は親の台本が見る**：pid の生死＋終わりの番号＋stream-json の task_notification と最後の result（is_error）。確かめた：印はある。見込み：働き手にはこれが一番固い。
3. **「動かない」の判じは残し、条件を足す**：帳簿に生きている行がある物だけを見る。N は 10 分より長くする（内蔵の見張りが 10 分で先に締めるため。見込み）。
