# kekka 0918-claude-code-keiyaku-kire-no-henji.md

2026-12-26 16:52 / machine: second

済み

# 0918 Claude Code が、契約が切れた時・サインインが要る時に返す字の形（結果）

**契約切れを他の止まりと取り違えないために見る言葉を三つ**：`/login`（`Please run /login` を含む）・`Failed to authenticate`（`claude -p` の時。JSON なら `authentication_failed`）・`403 Request not allowed`。これらがあれば資格か契約の止まりです。`resets`（使用量の区切り）、`Unable to connect` や `(ECONNRESET)` などの括弧の番号（網）、`500` や `529 Overloaded`（相手の側）が出ていれば、契約切れではありません。

読んだ公式の頁は四つです。エラーの一覧（https://code.claude.com/docs/en/errors.md）、`-p` の頁（https://code.claude.com/docs/en/headless.md）、サインインの頁（https://code.claude.com/docs/en/authentication.md）、入れ方とサインインの困りごとの頁（https://code.claude.com/docs/en/troubleshoot-install.md）。加えて支えの頁を二つ見ました。字の形は頁にある例をそのまま写しています。手元では何も変えていません（サインイン・ログアウト・設定には触っていません）。

---

## 1. 契約が切れた時・サインインが切れた時の字の形

**答え**

公式の頁に「月ごとの契約が切れた時だけに出る字」という項はありません。そのため、契約切れそのものの字は**分からない**です（訳：エラーの一覧にその項が無い。支えの頁にも、契約が終わった後に Claude Code がどう見えるかは書かれていない）。

近い物として、公式に書かれている字は次の通りです。

**サインインが無い・切れた時（画面の字）**
- `Not logged in · Please run /login`
- `Login expired · Please run /login`（`Login expired · Sign in again to continue` の時もある）
- `OAuth token revoked · Please run /login`
- `Please run /login · API Error: 401 OAuth access token has expired ...`
- `Please run /login · API Error: 401 Invalid authentication credentials`
  - 資格が取り消された時、組織が止められた時、アカウントが止められた時に出る。期限切れの時の字ではない。

**サインインが切れた時（`claude -p` の終わりの字）**
- `Failed to authenticate: OAuth session expired and could not be refreshed`
- `Failed to authenticate: OAuth token revoked. Please log in again or contact your administrator.`
- `Failed to authenticate. API Error: 401 OAuth access token has expired ...`
- 決まった誤りの名は `authentication_failed`。
- 時間切れの時は、v2.1.318 以降なら `reached its time limit` という字になる。

**契約が有効か疑う時の字**
- `API Error: 403 Request not allowed`
- 公式の手順は「Pro・Max・Ultra の人は契約が有効か確かめる」。

**取り違えやすい物**
- `Credit balance is too low`：環境に API の鍵があり、契約ではなく API の残高で動いている時に出る。
- `Your account is on hold ...`：アカウントが止められた時。`-p` での名は `account_on_hold`。

**終わりの番号**
- 成功なら 0、失敗なら 0 以外と書かれている。
- 資格切れの時の番号そのものは書かれていないので、**分からない**。

**元**
- https://code.claude.com/docs/en/errors.md （Authentication errors の節）
- https://code.claude.com/docs/en/troubleshoot-install.md （403 Forbidden after login の節）
- https://code.claude.com/docs/en/headless.md

## 2. 見分けたい他の止まりの字の形

**使用量の区切り（5 時間・週）**
- 字の例：
  - `You've hit your session limit · resets 3:45pm`
  - `You've hit your weekly limit · resets Mon 12:00am`
  - `You've hit your Opus limit · resets ...`（Sonnet も同じ形）
- 手前の知らせ：`You've used 85% of your session limit · resets ...`
- 区切りで止める途中の字：`Usage limit reached · wrapping up`
- 見分ける言葉：**`hit your … limit` と `resets`**。
- 元：https://code.claude.com/docs/en/errors.md （Usage limits の節）。`wrapping up` は https://support.claude.com/en/articles/11145838 にもあり、元は二つです。

**相手の側が一時的に絞っている時（契約の量とは別）**
- `API Error: Server is temporarily limiting requests (not your usage limit)`
- `API Error: Request rejected (429) · ...`
- 見分ける言葉：**`not your usage limit` と `429`**。

**網が切れた時**
- `Unable to connect to API. Check your internet connection`
- `Connection refused — ... (ConnectionRefused)`
- `Can't reach the API server — ... (ENOTFOUND)`
- `No internet route — ... (EHOSTUNREACH)`
- `Connection dropped (ECONNRESET)`
- `Request timed out`
- 待っている間の帯：`Waiting for API response · will retry in …`
- 見分ける言葉：**`Unable to connect`・`Connection`・`timed out`、それと括弧の中の `E…` の番号**。

