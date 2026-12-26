# kekka 0958-status-screen-one-glance.md

2026-12-26 19:29 / machine: second

済み

**一番上に出す物を三つ：** ①今、大丈夫か・困っているか（一言の字と形）　②その様子がいつの物か（何分前か＋時刻）　③困っている時に次に押す所（一つだけ）

---

## 1. 大事な事だけを一番上に出す画面の決め方と、良い例・悪い例

**答え**
- 画面のいちばん上には、全体として大丈夫かどうかを一つだけ出します。細かい項目はその下に置きます。Google の様子の頁は、上の方に「今、困り事が起きているか」をまず目立たせ、そのあとに一つ一つの様子を並べています。
- 大事な物ほど大きく、目に入りやすい所に置きます。人は左上から右下へ読むので、いちばん大事な物を左上に置きます。スマホは縦に一列なので、「左上」はそのまま「いちばん上」になります。
- 一目で分かるとは、5秒ほどで分かることです。「様子を見る画面」と「原因を探す画面」は分けます。寝たまま見る画面に、原因探しのための細かい数字を混ぜない、という意味です。
- 名前は中の言葉で書かず、見る人の言葉で書きます。難しい言葉もやめ、ふだんの言葉にします。
- **良い例：** いちばん上に「大丈夫」「1件 困っています」と一行だけ。その下に困っている物だけを出し、大丈夫な物はたたんでおく。
- **悪い例：** 全部の項目が同じ大きさで並んでいて、どこを見ればよいか分からない。中の名前や数字だけが並んでいる。いちばん上が飾りや題名だけで、様子がスクロールしないと見えない。
- ※良い例・悪い例の書き方は、上の元をもとに私がまとめた物です。

**元の URL**
- https://www.pagerduty.com/resources/outages/learn/status-page-best-practices/
- https://www.site24x7.com/blog/status-page-best-practices-guide
- https://uptimerobot.com/blog/status-pages-guide
- https://enterprise.arcgis.com/en/portal/10.6/use/author-effective-dashboards.htm （大きさと置き場所。Stephen Few の本を引いています）
- https://docs.vmware.com/en/VMware-Aria-Operations/8.12/Best-Practices/GUID-7F62EB24-8820-4CA8-8279-ABE45076A5BE.html （5秒で分かること、見る画面と探す画面を分けること）

元が複数あるので確かめ済み、としています。ただし「5秒」の数は VMware の一つだけなので、そこだけ**未確かめ**です。

---

## 2. 色に頼り過ぎない見せ方と、赤を増やし過ぎて見なくなる困り事

**答え**
- **色だけで伝えない：** 色を、知らせを伝えるただ一つの手段にしてはいけない、という決まりがあります（WCAG 1.4.1）。「間違いは赤で示す」だけの作りは、この決まりに合わない例として名前が挙がっています。色に加えて、形（✕・！などの印）と字（「止まっています」）も必ず付けます。
- **赤と緑の選び方：** 赤なら少し橙に寄せた赤、緑なら少し青に寄せた緑にすると、色の見え方が違う人にも見分けやすくなります。
- **赤を増やし過ぎる困り事：** 知らせが多すぎると、人は反応しなくなります。本当に大事な知らせまで見逃します。これを「知らせ疲れ」と言います。一つの画面に知らせを10も出すと、すぐに見る気がなくなり、大事な物を見落とします。
- **工場の画面の考え方：** ふだんの画面は灰色を地にして、色は困った時と知らせの時だけに取っておきます。赤や橙は「少しだけ使う」物です。
- **ずっと赤のままの物：** 長く赤や黄のまま消えない物は、本当に壊れているのではなく、赤にする境目の決め方がおかしいことが多いです。その場合は境目を直します。
- **知らせてよい物：** 本当に何かをしないといけない物、見る人に関係のある物だけを知らせます。原因は裏で記録だけしておき、知らせるのは「見る人に困りが出た時」だけにします。

**元の URL**
- https://www.w3.org/WAI/WCAG22/Understanding/use-of-color.html
- https://developer.mozilla.org/docs/Web/Accessibility/Understanding_WCAG/Perceivable/Use_of_color
- https://uxdesign.cc/how-to-design-to-alert-users-without-overwhelming-them-4bb41feda9f0
- https://www.isa.org/web/acom/article/the-high-performance-hmi
- https://control.com/technical-articles/going-gray/
- https://cloud.google.com/blog/topics/developers-practitioners/why-focus-symptoms-not-causes
- https://sre.google/sre-book/monitoring-distributed-systems/

