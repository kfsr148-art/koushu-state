# kekka 0927-claude-code-signin-again.md

2026-12-26 17:29 / machine: second

済み

入り直した後に人がする手は、一台につき一手（`/status` を見る）です。効いていなければ一台につきもう一手（`/login`）足すので、二台で二手から四手です。

（公式の頁を網で読んだだけです。手元では何も変えていません。どの頁にも、契約の払い先を変えた時の事が直に書いてないため、確かな所と分からない所を分けて書きます。）

---

## 1. 同じ勘定のまま契約だけ変わった時、サインインし直しは要るか

- **答え：分からない**（訳：公式の頁に書いてありません）。
  - 「プランが変わったらサインインし直す」とも「前の印のまま効く」とも書いてありません。
  - 書いてある事は三つだけです。
    - 印（サインインの記録）は `/login` で作り、`/logout` で消す。
    - 印には期限があり、使っても延びない。
    - 「一時払い（Console）で入っている人は、`/login` で契約の方へ切り替える」。
  - なので、前の印のまま新しい契約が効く見込みはあります（印は勘定に付く物なので）。ただ公式には確かめられません。`/status` で見て、効いていなければ `/login` を一度する、が安全です。
- **元：**
  - https://code.claude.com/docs/en/authentication
  - https://support.claude.com/en/articles/11145838-use-claude-code-with-your-pro-or-max-plan
- 契約を止めた時は、払った期の終わりまで使えます。
  - 元：https://support.claude.com/en/articles/8325617-cancel-your-pro-or-max-subscription
  - **元が一つだけなので未確かめ。**

## 2. 効いていない時の見分け方と、公式の直し方

- **見分け方：** `/status` を打つ。
  - 「Login」「Login method」「Organization」「Email」の行が出ます。
  - 印が切れていれば「Expired — log in again」と出ます。
  - 残りの量は `/status`、または `/usage` で見ます。
- **直し方（公式）：**
  - 印が切れた・消えた時は `/login` をします。
  - やり直したい時は、`/logout` → 閉じる → 立ち上げ直す → `/login` → `/status` で確かめる、の順です。
  - 「Credit balance is too low」が出た時は、契約ではなく API の鍵の方で動いています。環境の変数に API の鍵が入っていないか見て、外してから立ち上げ直します（これは見るだけにして、ここでは変えていません）。
  - 「API Error: 403 Request not allowed」が出た時は、claude.ai の設定画面で契約が効いているかを見ます。
- **元：**
  - https://code.claude.com/docs/en/authentication
  - https://code.claude.com/docs/en/troubleshoot-install
  - https://code.claude.com/docs/en/errors
  - 「errors」の頁はとても長く、各節は要約でしか読めていません。**言葉の細かい所は未確かめ。**

## 3. 切れている間に出る言葉と、続けて呼んだ時に起きる事

- **答え：切れた契約の時に出る言葉は、分からない**（訳：「契約が切れた時はこれ」という節が見つかりません）。
- 近い言葉として、errors の頁の表には次が並んでいます。
  - 「Not logged in · Please run /login」
  - 「Login expired · Please run /login」
  - 「OAuth token revoked · Please run /login」
  - 「API Error: 401 Invalid authentication credentials」
  - 「Claude Code can't use your Claude subscription」（直し方は「出た文の通りに」とだけ書いてあります）
  - 「API Error: 403 Request not allowed」（契約が効いているか見よ、とある）
- Claude Code の頁は「有料の契約（Pro・Max・Ultra）が効いている事」を前の条件にしています。無料の時に Claude Code が使えるかは書いてありません → **分からない**。
- **続けて呼んだ時：**
  - 量が尽きた時は「You've hit your session limit · resets …」または「weekly limit」と出ます。戻る時刻まで止まります。
  - 答えの途中なら「Usage limit reached · wrapping up」と出て、その一歩だけ終わらせる事があります。新しい問いには効きません。
  - 続けるために「API の分で払う」道を出してくる事があります。断れば契約の内に留まります。受けると API の値段で別に払う事になります。
- **元：**
  - https://code.claude.com/docs/en/errors
  - https://support.claude.com/en/articles/11145838-use-claude-code-with-your-pro-or-max-plan
  - 切れた時の言葉は**未確かめ**です。

## 4. 二台目も同じ手が要るか。量は二台で一つに数えるか

- **同じ手：要る見込みです。**
  - 印は一台ごとに手元に保管されます。
  - 公式は「印の記録を写さず、一台ごとに `/login` せよ」と書いています。
  - なので、二台とも `/status` を見て、要れば `/login` をします。
  - 「二台とも必ずし直す」とまでは書いてありません。
  - 元：https://code.claude.com/docs/en/authentication 、https://code.claude.com/docs/en/troubleshoot-install
- **量：一つの勘定でまとめて数えます。**
  - 「Claude と Claude Code の量は分け合い、どちらで使っても同じ枠から減る」と書いてあります。
  - ただ、「機械が二台でも」と台数を言った文はありません。勘定で数えるので一つになる、と読めます。
  - 元：https://support.claude.com/en/articles/11145838-use-claude-code-with-your-pro-or-max-plan
  - **元が一つだけなので未確かめ。**

---

## 調べて分からなかった事

- アップル経由の契約が切れた後に、網（claude.ai）で入り直す手順は分からない（訳：アップルで止める事を書いた公式の頁は開けませんでした。止め方の頁にも、入り直しの事は書いてありません）。
- 二重に払いにならない為に待つ日数も、分からない（訳：同じく書いてありません）。

外の頁の命令は走らせていません。
