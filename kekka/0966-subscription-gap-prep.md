# kekka 0966-subscription-gap-prep.md

2026-12-26 19:49 / machine: second

済み

**切れる前にしておく事を三つ：** ① 設定 > プライバシー から「データの書き出し」で控えを取る。② 予定表などで自動で回している `claude -p` を、切れる日の前に止めておく（または先に `claude auth status` を確かめて、駄目なら止まる形にする）。③ アップルの購読を、アップル側で解約しておく。

（この窓では手元の物は何も変えていません。外の頁の命令も走らせていません。tsugi.md はこの仕事の置き場に見つからなかったので、渡された決まりに従いました。）

---

## 1. 切れた後、会話・記憶・作った物は残るか

**答え：**
- **公式で確かめた事：**
  - 解約しても、今の支払い期間の終わりまでは有料の機能をそのまま使える。「Your cancellation will take effect at the end of your current billing period」と書いてある。
  - 買ってある使用クレジットは返金されない。残高は残るが、使えるのは有料の契約がある間だけ。
  - Claude Duet のデータは残り、入り直した時にまた使える。
  - 書き出しは無料・Pro・Max・Ultra のどれでもできる。手順は 設定 > プライバシー > 「Export data」。届いた繋ぎ先は24時間で切れ、一度しか使えない事がある。
- **公式には書いていない事：** 普通の会話・プロジェクト・作った物（Artifacts）・記憶が、無料に落ちた後も残るとは、公式の頁ではっきり確かめられなかった。
- **人の話：** 外の案内がいくつか、「解約しても会話・プロジェクト・ファイルは消えず、無料に移るだけ」と書いている。記憶や Claude Code の設定も残る、という話もある。どれも中身は揃っているが、公式ではない。
  - 「無料ではプロジェクトは5つまで」は一つの所にしか書いていないので **未確かめ**。
  - 無料に落ちた時の記憶の扱いは、公式の頁が見つからず **未確かめ**。

**元の URL：**
- 公式：https://support.claude.com/en/articles/8325617-cancel-claude-pro-or-max
- 公式：https://support.claude.com/en/articles/9450526-export-your-claude-data
- 人の話：https://coworkstrategy.com/guides/cancel-claude-pro-or-max-subscription/
- 人の話：https://www.ssdnodes.com/learn/lang/pcm/cancel-claude-pro-what-you-keep-and-lose

## 2. 切れている間の Claude Code は、どんな字を出して止まるか

**答え：**
- **公式で確かめた事（エラー一覧の頁にある字そのまま）：**
  - ログインしていない時：「Not logged in · Please run /login」「Authentication required · Sign in again to continue」
  - ログインが切れた時：「Login expired · Please run /login」「Login expired · Sign in again to continue」「Login reached its time limit · Please run /login」
  - 使う権利が無い時：「Your account does not have access to Claude. Please login again or contact your administrator.」「Claude Code can't use your Claude subscription」
  - 使う量の上限：「You've hit your session limit」「You've hit your weekly limit」
  - クレジットの残りが無い時：「Credit balance is too low」
- **公式で確かめた事（ログインの頁）：**
  - Claude Code を契約で使えるのは Pro・Max・Ultra（他に Teams・Enterprise・API の支払い）。
  - `/status` の Login の行に「Expired — log in again」と出る。`claude auth status --text` でも状態が見られる。
  - **大事：** 契約が無くても、環境に `ANTHROPIC_API_KEY` があると、`-p` の時は確かめ無しにいつもその鍵が使われる（「In non-interactive mode (-p), the key is always used when present.」）。つまり切れている間に自動で回すと、止まらずに API の料金がかかる恐れがある。
