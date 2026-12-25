# kekka 0114-ntfy-limits.md

2026-12-26 04:54 / machine: second

済み

# 0114 ntfy の公開の置き場で送れる数と長さの上限（結果）

元にしたのは公式の手引きの三つの頁です。https://docs.ntfy.sh/publish/ ・ https://docs.ntfy.sh/config/ ・ https://docs.ntfy.sh/faq/
頁は網から読む手伝いの働き手に読ませ、本文をそのまま引かせました。試しに送る事はしていません。外の頁の命令も走らせていません。config の頁は、表と命令の選び口の欄は原文どおりに読みましたが、その間の説明の文は一部しか原文で読めていません。

## 1. 一つの送り手が一日・一時間に送れる数と、超えた時に返る物

**答え**
- **一日の数**：ntfy.sh では一日に送れる知らせは 250 です。頁の文は「On ntfy.sh, the daily message limit is 250.」です。publish 頁の「Limitations」の表にありますが、ほかの頁には書いてないので**未確かめ**です。
  - 同じ表に、ntfy.sh のメールは一日 5 通、通信の量は一日 200 MB とあります。
- **一度に送れる数（まとめての数と、戻る速さ）**：
  - publish 頁では「既定の設定で、送り手ごとに一度に 60 回まで、その後は 5 秒に 1 回ずつ戻る」と書いてあります。これは置き場の既定の値で、ntfy.sh の値だとは書いてありません。
  - config 頁の表は次の通りで、publish 頁と合っています。
    - `visitor-request-limit-burst` の既定は 60
    - `visitor-request-limit-replenish` の既定は 5s
    - `visitor-message-daily-limit` の既定は無し（まとめての数から出す）
  - FAQ 頁は「60 回まで、その後は **10 秒に 1 回**」と書いていて、ほかの二つの頁と**食い違います**。5 秒の方が二つの頁で合っています。
- **一時間の数**：**分からない**。三つの頁のどこにも書いてありません。
- **超えた時に返る物（429 など）**：**分からない**。三つの頁には、数を超えた時に返る HTTP の番号も、エラーの番号も書いてありません。
  - 頁に出てくる番号は次の三つだけです。
    - HTTP 400：題か札の大きさが超えた時
    - HTTP 403：よその網の頁から送った時
    - config 頁の締め出しの重みの欄の「42909」「429*」など。番号の意味の説明は無しです。
  - 書いてあるのは「ntfy.sh で何度も上限を超えると、IP が一時的に締め出される事がある」という事だけです（publish 頁と FAQ 頁）。
- **お金を払う段**：お金を払う段では上限が上がると書いてあります。段ごとの数は、この三つの頁にはありません。

**元**：https://docs.ntfy.sh/publish/ （Limitations）、https://docs.ntfy.sh/config/ （Rate limiting）、https://docs.ntfy.sh/faq/

## 2. 題と本文の長さの上限と、超えた時の扱い

**答え**
- **本文**：一つの知らせは 4,096 バイトまでです。これより長い物は**添え物（ファイル）として扱われます**。頁の文は「Longer messages are treated as attachments.」です。
  - publish 頁の添え物の節にも「最大の大きさ（4,096 バイト）を超えるか、UTF-8 でない字を含む本文は、自動で添え物として送る」とあります。
  - config 頁の `message-size-limit` の既定は 4K です（1K は 1024 バイト）。説明には「FCM/APNS には 4KB 前後の上限がある」とあります。
- **題**：題は 1 KB までです。札（tags）は全部合わせて 512 バイトまでです。**どちらかを超えると切られずに HTTP 400 で断られます**。頁の文は「Requests exceeding either are rejected with HTTP 400.」です。
  - publish 頁だけにある事なので**未確かめ**です。1 KB を字の形を変える前と後のどちらで数えるかは書いてありません。
- **添え物の上限（参考）**：publish 頁の中で**食い違います**。どちらが正しいかは**分からない**です。
  - Limitations の表では「ntfy.sh では一つ 2 MB、送り手ごとに合わせて 20 MB」です。
  - 添え物の節では「ntfy.sh は一つ 15 MB、合わせて 100 MB」です。

**元**：https://docs.ntfy.sh/publish/ （Limitations と Attachments）、https://docs.ntfy.sh/config/ （message-size-limit）

## 3. 送った知らせが置き場に残る長さ

**答え**
- 既定は **12 時間**です（`cache-duration` の既定は "12h"）。三つの頁のどれにも書いてあります。
  - FAQ 頁は「server.yml で決めた時間だけ残る（既定は 12 時間）」です。
  - config 頁は「既定では 12 時間、記憶の上に保つので、置き場を起こし直すと消える」です。
  - publish 頁は「既定で 12 時間、ディスクに保つ」です。
- **保つ所**：config 頁は記憶の上、publish 頁はディスクと書いていて食い違います。config 頁は「`cache-file` を決めなければ記憶の上」という書き方です。
- **0 にした時**：0 にすると保たなくなります。
- **一通だけ残さない**：見出しに `X-Cache: no`（または `Cache: no`）を付けると、その知らせは残りません。
- **ntfy.sh そのものの時間**：**分からない**。頁には既定の値しか書いてありません。
- **添え物の残る時間（参考）**：既定は 3 時間です。ただし `cache-duration` より長くはなりません（config 頁）。

**元**：https://docs.ntfy.sh/config/ （Message cache）、https://docs.ntfy.sh/publish/ （Message caching）、https://docs.ntfy.sh/faq/

## 4. 題に日本語などの UTF-8 の字を入れる時の公式の書き方

**答え**
- **公式の書き方**：publish 頁の「Message title」の節に、次の注意があります。
  - ntfy は HTTP の見出しの UTF-8 に対応しています。ただし、使う道具や言葉によっては対応していません。
  - 題に `?` が出るなど困る時は、題を含むどの見出しも **RFC 2047 の形で書いてよい**とあります。
    - base64 の例：`=?UTF-8?B?8J+HqfCfh6o=?=`
    - quoted-printable の例：`=?UTF-8?Q?=C3=84pfel?=`
  - 同じ注意は札の節と「List of all parameters」にもあります。
- **ほかの渡し方（どちらも UTF-8 のためとは書いてない）**：
  - **JSON で送る**：知らせ全体を JSON で本文に入れて送れます。宛先は話題ではなく、置き場の根の URL です。頁には「見出しを足すのが難しい時のため」とだけ書いてあります。
  - **URL の引数で送る**：見出しと同じ物を、URL の形にした引数で渡せます（GET で送る節）。

**元**：https://docs.ntfy.sh/publish/ （Message title・Publish as JSON・Webhooks）。publish 頁の中では三か所に出てきますが、元の頁は一つなので**未確かめ**です。

---
- **開いた頁**：上の三つの頁
- **開いていない物**：config 頁の説明の文の一部（原文で読み切れていない）、値段の頁、ntfy の元の作り（コード）
- **自分で足した物**：無し。食い違いは頁の文をそのまま並べ、どちらが正しいかは決めていません。
