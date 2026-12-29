# kekka 1784-nemuri-yomu-2.md

2026-12-29 19:02 / machine: second

済み

# 1784 眠っている調べ物を読んで、使える物を選ぶ：結果

29枚すべてを終わりまで読み、使える物を3つ選びました。読むだけの紙なので、何も変えていません。commit も押しもしていません。

## 選んだ物（3つ）

### 1. 予定表の仕事の優先度を 7 から 5 に上げる
- **何が良くなるか：** 紙を回す仕事と、その中の検査が「遅く動く」形から普通の速さに戻ります。panel-check の遅さと、見込みの外れに効く見込みです。
- **今はどうなっているか：**
  - 予定表の仕事は、ClaudeNidaime と ClaudeCodeAtLogon を含めて全部が優先度 7 でした（Get-ScheduledTask で全部を読みました）。
  - そのため、`nidaime-shigoto.ps1` と、その子の claude・powershell・cmd は、今この時点で全部 BelowNormal で動いています（Get-Process で見ました）。
  - 元の紙によると、7 は CPU だけでなく、ディスクの読み書きを Low、メモリを LOW に下げます。一代目は HDD なので、ここが一番効く見込みです。
  - 前の測りでも差が出ています（`koushu-handan/reports/w983-126.md:15-16`）。立ち上がりから関門に入るまでが、Normal で 3.6 秒、BelowNormal で 26.4 秒でした。
  - 同じ報告の 98 行目に「優先度は 5 が推し」と書かれていますが、まだ入っていません。
  - `inbox-watch.ps1:2800-2820` の Set-Priorities は CPU の段だけを当て直す物で、対象も見張りと話す窓だけです。紙を回す仕事は対象に入っていません。
- **入れる手間：**
  - `New-ScheduledTaskSettingsSet -Priority 5` と `Set-ScheduledTask` で、ClaudeNidaime と ClaudeCodeAtLogon（一代目でも同じ物）を直します。
  - 予定表の設定を変えるので、許しを書いた紙が要ります。管理者が要るかは未確かめです。
  - 画面から設定を一つでも直すと 7 に戻るので、PowerShell で入れます。
  - 入れた後は、panel-check --static の時間を前と比べます。
- **元：** 0081-schtasks-priority
  - §1：Microsoft Learn の taskschedulerschema-priority-settingstype-element（7 の時の CPU・読み書き・メモリの段の表）
  - §2：Microsoft Learn の new-scheduledtasksettingsset（-Priority 5 の例）、woshub（画面から直すと 7 に戻る）

### 2. 「止まっとるかも」を、公開の写しの古さと仕事の止まりに分けて見る
- **何が良くなるか：** 公開が遅れているだけの時に「止まっとるかも」と出なくなります。空振りの多さに効く見込みです。
- **今はどうなっているか：**
  - パネル（`koushu-handan/panel.html:1231-1241`）と `~/.claude/beats-check.js:79-86` は、どちらも公開側（github.io）の `senko/beats.json` を読みます。そこにある最後に動いた刻と、見ている側の今の時計を比べています（`beats.js:23`）。
  - いま見込みの間がある行は snap-ring だけで、見込み 5 分に猶予 10 分、合わせて 15 分です。
  - 押してから公開されるまでには 10〜16 分かかると今の様子にあるので、仕事が動いていても、公開の遅れだけで 15 分を越え得ます。
  - 元の紙の言う「別の時計どうしで刻を比べない」「写しが生きているかではなく、仕事が進んだかを見る」が、今は入っていません。
  - ただし、koushu-state 側の公開の遅れは測っていません。78 回のうち何回がこれだったかも未確かめです。
- **入れる手間：**
  - 触るのは `panel.html`（koushu-handan・パネルの直しの門を通す）と `~/.claude/beats-check.js` の二つです。本人の手は要りません。
  - 直し方の案：遅れの数え方を「今 − at」から「公開の写しが出来た刻（応答の Last-Modified）− at」に替えます。写しそのものが古い時は「公開が遅れている」という別の一行にします。
  - さらに、遅れが 2 回続いた時だけ赤くします。
- **元：**
  - 0969-heartbeat-design §4：違う機械の刻を比べず、前に読んだ印から数えの進みを見る
  - 0937-agents-idle-stops §2：生きているかではなく、進んでいるかを見る（Kubernetes の progressDeadlineSeconds・Temporal の心拍）
  - 0925-alert-grouping §4：続いた時だけ鳴らせば減る（GitLab の記事）

