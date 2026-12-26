# kekka 0902-claude-code-keep-going.md

2026-12-26 14:12 / machine: second

済み

# 0902 Claude Code を止めずに長く回し続ける公式の手（調べた結果）

**長く回す時に一番止まりにくい組み方：** 窓の会話は「区切りで自動に続ける」を入れたままにします。重い仕事は裏の手伝い（background subagent・裏の bash）に出します。許しは狭い許し札か auto モードで減らし、無人で回す所だけ `denyInsteadOfPrompting` にして待たずに断らせます。`-p` は `--output-format json` で session_id を控えておき、落ちたら `--resume` で戻します。同時に何本か走らせる時は、1 本ごとに `--fork-session` か別の作業場（worktree）を使います。

---

## 1. 5 時間の区切りに当たった時
- **答え（窓の会話）：** 区切りに当たっても、きりの良い所まで少し続けます。そのあと「Usage limit reached · limit resets …」と出て、「Continuing automatically at … · esc to cancel」と待ちに入ります。明けると自分で続きから再開します。
  - これは claude.ai の契約で入っている窓では最初から入っています（v2.1.234 以降）。
  - 自動の再開は 3 回までです。そのあとは「Automatic continue stopped after repeated usage-limit hits」と出て止まり、`/rate-limit-options` で続けます。自分で何か送ると、この回数は数え直しになります。
  - 待っている間に窓を閉じると、待ちは消えます。`--resume` で戻っても、待ちはもう一度は始まりません。
  - 設定の名前は `autoContinueAtUsageLimit`（初めは true）です。
- **答え（-p）：** 区切りで走りが終わると、json の結果は `is_error: true` になります（`subtype` は "success" のままです）。「Wait here」の選び口は、`-p` と裏のセッションには出ません。
  - 環境変数 `CLAUDE_CODE_RETRY_WATCHDOG` を立てると、`system/api_retry` の中の `usage_limit.resets_at` に明ける時刻が入ります。
- **明けた後に戻る形：**
  - 窓は `claude --continue`（同じ置き場の最後の会話）、`claude --resume <id か名前>`、または `/resume` で戻ります。
  - `-p` は、最初に `--output-format json` で `session_id` を取っておき、`claude -p "続けて" --resume "$session_id"` で戻ります。`claude -p --continue` は `-p` の会話も拾います。窓の `--continue` は `-p` の会話を飛ばします。
- **元：**
  - https://code.claude.com/docs/en/interactive-mode （区切りを待つ節）
  - https://code.claude.com/docs/en/headless
  - https://code.claude.com/docs/en/cli-reference
  - https://code.claude.com/docs/en/errors
  - https://code.claude.com/docs/en/settings-reference
- **但し書き：**
  - `-p` が区切りで終わった後に `--resume` で戻すことを、区切り向けの手としてはっきり書いた頁はありませんでした。これは一般の再開の形を当てはめたものです。
  - cli-reference と interactive-mode は頁が長く、取り込みが途中で切れたため、後ろの方は要約で読みました。

## 2. 会話がいっぱいになって自動で縮める時
- **答え：**
  - 裏の手伝いと裏の命令は止まらずに走り続けます。縮めた後も、まだ走っている物を Claude に知らせ直すので、同じ仕事を二重に始めません。
  - 手伝いの記録は別のファイルに残るので、本体が縮んでも消えません。手伝いは自分の窓の中で別に縮みます。「続きをやって」と頼めば、記録を持ったまま再開できます。
  - 前に出している（foreground の）手伝いと bash が縮める時にどうなるかは、**分からない（どの頁にも書いていない）**。
- **残る物：** 根の CLAUDE.md と範囲を絞らない rules、auto memory、plan モードの計画、呼んだ skill の本文（上限あり）、最近直したファイルの名前（5 つまで）。
- **崩れうる物：** 範囲を絞った rules と下の階の CLAUDE.md は、要約に溶けることがあります。hook で足した文脈も要約されます。
- **続きを落とさないための公式の勧め：**
  - 会話の中だけで言った決まりは縮めると消えうるので、CLAUDE.md に書く。
  - CLAUDE.md に「# Compact instructions」の節を置く。`/compact` に焦点を書き添える。
  - PreCompact hook の標準出力が、要約への指示として使われる（1 万字まで）。
  - 関係のない仕事の間は `/clear` で区切る。
  - CLAUDE.md は 200 行ほどに抑え、仕事ごとの手順は skill に出す。
- **元：**
  - https://code.claude.com/docs/en/context-window （縮めても残る物の節）
  - https://code.claude.com/docs/en/sub-agents
  - https://code.claude.com/docs/en/costs
  - https://code.claude.com/docs/en/memory
  - https://code.claude.com/docs/en/hooks

