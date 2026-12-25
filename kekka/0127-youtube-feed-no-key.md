# kekka 0127-youtube-feed-no-key.md

2026-12-26 08:04 / machine: second

済み

# 0127 鍵を使わずに、動画の置き場の新着を拾う公式の口（網で調べるだけ）

調べた日：2026-12-26。手元では何も変えず、何も入れていません。網の頁を読んだだけです。新着の口そのものを自分で叩いて確かめてはいません。

## 1. 鍵なしの RSS（Atom）で読めるか・道の形・本数の上限
**答え：** 読めます。鍵も登録も要りません。形は Atom です。
- チャンネルの番号で引く形：`https://www.youtube.com/feeds/videos.xml?channel_id=UC…`
- 再生リストの番号で引く形：`https://www.youtube.com/feeds/videos.xml?playlist_id=PL…`（`UU…` も使えます）
- `handle=`（@ の名）では引けません。400 が返ると書かれています。
- `UC` を `UULF` に替えると Shorts を除いた分、`UUSH` に替えると Shorts だけ、と書かれています。これは元が一つだけなので**未確かめ**です。
- 一度に返る本数：新しい方から **15 本**。チャンネルの形でも再生リストの形でも同じです。複数の頁と道具の書き物で一致していますが、公式の手引きに 15 本と書いた頁は見つかりませんでした。
- 公式の手引きに出てくるのは、押し知らせ（PubSubHubbub）の購読先として示された `https://www.youtube.com/xml/feeds/videos.xml?channel_id=…` の形だけです。この `/xml/feeds/` の形は購読先の目印で、読む口としては中身が空、と書く頁があります。読むには `/feeds/videos.xml` の方を使います。

**元の URL：**
- https://developers.google.com/youtube/v3/guides/push_notifications （公式・押し知らせの手引き）
- https://hushread.com/blog/youtube-rss-feed-not-working
- https://dev.to/authory/create-a-youtube-rss-feed-with-vastly-increased-limits-38nj
- https://docs.rs/crate/rustypipe/latest/source/src/client/channel_rss.rs
- https://github.com/RSS-Bridge/rss-bridge/pull/5117 （実在のチャンネルで 15 本返ると書かれています）

## 2. 今（2026-12）も公式に残っているか・止める／変えると書かれた事
**答え：** 止める、変えるという公式の知らせは見つかりませんでした。公式の押し知らせの手引きは今も開けて（2026-12-26 に 200 が返りました）、止めるという記述はありません。最終更新の日付は読み取れませんでした。チャンネルの頁から今も新着の口へつながっている、と書く頁もあります（2026-11 時点）。

ただし、口の調子は安定していません。
- 2025-12 ごろから、404 が時々混じるという報告があります。2026-05 には戻ったと書かれています。
- 2026-10 上旬に、全部のチャンネルで 404 が続く時間や、200・404・500 が入り混じる時間があったと報告されています。
- 外の監視の記録では、30 日間で動いていた割合が 83.4% とされています。
- ある道具の守り手は「404 はよく出るが、いつも戻る」と書いています。別の道具の守り手は再現できず、一時の障りと見ています。
- 公式の調子の頁は無い、と書かれています。
- 借り物の計算機の置き場（雲の計算機）から読むと、404 や 500 が出やすいとも書かれています。

**元の URL：**
- https://developers.google.com/youtube/v3/guides/push_notifications
- https://github.com/RSS-Bridge/rss-bridge/pull/5117
- https://github.com/amatya-aditya/obsidian-rss-dashboard/pull/847
- https://hushread.com/blog/youtube-rss-feed-not-working
- https://discuss.ai.google.dev/t/youtube-rss-feed-endpoint-returns-404-errors/113379

（参考：2021 年と 2024 年にも「止まったのでは」という話がありました。https://news.ycombinator.com/item?id=27818147 、https://news.ycombinator.com/item?id=39181347 ）

## 3. 中身に何が入るか（題・出た刻・説明・字幕・要点）
**答え：**
- 入る物：題（`title`）、動画の番号（`yt:videoId`）、チャンネルの番号、出た刻（`published`）、直した刻（`updated`）、つなぎ先、作り手の名と URL。`media:group` の中には、題、**説明の文（`media:description`）**、縮んだ絵（`media:thumbnail`）が入ります。`media:community` の中には、見た数（`media:statistics views`）と評価が入ります。
  - 公式の押し知らせの手引きの例に載っているのは、番号・題・つなぎ先・作り手・`published`・`updated` までです。説明の文と見た数は、道具の書き物（複数）から分かった事で、公式の手引きには載っていません。
- 説明の文がどこまで入るか（全文か、途中で切れるか）：**分からない**（はっきり書いた元が見つかりませんでした）。
- 字幕・要点：**入りません**。どの元にも、字幕や要点の欄は出てきません。字幕を読むには別の口が要ります。

**元の URL：**
- https://developers.google.com/youtube/v3/guides/push_notifications
- https://docs.rs/crate/rustypipe/latest/source/src/client/channel_rss.rs
- https://pkg.go.dev/github.com/rubpy/crawly-live-youtube/xmlapi
- https://git.linux.ucla.edu/lug/invidious/commit/7060c67328064d491b9a7825af70585a5027c4df
- https://wordpress.org/support/topic/youtube-feeds-issue/

## 4. 鍵なしで何度も読む時の間の目安
**答え：公式には無い**です。公式の手引きは、読みに行く間を決める代わりに押し知らせを使うよう勧めていて、一時間に何度までという数は書いていません。

広く読まれている頁にも、確かな数はありません。
- 30 分ごとから 90 分ごとに延ばした人の話がありますが、それで断られにくくなると示した人はいない、と書かれています。外の監視は 15 分ごとに読んでいました。どちらも一つの元からなので**未確かめ**です。
- 「一時間に何度までなら断られにくいか」という数は**分からない**です。書いた元がありません。
- 参考までに、鍵を使う公式の口（Data API）は、ふだんの割り当てが一日 10,000 単位で、再生リストの中身を一回読むと 1 単位、と書かれています。ただし鍵が要るので、この紙の対象の外です。

**元の URL：**
- https://developers.google.com/youtube/v3/guides/push_notifications
- https://hushread.com/blog/youtube-rss-feed-not-working
