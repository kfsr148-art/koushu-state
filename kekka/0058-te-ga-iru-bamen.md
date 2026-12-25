# kekka 0058-te-ga-iru-bamen.md

2026-12-25 11:23 / machine: second

済み

# 0058 人の居ない Claude Code が人の手を待って止まる場面（公式の頁から）

## まとめ

人の居ない実行（`-p`・予定表からの起動）で多く起きそうな物を三つ挙げます。

1. **サインインの期限切れ**。出る字は `Login expired · Please run /login` です。公式には、ほかに保存した資格情報が無いと「background session は先へ進まなくなる」とあります。前もって `claude auth status --text` の `Sign-in ends:` の行で気づけます。
2. **使用量の上限**。出る字は `You've hit your session limit · resets …` か weekly limit です。`-p` では、`CLAUDE_CODE_RETRY_WATCHDOG=1` を付けていないとその場で失敗します。
3. **許しの要る操作**。`-p` では止まらずに断られ、仕事が進みません。auto mode でも、人が答えられない時に止まる道が残っています。

## 調べ方と、確かさの印

- 六つの頁はどれも開けました（HTTP 200）。ただし errors・hooks・remote-control は長く、後ろの方は字のままでなく要約で読んでいます。字が細かく違うことがあり得ます。
- 一つの頁にしか無かった物は、表の印を「未確かめ」にしました。二つの頁で同じ事が書かれていた物は「二頁で一致」としました。
- 頁は次の略で書きます。auth＝/en/authentication、err＝/en/errors、ts＝/en/troubleshooting、pm＝/en/permission-modes、rc＝/en/remote-control、hk＝/en/hooks。頭はどれも `https://code.claude.com/docs`。
- 三つの分け方は、設定＝設定で起きなくなる、待つ＝待てば戻る、人＝人の手が要る、です。

## 表

