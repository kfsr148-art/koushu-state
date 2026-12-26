# kekka 0968-incident-notes-form.md

2026-12-26 19:50 / machine: second

済み

一件に書く欄を五つまで：①起きた事（見た事だけ・時刻付き） ②見込み（確かめ済み／未確かめを付ける） ③目印（同じ訳をまとめる札） ④直した事（持ち主と期日） ⑤見張り（終わる日と、何を見たら「済み」か）

---

### 1. 振り返りの紙で、次の時に役に立った欄と使われなかった欄

**答え**
- **役に立つと言われる欄：** 要約・時刻順の流れ・影響・原因・直す事、の五つはどの手本にも共通して出てきます。中でも「直す事」が一番大事だと、どの元も言っています。役に立つのは、持ち主と期日が付いていて、毎日の仕事の一覧に移してある時だけです。
- **使われずに終わりやすい欄：**
  - 持ち主のいない直す事
  - 「仕組みを良くする」のようなぼんやりした直す事
  - 一件に十五も並べた直す事（易しい三つだけ済んで、大事な物が残る）
- **数の目安：** 一つの会社の話では、219 の直す事のうち済んだのは 34（約 15.5%）でした。同じ止まりが二度以上起きたのは 11 件です。これは一社の話で、きちんとした調べではありません。
- **欄の見直し：** 手本の欄を時々見直し、いつも空のまま出される欄は消すか書き直す、という勧めがあります。
- **確かさ：** どの欄が本当に役に立ったかを測った、査読のある調べは見つかりませんでした。元は道具を売る会社の文と実務の人の文が中心です。
- 元：
  - https://incident.io/blog/why-post-mortem-action-items-die
  - https://rootly.com/incident-postmortems/action-items
  - https://grokdatum.github.io/grokdevops-wiki/library/war-stories/the-hard-lesson/the-postmortem-nobody-read
  - https://dev.to/syms_mation/the-incident-postmortem-template-that-actually-prevents-the-next-outage-4god
  - https://sre.google/sre-book/postmortem-culture/
- 「済んだ割合 15.5%」の数は元が一つだけなので、**未確かめ**です。

### 2. 見た事と見込みを混ぜない書き分け

**答え**
- **流れの欄：** 時刻と事実だけを書き、評価や分析は入れません。
- **見込みの欄：** 見込みも時刻付きで残しますが、流れとは別の欄に書きます。裏付けのない話は、下の「未確かめ」の欄に移します。
- **直す事の欄：** 起きた事の説明とは分けて書きます。
- **話し合いの順：** 流れを先に読み、原因の話は後にします。
- **裏付け：** 流れには、記録・会話・入れ替えの記録・知らせを元にした裏付けを付けます。
- 元：
  - https://response.pagerduty.com/after/effective_post_mortems/
  - https://www.atlassian.com/incident-management/handbook/postmortems
  - https://incident.io/blog/sre-incident-postmortem-best-practices

### 3. 同じ訳の物を一つにまとめる目印の付け方

**答え**
- **重複をまとめる鍵：** 変わりにくい欄を組み合わせて作ります。例えば、知らせの名・役目の名・重さ・影響を受けた物です。
- **二つの違い：**
  - 「重複まとめ」は、同じ物・同じ状態の繰り返しを一つにします。ほぼ完全一致で比べます。
  - 「関連づけ」は、違う知らせでも同じ原因から来た物を束ねます。
- **気を付ける事：**
  - 鍵を広く取りすぎると、関係のない止まりまで一つになります。
  - 時刻だけで比べてはいけません。
  - 出所によって欄の名が違うと、同じ物を見逃します。
- **振り返りの紙での付け方：** 原因と引き金を決まった欄に書いておくと、傾向を見る事ができます（Google の手本）。
- **原因の札一つだけに頼らない：** 原因の札を一つだけ手で付けると、29% が間違っていたという報告があります（Microsoft Azure の 1,241 件の調べ）。対策として、階層のある分類に「効いた訳」を何枚も付ける形が勧められています。
- **前の件とのつなぎ：** 「同じ原因が前にもあったか」を書く欄を設け、前の件につなぐ形もあります（Atlassian の手本）。
- 元：
  - https://www.bigpanda.io/glossary/alert-deduplication/
  - https://rootly.com/alert-management/alert-deduplication-and-correlation.md
  - https://www.manageengine.com/it-operations-management/solutions/alert-deduplication-opmanager-nexus.html
  - https://sre.google/workbook/postmortem-analysis
  - https://par.nsf.gov//servlets/purl/10429072
  - https://www.atlassian.com/incident-management/handbook/postmortems
- 「29% が間違い」の数は元が一つだけなので、**未確かめ**です。

### 4. 直した後、本当に起きなくなったかを見る期間の決め方

**答え**
- **決まった長さはありません。** 次の三つで決める、とされています。
  - どう起きるか（毎回か、時々か、季節で変わるか）
  - どれだけ重いか
  - 同じ物が出るまでどれくらいかかるか
- **よく使われる期間：** 三か月か六か月です。一か月では短すぎる事があります。
- **実務の人の勧め：** 少なくとも 90 日、大事な仕組みなら 6 か月です。決まりで定められた長さではありません。
- **早すぎる確かめ：** 直した翌週に見ても、時々起きる止まりが戻っていないかは分かりません。
- **日数の代わりの決め方：** 「次の 5〜10 回の流れを見る」のように、回数で決める手もあります。
- **前もって決めておく事：** 「何がどうなれば済みか」という測れる目安と、記録の数字です。
- **小さな止まりへの当てはめ（私の見立て）：** 元の止まりが出た間を基に、「その間の三倍か、最低でも次の 5 回」と決めておくのが現実的だと思います。元の頁にはない、私の考えです。
- 元：
  - https://www.dshs.texas.gov/sites/default/files/hivstd/qm/files/202107EssentialEvaluation.pdf
  - https://intertek.com/business-assurance/verifying-effectiveness-corrective-action
  - https://dev.to/priya_nair_ree/capa-effectiveness-checks-how-to-prove-the-fix-actually-worked-583j
- 「90 日／6 か月」の数は元が一つだけなので、**未確かめ**です。

---

調べ方と書かなかった事：
- 網の検索で出た短い抜き書きを元にまとめました。本文をすべて開いて読んだわけではありません。
- 手元の物は何も変えていません。足しの紙も作っていません。
- tsugi.md は手元で見つからず、中身は確かめられませんでした。かわりに頼み書きの守る事に従いました。
