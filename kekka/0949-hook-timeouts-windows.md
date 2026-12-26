# kekka 0949-hook-timeouts-windows.md

2026-12-26 18:59 / machine: second

済み

今は、取り寄せた公式の頁の中身を結果の紙にまとめています。

**頭の一行：守りの hook が時間切れになると、既定では「通る」。その hook は判断を出さなかった扱いになり、道具は普段の許可の流れへ進む。止めたい時は、その hook に `"onFailure": "block"` を書く（v2.1.295 以降）。**

---

## 1. 時間切れの既定の長さと、長くする書き方

**答え**
- 種類ごとの既定：
  - command・http・mcp_tool：600 秒
  - prompt：30 秒
  - agent：60 秒
- 出来事ごとに短くなるもの：
  - `UserPromptSubmit`・`Interrupt`・`PreModelSwitch`・`PostModelSwitch`：30 秒
  - `MessageDisplay`：10 秒
  - `SessionEnd`：全部の hook で 1.5 秒を分け合う。長い timeout を書くと最大 60 秒まで延びる。
- **10 秒で切れる場合は次の三つ**です。
  - `MessageDisplay` の既定。
  - Ctrl+Enter で番を終えた後に走る `PostToolUse`。この時は `timeout` を書いても 10 秒で殺されます。
  - 裏で動く子の出力を `>/dev/null 2>&1 &` のように捨てていない hook。本体が終わってから、終わるまでに最大 10 秒かかります。
- 言葉を送った時の hook（`UserPromptSubmit`）の既定は 30 秒です。それでも 10 秒で切れるなら、どこかの設定に `timeout: 10` と書かれている見込みが高いです（推し量り）。手元の `~/.claude/settings.json` には hooks の書き込みがありませんでした。plugin・project の側は見ていません。
- 長くする書き方：hook の項目に `"timeout": <秒>` を書きます（単位は秒）。例：`{"type":"command","command":"...","timeout":60}`。上限は頁に書かれていません。
- 長くした時に困る所：`UserPromptSubmit` は毎回の言葉の前に走り、終わるまで仕事を止めます。そのため、詰まった hook は窓全体を止めます。また、それぞれの timeout は各 hook が始まった時から数えます。prompt・agent の hook が 12 を超えて当たる時は、同時には 12 までしか走りません。
- 元の URL：
  - https://code.claude.com/docs/en/hooks （Timeouts の節、UserPromptSubmit の節）
  - https://code.claude.com/docs/en/hooks-guide （Limitations の節。30 秒・10 秒の既定は両方の頁に書かれています）
- 「Ctrl+Enter 後の PostToolUse 10 秒」と「上限なし」は hooks の頁一つだけなので**未確かめ**です。

## 2. 時間切れの時、仕事は止まるか進むか

**答え**
- 時間切れになった hook は取り消され、**出した字は捨てられます**。例外は `async: true` で裏で走る command hook だけです。
- 多くの出来事で、その hook は「判断なし」の扱いになり、**仕事はそのまま進みます**。
- `UserPromptSubmit` の場合：`additionalContext` も含めて出力が捨てられます。言葉はその context 抜きで Claude に届きます。画面の記録には、hook の名前・切れた時間・出力を捨てた事が出ます。
- `PreToolUse`（守りの hook）の場合：時間切れの command・http・mcp_tool hook は道具を**止めません**。つまり通ります。
- 止めたい時は、その hook に `"onFailure": "block"` を書きます（mcp_tool の hook は v2.1.328 以降）。
  - 時間切れ・立ち上がれない・0 と 2 以外の終わり方・おかしな出力は、どれも「失敗」と数えられます。
  - 失敗した時は、その出来事で exit 2 と同じ働きになります。`PreToolUse` なら道具を止め、`UserPromptSubmit` なら言葉を止め、`PermissionRequest` なら許可を断ります。
  - 効かない所：`Stop`・`SubagentStop`・`TaskCompleted`・`TeammateIdle`、それと `async`・`asyncRewake` の hook。
- 終わり方の決まり：
  - exit 0 は成功です。
  - exit 2 は止めます。理由は stderr に書きます。
  - それ以外の exit は止めない誤りで、仕事は進みます。決まりを守らせたい時は、exit 1 ではなく exit 2 を使います。
- 元の URL：
  - https://code.claude.com/docs/en/hooks （Timeouts、Block the action when a hook fails、Exit code output の節）
  - https://code.claude.com/docs/en/hooks-guide （Git Bash が無い時に時間切れの hook が道具を止める例が載っています）
