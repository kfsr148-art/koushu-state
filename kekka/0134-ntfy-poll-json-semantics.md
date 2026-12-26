# kekka 0134-ntfy-poll-json-semantics.md

2026-12-26 09:12 / machine: second

済み

**10 分に一度、最後の知らせの刻だけを読む一番軽い形**：`GET https://ntfy.sh/<話題>/json?poll=1&since=latest` を 10 分に一度送り、返った一行の `time`（Unix 秒）だけを見る。`since=latest` なら返るのは最新の一件だけです。前の id と比べたいなら `since=<前回の id>` も使えます。10 分に一度なら、既定の上限（5 秒に一度）よりずっと少なく、断られる心配はまずありません。

---

## 1. `/json?poll=1&since=...` の決まり・since の形・残る時間

- **答え**
  - `poll=1` を付けると、溜まっている知らせを読み切った所で繋ぎが切れます（一度だけ読んで返る）。手引きの文は「The connection will end after all available messages have been read.」です。
  - since を付けないと `since=all` と同じ扱いになり、残っている物を全部読み直します。続けて読むなら `since=<前回の id>` を渡すよう手引きが勧めています。
  - since に使える形は次の五つです。
    - 長さ（例 `10m`・`30s`）
    - Unix 刻（例 `1635528757`）
    - 知らせの番号（id、例 `nFS3knfcQ1xe`）
    - `all`（残っている物すべて）
    - `latest`（その話題の最新の一件だけ）
  - 予約した知らせも含めたい時は `scheduled=1`（別名 `sched=1`）を足します。
  - 保ち時間は、既定で 12 時間です（`cache-duration`、既定 `12h`、`0` にすると溜めない）。ただし、これは自分で立てる場合の既定です。**公開の ntfy.sh そのものが何時間か**を名指しで書いた文は見つかりませんでした。12 時間と見るのが自然ですが、そこは分からない（手引きに公開の場の値として書かれていない）です。
- **元の URL**
  - https://docs.ntfy.sh/subscribe/api/
  - https://docs.ntfy.sh/config/
  - https://docs.ntfy.sh/faq/（FAQ にも「12h by default」とあります）

## 2. 一行ごとの中身と、message 以外の行

- **答え**
  - 一行に一つの JSON が返ります。
    - 必ずある物：`id`・`time`（Unix 刻）・`event`・`topic`
    - 送り手が `Cache: no` にした時だけ無い物：`expires`
    - message の行には必ずある物：`message`
    - 任意の物：`title`（無ければ `ntfy.sh/<話題>` の扱い）・`priority`（1〜5、1=min・3=default・5=max）・`tags`・`click`・`actions`・`attachment`・`sequence_id`
  - 手引きの最小の例には `priority` も `title` も入っていません。「既定の値なら省く」という決まりの文は見当たらないので、読む側は「`priority` が無ければ 3」と扱うのが安全です。
  - event の種類は `open`・`keepalive`・`message`・`message_delete`・`message_clear`・`poll_request` です。
  - poll=1 で open や keepalive の行が混ざるかは、分からない（手引きに書いていない）です。手引きにある open・keepalive の例は、繋ぎっぱなしで読む場合の物です。読む側は **`event == "message"` の行だけを拾う**形にしておけば、混ざっても困りません。
- **元の URL**：https://docs.ntfy.sh/subscribe/api/（元が一つだけなので未確かめ）

## 3. 読むだけの回数の目安と、断られた時の番号

- **答え**
  - 既定の値は、続けて 60 回まで（`visitor-request-limit-burst` = 60）です。その後は 5 秒に一回ずつ戻ります（`visitor-request-limit-replenish` = `5s`）。設定の表と、命令行の説明の両方に 5s と書いてあります。
  - FAQ には「1 request per 10 seconds」と古い値が残っていて、手引きの中で食い違っています。設定の頁の 5s を正と見ます。
  - 公開の ntfy.sh に別の値を掛けているかは、分からない（名指しの文がない）です。
  - 断られた時の返りは HTTP 429 です。ただし、普通の回数の上限で 429 になるという文と `Retry-After` の付き方は、頁の要約で読んだだけで、原文では確かめていません（未確かめ）。
  - 原文で確かめた事もあります。読み直しは一つの話題につき 10 MB までで、切れた時は `X-Messages-Truncated: 1` が付きます。読み直した量は一日の通信の枠に数えられ、枠を超えると「HTTP 429・ntfy の番号 42905」が返ります。
- **元の URL**
  - https://docs.ntfy.sh/config/
  - https://docs.ntfy.sh/faq/
  - https://docs.ntfy.sh/subscribe/api/

## 4. 静かに送る（電話を鳴らさない）出し方と、読む側から見た違い

- **答え**
  - 鳴らさない専用の口は見つかりませんでした。代わりになるのは priority を低くする事です。
  - 指定は `X-Priority` の見出しで、別名は `Priority`・`prio`・`p` です。値は番号でも名前でも書けます。各値の動きは次の通りです。

    | 値 | 名前 | 電話での動き |
    |---|---|---|
    | 1 | min | 震えも音もなし。「Other notifications」の下に入る |
    | 2 | low | 震えも音もなし。引き出しを下ろすまで見えない |
    | 3 | default | 短い震えと音 |
    | 4 | high | 長い震えと音、浮き出る表示あり |
    | 5 | max / urgent | とても長い震えと音、浮き出る表示あり |

  - Tags は `X-Tags`（別名 `Tags`・`tag`・`ta`）で付けます。絵文字の短い名（例 `warning`、`+1`）に合う tag は絵文字になり、題か本文の頭に付きます。合わない tag は知らせの下に並びます。Tags で音は変わりません。
  - 読む側の違いは、JSON の `priority` が 1 か 2 になる事だけです（3 なら無い事が多い）。`tags` は文字の並びのまま返ります。読むだけの側には音は関係ないので、中身の扱いは同じです。
  - publish の頁は最後の約 2.8 万字を読めていません。そこに静かに送る別の口があるかは、未確かめです。
- **元の URL**：https://docs.ntfy.sh/publish/（元が一つだけなので未確かめ）

---

手引きの頁を読んだだけで、ntfy には何も送っておらず、読みにも行っていません。手元でも何も変えておらず、別の札も載せていません。