「ずっと赤のままなら境目を疑う」は、元が SolarWinds の話し合いの場一つだけなので**未確かめ**です。

---

## 3. 「いつの様子か」の時刻を、古くなった時に間違えさせない出し方

**答え**
- **画面を開いた時刻を出さない：** 出すのは、様子を取った時刻（中身の中でいちばん新しい時刻）です。画面を出した時刻を出すと、中身が古いままでも新しく見えてしまいます。
- **取り直しに失敗した時の困り：** 取り直しに失敗すると、前の古い中身をそのまま出し、何も知らせない作りがあります。「最後に取り直した時刻」だけを見せても、新しく見えるのに中身は古い、という間違いが起きます。
- **「何分前」と時刻を一緒に出す：** 24時間より新しければ「2時間前」「30分前」、それより古ければ日付と時刻で出す、という作り方があります。「何分前」だけにせず、本当の時刻も必ず見られるようにします。これは多くの作り手が同じことを言っています。
- **スマホでの注意：** 多くの作り手は、指を乗せた時に出る小さな札に本当の時刻を入れています。スマホでは指を乗せる動きがないので、本当の時刻は小さな札に隠さず、字としてそのまま並べて出す方が安全です（これは私の考えです）。
- **「何分前」が止まる困り：** 「何分前」は、画面を開いている間、区切りのよい所で書き直す作り方があります。書き直しが止まると「1分前」のまま古くなります（これも私の考えです）。
- **古くなったら字も変える：** 取り直しの間隔も一緒に出す（「10分ごとに取り直し」）と、今の様子が古いかどうかを見る人が判断できます。古くなったら色だけでなく「古い様子です」と字も出します（2. の決まりに合わせるためです）。

**元の URL**
- https://basedash.com/blog/data-freshness-how-current-your-dashboard-data-really-is
- https://palantir.com/docs/foundry/workshop-widgets/data-freshness/
- https://www.qualtrics.com/support/vocalize/dashboard-data-freshness/
- https://cloudscape.design/patterns/general/timestamps/
- https://nordhealth.design/components/timestamp
- https://design.gitlab.com/content/date-and-time
- https://atlassian.design/content/date-time

「24時間を境に出し方を変える」は元が Palantir 一つだけなので**未確かめ**です。「画面を開いている間に区切りで書き直す」も、元が Nord 一つだけなので**未確かめ**です。

---

## 4. 一つの困り事に、次に押す所を一つだけ添える形の例

**答え**
- **知らせの決まり：** 困った時の知らせは、何が起きたかを短く書き、責める言い方をせず、どうすれば直るかを添えます。困り事を伝えるだけで次の手がない知らせは、行き止まりになります。
- **ボタンは一つ：** 一つの動きで直るなら、そのボタン一つだけを出し、名前は短い言葉（「起こし直す」など）にします。困り事を消すために押す必要がある時は、ボタンの名前とその動きの名前を同じにします。
- **元によって違う所：** ボタンを二つ以上出してもよい、という元もあります。「一つだけ」は Dynatrace の考えに近い物で、NN/g の言葉そのままではありません。
- **例（私が組んだ形）：**
  - 一行目：「✕ 止まっています（12:40 の様子・8分前）」
  - 二行目：「12:31 から返事がありません」
  - ボタン一つ：［起こし直す］

**元の URL**
- https://www.nngroup.com/articles/error-message-guidelines/
- https://developer.dynatrace.com/design/patterns/error-messages/
- https://thenextweb.com/news/heres-write-good-error-message-product
- https://builtin.com/articles/error-message

「直す動きが一つならボタン一つ」と言い切っているのは Dynatrace 一つだけなので、そこは**未確かめ**です。

---

**確かめていない所**
- どれも網の探しの結果に出た抜き出しで確かめただけで、元の頁は全部は開いていません。NN/g の記事と Google SRE の本の章は、題名と短い抜き出ししか見えていません。
- ISA-101 は、決まりの本そのものではなく、それについて書いた記事で確かめました。
- tsugi.md はこの機械の中に見つからなかったので、ここに書かれた決まりの通りに進めました。
- 手元では何も変えていません。足す物（別の紙）もありません。