## 3. 許しを待たずにほかの仕事を続ける形（許しの門は外さない）
- **答え：**
  - **裏の手伝い：** 許しが要る所に来ると、どの手伝いかの名前付きで本体に問いが出ます。その間も本体では別の頼みを続けられます（Ctrl+B で裏へ回し、`/tasks` で見ます）。Esc を押すと、その 1 回だけを断り、手伝いは止まりません。
  - **auto モード：** 決まりきった問いを、裏の見張り役の判定に置き換えます。止めた動きは断られ、その訳が Claude に返ります。禁止札（deny）と問い札（ask）は効いたままです。公式は「安全を保証しない」と書いています。
  - **狭い許し札：** `Bash(npm run *)` のように絞って書きます。札は deny → ask → allow の順に見られ、許し札で禁止札に穴は開けられません。
  - **`permissions.denyInsteadOfPrompting: true`**（利用者の設定か管理側の設定）：問いが出る所で待たずに断り、無人の窓が止まらないようにします。断るので、その動きそのものは起きません。
  - **dontAsk モード：** 問いが出る物はすべて自動で断ります。
  - **-p：** 問いが出る物は、許し札か hook か `--permission-prompt-tool` で許さない限り断られます。`--permission-prompts none` も、PermissionRequest hook が許さない限り断ります。
  - **PermissionRequest hook：** 本人の代わりに許すか断るかを返します。禁止札と問い札は hook が何を返しても見られます。Notification hook は止めることも変えることもできず、通知だけです。
  - **砂場（sandbox）：** `sandbox.autoAllowBashIfSandboxed` で、砂場の中の bash を問いなしで走らせられます。ただし公式に挙がっている環境は macOS・Linux・WSL2 で、素の Windows は挙がっていませんでした。
  - 門そのものを外す bypassPermissions は対象外です。公式も「容器や仮想機の中だけ」と書いています。
- **元：**
  - https://code.claude.com/docs/en/permissions
  - https://code.claude.com/docs/en/permission-modes
  - https://code.claude.com/docs/en/sub-agents
  - https://code.claude.com/docs/en/hooks
  - https://code.claude.com/docs/en/headless

## 4. -p を同時に何本まで動かしてよいか
- **答え：** **分からない（何本までという決まりも勧めも、読んだ頁には見当たらない）**。公式に書いてあるのは次の点だけです。
  - 同じ会話を二つの窓や二本の `-p` で同時に `--resume` すると、一つの記録に両方が書き込み、後で一部が欠けることがあります。1 本ごとに `--fork-session` を使うよう勧めています。
  - 並べて走らせる形としては、`claude --worktree <名>` で別の作業場を作る形と、`claude --bg` と `claude agents` で裏のセッションを見る形が書かれています。
  - Console や API の組織では、人数に応じた TPM と RPM の目安があります（1〜5 人で 200k〜300k TPM、5〜7 RPM）。この上限は組織全体にかかります。
  - 契約の区切りは全モデルで共通です。本数を増やすと、その分だけ早く区切りに当たります（費用は本数にほぼ比例する、と書かれています）。
- **元：**
  - https://code.claude.com/docs/en/sessions
  - https://code.claude.com/docs/en/costs
  - https://code.claude.com/docs/en/common-workflows
  - https://code.claude.com/docs/en/cli-reference

## 5. 窓が落ちた時に自分で起き直す形
- **答え：**
  - **自分で起き直す仕組み（自動の再起動）は、公式には書かれていない。分からない（どの頁にも書いていない）。**
  - 公式に書いてあるのは、人が手で戻す形です。
    - 固まった時は、端末を閉じて開き直し、同じ置き場で `claude --resume` を打ちます。
    - メモリが膨らんだ時は、開き直して `claude --continue` で新しい process に移ります。
  - 会話の記録は、作業中ずっと JSONL として残ります（30 日、`cleanupPeriodDays`）。
  - 落ちた時に走っていた裏の手伝い・裏の bash・workflow は、戻った記録の中に「終わらなかった」と書き添えて表されます。裏の bash と見張り（monitor）は元に戻りません。
  - 戻った時の許しのモードは元に戻ります。ただし bypassPermissions は戻らず、plan は戻ります。`claude -p --resume` は、新しい `-p` と同じモードで始まります。
  - 窓を閉じずに裏へ回せば、裏の仕事は走り続けます。ただし、端末を閉じた後まで生き残るかは**分からない（agent view の頁は読んでいない）**。
- **元：**
  - https://code.claude.com/docs/en/troubleshooting
  - https://code.claude.com/docs/en/sessions
  - https://code.claude.com/docs/en/interactive-mode

---
**読めなかった物：**
- support.claude.com の頁は、網の読み取りが断られて読めませんでした。このため、5 時間の区切りは code.claude.com の頁だけで確かめています。
- `/iam` の頁は今は認証の頁になっていて、許しの話は `/permissions` で読みました。

手元では何も変えていません。外の頁にある命令も走らせていません。
