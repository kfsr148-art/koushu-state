# kekka 0056-erabu-gamen-shirabe.md

2026-12-25 11:03 / machine: second

済み

# 0056 人の居ない窓を止める「選ぶ画面」の調べ（読むだけ）

調べたのは次の 5 頁です：code.claude.com/docs の auto-mode-config・settings・env-vars・interactive-mode・changelog。調べの途中でつながった permissions の頁も一部だけ読みました。手元の物は何も書き替えていません。

## 一代目に入れるとよい物

1. **auto-mode-setup を off にする**。`~/.claude/settings.json` に次を入れると、「Teach auto mode about your environment?」の画面が出なくなります。`/auto-mode-setup` の命令も一緒に使えなくなります。命令は残して画面だけ止めたいときは、画面で「Don't show again」を選びます。
   ```json
   { "skillOverrides": { "auto-mode-setup": "off" } }
   ```
2. **起こす時の環境に `CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY=1` を入れる**。これで「How is Claude doing?」の問いが出なくなります。
3. **設定の書き物を壊さない**。`settings.json` や `~/.claude.json` の形が壊れていると、立ち上げの時に選ぶ画面が出ます。これを止める設定はありません。入れる前に JSON の形を確かめてください。

## 2. 「Teach auto mode about your environment?」の写し

元は https://code.claude.com/docs/en/auto-mode-config です。

- **出る時**：auto mode がいくつかの動きを止めていて、しかも `autoMode.environment` に何も書いていない時に、手番の終わりに出ます。`/auto-mode-setup` を走らせるかどうかを聞いてきます。
- **書き方**：上の 1 の JSON です。
- **置く書き物**：`~/.claude/settings.json`（その人の設定の書き物）。
- **気をつける事**：`disableBundledSkills` では `/auto-mode-setup` は止まらない、と頁に書いてあります。
- **効き始める時（未確かめ）**：auto-mode-config の頁には、起こし直しが要るかどうかが書いてありません。settings の頁には「たいていの設定は起こし直さなくても読み直される」とあります。起こし直しが要る物として挙がっているのは `model`・`effortLevel`・`modelSettings` などで、そこに `skillOverrides` は入っていません。そのため要らない見込みですが、頁に書いてある事ではなく推しはかった事です。確実にするには、窓を起こし直してください。
- **changelog**：読めたのは新しい版（2.1.341〜2.1.358）だけです。そこには auto-mode-setup・skillOverrides・Teach auto mode の行はありませんでした。

## 1・3. 選ぶ画面の一覧

