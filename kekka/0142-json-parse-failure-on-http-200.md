# kekka 0142-json-parse-failure-on-http-200.md

2026-12-26 10:32 / machine: second

済み

**200 でも読めない時に、相手が黙ったと取り違えない一番手堅い形：** 「着いた（返りがあった）」と「読めた（JSON として形が合った）」を別々に記録します。先に状態の番号と Content-Type を見て、次に中身を文字として取り、長さが 0 か、途中で切れたかを見分けます。そのうえで JSON.parse の失敗は「黙った」ではなく「読めない（訳つき）」として数えます。知らせるのは、一度ではなく「N 回のうち M 回」続いた時です。

手元では何も変えず、何も走らせていません。網の頁を読んだだけです。

---

## 1. 200 で HTML が返ってくる、よくある訳

**答え：**
- **200 は「頼みが通った」という意味だけです。** 中身の形も、中身があることも約束しません。
  - GET なら「中身に資源が入っている」という意味です。HEAD のように中身が無い場合もあります。
  - https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status/200
- **`Response.ok` は番号が 200〜299 かどうかだけです。** 中身については何も言いません。
  - https://developer.mozilla.org/en-US/docs/Web/API/Response/ok
- **Node.js の fetch の頁にも、ok や番号が中身の正しさを表すという書きはありません。** 例は `if (res.ok)` の後にそのまま `res.json()` を呼んでいるだけです。
  - https://nodejs.org/api/globals.html
  - https://nodejs.org/en/learn/getting-started/fetch
- **「2xx でも中身がエラーや空」はよくある事として扱われています。** 検索の案内の頁では、中身がエラーの文や空の頁なのに 2xx を返す物を「soft 404」と呼んでいます。
  - https://developers.google.com/search/docs/crawling-indexing/http-network-errors
- **網の入口の認証の頁（captive portal）**
  - よくあるのは、すべての Web の通信を横取りして、ログインの頁へ回す（302）形です。
  - 端末の側は「200 か 204 で、決まった中身」を期待しています。中身が違えば「入口の頁に捕まっている」と見なします。つまり 200 で違う中身（HTML）が来る事も想定されています。
    - https://en.wikipedia.org/wiki/Captive_portal
  - これに対し 511（Network Authentication Required）が定められました。入口の頁が「特にブラウザでない道具」に起こす困り事を減らすためです。ただし広く使われている訳ではありません。
    - https://datatracker.ietf.org/doc/html/rfc6585 （6 節）
- **入口の頁に回された時：** fetch は回し先（302 の先）を自動で追います。そのため最後に 200 の HTML（ログインの頁など）を受け取る形になり得ます。この部分は一般の知識で、頁の文では確かめていません。
- **混み合い・手入れ中の頁**
  - 本来は 503 で返し、`Retry-After` で戻る目安を添えます。人が読める説明の頁も一緒に送るべきとされています。回数の制限なら 429 です。
  - https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status/503
  - 前に立つ中継（CDN や中継の機械）が 503 を 200 の HTML に置き換える、と書いた頁は見つかりませんでした。→ **分からない（元が見つからない）**
- **空の中身：** 「中身が無い」ための番号は 204 です。中身も Content-Length も付けてはいけません。200 で長さ 0 の返りは、形の上では成功の返りで、中身が 0 バイトなだけです。
  - https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Status/204

## 2. Content-Type を先に見て読む形と、parse の失敗を「黙った」と取り違えない形

**答え：**
- **Content-Type は中身の型を表します**（例：`application/json; charset=utf-8`）。charset は大文字と小文字を区別しません。
  - ブラウザは中身を見て型を当て推量することがあり、`X-Content-Type-Options: nosniff` で止められます。
  - https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Content-Type
- **`Response.json()` は、中身が JSON として読めない時に `SyntaxError` で失敗します。** 中身がもう読まれていた時や、文字の解読に失敗した時は `TypeError`、取りやめた時は `AbortError` です。
  - https://developer.mozilla.org/en-US/docs/Web/API/Response/json
- **`JSON.parse` も、正しくない JSON には `SyntaxError` を投げます。**
  - https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Global_Objects/JSON/parse
