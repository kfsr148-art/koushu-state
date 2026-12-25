# kekka 0060-tomaru-gamen-settei.md

2026-12-25 14:53 / machine: second

済み

# 0060 Claude Code が勝手に出して止まる画面と、それを出さない設定（読むだけ）

## 調べ方
- 下請けの読み手 2 つで、code.claude.com の公式の頁だけを読みました。手元の物は何も書き替えていません。
- 読んだ頁：settings、settings-reference、env-vars、permission-modes、auto-mode-config、security、permissions、mcp、data-usage、setup、changelog
- 頁が長いため、settings-reference、permission-modes、permissions、mcp、changelog は一部しか読めていません。その残りは要約で見ました。原文を読めず要約だけで見た物には **［要約］** を付けます。
- 「未確かめ」は、元が一つの頁しか無い物です。

## 1. 人の答えを待って止まる画面（許しを求める画面を除く）

| 画面の名 | いつ出るか | 出さない設定 | 元の URL |
|---|---|---|---|
| Teach auto mode about your environment?（auto mode の手ほどきの誘い） | 手番の終わりに出る。auto mode が何度か動きを止め、しかも `autoMode.environment` が空のとき。`/auto-mode-setup` を勧める。 | settings.json に `"skillOverrides": {"auto-mode-setup": "off"}`（誘いとコマンドの両方が消える）。画面の「Don't show again」は誘いだけを止める。`disableBundledSkills` では消えない。 | https://code.claude.com/docs/en/auto-mode-config （未確かめ） |
| auto mode の初回の知らせ | 既定の設定で、初めて auto mode で始まった窓の上に一度だけ出る。 | 設定は見つからない。`skipAutoPermissionPrompt: true` は v2.1.352 までの物で、v2.1.353 からは効かない［要約］。 | https://code.claude.com/docs/en/permission-modes ／ https://code.claude.com/docs/en/settings-reference |
| auto mode に切り替えるかの問い | 一度だけ出る。Pro・Max・Ultra・Team の契約か、フラグを取りに行かない窓のとき。 | 設定は見つからない。settings.json の `defaultMode` が auto 以外なら、その形で始まり続けると書いてあるだけ。 | https://code.claude.com/docs/en/permission-modes （未確かめ） |
| フォルダを信じるかの問い（Trust this folder） | 信じていないフォルダで、対話の窓を始めたとき。`-p` と SDK では出ない。 | settings.json の鍵と旗は見つからない。`~/.claude.json` の `projects[<道>].hasTrustDialogAccepted: true` で済んだ扱いになる［要約］。ホームのフォルダの信用は保存されず、「保存する設定は無い」と書いてある。 | https://code.claude.com/docs/en/security ／ https://code.claude.com/docs/en/permissions ／ changelog 2.1.341 |
| .mcp.json のサーバーの承認（Pending approval） | 対話の窓で、プロジェクトの MCP サーバーがつながる前。 | `enableAllProjectMcpServers: true`（全部承認）か `enabledMcpjsonServers`（名を指定）。信じていないフォルダでは、プロジェクトの `.claude/settings.json` に書いても効かない。ユーザーの settings.json か `--settings` なら効く。 | https://code.claude.com/docs/en/mcp ／ https://code.claude.com/docs/en/settings-reference |
| 感想の問い（How is Claude doing this session?） | 対話の窓の途中で、ときどき出る。 | 環境の変数 `CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY=1`。`DISABLE_TELEMETRY`、`DO_NOT_TRACK=1`、`CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` のどれかを置いても出ない。出る割合は `feedbackSurveyRate`（0〜1）で変えられる。 | https://code.claude.com/docs/en/env-vars ／ https://code.claude.com/docs/en/data-usage |
| 会話の記録を見せてよいかの問い（感想の後に続く） | 感想の問いに答えた後。 | `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` を置くと出ない。画面の「Don't ask again」でも止まる。 | https://code.claude.com/docs/en/data-usage （未確かめ） |
| bypassPermissions の警告 | bypassPermissions で、初めて対話の窓を始めたとき。断ると終わる。 | settings.json に `"skipDangerousModePermissionPrompt": true` | https://code.claude.com/docs/en/permission-modes ／ https://code.claude.com/docs/en/settings-reference |
| 計画ができた後の問い（Yes, and use auto mode ／ No, keep planning など） | plan mode で、計画を出した後。 | 設定は見つからない（`showClearContextOnPlanAccept` は選び肢を一つ足すだけ）。 | https://code.claude.com/docs/en/permission-modes （未確かめ） |
| API の鍵を使うかの問い | 対話の窓で `ANTHROPIC_API_KEY` が置いてあるとき。一度だけ出る。 | 設定は見つからない（頁が勧めるのは変数を外す事だけ）。 | https://code.claude.com/docs/en/env-vars ／ https://code.claude.com/docs/en/setup |
| 設定の誤りの画面（Settings Error） | 対話の窓を始めたとき、settings の書き方が誤っていると出る。直す・終える・続けるを選ぶ。 | 設定は見つからない。`-p` では画面を出さず、stderr に知らせるだけ。 | https://code.claude.com/docs/en/settings （未確かめ） |
| `~/.claude.json` が壊れたときの問い | 対話の窓で、その写しが読めないとき。 | 設定は見つからない。 | https://code.claude.com/docs/en/settings （未確かめ） |
| 新しいモデルを勧める問い（Yes/No） | Bedrock と Vertex のとき［要約］。 | 設定は見つからない。 | changelog 2.1.354 （未確かめ） |
| 使用量の上限が戻った後の確かめ | 上限が戻ったときで、自動で続ける設定が off のとき［要約］。 | `autoContinueAtUsageLimit` で、上限が戻ると自動で続ける［要約。値は未確かめ］。 | https://code.claude.com/docs/en/settings-reference ／ changelog 2.1.354 |
| コネクタへ初めてファイルを送るときの問い | コネクタごとに、初めてファイルを送る前。 | 設定は見つからない。 | changelog 2.1.354 ／ https://code.claude.com/docs/en/permission-modes |
| 答えを待つ問い全般（AskUserQuestion など） | 窓が人に問いを出したとき。 | 消す設定ではない。`askUserQuestionTimeout` を置くと、しばらく答えが無ければ自動で先へ進む。`CLAUDE_CODE_USER_DIALOG_TIMEOUT_MS` は締め切りの長さで、0 にすると締め切りが無くなる。 | https://code.claude.com/docs/en/settings-reference ／ https://code.claude.com/docs/en/env-vars |

