# kekka 0076-ntfy-delivery-delay.md

2026-12-25 20:02 / machine: second

済み

# 0076 ntfy の知らせが遅れる・届かない時の見分け方（読むだけ）

**遅れの見分けで一番効く手：** 送った時に返る JSON の `id` を控えておき、後から `/<話題>/json?poll=1&since=<その id か 10m>` で読み直します。置き場に残っていれば置き場までは届いているので、止まっているのはスマホへの配信（FCM・APNs・電池の節約）の側です。残っていなければ、送る側か置き場の側で止まっています。

## 1. スマホで遅れる訳
- Android の Google Play 版は、公開の置き場（ntfy.sh）の話題に限って Firebase（FCM）を使います。自前の置き場と F-Droid 版は FCM を使いません。 https://docs.ntfy.sh/subscribe/phone/
- 即時の配信が切ってあると、FCM 経由になります。その場合は「数分、時には数時間」遅れることがあると書かれています。 https://docs.ntfy.sh/subscribe/phone/
- 公式も「Firebase は時間どおりに届けるのが概して苦手」と認めています。 https://docs.ntfy.sh/subscribe/phone/
- 即時の配信は、前に出したままの働き（常に出る通知）で置き場とつなぎ続けます。この状態ならスマホが眠る状態（Doze）でもすぐ届きます。 https://docs.ntfy.sh/subscribe/phone/
- 即時の配信を入れると、つなぎ続けるぶん電池を使います。FCM だけなら電池は増えません。 https://docs.ntfy.sh/faq/
- 電池の節約（最適化）の設定については、読んだ三つの頁に記述がありません。未確かめです。 https://docs.ntfy.sh/subscribe/phone/
- iOS では、置き場から ntfy.sh、Firebase、APNs を順に通って「poll_request」が届き、アプリがそれを受けて本文を取りに行きます。中継されるのは知らせの id と話題の URL のハッシュだけで、本文は中継されません。この中身は頁を要約で読んだだけなので未確かめです。 https://docs.ntfy.sh/config/
- 自前の置き場で `upstream-base-url` を入れていないと、iOS の通知は届かないか大きく遅れます。この設定は「自前の置き場で iOS の通知に要る」と書かれています。 https://docs.ntfy.sh/config/
- iOS で届かなくなった時の公式の手当ては、購読を消して入れ直すことです。訳は「Firebase+APNS が変な動きをする」と書かれています。 https://docs.ntfy.sh/known-issues/
- iOS では、新しい知らせが画面を下に引くまで一覧に出ない既知の不具合があります（#267）。 https://docs.ntfy.sh/known-issues/
- 公式は iOS アプリを「最小限で、少し不具合がある」と書いています。 https://docs.ntfy.sh/faq/

## 2. 後から読む手と、残る長さ
- 形は `curl -s "ntfy.sh/<話題>/json?poll=1&since=<値>"` です。`poll=1` を付けると、つなぎっぱなしにせず一度だけ返して終わります。 https://docs.ntfy.sh/subscribe/api/
- `since` には、長さ（`10m` や `30s`）、Unix の時刻、知らせの id、`all` のどれかを入れます。省くと `all` 扱いになります。 https://docs.ntfy.sh/subscribe/api/
- `since=latest` を入れると、残っている中で一番新しい一件だけが返ります。 https://docs.ntfy.sh/subscribe/api/
- 返る JSON の `expires` は、その知らせが消える時刻（Unix の時刻）です。`Cache: no` を付けて送った知らせには付きません。 https://docs.ntfy.sh/subscribe/api/
- 既定の保持の時間（`cache-duration`）は 12 時間です。 https://docs.ntfy.sh/config/
- FAQ にも、置き場の再起動・後から読む手・通信の途切れに備えて既定で 12 時間残す、と書かれています。 https://docs.ntfy.sh/faq/
- 公開の置き場（ntfy.sh）そのものが何時間残すかは、読んだ頁にありません。未確かめです。 https://docs.ntfy.sh/config/
- `Cache: no` を付けて送ると置き場に残らず、その時つながっている受け手にしか届きません。後から読む手で確かめられなくなるので注意が要ります。この部分は要約で読んだだけなので未確かめです。 https://docs.ntfy.sh/publish/
- 後から読んで返す量には、1 日あたりの量の上限があります。超えると HTTP 429（印 42905）が返り、何も返りません。 https://docs.ntfy.sh/subscribe/api/

## 3. 送る回数の上限
- 既定では、送る人ごとに最初 60 回まで続けて送れ（`visitor-request-limit-burst`）、そのあとは 5 秒に 1 回ずつ枠が戻ります（`visitor-request-limit-replenish`）。 https://docs.ntfy.sh/config/
- 1 日に送れる数の上限（`visitor-message-daily-limit`）は、既定では入っていません。 https://docs.ntfy.sh/config/
- 枠を使い切ると HTTP 429（Too Many Requests）が返り、待つ長さが分かる時は Retry-After も付く、と書かれています。要約で読んだだけなので未確かめです。 https://docs.ntfy.sh/config/
- 公開の置き場では 1 日 250 通まで、という数があります。要約で読んだだけなので未確かめです。 https://docs.ntfy.sh/publish/
- 添付の上限は、原文では「ntfy.sh は 15 MB（一人 100 MB まで）」ですが、要約では「2 MB（一人 20 MB）」と出て、食い違っています。未確かめです。 https://docs.ntfy.sh/publish/
- 一通の長さの上限は 4,096 バイトです。 https://docs.ntfy.sh/publish/
- 短い間に続けて送った時に、まとめられるのか、順番がどうなるのかは、読んだ頁にありません。未確かめです。読める範囲では、上の枠を超えた分が 429 で断られるだけと受け取れます。 https://docs.ntfy.sh/config/

## 4. 「送れた」と分かる返りと、控えに残す手
- 送るのに成功すると、`{"id":"…","time":…,"event":"message","topic":"…","message":"…"}` の形の JSON が返ります。 https://docs.ntfy.sh/publish/
- `time` は Unix の時刻（秒）です。`expires` などの欄の意味は、受け取る側の JSON の表に並んでいます。 https://docs.ntfy.sh/subscribe/api/
- 公式は、送った時に返る JSON は受け取る側の形に「近いが全く同じではない」と書いています。 https://docs.ntfy.sh/publish/
- 控えに残す手は、元の頁から取ったものではなく私が足した考えです。未確かめです。
  - 送るたびに、返った JSON の `id` と `time` と、返りの状態の番号（200 か 429 か）を一行ずつ控えに書き足します。
  - 遅れた時は、その `id` を `since=` に入れて後から読みます。
  - 置き場に無い時は、送る側の控えの 429 か、通信の失敗を疑います。
  - 置き場に有るのにスマホに無い時は、スマホの即時の配信・FCM・APNs を疑います。

## 読み切りの控え
- **読んだ頁：** subscribe/phone、known-issues、faq、subscribe/api、publish、config の六つ。
- **読めなかった所：** publish と config は長すぎて途中が切れ、その部分は要約でしか見ていません。上で未確かめとした行の多くはここです。ntfy.sh の値段の頁は開いていません。
- **書き替えた物：** ありません。手元の物も置き場も触っていません。