- **形（ここは頁の文ではなく、上の決まりから組み立てた推し量り）：**
  1. 番号を見ます。2xx でなければ「番号の失敗」です。
  2. `content-type` が `application/json` で始まるかを見ます。違えば「型の違い（HTML など）」として、中身の頭を短く控えます。
  3. `res.text()` で文字として取ります。長さ 0 なら「空」です。
  4. `JSON.parse` を try/catch で囲みます。`SyntaxError` なら「読めない」です。
  5. 「返りが無い（時間切れ・繋がらない）」だけを「黙った」に数えます。「返りはあったが読めない」は別の数にします。
- Node.js の頁で `res.headers.get('content-type')` を見てから読む、という書きは見つかりませんでした。→ **2 の形は未確かめ（Node.js の公式の頁に直接の元が無い）**

## 3. 空の中身（長さ 0）と、途中で切れた中身を見分ける手

**答え：**
- **Content-Length は中身の大きさ（バイト数）です。** HTTP/1.1 では代わりに `Transfer-Encoding: chunked` が使われる事があります。HTTP/2 では DATA の枠から長さが分かるため、要らない場合があります。
  - https://developer.mozilla.org/en-US/docs/Web/HTTP/Reference/Headers/Content-Length
- **途中で切れた中身の決まり：**
  - Content-Length を使っている返りは、受け取った中身がその値より短ければ「不完全」です。
  - chunked の返りは、終わりを示す長さ 0 の区切りが来ていなければ「不完全」です。
  - https://www.rfc-editor.org/rfc/rfc9112.html （8 節）
  - 頁は途中までしか直接読めず、この節の文は抜き出しの要約で取りました。言い回しは近いものとして扱ってください。
- **見分ける手（推し量り）：**
  - 長さ 0 で、Content-Length も 0（または無い）なら「空」です。
  - Content-Length より短い、または JSON の途中で `SyntaxError`（終わりが足りない）なら「途中で切れた」の疑いです。
  - fetch の側で切断が取りやめや TypeError として出るかどうかは、頁で確かめられませんでした。→ **分からない（Node.js の頁に書きが無い）**

## 4. 読めない回が続いた時、何回目から知らせるか（一度で知らせない訳）

**答え：**
- **AWS CloudWatch の「N のうち M」**
  - 直近の N 回（Evaluation Periods）のうち、M 回（Datapoints to Alarm）が外れていたら警報にします。外れは続いていなくて構いません。頁の例は「5 のうち 4」です。
  - https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/alarm-evaluation.html
- **Prometheus の `for`**
  - 例は `for: 10m` で、条件が 10 分のあいだ毎回成り立って初めて発火し、それまでは「pending（待ち）」です。`for` が無ければ一度目で発火します。
  - `keep_firing_for`（例 5m）は、ついたり消えたりを抑えるための物です。
  - https://prometheus.io/docs/prometheus/latest/configuration/alerting_rules/
- **一度で知らせない訳（Google SRE の頁）**
  - 一つの失敗は、すぐ消えて意味の無い訳でいくらでも起きます。
  - 頼みが少ないと、一回の失敗で失敗の割合が跳ね上がります（1 時間に 10 回なら、一回で 10%）。
  - 失敗の割合だけで知らせると、一日に最大 144 回も知らせる事になり得ます。
  - 勧められているのは、長い窓と短い窓を組み合わせる形です。例えば「1 時間で予算の 2%（燃え方 14.4）を、5 分の短い窓と組む」形です。
  - 一方で、ただの `for`（続いた時間）は、一瞬でも戻ると時計が戻ってしまうため勧めていません。
  - https://sre.google/workbook/alerting-on-slos/
- **「何回目から」という決まった一つの数は、広く決まった物がありません。** 上の通り「5 のうち 4」「10 分続く」などの例があるだけです。→ **一つの数は分からない（使う所ごとに決める物）**

---

## 使った頁と、読み切れなかった所

- **使った頁：** MDN の 200・204・503・Content-Type・Content-Length・Response.json・Response.ok・JSON.parse、Node.js の fetch の 2 頁、RFC 6585・RFC 9112、Wikipedia の captive portal、Prometheus、Google SRE、AWS（2 頁）、Google 検索の案内。
- **読み切れなかった所：** Content-Type・Node.js の globals・RFC 9112 は、頁の後ろの方を要約でしか読めていません。

この紙は読むだけの紙なので、余分な置き物はしていません。