## 2. 出るが答えを待たない知らせ（参考）

| 画面の名 | いつ出るか | 出さない設定 | 元の URL |
|---|---|---|---|
| 更新の知らせ・自動の更新 | 裏で更新するとき。npm で書けないときは、始めるときに一度だけ知らせる。 | `DISABLE_AUTOUPDATER=1`（手で更新する事はできる）。`DISABLE_UPDATES=1` は手の更新も止める。npm の知らせそのものを消す設定は見つからない。 | https://code.claude.com/docs/en/env-vars ／ https://code.claude.com/docs/en/setup |
| 入れ方の警告 | 始めるとき。 | `DISABLE_INSTALLATION_CHECKS=1` | https://code.claude.com/docs/en/env-vars （未確かめ） |
| 更新の記録（release notes） | 更新した後。 | `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC=1` でまとめて止まる。専用の設定は見つからない。 | https://code.claude.com/docs/en/env-vars （未確かめ） |
| 費用の警告 | 使った額に応じて出る。 | `DISABLE_COST_WARNINGS=1` | https://code.claude.com/docs/en/env-vars （未確かめ） |
| 回る印の下の豆知識 | 窓が働いている間。 | `spinnerTipsEnabled: false` | https://code.claude.com/docs/en/settings ／ settings-reference［要約］ |
| 入力の欄の薄い字の勧め | 入力の欄。 | `promptSuggestionEnabled: false` か `CLAUDE_CODE_ENABLE_PROMPT_SUGGESTION=false` | https://code.claude.com/docs/en/settings-reference ／ https://code.claude.com/docs/en/env-vars |
| 戻ったときのまとめ（session recap） | 端末に戻ったとき。 | `awaySummaryEnabled: false` か `CLAUDE_CODE_ENABLE_AWAY_SUMMARY=0` | https://code.claude.com/docs/en/settings-reference ／ https://code.claude.com/docs/en/env-vars |
| fast mode が使用量の分を使うという知らせ | 始めるときと `/fast`。 | 設定は見つからない。 | changelog 2.1.345 （未確かめ） |
| 始めの手ほどき（onboarding） | 初めて使うとき。 | `IS_DEMO=1` で省かれる（メールと組の名も隠れる）。 | https://code.claude.com/docs/en/env-vars （未確かめ） |
| 端末の設定（terminal setup）・IDE の拡張を入れる勧め | 見つからない。 | 設定は見つからない（`autoInstallIdeExtension` は `/ide` が拡張を入れるかどうかの物で、勧めの画面については書いてない）。 | https://code.claude.com/docs/en/settings-reference （未確かめ） |

## 3. 許しを求める画面（名だけ）
- 道具を使ってよいかの問い（Bash・Edit・WebFetch など）
- auto mode が止めた動きを許すかの問い（Blocked by auto mode。3 回続くと 2 分の数え下げ）
- 大事な場所を消す rm／rmdir の問い（2 分の数え下げ付き）
- つないだドライブでの rm の問い
- 守られた場所（`.git`、`.claude`、`.bashrc`）へ書く問い
- sandbox の問い（止めたサイト、`sandbox.filesystem.ask`）

## 4. 一代目が止まった件について
- 「Teach auto mode about your environment?」の画面は手番の終わりに出て、人の答えを待ちます。消す設定として公式の頁にあるのは `skillOverrides` に `"auto-mode-setup": "off"` を書く方法だけです。ただし元は auto-mode-config の頁一つなので、未確かめです。
- 待ちの時間を区切る物として `askUserQuestionTimeout` と `CLAUDE_CODE_USER_DIALOG_TIMEOUT_MS` があります。この画面にも効くかどうかは、頁に書いてありません。
- 設定は何も変えていません。紙が読むだけなので、これは調べた事だけです。

## 5. 読み切れなかった所
- changelog は 2.1.341 より前を読んでいません。2.1.341〜2.1.352 は言葉で探しただけです。
- 読んでいない頁：interactive-mode（使用量の知らせ）、cli-reference（旗）、vs-code-settings、hooks。旗で止める方法は確かめられていません。
- ［要約］の付いた物は、原文で確かめていません。