**相手の側の不調**
- `API Error: 500 Internal server error. This is a server-side issue, usually temporary ...`
- 502 なども、`API Error: 502 Bad Gateway` のように同じ形で出る。
- `API Error: Repeated 529 Overloaded errors. The API is at capacity ...`
- `Opus is experiencing high load ...`
- 頁には「529 は使用量の区切りではなく、量にも数えない」とある。
- 見分ける言葉：**`API Error: 5xx`・`Overloaded`・`high load`、と `status.claude.com`**。

**やり直しについて**
- Claude Code は、一時的な失敗を最大 10 回、間を延ばしながらやり直してから字を出す。
- 画面に出た時点で、やり直しは済んでいる。

**`-p` で JSON を出させた時**
- 途中で止まると `is_error` が `true` になる。`subtype` は `"success"` のまま。
- 誤りの種類の名：`authentication_failed`・`oauth_org_not_allowed`・`account_on_hold`・`billing_error`・`rate_limit`・`overloaded`・`server_error`・`unknown` など。
- この名が、機械で見分けるのに一番確かな物です。

**元**
- https://code.claude.com/docs/en/errors.md （Server errors・Usage limits・Network・Automatic retries の節）
- https://code.claude.com/docs/en/headless.md （is_error と誤りの種類の表）

## 3. 契約を入り直した後に使い直す手

**公式の手順（一行に一手）**
1. 契約が有効か、claude.ai の設定（Billing）で確かめる。
2. `claude` を起こして、`/status` でどの資格が使われているか見る。Login の行が `Expired — log in again` なら切れている。
3. `/login` を打つ。
4. 開いたブラウザで、契約と同じアカウントでサインインする。開かない時は `c` で URL を写して、ブラウザに貼る。
5. ブラウザに番号が出たら、画面の `Paste code here if prompted` に貼る。
6. `Login successful` が出たら Enter を押す。
7. それでも直らない時は、`/logout` → Claude Code を閉じる → `claude` で入り直す。
8. 環境に API の鍵があると、契約より先にそちらが使われる。`/status` で確かめる。

**サインインのし直しが要るか**
- 覚えた資格が切れていれば要る。手順は `/login`、外からなら `claude auth login`。
- 資格が生きているまま入り直した時に、し直しが要らないかは**分からない**（訳：公式の頁に書かれていない）。

**覚えた資格が残るか**
- Windows では `%USERPROFILE%\.claude\.credentials.json` に残る。
- この中身は `/login` と `/logout` が扱う。
- 更新に失敗して取り消された時は、Claude Code が消す。`Login expired` の時がそう。
- 契約が切れた時に資格が消えるかどうかは**分からない**。

**`-p` でだけ使っている時**
- 同じ環境で一度 `claude` を起こし、`/login` を済ませてから、もう一度走らせる。

**元**
- https://code.claude.com/docs/en/authentication.md （Log in・Credential management・After the login expires）
- https://code.claude.com/docs/en/troubleshoot-install.md （Reset your login）
- https://support.claude.com/en/articles/11145838
- 契約の終わり方：https://support.claude.com/en/articles/8325617 （取り消しは請求の期間の終わりに効く。それまでは使える）。元は一つだけなので**未確かめ**。

## 4. `claude -p` で資格が無い時、すぐ終わるか

**答え**：待たずに終わります。サインインのための入力も待ちません。

- `-p` の頁に「資格が無いなどの失敗は、結果として標準出力に出る。失敗した時の終わりの番号は 0 以外」とある。
- エラーの一覧に「`claude -p` の仕事がこの字（`Not logged in`）で終わる」とある。
- 手順も「人がサインインできない仕組みでは、API の鍵か `claude setup-token` の長く効く札を使う」で、`-p` の中でサインインを待つ形にはなっていない。
- 終わりの番号そのもの（1 か、別の数か）は書かれていないので、**分からない**。
- 待つことがあるのは別の場合です。後ろで動く仕事が残っていれば、最大 10 分待つ。待つ字は、対話の画面で使用量の区切りの戻りを待つ時のものです。
- 一時的な失敗はやり直す（最大 10 回）。このため、網や相手の不調の時は字が出るまで時間がかかることがある。

**元**
- https://code.claude.com/docs/en/headless.md
- https://code.claude.com/docs/en/errors.md （Not logged in・Login expired の節）

**機械で見分けるなら**：`claude -p --output-format json` で、`is_error` と誤りの種類の名（`authentication_failed` か、`rate_limit` か、`overloaded` / `server_error` か）を見るのが一番確かです。字で見るなら、頭の三つの言葉と、2 番の言葉を突き合わせてください。
