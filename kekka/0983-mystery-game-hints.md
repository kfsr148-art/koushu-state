# kekka 0983-mystery-game-hints.md

2026-12-26 20:05 / machine: second

済み

手がかりは、ぼかした一言から始めて三段、最後に答えをそのまま見せる四段目を付けるのがよいです（三段の上に答えの段を置く形は Layton と UHS 型の段階ヒントで一致しています）。

---

## 1. 答えを言わずに進ませる、段階のある手がかりの出し方と例

**答え**
- 基本の形は「初めはぼかし、必要な時だけはっきりさせる」です。初めのほうの段は、自分で解けた喜び（「わかった！」の瞬間）を残すためにぼかします。UHS は、早すぎるネタばらしを避けながらその謎に合った手がかりを出す仕組みで、ぼかした段から順に開いていきます。
- Professor Layton では、謎一つに手がかりが三つあり、順番にしか開けません。四つ目の「スーパーヒント」は答えの手順をほとんど全部書いたもので、値段も高く付けてあります。
- 段の中身は次の四つに分けると作りやすいです（下の例は、いくつかの元をまとめた形です）。
  1. **見る場所**：「あの部屋の時計、まだ気になりませんか」
  2. **何が引っかかるか**：「時計が止まった時刻と、証言の時刻が合っていません」
  3. **つなぎ方**：「止まった時刻を基にすると、その時アリバイが無いのは誰でしょう」
  4. **答え**：手順をそのまま見せる。最後の段では、詰まった人を確実に進ませます。
- その人が今どこまで進んだかを見て、関係のある手がかりだけを出します。Thimbleweed Park の電話の手がかりは、進み具合を見て要りそうな物にしぼり、ほかのネタばらしは出しません。かけに行く手間が少しあるので、すぐには頼りにくくなっています。
- 手がかりの出し方は毎回同じにします。人は一度使うと、手がかりがどう出るかを覚えるからです（元は掲示板の投稿一つ）。

**元の URL**
- https://www.gamedeveloper.com/design/how-and-why-to-write-low-spoiler-hints-for-adventure-games-
- https://en.wikipedia.org/wiki/Universal_Hint_System
- https://layton.fandom.com/wiki/Hints
- https://strategywiki.org/wiki/Professor_Layton_and_the_Unwound_Future/Hint_Coins
- https://blog.thimbleweedpark.com/hints_and_dialogs.html
- https://tvtropes.org/pmwiki/pmwiki.php/Main/HintSystem
- 「最後の段は答えを見せるべき」という点は、Return to Monkey Island についての感想の記事一つだけが言っています。案内のサイトには「答えは直接言わない」と書いてあり、二つは食い違っています。→ **未確かめ**（https://www.buymeacoffee.com/jrutila/the-hint-system-return-monkey-island-almost-perfect ／ https://progameguides.com/return-to-monkey-island/how-the-hint-book-works-in-return-to-monkey-island/ ）

## 2. 同じ所で何回間違えたら助けるかの目安

**答え**
- **決まった回数は見つかりませんでした。** どの元も、謎ごとに決めて、遊んでもらって直すという立場です。
- 見つかった例は次の通りです。
  - 一回間違えたら二段目、二回間違えたら三段目、と間違いのたびに一段ずつ開く（開発者一人の書き込み）→ **未確かめ**
  - 「何回も失敗したら」助けを出す（Nintendo のスーパーガイド）。
  - 時間だけで決めない。行った場所、調べた物、集めた証拠、試した事を記録して、詰まりを見分ける（売り手の記事一つ）→ **未確かめ**
  - 当て推量で進めないようにする。Return of the Obra Dinn は、三人分まとめて当たった時にしか「正解」と出しません（いくつもの元が一致）。
  - Case of the Golden Idol は、外れの欄が少ない時にそれを知らせ、手がかりを続けて使うと注意を出します。
  - 自動で出す時は、待ち時間を短くしすぎない。God of War Ragnarok は相棒が答えを言うのが早すぎて、あとから「もっと長く待つべきだった」と認めました。
- **私の提案（元はありません）：** 同じ所で 2 回間違えたら一段目をそっと出し、3 回で二段目、5 回か数分止まったままなら「答えを見ますか」と聞きます。答えの段は、その人が自分で選んだ時だけ開きます。

**元の URL**
- https://itch.io/devlog/576208/hints-system.amp （**未確かめ**）
- https://tvtropes.org/pmwiki/pmwiki.php/Main/HintSystem
- https://www.seeles.ai/resources/blogs/how-to-add-a-hint-system-that-responds-to-player-progress-to-your-point-and-click-adventure-with-ai （**未確かめ**）
- https://filmstories.co.uk/features/exploring-return-of-the-obra-dinns-rule-of-three/
- https://www.pcworld.com/article/3314936/return-of-the-obra-dinn-review.html
- https://gamedeveloper.com/design/case-of-the-golden-idol
- https://www.gamesradar.com/one-of-god-of-war-ragnaroks-most-annoying-features-was-a-total-oversight
- https://80.lv/articles/god-of-war-ragnar-k-developers-didn-t-realize-companions-spoiling-puzzles-would-be-an-issue