| 場面 | 気づく道 | 戻し方（公式） | 三つのどれか | 元の URL・印 |
|---|---|---|---|---|
| サインインの期限切れ（`Login expired · Please run /login` か `Login reached its time limit`） | `claude auth status --text` の `Sign-in ends:` の行。`any day now` や `may have ended` と出たらすぐ入り直す。`-p` は残り 10 日を切ると stderr に `Warning: this sign-in` を出す。`/status` の Login の行が `Expired — log in again` になる | `/login`。前もって `claude setup-token` で 1 年の token を作り、`CLAUDE_CODE_OAUTH_TOKEN` に入れておく（`--bare` ではこの変数が使われない） | 人（前もって手を打てば設定で防げる） | auth#check-when-a-stored-login-ends、#after-the-login-expires、err#not-logged-in。二頁で一致 |
| サインインしていない（`Not logged in · Please run /login`） | `/status` | `/login`。人の居ない実行には `ANTHROPIC_API_KEY` か `apiKeyHelper` を使う | 設定 | err#not-logged-in、auth。二頁で一致 |
| OAuth token の取り消し（`OAuth token revoked`） | 前もって気づく道は書かれていない | `/login` か `setup-token` | 人 | err（要約で読んだ）。未確かめ |
| 古い API key がサブスクの代わりに使われる | `-p` では `ANTHROPIC_API_KEY` があれば確かめずに使われる。`/status` の API key の行 | key を直すか消してから `/login` | 設定 | auth#authentication-precedence。未確かめ |
| `apiKeyHelper` が失敗する | `/status`。出る字は `Your apiKeyHelper script is failing` | 401/403 の時はひとりでにあと 2 回まで動かし直す。それでも駄目なら手で動かして直す | 待つ（helper 自身の期限が切れていれば人） | err。未確かめ |
| クラウドゲートウェイのセッション期限 | `-p` では `Cloud gateway … no longer accepts this session.` と出て終わる | 同じ環境で `/login` してから動かし直す | 人 | err。未確かめ |
| 口座が止められている（`Your account is on hold…`） | 前もって気づく道は書かれていない | 出た字にある案内に従う | 人 | err#your-account-is-on-hold。未確かめ |
| セッション・週の上限（`You've hit your session/weekly limit · resets …`） | `/usage` で戻る時刻が見える。Notification の `quota_auto_resume_*` | 戻る時刻まで待つ。人の居ない実行は `CLAUDE_CODE_RETRY_WATCHDOG=1` を付けると待って続ける（上限は `…_MAX_USAGE_LIMIT_WAIT_MS` で決める） | 待つ（watchdog を付ければ設定） | err#youve-hit-your-session-limit、#automatic-retries、hk の matcher 一覧。二頁で一致 |
| Opus など一つのモデルの上限 | 出る字は `You've hit your Opus limit` | `/model` か `--model` でほかのモデルに変える。または待つ | 待つ | err。未確かめ |
| 月の使い過ぎの上限、お金の残りが足りない（`Credit balance is too low`） | `/status` | 上限を上げる、お金を足す、要らない API key を消す。watchdog でもやり直されない | 人 | err#credit-balance-is-too-low、#youve-hit-your-monthly-spend-limit。未確かめ |
| 混み合い（529）・429・500 | `Repeated 529 Overloaded errors`、`Request rejected (429)` | ひとりでに最大 10 回やり直す（`CLAUDE_CODE_MAX_RETRIES`、15 まで）。watchdog を付ければその後も待ち続ける | 待つ | err#automatic-retries、#api-error-repeated-529-overloaded-errors。未確かめ |
| つながらない（`Unable to connect to API`、ECONNRESET など） | 出る字。`curl -I https://api.anthropic.com` で確かめる | たまに切れるだけならひとりでにやり直す。続くなら `HTTPS_PROXY` や `ANTHROPIC_BASE_URL` を直す | 待つ（続くなら人） | err#unable-to-connect-to-api。未確かめ |
| 答えの途中で切れた（`Connection lost mid-response`、スリープ） | `-p` の出力の終わり、または json の `result` に出る | もう一度は送られない。`--resume` してから `continue` を送る。機械を眠らせない | 人 | err#the-response-above-may-be-incomplete。未確かめ |
| 待ち時間切れ（`Request timed out`、`No response from API`） | 出る字 | ひとりでにやり直す。`API_TIMEOUT_MS` などを上げる | 設定 | err#request-timed-out。未確かめ |
| TLS・証明書の誤り | `SSL certificate verification failed…` | やり直されない。`NODE_EXTRA_CA_CERTS` を設定する | 設定 | err。未確かめ |
| モデル名や版が合わない（`does not support this model…Run 'claude update'`） | 出る字 | `claude update`、`--model` | 人 | err。未確かめ |
| `Prompt is too long` | 出る字 | `-p` ではひとりでに縮められない。入れる物を減らす | 人 | err。未確かめ |
| `-p` で許しの要る操作（v2.1.302 から） | 道具が断られる（止まらずに進まない）。ts に「更新の後に断られる」と書かれている | `--allowedTools`、allow rule、`--permission-mode auto` か `dontAsk`、PermissionRequest hook、`--permission-prompt-tool` | 設定 | pm#tool-calls-denied-in-claude-p-and-agent-sdk-runs、ts。二頁で一致 |
| default mode で人に問う | 状態の欄に `⏸ manual mode on`。Notification の `permission_prompt`（約 6 秒待った後に出る） | 答えるか、allow rule を足す | 設定 | pm#available-modes、hk。二頁で一致 |
| auto mode で続けて断られる（3 回続けてか、合わせて 20 回） | `Claude Code will automatically block this request` と出て、答えるまで 2 分の秒読み | `/permissions` の Recently blocked で許すか、問いに答える。回数の線は変えられない。`-p` で答える者が居なければ先へ進み、断られた操作は PermissionRequest hook が許した時だけ動く。`denyInsteadOfPrompting` を付けると 20 回続けて断られたところでその回が終わる | 人（`-p` は設定） | pm#repeated-block-thresholds、err#auto-mode-cannot-determine-the-safety-of-an-action。二頁で一致 |
| auto mode の判定が返らない（10 回続けて） | `Auto mode is unavailable — … no safety verdict for the last 10 responses`。`-p` では stderr に出て失敗で終わる | err の頁の直し方に従う | 人 | pm#when-auto-mode-falls-back、err。二頁で一致 |
| `rm` などで大事な場所を消す確かめ | 2 分の秒読み。答えずに 3 回切れると、その後はすぐ断られる | `CLAUDE_CODE_DISABLE_DANGEROUS_RM_TIMEOUT=1`（起動の環境でだけ効く）。`-p` では断られる | 待つ（断られて先へ進む） | pm#time-limits-and-denials…（要約で読んだ）。未確かめ |
| 必ず問う物（ask rule、守られた道、`AskUserQuestion`、`requiresUserInteraction` の MCP） | `permission_prompt`、`elicitation_dialog` | 人が答える。`dontAsk` にすれば問わずに断る | 人（`dontAsk` にすれば設定） | pm#actions-no-mode-auto-approves。未確かめ |
| plan mode の承認 | 計画を出して「どう進めるか」を問う | 答える。`-p` での動きは書かれていない | 人 | pm#review-and-approve-a-plan。未確かめ |
| Remote Control の許しの問い・`AskUserQuestion` | 期限が無く、答えるまで開いたまま。`/config` の「Push when actions required」で知らせが来る | 答える | 人 | rc（要約で読んだ）。未確かめ |
| Remote Control のそのほかの問い | 5 分で切れる | `dialogExpiry` で長さを変えるか、期限を無くす（v2.1.224 から） | 設定 | rc（要約で読んだ）。未確かめ |
| Remote Control のつながりの切れ | 下の欄の `/rc` の印が変わる。`Remote Control disconnected`、`Can't reach`、`Couldn't reconnect…` | 短い切れはひとりでにつなぎ直す。サーバーの形では約 10 分であきらめて終わるので、`claude remote-control` を動かし直す（約 4 時間までは `--continue` で戻せる）。30 分届かなければ `/remote-control` | 待つ（長い切れは人） | rc#check-connection-status、#limitations。未確かめ |
| Remote Control を組織が切った | `…turned off by your organization's policy` | ひとりでにはつなぎ直さない | 人 | rc（要約で読んだ）。未確かめ |
| 信用した機器の 18 時間の期限 | `session expired for trusted-device check` | `/login` か生体の確かめ | 人 | rc（要約で読んだ）。未確かめ |
| `claude remote-control` を始める時の問い | `Enable Remote Control? (y/n)`、`Trust <dir>?`。端末でないと `Workspace not trusted` で終わる | 端末で一度答えておく | 人 | rc#requirements。未確かめ |
| hook が止める（exit 2） | PreToolUse は道具を、UserPromptSubmit は prompt を止める。Stop は「止まらず続ける」 | hook を直すか外す。`disableAllHooks` | 設定 | hk#exit-code-2-behavior-per-event。未確かめ |
| Stop hook の輪（止まれない） | 何度も作業へ戻される | `continue: false` が exit 2 より先に効く。Stop には `onFailure:"block"` が効かない | 人（直す） | hk。未確かめ（Stop の節は読み切れていない） |
| hook の時間切れ、固まった UserPromptSubmit | 出る字は `stdio went quiet` など。決まった待ち時間は command で 600 秒、UserPromptSubmit で 30 秒 | `timeout` と `onFailure` を設定する | 待つ（設定で短くできる） | hk#timeouts。未確かめ |

## 足りない所

- 次の物はこの六つの頁に書かれていませんでした。
  - 新しい作業場所での「信用するか」の問い（trust dialog）。上の Remote Control の分は除きます。
  - `-p` の終わりの番号（exit code）の一覧。
  - `stop_hook_active`。
- 次の物は読み切れていません。
  - errors の頁の後ろの約 3 割。
  - hooks の頁の後ろの約 4 割（Stop・Notification・PermissionRequest の細かい節）。
  - headless・settings の頁。この紙の外です。
- 0056（ひとりでに出る選ぶ画面）と重なる場面は表から外しました。

手元の物は何も書き替えていません。付けの紙も出していません。
