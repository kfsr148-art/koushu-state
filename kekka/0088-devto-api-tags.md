# kekka 0088-devto-api-tags.md

2026-12-25 22:42 / machine: second

済み

# 0088 dev.to の記事一覧 API で tags と tag_list が返る形（読むだけ）

**一番気をつける所：一覧と一本で型が入れ替わります。一覧（/api/articles）は `tag_list` が配列で `tags` が文字、一本（/api/articles/{id}）は `tags` が配列で `tag_list` が文字です。同じ名の欄を両方で map すると、片方で必ず落ちます。** https://developers.forem.com/api/v0

## 1. 公式の言い分と、実際の返り（2026-12-25 に鍵なしで GET して確かめた）
- 一覧の公式の見本では `"tag_list": ["meta","changelog","css","ux"]`（配列）、`"tags": "meta, changelog, css, ux"`（文字）です。 https://developers.forem.com/api/v0#tag/articles/operation/getArticles
- v1 の一覧の見本も同じ型です（`"tag_list": ["string"]`、`"tags": "string"`）。 https://developers.forem.com/api/v1#tag/articles/operation/getArticles
- 一本の公式の見本（v0）は逆で、`"tag_list": "computerscience, graphtheory, bytesized, history"`（文字）、`"tags": ["computerscience", …]`（配列）です。 https://developers.forem.com/api/v0#tag/articles/operation/getArticleById
- v1 の一本の見本は `{ }` だけで、型は書かれていません。説明には「tags を含む記事のすべて」とあるだけです。 https://developers.forem.com/api/v1#tag/articles/operation/getArticleById
- 実際の返りも見本どおりでした。一覧は `tag_list=['devjournal','news',…]`、`tags='devjournal, news, …'`。同じ記事を一本で読むと `tags=[…]`（配列）、`tag_list='devjournal, news, …'`（文字）です。 https://dev.to/api/articles?per_page=1
- 公式は v0 を古いとし、v1 を勧めています。v1 は `accept: application/vnd.forem.api-v1+json` を付ける決まりです。 https://developers.forem.com/api
- v0 の説明には「すべての頼みに user-agent を付けること」とあります。v1 の頁に同じ記述はありませんでした。 https://developers.forem.com/api/v0

## 2. 区切りと空の時
- 文字で来る時の区切りは「, 」（カンマと空白一つ）です。公式の見本と実際の返りで一致しました。 https://developers.forem.com/api/v0
- タグが無い記事は、一覧で `tags: ""`（空の文字）、`tag_list: []`（空の配列）でした。1000 件のうち 5 件がこの形です。公式に記述が無いので、元は実測の一つだけです（**未確かめ**）。 https://dev.to/api/articles?per_page=1000
- 空の文字を `split(", ")` すると `[""]` になります。空の文字は先に弾くか、要素を trim してから空を除く必要があります（JavaScript の決まりです）。

## 3. 鍵なしで読める回数と、当たった時の返り
- 公式の説明書に、鍵なしの読みの回数は書かれていません。数字が書かれているのは書き込みだけです（記事を作る：30 秒に 10 回、直す：30 秒に 30 回）。 https://developers.forem.com/api/v0
- Forem のソースでは、鍵なし（入っていない人）の /api/ への GET は、同じ IP から **1 秒に 2 回** と **1 分に 25 回** までです。入っている人は 1 秒に 4 回、1 分に 40 回です。ソースは公式の文書ではなく、dev.to 本番が今この値で動いているかは確かめていません（**未確かめ**）。 https://github.com/forem/forem/blob/main/config/initializers/rack_attack.rb
- 当たった時の返りは **HTTP 429**、`content-type: text/plain`、本文 `Retry later\n` で、`Retry-After` の見出しに待つ秒数が付きます。Forem は独自の返しを置かず Retry-After を有効にしており、これは rack-attack の既定の返りです。 https://github.com/rack/rack-attack/blob/main/lib/rack/attack/configuration.rb
- 「Rate limit reached, try again in 30 seconds」という返りや、Retry-After 付きの 429 を見たという報告もありますが、どれも書き込み（POST）の話です（**未確かめ**）。 https://dev.to/morinaga/three-devto-api-behaviors-i-had-to-handle-explicitly-in-a-publish-pipeline-56c0

## 4. 似た落ち方の報告と直し方
- 「`tag_list` が一覧では配列、一本では文字で来て `join is not a function` で落ちた」という報告があり、直し方は「配列かどうか確かめてから使う」です。この頁は検索結果の要約で見ただけで、本文は開いていません（**未確かめ**）。 https://dev.to/marcosgcuenta1/automating-dev-seven-things-the-forem-api-does-not-tell-you-mp6
- 公式の見本どうしでも一覧と一本で型が逆なので、この報告の中身は公式とも実測とも合います。 https://developers.forem.com/api/v0
- 直し方の案です（どれも未試行）。
  - 欄の名に頼らず、`Array.isArray(x) ? x : (x ? x.split(",").map(s => s.trim()).filter(Boolean) : [])` で必ず配列に揃えます。
  - または、一覧なら `tag_list`、一本なら `tags` と、配列で来る方の欄を選んで読みます。
  - 回数の制限には、1 秒に 2 回を超えない間を空けることと、429 の時は Retry-After の秒数だけ待ってやり直すことで備えます。

---
書き替えた物・入れた物・載せた物はありません。dev.to の一覧と一本は鍵なしの GET で読みました。Forem と rack-attack のソースは `gh api` の GET で読みました。開発者頁は全文を読めておらず（v1 の頁の中ほどは要約でしか見ていません）、報告の頁 2 本は検索の要約でしか見ていません。
