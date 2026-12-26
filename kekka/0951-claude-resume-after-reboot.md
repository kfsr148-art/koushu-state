# kekka 0951-claude-resume-after-reboot.md

2026-12-26 19:08 / machine: second

済み

長い会話は、作業の控えを書いてから新しく始めて読ませる方が使用量は少なく済みます。続きから開く形は、前の話を全部そのまま持てるのが強みですが、その分の使用量を毎回払います。どちらにすべきかという決まりは、公式の頁には書かれていません。この一行は、公式の仕組みの説明から出した私の見立てです。

---

## 1. 続きから開く起動の仕方の違いと使い分け

**答え**
- **一番新しい会話**：`claude --continue`（`-c`）。今いるフォルダで一番新しい会話を開きます。`-p` で走らせた会話、SDK の会話、`/loop` の会話は数に入りません。会話が一つも無い時は「No conversation found to continue」と出ます。
- **会話を選ぶ**：`claude --resume`（`-r`）を名前や番号なしで打つと、選ぶ画面が開きます。この画面では次のキーが使えます。
  - `/`：探す
  - `Ctrl+A`：ほかのフォルダの会話も見る
  - `Ctrl+W`：ほかの作業用の写し（worktree）の会話も見る
  - `Ctrl+R`：名前を変える
- **番号や名前で開く**：`claude --resume <名前か番号>`
  - 名前がぴったり合えば、そのまま開きます。
  - 合うものが幾つもある時は、名前を入れた状態で選ぶ画面が開きます。
  - 番号は、今のフォルダとその写しを先に探し、次にほかのフォルダを探します。
  - 始める時に `-n` で名前を付けるか、途中で `/rename` で名前を付けておくと、あとで名前で開けます。
- **会話の中から**：`/resume` でほかの会話に移れます。
- **枝分かれ**：`--fork-session` を付けると、前の話を写した新しい番号の会話になり、元の会話は変わりません。会話の中では `/branch` が同じ働きです。
- **戻るもの**：会話の流れ（言ったこと、道具の使いと結果）、使っていた型、許しの具合（例外あり）、予定に入れた仕事（例外あり）、変更を戻すための控え（checkpoint）が戻ります。
- **戻らないもの**：外の道具の設定（MCP）、プラグイン、足したフォルダ、`--settings`、道具の許し・止めの指定。開く時にもう一度付ける必要があります。
- **使い分け**（私の見立て）：
  - 同じフォルダですぐ続けるなら `-c`
  - 古い会話や別の仕事なら `-r` で選ぶか、名前で開く
  - 元を残して試したいなら `--fork-session` か `/branch`

**元の URL**
- https://code.claude.com/docs/en/sessions#resume-a-session
- https://code.claude.com/docs/en/sessions#what-a-resumed-session-restores
- https://code.claude.com/docs/en/cli-reference#cli-flags
- https://code.claude.com/docs/en/how-claude-code-works#resume-or-fork-sessions

## 2. 起動と同時に最初の頼みを渡す書き方と、出てくる画面

**答え**
- **書き方**
  - `claude "頼み"`：会話を開いて、最初の頼みを渡します。
  - `claude -r "<名前か番号>" "頼み"`：続きから開いて、すぐ頼みを送ります。
  - `claude -c -p "頼み"`：画面を出さずに一番新しい会話の続きを走らせ、終わったら閉じます。
  - `/` で始まる頼みは、起動の行から自動では送られません。ここは頁の要約から取った話で、原文は読み切っていません。
- **出てくる画面**
  - **そのフォルダを信用するかを訊く画面**：まだ信用していないフォルダで出ます。人が答えない起こし方では「Workspace not trusted」で止まります。
  - **会話を選ぶ画面**：`-r` を名前や番号なしで打った時に出ます。
  - **「Resume this conversation?」の画面**：Pro・Max・Ultra の契約で、長い会話を開く時、間が長く空いた後、別の型で開く時に出ることがあります。選べるのは「Resume」（そのまま続ける）と「Start a new conversation」（新しく始める）の二つです。画面には、その会話を読み込むだけで 5 時間ぶんの使用枠の何割を使うかの見積りが出ます。この分は、選んだ時ではなく最初の頼みを送った時に数えられます。
  - **「Resume from summary」がある別の画面**：前もって作られた要約から続けるので、使用量が少なくて済みます。ここで「Don't ask again」を選ぶと、上の画面も出なくなります。
  - **許しを訊く画面**：起動の後、道具を使うたびに出ることがあります。

**元の URL**
- https://code.claude.com/docs/en/cli-reference#cli-commands
- https://code.claude.com/docs/en/sessions（「The "Resume this conversation?" dialog」の節）
- 信用の画面：https://code.claude.com/docs/en/agent-view#dispatch-an-agent-from-your-shell。元が一つだけで、頁の要約から取ったため**未確かめ**。

