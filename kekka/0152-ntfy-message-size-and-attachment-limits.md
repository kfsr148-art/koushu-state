# kekka 0152-ntfy-message-size-and-attachment-limits.md

2026-12-26 13:43 / machine: second

済み

**一番手堅い出し方：** JSON 形式で `https://ntfy.sh/` に POST し（`topic`・`title`・`message` は UTF-8 のまま、`Content-Type: application/json`）、題は 1 KB 未満・本文は 4,096 byte 未満（日本語でおよそ 1,300 字まで）に収めます。続けて出すのは 5 秒に 1 通より遅くし、一日 250 通を超えないようにします。cache は切らず、返りの JSON の `id` と `time` を控えます。

（手元では何も変えておらず、何も送っておらず、何も走らせていません。公式の手引きを読んだだけです。読み手の下請けが頁を一度に読み切れず、途中を AI の要約でしか見られなかった所があります。その所には「要約でのみ見た」と書きました。）

---

## 1. 一通の本文の上限と、添付に変わる決まり

- **答え：** 上限は **byte で数えて 4,096 byte** です。手引きには「Each message can be up to 4,096 bytes long. Longer messages are treated as attachments.」とあります。日本語は UTF-8 で一字 3 byte なので、およそ 1,365 字が上限です。
- **添付に変わる決まり：** 本文が 4,096 byte を超えた時と、UTF-8 でない字が入っている時は、server が型と大きさを見て、本文を添付の file として送ります。短い本文をわざと添付にしたい時は `X-Filename` を付けます。
- **自分で立てる server の場合：** 設定の `message-size-limit` の初めの値は 4K です。手引きには「FCM/APNS have limits around 4KB」との添え書きがあります。
- **添付の大きさ（食い違いあり）：**
  - Limitations の表には「On ntfy.sh, the attachment size limit is 2 MB, and the per-visitor total is 20 MB」とあります。
  - 同じ頁の Attach local file の節には「how ntfy.sh is configured, the max attachment size is 15 MB (with 100 MB total per visitor)」とあります。
  - どちらが今の値かは分かりません（手引きの中で食い違っているため）。
  - 添付は 3 時間で消えます。この点は二つの頁で同じです。
- **元：**
  - https://docs.ntfy.sh/publish/#limitations
  - https://docs.ntfy.sh/publish/#attach-local-file
  - https://docs.ntfy.sh/config/ （設定の表）

## 2. 公開の口（ntfy.sh）で出せる回数と、超えた時の番号

- **一日の数：** ntfy.sh では「the daily message limit is 250」です。元は publish の Limitations の表だけで、値段の頁には無料の枠の数が載っていません。→ **未確かめ**
- **短い間の数：** 一つの送り手につき、初めに 60 回まとめて出せます。その後は 5 秒に 1 回ずつ増えます。送り手は IP の番地で見分けられます。
  - 設定の表（初めの値は 60 と 5s）と Limitations の表で同じです。
  - ただし FAQ には「1 request per 10 seconds」とあり、食い違っています。
- **一時間の数：** 手引きに一時間ごとの数は書かれていません。分からない（書かれていないため）。上の「5 秒に 1 回」から言えば、一時間に増えるのはおよそ 720 回分です。
- **その他の限り：** ntfy.sh では、一日に流せる量が 200 MB、mail は一日 5 通です。何度も限りを超えると、IP が暫く締め出されることがあります。
- **超えた時の番号：**
  - 題か tag が大きすぎる時は **HTTP 400** です（Limitations の表に書かれています）。
  - 回数を超えた時は **HTTP 429**（Too Many Requests）で、`Retry-After` が付くこともあります。この文は config の Rate limiting の節にありますが、要約でのみ見ました。原文では、subscribe API の頁に「受ける量の枠を超えると HTTP 429（ntfy の番号 42905）」とあるのを確かめただけです。送る回数の 429 は → **未確かめ**
  - 大きさを超えた時の番号（413 など）は、分からない（どの頁にも書かれていなかったため）。本文は添付に変わるので、断られはしません。
- **元：**
  - https://docs.ntfy.sh/publish/#limitations
  - https://docs.ntfy.sh/config/#rate-limiting
  - https://docs.ntfy.sh/faq/
  - https://docs.ntfy.sh/subscribe/api/

## 3. 題と本文に日本語を入れる時の符号の扱い

- **ヘッダー（Title など）：**
  - 手引きには「ntfy supports UTF-8 in HTTP headers, but not every library or programming language does」とあります。
  - 字が化ける時（「?」になる時）は、ヘッダーを RFC 2047 の形で包めます。題を含め、どのヘッダーでも同じです。
    - base64 の形：`=?UTF-8?B?<base64>?=`
    - quoted-printable の形：`=?UTF-8?Q?=C3=84pfel?=`
  - Tags も同じ形が使えます。
- **本文：** UTF-8 の byte のまま送ります。例では `.encode('utf-8')` を使っています。UTF-8 でない byte は添付に変わります（1 の決まり）。
- **ヘッダーを使わない別の手：**
  - **JSON で出す：** 根の URL（`https://ntfy.sh/`）に `topic` を入れた JSON を POST します。題も本文も JSON の文字列になるので、ヘッダーの符号の問題を避けられます。
  - **URL の引数で出す：** ヘッダーと同じ物を URL の引数（URL エンコード）でも渡せます。
- **元：**
  - https://docs.ntfy.sh/publish/ （Message title の注意書き・Publish as JSON・Webhooks の節）
  - 頁は一つですが、節は三つです。日本語の文字列を JSON に入れる例そのものは載っていません。

## 4. 届いたかを確かめる手と、端末が眠っている時

- **返りの JSON：**
  - 送ると、`{"id":"…","time":…,"event":"message","topic":"…","message":"…"}` の形で返ります（Updating の節の例による）。
  - 欄の決まりは subscribe API の頁にあります。
    - `id`：ランダムな通し名
    - `time`：Unix 時刻
    - `expires`：消える時刻。`Cache: no` の時は付きません
  - 送り手が確かめるには、**HTTP 200 と `id` が返った事**を見ます。後で `…/json?poll=1&since=<id>` で読み返して確かめることもできます。
- **後から届く決まり：**
  - server は送られた知らせを初めの値で **12 時間** 取っておきます（publish・FAQ・config の三つで同じ）。
  - 端末が繋ぎ直した時に、`since=` や `poll=1` で受け取れます。
  - `X-Cache: no` にすると、その時繋がっている受け手にしか届かず、後から読み返せません。
  - 読み返せる量は、一つの話題につき新しい方から 10 MB までです。
  - ntfy.sh は Firebase（FCM）にも送るので、Android の端末は眠っていても FCM 経由で届きます。Firebase を切り、すぐ届く設定も切ると、「up to 15 minutes」遅れます。
  - 稼働の約束はありません（FAQ に「no guaranteed uptime」とあります）。
- **元：**
  - https://docs.ntfy.sh/publish/#message-caching
  - https://docs.ntfy.sh/subscribe/api/
  - https://docs.ntfy.sh/faq/
  - https://docs.ntfy.sh/config/

---

**手引きの中の食い違い（どちらが正しいか分からない所）：**
- ntfy.sh の添付の上限：2 MB／20 MB と 15 MB／100 MB
- 回数の戻り：5 秒に 1 回と 10 秒に 1 回
- cache の時間：「12 hours」と「a couple of hours」

確かめるなら、ntfy の GitHub にある `server/server.yml` を読むのが次の手です（今回は読んでいません）。