| 題 | 出る時 | 設定の名と値 | 元の URL |
|---|---|---|---|
| Teach auto mode about your environment? | auto mode が何度か止めていて、`autoMode.environment` が空の時。手番の終わりに出る | `skillOverrides: {"auto-mode-setup": "off"}`（`~/.claude/settings.json`）。または画面で「Don't show again」 | /docs/en/auto-mode-config（未確かめ） |
| Settings Error（設定の誤り） | 立ち上げの時に、設定の書き物の JSON が壊れているか、形に合わない値がある時。直す・やめる・その設定なしで続ける、から選ぶ | 止める設定は見つからない（書き物を直すしかない） | /docs/en/settings（未確かめ） |
| `~/.claude.json` の誤り | その書き物が読めない時。やめて直すか、初めの設定に戻すかを選ぶ | 止める設定は見つからない | /docs/en/settings（未確かめ） |
| 自動モードが止めた時の問い（Blocked by auto mode） | 見張りの仕組みが動きを止めた時 | 画面を止める設定は見つからない。`autoMode.environment` や allow の決まりを書くと止まる回数は減る | /docs/en/auto-mode-config、changelog 2.1.353 |
| 許しの問い（Bash command：Yes／Yes, and don't ask again／No など） | 許していない道具を使う時 | `permissions.allow` の決まり、または許しの形（permission mode）。`sandbox.autoAllowBashIfSandboxed: true` は未確かめ | /docs/en/settings、/docs/en/permissions |
| この folder を信じるかの問い（folder trust） | 立ち上げた時や `--add-dir` で folder を足した時 | `~/.claude.json` の `projects[...].hasTrustDialogAccepted: true`。`claude -p` では出ない（未確かめ） | /docs/en/permissions（一部だけ読めた）、changelog 2.1.353 |
| How is Claude doing?（使い心地の問い） | 会話の途中にたまに出る | `CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY=1`。`DISABLE_TELEMETRY`・`DO_NOT_TRACK`・`CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` を入れても止まる。`feedbackSurveyRate` は出る割合を決める設定 | /docs/en/env-vars（未確かめ） |
| 使える量が尽きた時の待ちの選び（Wait here… ／ Don't continue automatically） | 使える量の上限に当たった時 | `autoContinueAtUsageLimit`（その人の設定）または `/config`。false にすると画面が止まるのかどうかは読みきれていない | /docs/en/interactive-mode（未確かめ） |
| Your usage limit has reset（Enter を押す） | 使える量が戻った時 | 止める設定は見つからない | /docs/en/interactive-mode（未確かめ） |
| API key を使うかの問い | `ANTHROPIC_API_KEY` があって、契約より先にそれを使う時。1 回だけ聞く | `ANTHROPIC_API_KEY` を消す（`-p` では聞かない） | /docs/en/env-vars（未確かめ） |
| 計画の受け入れ（plan approval） | 計画の形（plan mode）が終わる時 | 止める設定は見つからない | /docs/en/interactive-mode（未確かめ） |
| AskUserQuestion（問いの画面） | Claude が人に聞く時 | 止める設定は見つからない。dontAsk の形では問いが断られる | /docs/en/permissions（一部だけ読めた・未確かめ） |
| rm の安全の問い | 消す命令が危ないと見られた時 | `CLAUDE_CODE_DISABLE_MOUNTED_DRIVE_RM_PROMPT=1`・`CLAUDE_CODE_DISABLE_INLINE_SHELL_RM_PROMPT=1`・`CLAUDE_CODE_DISABLE_SUBSTITUTION_RM_PROMPT=1`（設定の env 欄ではなく、起こす時の環境に入れる） | /docs/en/env-vars（未確かめ） |
| 見えない字を消した知らせ（enter to send） | 打った字に見えない字が混じっていた時 | 止める設定は見つからない | /docs/en/interactive-mode（未確かめ） |
| sandbox の問い（止めた site・`sandbox.filesystem.ask`） | sandbox の中の命令が、止めた site や決めた道を開く時 | 止める設定は見つからない | changelog 2.1.353・2.1.354（未確かめ） |
| 外の繋ぎ先にはじめて file を送る時の問い | 繋ぎ先ごとに、はじめて file を送る時 | 止める設定は見つからない | changelog 2.1.354（未確かめ） |
| 「You should know」の知らせ（1／2／0 を選ぶ） | 初めは出ない形。入れた時だけ出る | `/plugin disable cc-plugin-you-should-know@builtin` | /docs/en/interactive-mode（未確かめ） |

**付け足し（未確かめ）**：要約で読んだだけですが、`CLAUDE_CODE_USER_DIALOG_TIMEOUT_MS` と `dialogExpiry` という名がありました。画面に時間切れを付ける設定で、画面を止める物ではありません。
- 人の居ない窓では「時間切れで先へ進む」助けになるかもしれません。
- 元の頁を一字ずつは読めていないので、入れる前に確かめてください。

**見つからなかった物**：次の画面は、読んだ頁のどこにも書かれていませんでした。
- 色（theme）・初めの案内（onboarding）
- 新しい版にする問い（auto-update）
- bypass permissions の確かめの画面
- auto mode を初めて使う時の問い（changelog 2.1.353 で、初めて切り替えた時の長い知らせは除かれた）

**読みきれなかった所**：
- env-vars の頁は約 4 割だけ一字ずつ読み、残りは要約です。`DISABLE_AUTOUPDATER` は確かめていません。
- changelog は新しい版（2.1.341〜2.1.358）だけ読みました。
- settings-reference・terminal-config・skills の頁は開いていません。
- 上の表は、2 つの頁で裏が取れた物が少ないので、ほとんどを「未確かめ」にしています。