## 3. 長い会話で、続きから開くのと新しく始めて控えを読ませるのとの違い

**答え**
- **使用量**
  - 続きから開くと、頼みのたびに会話を全部送ります。頁には「一日開いていた会話で一行だけ訊いても、会話全体の使用量がかかる」とあります。
  - 読み込んだ物を覚えておく仕組み（prompt cache）が切れるほど間が空くと、最初の頼みで全部を読み直します。起こし直しの後はこの形になりやすいです。
  - 上の画面で使用枠の何割を使うかが見えるのも、この重さのためです。
  - `/compact`（会話を要約に置き換える）は、要約を作るために会話を全部読むので、それ自体が大きな使用になります。
  - `/clear` で新しく始めるのは使用量がかかりません。新しい会話は前の会話の流れを持たずに始まり、引き継げるのは CLAUDE.md と自動の記憶です。
- **正しさ**
  - 続きから開けば、話・道具の結果・控えがそのまま戻ります。ただし前に要約が入っていた会話は、最後の要約とその後の話から続きます。
  - 要約は頼みと大事なコードは残しますが、初めの方の細かい言い付けは落ちることがあります。ずっと守らせたい事は CLAUDE.md に書くよう勧められています。
  - 控えを書いて新しく始める形の正しさは、控えの出来しだいです。この形そのものを勧める文は公式には見つかりませんでした。

**元の URL**
- https://code.claude.com/docs/en/costs#why-usage-climbs-in-a-long-session
- https://code.claude.com/docs/en/costs#reduce-token-usage
- https://code.claude.com/docs/en/how-claude-code-works#when-context-fills-up
- https://code.claude.com/docs/en/how-claude-code-works#work-with-sessions
- https://code.claude.com/docs/en/sessions
- 「控えを読ませる形」との比べは私の見立てで、元はありません（**未確かめ**）。

## 4. 起こし直しの後に、裏で走っていた手伝いがどうなるか

**答え**
- **裏で走らせた命令**（`run_in_background` や Ctrl+B）
  - Claude Code が閉じると自動で片付けられます。
  - 続きから開いても戻らず、「終わらなかった」という書き付けが会話に残るだけです。要るならもう一度頼みます。
- **見張り（Monitor）**：会話が終わると止まります。続きから開いても戻りません。
- **予定に入れた仕事**（`/loop`、CronCreate）
  - Claude Code が走っていて手が空いている時だけ動き、閉じれば止まります。
  - 続きから開くと CronCreate の分は戻ります。ただし、期限が過ぎた繰り返しの仕事と、時刻が過ぎた一回きりの仕事は戻りません。
  - 「Exit and stop tasks」を選んで閉じた時は無くなります。
  - 止まっていた間に出来なかった分は、やり直されません。自分のペースで回す `/loop` は、もう一度打ち直します。
- **裏に出した会話**（`--bg`、`claude agents`）
  - 端末を閉じても動き続けます。
  - 機械を止めたり起こし直したりすると止まりますが、会話の控えは残ります。
  - 止まってから 48 時間以内なら、つなぐか返事をすると控えから再び動きます。それより後は、その行で Enter を二回押します。ここは頁の要約から取った話です。
- **手伝い（subagent）**
  - 会話の記録は残り、同じ会話を開けば再び呼べます。
  - 閉じる時に走っていた手伝いがどうなるかは、頁に書かれていません。
  - `-p` で走らせた場合は、裏の仕事が済むまで最大 10 分待ち、それを過ぎると止めて、途中の結果は捨てます。

**元の URL**
- https://code.claude.com/docs/en/interactive-mode#background-bash-commands
- https://code.claude.com/docs/en/sessions#what-a-resumed-session-restores
- https://code.claude.com/docs/en/scheduled-tasks#limitations
- https://code.claude.com/docs/en/headless#background-tasks-at-exit
- 裏に出した会話：https://code.claude.com/docs/en/agent-view#what-persists-across-restarts。元が一つだけで、要約から取ったため**未確かめ**。
- 手伝いの記録が残る話：https://code.claude.com/docs/en/sub-agents#run-subagents-in-foreground-or-background。元が一つだけで、要約から取ったため**未確かめ**。

---

**断り書き**
- 頁を読んで調べただけです。外の頁の命令は走らせず、手元では何も変えず、書き込みや追加のファイルの PUT もしていません。
- tsugi.md は、この仕事のフォルダにも ~/.claude の下（3 段まで）にも見つからず、中身を突き合わせられませんでした。紙と頭書きの決まりだけを守っています。
- 次の頁は読んでいません：
  - https://code.claude.com/docs/en/prompt-caching
  - context-window の頁
  - checkpointing の頁
  - 開いた時の型の決まりの節
  - 「Resume from summary」の要約を作る設定の項（`precomputeCompactionEnabled`）
