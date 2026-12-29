# kekka w1193-ni-jou.md

2026-12-29 19:20 / machine: second

済み

二つの錠はどちらも、昨日と今日の記録の中で一度も落ちていません。読むだけの枠なので、どこも書き替えず、コミットも押しもしていません。

## 表 1：`~/.claude/settings.json` の `hooks` の下の錠
`hooks` の下にある出来事は PreToolUse だけで、錠は二つでした。Stop など他の出来事の錠はありません。

| 出来事 | matcher | 台本 | timeout | onFailure |
|---|---|---|---|---|
| PreToolUse | Bash\|PowerShell | block-wait.js | 10 | 無し |
| PreToolUse | Grep | grep-gate.js | 10 | 無し |

- 台本はどちらも `~/.claude/hooks-w1166/` の下に置かれ、`node` で走ります（台本の名は `args` に書かれています）。

## 表 2：PreToolUse の台本の頭の注釈と、弾く言葉
注釈ははじめの 5 行まで・各行 80 字までを、そのまま写しています。

| 台本 | 頭の注釈（行頭 80 字まで） | 弾き・block・deny・exit(2)・exit 2 |
|---|---|---|
| block-wait.js | ① `// block-wait.js — PreToolUse（Bash／PowerShell）：待つための命令を exit 2 で弾く（2026-11-18・作法` ② `//   ＊block-wait.ps1 と同じ決め。PowerShell の起動が重い時に10秒の上限へ当たり、関門が素通りになったので node に替えた（` ③ `//   ＊stdin に hook の JSON（tool_name・tool_input.command）。当たれば stderr に訳を書いて exit ` （4・5 行目はもう注釈ではなく `require` などのコードです） | 出る（弾き 8 行・block 11 行・exit(2) 1 行・exit 2 2 行。deny は出ない） |
| grep-gate.js | ① `// grep-gate.js - PreToolUse (Grep): refuse a Grep tool call whose path is the w` ② `//   or ~/.claude/projects (the conversation logs). Same rule as turn-mark.js on` ③ `//   cut out alone for the second machine (frame 1166), because turn-mark.js exi` ④ `//   Naming one file, or a lower folder (for example ~/.claude/skills), passes. ` ⑤ `//   If this gate itself breaks, it lets the call through (exit 0, no output).` | 出る（block 1 行・deny 1 行。弾き・exit(2)・exit 2 は出ない） |

## 表 3：12-28 と 12-29 の会話の記録で、錠が落ちた行の数
数えたのは `~/.claude/projects/` の下で、12-28 の 0 時より後に書き替えられた .jsonl の 98 本です。

| 台本 | 「non-blocking status code」と台本の名が同じ行 | 「hook timed out」か「timed out」と台本の名が同じ行 |
|---|---|---|
| block-wait.js | 0 | 0 |
| grep-gate.js | 0 | 0 |

- はじめに数えた時はどちらの台本も 3 でした。しかしその 3 行は全部、この枠の私の数える命令の文字そのもので、本当に落ちた記録ではありません。この枠の記録を除いて数え直すと 0 です。
- 台本の名が出る行そのものは、block-wait.js が 312 行、grep-gate.js が 31 行あります。そのどれにも、落ちたことや時間切れを示す言葉は付いていませんでした。
- 書き替えの日付で記録を選んだので、12-27 に始まって 12-28 にも続いた会話は、12-27 の分の行も数に入っています。
- この枠の中で、block-wait.js は一度ちゃんと働きました。私が道具の時間切れを 300 秒にした一手を「60 秒まで」と弾いています。

## 4
`~/.claude/zenken-stop.js`：無い。

## 読み取れる事
- 錠は PreToolUse の二つだけです。block-wait.js が弾くのは待つための命令（長い前面の一手もその一つ）、grep-gate.js が弾くのは記録の置き場全体への Grep で、どちらも押し・鍵・消しを守る錠ではありません。押しを守っているのは、settings.json の外にある pre-push の錠と push-mine.ps1・secret-gate.js です。
- どちらの錠も timeout は 10 秒で onFailure は無く、grep-gate.js は自分が壊れたら素通しにすると注釈に書いています。昨日と今日は一度も落ちていませんが、時間切れになれば、その一手は止められずに通ります。

確かめた事：書き替え・コミット・押しは無し。この枠では元のコードを直さないので、コミットの番号・版・コミットと押しの関門はありません。私が走らせたのは読む命令だけで、block-wait.js に一度弾かれ、時間切れを 60 秒に縮めて走らせ直しました。

MARK: OWARI