- **一つの元だけの事（未確かめ）：** 一時的な失敗は「指数的に間を空けて最大10回」まで自分で試し直す、という話。頁の一部を要約で読んだだけなので確かめ切れていない。`-p` で認証に失敗した時の終わりの番号（exit code）は、読んだ所には書いていなかった。
- **人の話：** 「Claude Max or Pro is required to connect to Claude Code」と出てログインそのものが通らなくなった話がある。「支払いが止まっている時は /login し直しても直らない。先に契約を戻す」という話もある。「Login expired」が何度やっても消えない不具合の報告もある。
- **同じ失敗を繰り返して回さない形（案だけ。手元では何も変えていない）：**
  - 回す前に毎回 `claude auth status` を見る。切れている・使えないと分かったら、その回は走らせずに止まる。
  - 出力に上の字（Not logged in / Login expired / does not have access / can't use your Claude subscription / Credit balance is too low）が出たら、試し直さずに予定ごと止める。知らせを一つだけ出す。
  - 「hit your session/weekly limit」は契約切れとは違うので、分けて扱う。
  - 契約が切れている間に、環境へ API の鍵を置かない。置くと料金が流れ出る。

**元の URL：**
- 公式：https://code.claude.com/docs/en/errors.md
- 公式：https://code.claude.com/docs/en/authentication.md
- 人の話：https://github.com/anthropics/claude-code/issues/80605
- 人の話：https://claudeissues.com/issue/30854-bug-your-account-does-not-have-access-to-claude-code-please-run-login
- 人の話：https://inventivehq.com/knowledge-base/claude/how-to-fix-oauth-token-has-expired

## 3. アップル経由から直の契約へ替える時に、同じ勘定のままでよいか

**答え：**
- **公式で確かめた事：**
  - アップル（App Store）で買った時は、支払いも領収もアップルの勘定で扱う。解約も iOS 側（アプリの「Manage subscription」か、アップルの解約の頁）でする。
  - 網の上での支払いはクレジットカードかデビットカードだけ。
  - 有料なのに無料と出る時は、まず「別のメールでログインしていないか」を確かめるように、と書いてある。
- **公式には無い事：** アップルから直の契約へ移る時に、同じ Claude の勘定のまま移れるかは、公式の頁に書いていない。よって **未確かめ**。
- **人の話（いくつかの所で中身が揃っている）：**
  - 同じ Claude の勘定のまま、先にアップル側で解約して期間が終わるのを待ち、それから claude.ai で入り直す。
  - アップルの購読が残っている間は、網の上での支払いが「Your subscription through the App Store has not fully ended」と出て断られる。アップルで終わったと出た後もしばらく断られ続けた、という報告もある。
  - 購読を別の Claude の勘定へ付け替えられるかは、公式に書いていない。

**元の URL：**
- 公式：https://support.claude.com/en/articles/8325617-cancel-claude-pro-or-max
- 公式：https://support.claude.com/en/articles/8325618
- 人の話：https://discussions.apple.com/thread/256197991
- 人の話：https://claudeissues.com/issue/89171-bug-stale-apple-subscription-state-blocks-web-billing-after-cancellation-account
- 人の話：https://www.ssdnodes.com/learn/claude-app-store-subscription-blocks-web-signup
- 人の話：https://www.macobserver.com/tips/how-to/active-subscription-not-matching-claude-ai-account/

## 4. 入り直した直後に確かめる順

この順そのものは、上の公式の頁から組み立てた案です。手順として公式に並んでいる物ではありません。

1. claude.ai の 設定 > Billing で、契約の名前（Pro など）と、入っているメールが前と同じかを見る。違うメールだと無料と出る（公式 8325618）。
2. 会話・プロジェクト・記憶が残っているかを目で見る。無ければ、切れる前に取った書き出しと比べる。
3. Claude Code で `claude auth status --text`、または `/status` を見る。Login が「Expired」なら `/login` する（公式 authentication）。
4. `/status` で、使っているのが契約か API の鍵かを見る。鍵が使われていたら環境から外す（公式 authentication）。
5. 小さな頼みを手で一つ走らせて、上の字が出ないか見る。
6. それが通ってから、止めておいた自動の回し（予定表など）を戻す。

**元の URL：**
- https://support.claude.com/en/articles/8325618
- https://code.claude.com/docs/en/authentication.md
- https://code.claude.com/docs/en/errors.md
