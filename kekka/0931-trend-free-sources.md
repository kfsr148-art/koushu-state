# kekka 0931-trend-free-sources.md

2026-12-26 17:47 / machine: second

済み

初めに使うならこの三つ：Google トレンドの「急上昇（Trending Now）」RSS（日本）、Wikipedia の閲覧数 API（日本語版）、e-Stat API（役所の数）。

---

## 1. 公式に出していて、機械で読んでよい物（鍵・一日の回数・使える範囲）

| 出どころ | 鍵 | 一日の回数の決まり | 使ってよい範囲・注意 |
|---|---|---|---|
| **Google トレンド API（アルファ版）** | 申し込んで選ばれた人だけ | 公開されていない | 2025年7月に始まった。参加者は「ごく少数」。直近5年の数が取れる。「急上昇」は含まない |
| **Google トレンド「急上昇」の画面と RSS** | 要らない | 決まりは公表されていない | 公式の手引きに、書き出し先として RSS・CSV・スプレッドシートが並んでいる。RSS の正しい URL は今回確かめられなかった |
| **YouTube Data API v3** | 要る（無料） | 1日 10,000 単位。太平洋時間の真夜中に戻る | `videos.list` の `chart=mostPopular&regionCode=JP` は1回1単位。検索（search.list）は100単位かかる。失敗した呼び出しも1単位以上数えられる。申し込めば枠を増やせる |
| **Wikipedia 閲覧数 API** | 要らない（名乗ると枠が広がる） | 決まった数は無い。サービスに負担をかけると止められる | 1件ずつ終わってから次を送るよう求められている。説明の入った User-Agent を付ける。2026年に全体の回数制限へ移っている |
| **e-Stat API（政府統計）** | 利用者登録をして、アプリごとに ID を取る | 回数の決まりは FAQ にあるが中身を読めず未確かめ | 商用利用してよい。出典の表示が必要。ID を人に渡してはいけない |
| **楽天ウェブサービス（市場ランキング API）** | アプリ ID と accessKey の二つが要る（2026年の変更後） | 「1秒1回」は公式文書で確かめられなかった | 接続先が openapi.rakuten.co.jp に変わり、古い作例は動かないことがある |
| **国立国会図書館サーチ API（本）** | 利用申請のフォームあり | 1回で返るのは最大200件（OAI-PMH） | 新着の書誌は、本が図書館に届いてから約4日後に出る。刊行前の出版情報（JPRO）も載る。無料かどうかの明記は見つけられなかった |
| **Indeed Hiring Lab（求人）** | GitHub の CSV は要らない（別の API は鍵あり） | 決まりの記載なし | 日本も入っている。CC BY 4.0 なので出典の表示が必要 |
| **ハローワーク求人情報提供サービス** | 民間の職業紹介事業者向けに申し込む形 | 不明 | 画面で見る方法とデータを受け取る方法の二つがある。誰でも使える API ではない |

元の URL：
- https://developers.google.com/search/blog/2025/07/trends-api?hl=ja
- https://developers.google.com/search/apis/trends?hl=ja
- https://support.google.com/trends/answer/3076011
- https://trends.google.com/trending?geo=JP
- https://developers.google.com/youtube/v3/determine_quota_cost
- https://developers.google.com/youtube/v3/docs/videos/list
- https://doc.wikimedia.org/generated-data-platform/aqs/analytics-api/documentation/access-policy.html
- https://www.mediawiki.org/wiki/Wikimedia_APIs/Changelog
- https://www.e-stat.go.jp/api/api-dev/faq
- https://www.e-stat.go.jp/api/agreement/index
- https://webservice.rakuten.co.jp/documentation/ichiba-item-ranking
- https://www.issoh.co.jp/tech/details/19877/ （楽天の2026年の変更。元はこれ一つだけなので未確かめ）
- https://www.ndl.go.jp/data/data_service/quickguide
- https://www.ndl.go.jp/help/data
- https://github.com/hiring-lab/job_postings_tracker
- https://www.hiringlab.org/indeed-data-faq-2/
- https://www.hellowork.mhlw.go.jp/doc/kyuujin_dounyuu_manual_pri.pdf

## 2. 日本の話が拾える物と、出る遅れ

- **Google トレンド「急上昇」（geo=JP）**：数時間前から48時間前まで選べる。ほぼその日の数。
  https://trends.google.com/trending?geo=JP&hours=4
- **YouTube の急上昇（regionCode=JP）**：呼んだときの今の順位。ただし過去の分はくれないので、自分で毎日取って貯める必要がある。
  https://developers.google.com/youtube/v3/docs/videos/list
- **Wikipedia 日本語版の閲覧数**：日ごとの数が出る。閲覧が0の日は抜けて返る。何日遅れで出るかは公式の文書で確かめられなかった（未確かめ）。
  https://doc.wikimedia.org/generated-data-platform/aqs/analytics-api/documentation/getting-started.html
- **楽天のランキング**：日本の買い物の順位。更新の間隔は今回確かめられなかった（未確かめ）。
- **新しく出た本（国立国会図書館）**：本が届いてから約4日後（元は一つだけなので未確かめ）。
  https://www.ndl.go.jp/data/data_service/quickguide
- **求人（Indeed の日本の数）**：数は日ごとだが、GitHub の更新は週1回。2020年2月1日を100とし、季節の動きを除いた数。
  https://github.com/hiring-lab/job_postings_tracker