## 3. 相棒が話しかける形の手がかりで、気持ちが冷めない言い方

**答え**
- **しゃべりすぎない。** God of War Ragnarok では、相棒がすぐ答えを言うので不満が多く出ました。あとで「手がかりを減らす」設定が足され、待ち時間を延ばす設定もあります。相棒の手がかりは、切ったり遅らせたりできるようにしておきます。
- **言う量はなるべく少なく。** 「どれだけ少ない言葉で前に進ませられるか」が大事で、上手に言えていても、早すぎたり言いすぎたりした手がかりは悪い手がかりになります（同じ記事一つ）→ **未確かめ**
- **その相棒らしい言い方にする。** 催促や手がかりの言葉には、その人物の性格と遊びの雰囲気を出します。同じ言葉を繰り返すと冷めるので、言い回しを何通りか用意します（元は一つ）→ **未確かめ**
- **話の中にある物から出す。** Return to Monkey Island の手がかりの本や、Thimbleweed Park の電話のように、話の世界にある物を使うと冷めにくくなります。手がかりを使わなくても最後まで解けるようにしておきます。
- **言い方の例（元から作った提案）：**
  - 「ねえ、あの止まった時計……私ならもう一度見ておくかな」（見る場所だけを言う）
  - 「証言と時計、どっちかが嘘をついてる気がするんだよね」（引っかかる所だけを言う）
  - 決めつけず、問いや迷いの形で言い、「正解は〜」とは言いません。答えを見せる時は「私の考え、全部話してもいい？」と聞いてからにします。

**元の URL**
- https://pcgamer.com/games/action/in-a-rare-triumph-for-videogame-discourse-god-of-war-ragnarok-will-have-a-setting-to-reduce-puzzle-hints-on-pc
- https://pushsquare.com/news/2024/09/god-of-war-ragnarok-pc-lets-you-reduce-puzzle-hints-option-also-coming-to-ps5-ps4-soon
- https://nerdbot.com/2026/09/25/a-good-game-hint-knows-when-to-stop-talking/ （**未確かめ**）
- https://amandalynnchartier.substack.com/p/q-and-a-how-do-you-make-instructional （**未確かめ**）
- https://www.gonintendo.com/contents/8953-return-to-monkey-island-includes-an-in-game-hint-book-to-guide-players
- https://blog.thimbleweedpark.com/hints_and_dialogs.html

## 4. 詰まった所を記録して、話の方を直す例

**答え**
- **場面ごとの通った数を数える。** 物語の遊びで「解けた」場面を見た人の数を数えたら、急に減る難所が一つ見つかりました。その前に早めの手がかりを足し、解き終えた人の数で直ったことを確かめています（元は一つ）→ **未確かめ**
- **人がどう動いたかを図にする（Playtracer）。** 遊ぶ人が通った状態と移り方を集めて図にし、どこで迷ってやめるかを調べた研究があります。
- **同じ手がかりを頼まれる割合を見る。** 脱出ゲームの記事では、同じ手がかりを半分以上の組が頼むなら、その謎は作り直しが要るとしています（元は一つ）→ **未確かめ**
- **出した後の不満から直す。** God of War Ragnarok は、売り出した後の不満を受けて、相棒の手がかりの調子と設定を直しました（いくつもの元が一致）。
- **数字だけで決めない。** 記録からは「何をしたか」はわかりますが、「なぜそうしたか」はわかりません。遊んでいる所を見る、話を聞く、と組み合わせます。
- **このゲームに当てはめた提案（元はありません）：** 謎ごとに、間違えた回数、開いた手がかりの段、止まっていた時間を記録します。三段目まで開く人が多い所は、話の中の証拠を目立たせるか、証言を一つ足して直します。

**元の URL**
- https://dev.to/lazerwalker/using-data-to-improve-your-narrative-games-4g7o （**未確かめ**）
- https://grail.cs.washington.edu/projects/playtracer/fdg2011/fdg2011.pdf
- https://roomescapeartist.com/2019/10/24/escape-room-hint-systems/ （**未確かめ**）
- https://www.thegamer.com/god-of-war-ragnarok-devs-unaware-chatty-companions-until-launch/
- https://www.gamedeveloper.com/design/telemetry-supported-game-design

---

**この調べについて**
- 使ったのは検索結果の要約だけで、どの頁も全文は開いていません。
- 回数の目安（2・3・5 回）と言い方の例は、元から作った私の提案で、元となる頁はありません。
- 手元のファイルは何も変えていません。足しのファイルも置いていません。
- tsugi.md は仕事の置き場に見つからなかったので、上の決まりに沿って書きました。