- `onFailure` の細かい所（何が失敗に数えられるか・効かない出来事）は hooks の頁一つだけなので**未確かめ**です。

## 3. hook を速くする手

**答え**
- **裏で走らせる**：command hook に `"async": true` を書きます。
  - 仕事を止めなくなり、timeout も数えなくなります。
  - その代わり守りには使えません。`decision`・`permissionDecision`・`continue` は効きません。
  - `additionalContext` は次の番に届きます。窓が止まっている時は、次に言葉を送るまで待ちます。
  - `claude -p` では、終わる時にまだ走っている hook が殺されます。
  - exit 2 で Claude を起こしたい時は `asyncRewake` を使います（こちらは timeout を数えます）。
- **起き上がりの遅い道具を避ける**：
  - PowerShell なら `-NoProfile` を付けます。profile を読まずに済むので、すぐ立ち上がります。
  - 道具の場所を使う hook には `args` を書きます（exec form）。shell を通さないので速くなります。Windows では `.exe` を直に指す必要があり、`.cmd`・`.bat` は shell 無しでは動きません。
  - `shell` の欄：`"bash"` にすると Windows では Git Bash で走ります。Git Bash が無い Windows では、既定が `"powershell"` になります。
- **無駄に走らせない**：
  - `if` の欄で絞ると、当たらない時は process を立てずに済みます。
  - 同じ hook が幾つかの設定に書かれていても、一度しか走りません。
  - `once` は skill の frontmatter に書いた時だけ効きます。
- **裏の子の出力を閉じる**：`>/dev/null 2>&1 &` で捨てないと、hook が終わるまでに最大 10 秒余計にかかります。
- **先に作っておく**：作った物を取っておく公式の仕組みは、頁に見当たりませんでした。重い下ごしらえを hook の外で先に済ませておく書き方は推し量りです（公式には書かれていません）。
- 元の URL：
  - https://code.claude.com/docs/en/hooks （async の節、Command hook fields、shell の欄）
  - https://code.claude.com/docs/en/hooks-guide （`-NoProfile` の例、`if` の例）
- async の細かい決まりは hooks の頁一つだけなので**未確かめ**です。

## 4. 遅い hook を見つける公式の記録の見方

**答え**
- `claude --debug` で立ち上げると、記録は `~/.claude/debug/<session-id>.txt` に溜まります（画面には出ません）。
  - 置き場所を決めたい時は `claude --debug-file <path>` を使います。
  - 途中から記録を取るなら `/debug` を打つと、記録が始まり置き場所が出ます。
- 記録の中で、時間で終わる `Hooks:` の行を探します（v2.1.296 以降）。例：`Hooks: PostToolUse:Write [...] finished with status 0 (31ms)`。
  - この行は、道具の出来事・`UserPromptSubmit`・`SessionStart`・`Stop` などの command hook が終わる度に出ます。
  - 終わり方には `timed out after <N>ms`・`cancelled`・`moved to the background`・`failed to start` もあります。
- もっと細かく見たい時は `CLAUDE_CODE_DEBUG_LOG_LEVEL=verbose` を付けます。どの hook が当たったかの数なども出ます。
- 画面で見る時は、Ctrl+O で記録の画面を開き、hook の結果を見ます。時間切れの時は「failed」ではなく「timed out」と出ます。async hook の終わりの知らせは、Ctrl+O か `--verbose` でないと出ません。
- `/hooks` を打つと、どの hook が、どの設定から、何を走らせているかを読むだけの画面で見られます。
- 元の URL：
  - https://code.claude.com/docs/en/hooks （Debug hooks の節）
  - https://code.claude.com/docs/en/hooks-guide （Ctrl+O、`--debug-file`、`/debug`、`/hooks`）
- `Hooks:` の時間の行と `~/.claude/debug/` の置き場所は hooks の頁一つだけなので**未確かめ**です。

---

**付け足し**
- 手元の Claude Code は 2.1.356 で、上に書いた版の条件（2.1.295・2.1.296・2.1.328）はどれも満たしています。
- 手元で開いたのは、job の置き場の中身・`settings.json` の hooks の部分・版の番号だけで、何も変えていません。
- 頁の命令は一つも走らせていません。
- tsugi.md は見つからなかったので、仕事の決まりの通りに進めました。
- 頁の読み方について：hooks の頁は、終わりの約 13 万字を一度目は読まず、二度目に async・Debug・onFailure の節を原文のまま読みました。hooks-guide は前の約 4 万字を原文で、残りは要約で読みました。