### 3. 二代目の紙回しで、サインイン切れを「外の止まり」として扱う
- **何が良くなるか：** サインインが切れた間に、列の紙が次々に「落ちた」になって回り続ける事が無くなります。直すのは本人の /login 一回で済みます。
- **今はどうなっているか：**
  - `nidaime-shigoto.ps1:145-152` の外の止まりの言葉は、使用量の上限・網・429・529 だけです。
  - サインイン切れの字（`Please run /login`・`Failed to authenticate`・`Not logged in`・`403 Request not allowed`）は入っていません。同じファイルを login・authenticat で探しても出ません。
  - そのため今は、終わり番号が 0 でない「落ちた」になり（1736-1739 行）、紙は列へ返されます（282-296 行）。窓が 4 つあると、取る・落ちる・返すを繰り返します。
  - 鍵切れそのものの知らせは `watch-notify.ps1:598`（kagi-watch）にあります。
- **入れる手間：** `~/.claude/nidaime-shigoto.ps1` の一か所（$SOTO_WORDS と $SOTO_HEAD）に字を足し、サインイン切れの間は取らないようにします。本人の手は要りません。
- **元：** 0918-claude-code-keiyaku-kire-no-henji §1・§4（code.claude.com の errors.md の Authentication errors の節・headless.md）

## もう入っていたので外した物（見た所）
- **0141（Out-Null と終わりの番号）：** `push-mine.ps1:46,55,61-63` で、呼んだ直後に `$LASTEXITCODE` を控え、`exit $code` で返しています。
- **0150（BOM）：** `~/.claude` の .ps1 を全部見ました。日本語を含む 70 本は全部 BOM 付きで、BOM の無い物は 0 本でした。
- **0115（AAC の頭の無音）：** `koushu-handan.html:4325-4344` で、AAC の詰め物を含む前後の無音を 0.03 秒まで詰めています。
- **0943（牌の写真の読み）：** `koushu-handan.html:5045`（14 枚で切る）と `:15918`（同じ牌は 4 枚まで・5 枚目は読み替える）。
- **0984・1003（起動直後の網）：** `nidaime-shigoto.ps1:145-152`（網の止まりを外の止まりとして扱う）と `:745-758`（名前引きとつなぎを測る）。
- **0937 §1・§4（待つ仕事を脇へ置く）：** 雲待ちの `~/.claude/kumo-set.ps1` と、`hooks-w1166/block-wait.js` の作法38。
- **0925 §2（束ねる・段を分けて鳴らす）：** `watch-notify.ps1:1208-1212` と、`tsumari-ban.js:5-9` の 3分・6分・9分の段。
- **0957 §4（済んでいないのに済み）：** `nidaime-shigoto.ps1:1737`（Test-JouA）、`.claude/skills/deepdive`、`senko/rules-core.md:13`。
- **0991 §4・0957 §1（実測から見込みを直す）：** `~/.claude/frame-measure.js:1-5`（見込みの直し・外れの真ん中を数える）。

## 選ばなかった物
- **今の困り事に当たらない：** 0038・0072・0125・0133（Windows 7）、0062、0092、0905、0912、0931、0950、0975、0978-small-token-checks、0997、1023、1030。
- **0963（声の取り違え）：** 声の側の決め（`senko/rules-core.md`・14 行）には、復唱や「二度目は選べる道を出す」の決めがありませんでした。ただ、通話の側の頼み書きの本体を手元で見つけられず、今の形を確かめられないので外しました。

## 読んだ枚数と、門の結果
- 読んだ枚数は 29 枚中 29 枚です。全部 `origin/nidaime` の kekka から取り、終わりまで読みました。
- 枝には名の似た `0978-prompt-criteria-over-emphasis.md` もありますが、読む物の一覧に無いので読んでいません。
- 変えた物はありません。commit も版も無く、押していません。
- `core.hooksPath` は `.githooks` でした。commit をしていないので、ほかの門（node --check・split-build・serifu-extract・pre-commit・push-mine.ps1）は走らせていません。
- koushu-handan の手元には、前から追跡されていない `.claude/settings.local.json.vaio` が一つあります。触っていません。

MARK: OWARI