- **商業動態統計（小売の売上・役所の数）**：速報は調査した月の翌月下旬に出るので、約1か月遅れ。確報は翌々月の中旬。2026年11月分の速報は 2026-12-28 08:50 の予定。
  https://www.meti.go.jp/statistics/tyo/syoudou/qa.html
  https://www.e-stat.go.jp/release-calendar/statistics/00550030

## 3. 流行の始まりと、一日だけの騒ぎを分ける、よく使われる見方

- **これまでの平らな水準と比べる**：よく使われる考え方は「これまでの水準より、急に、しかも続けて上がった物」を流行の始まりと見ることです。Kleinberg の「バースト」の型は、上がり始めと終わりの時点を出せるので、短い騒ぎと長い上がりを分けやすいです。
  https://www.cs.cornell.edu/home/kleinber/kdd02.html
  https://link.springer.com/article/10.1007/s11192-019-03307-5
- **勢い（株の値の見方を使う）**：数の出方を株の値に見立てて、移動平均や勢いで見る方法があります。その場で軽く計算でき、上がりの先読みにも使えます。
  https://arxiv.org/pdf/1912.08928
- **Google トレンドの数の揺れに気をつける**：同じ問い合わせでも、取る日によって数が変わります（数が抜き取りで作られているため）。8か月以下の短い期間では特に揺れが大きいです。言われている対策は次の三つです。
  - 何回か取って平均する（最大12回ほど）。ただし揺れは消えきらない。
  - 週より長い区切りで見る。
  - 数が多い言葉だけを信用する。

  https://link.springer.com/article/10.1007/s44248-024-00013-3
  https://imada.sdu.dk/Research/EDML/2020/EDML20_paper_5.pdf
- 「一日だけの騒ぎか、続く流行か」を直接決める決まった目安（z スコアの線引きや、移動平均が交わる決まり）は、今回は公式や論文の元で見つけられませんでした（未確かめ）。目安としては「何週も続けて上がっているか」「いくつもの出どころ（検索・Wikipedia・買い物の順位）で同時に上がっているか」を足して見るのが、上の論文の考え方に合います。ただし、これは私が論文から引いた考えで、測った元はありません。

## 4. 拾った流行と売上がつながった・つながらなかった、測った話

**つながった**
- **検索で「今」を当てる**：Google トレンドの数で、車・家・小売の売上、旅行の今の水準の当て方が良くなりました。書いた人自身が「先を当てるのではなく、今を当てる」と断っています。（The Economic Record, 2012）
  https://research.google/blog/predicting-the-present-with-google-trends/
  https://people.ischool.berkeley.edu/~hal/Papers/2013/pred-present-with-bsts.pdf
- **会社の品物の検索数で売上の驚きを当てる**：品物の検索数で、決算発表の日に売上が予想より良いか悪いかを強く当てられました。ほかの要因を入れても残りました（下書きの論文）。
  https://www3.nd.edu/~zda/Google_Earnings.pdf
- **売上の水増しを見つける**：品物の検索数の伸びと売上の伸びが合わない会社に印を付けると、その会社は後で売上を直す見込みが165%高くなりました（Accounting, Organizations and Society, 2023）。
  https://anderson-review.ucla.edu/using-google-trends-to-detect-revenue-misreporting
- **日本の消費**：日本銀行がいくつもの新しい種類のデータから「オルタナティブデータ消費指数」を作り、個人消費の今を当てています（2022年）。検索の数を景気の判断に使えるかを調べた論文もあります（2013年）。
  https://www.boj.or.jp/research/wps_rev/wps_2022/wp22j09.htm
  https://www.boj.or.jp/research/brp/ron_2013/ron130130a.htm

**つながらなかった・弱かった**
- **Google インフルエンザ予測の外れ**：2012〜13年の冬に、実際の約2倍の数を出しました。2011〜12年も多すぎました。年がたつほど外れが大きくなりました。言われた原因は「大きなデータへのおごり」と「検索の仕組みが変わること」です（Science, 2014）。
  https://gking.harvard.edu/publication/the-parable-of-google-flu-traps-in-big-data-analysis/
- **決算の驚きと値の動き**：Google トレンドを足しても、値の動きを当てる力は弱いままでした。取引の量の当てだけ、外れが約8%減りました（2016年）。
  https://ideas.repec.org/a/ibf/ijbfre/v10y2016i4p53-62.html
- **Wikipedia の閲覧数**：調べたのは株価の下げとのつながりだけで、売上とのつながりは調べていません。金融の記事の閲覧が増えた後に下げがあった、という過去の数の振り返りです。記事を直す数とのつながりは見られませんでした（Scientific Reports, 2013）。
  https://www.nature.com/articles/srep01801

---

- 書かなかった物：株の売り買いの勧めは書いていません。
- 見つけられなかった物：
  - はてなブックマークの人気エントリー RSS の使ってよい範囲は、公式の決まりを見つけられなかったので、上の一覧から外しました。
  - 楽天の回数の決まり、Wikipedia の出る遅れ、e-Stat の回数の決まりは、公式の文書で数を確かめられませんでした。
- 調べ方：網の検索の結果だけでまとめています。頁を一つずつ開いて全部読んではいません。手元では何も変えていません。
