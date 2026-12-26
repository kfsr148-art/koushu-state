# kekka 0982-research-notes-merge.md

2026-12-26 20:05 / machine: second

済み

百枚あれば、すぐ次の手に使う物を 5〜10 枚、残しておく物を 20〜30 枚に絞り、残りは「読んだ」印だけ付けて閉じる（この割合は下の元から私が考えた目安で、元に書いてある数ではない）。

**先に一つ**：今回の調べは、網の検索で出た見出しと要点を読んだだけです。どの頁も全文までは開いていません。数字は元の頁でもう一度見てから使ってください。手元では何も変えず、別の紙も置いていません。

---

## 1. 何十枚もの調べ物から次にする事を選び出す手順

**答え（手順の例）**
1. **受け箱を一つにする**：まだ選んでいない調べ物はすべて一つの所へ置く。走り書き・調べ書き・残す紙の三種類に分ける形が古くからある。分けずに「中に入れる／入れない」の二つだけにする人もいる。
2. **一枚ずつ、使う所を一つ書く**：今動いている仕事（札・枠）のどれに効くかを一行で書く。仕事の札の下に置いた紙は、その仕事が終わるまでにもう一度読むことになる。だから「どこに置くか」がそのまま「いつ読み直すか」の予定になる。
3. **大事な一行だけを抜く**：調べ書きから要の考えだけを取り出し、一枚一考えの短い紙にして、前からある紙とつなぐ。ほかの紙とつながらない物、使えない物は捨ててよい、という教えもある。
4. **要約は使う時に重ねる**：初めから全部を磨かない。使う時になってから一段ずつ濃くしていく（だんだん縮めるまとめ方）。これを「要る時に要るだけ」の形だと見るのは批判する側の言い方で、作った本人がそう呼んだ元は見つけられていない。
5. **次の手を選ぶ**：手順 2 で「今の仕事に効く」と書けた紙のうち、手順 3 で一行にできた物だけを次の手の候補にする。

**元の URL**
- https://www.zettelkasten.de/posts/literature-notes-vs-permanent-notes/
- https://forum.zettelkasten.de/discussion/comment/8031/
- https://fortelabs.com/blog/progressive-summarization/
- https://fortelabs.com/blog/progressive-summarization-iii-guidelines/
- https://medium.com/@nickmilo22/why-progressive-summarization-must-die-c2635d1f79f1 （「要る時に要るだけ」という呼び方はこの元一つだけなので**未確かめ**）

## 2. 重なりと食い違いを見つける安い形

**答え**
- **重なり（安い順）**
  1. 題・元の URL・日付が同じ物を先にまとめる（ただ比べるだけ）。
  2. 本文を連続した k 語（日本語なら 5 文字くらい）の切れ端の集まりにする。二枚が持つ切れ端の重なり具合（ジャッカード係数）が閾値を超えたら「ほぼ同じ」とする。閾値は 0.9 の例と、0.8 で使った例がある。
  3. 枚数が多い時は MinHash という方法で各紙を短い指紋に縮め、さらに LSH（帯に分けて候補の組だけを選ぶ形）で比べる組を減らす。候補の組を「つながり」でまとめ、一つの群れから一枚だけ残す。数十枚ならすべての組を比べても十分安いので、MinHash は数千枚を越えてからでよい。
- **食い違い**：同じ物・同じ事柄について、数字・日付・「できる／できない」が違う行だけを抜き出して並べる。重なりの群れの中でだけ比べると安く済む。百科事典の中の重なりと食い違いを見つける研究はあるが、中身は確かめていない。

**元の URL**
- https://nlp.stanford.edu/IR-book/html/htmledition/near-duplicates-and-shingling-1.html
- https://www.cs.princeton.edu/courses/archive/spring09/cos435/Notes/duplicateDocs.pdf
- https://arxiv.org/pdf/2512.18834 （5 文字の切れ端・閾値 0.8）
- https://arxiv.org/pdf/1406.1143 （食い違いの見つけ方。この元一つだけなので**未確かめ**）

## 3. 古くなった調べ物に印を付ける決め方（日数・内容の種類）

**答え**
- **種類ごとに見直しの日数を変える**：変わりやすい物ほど短くする。ある会社の例では、出し物の変わり目の知らせは 30 日、画面の手順は 3 か月、機能の説明は 6 か月、考え方の説明は 12 か月。決まった標準ではなく、例として出ている数。
- 変わりの速い所は四半期ごと、土台の記事は年に一度、という目安もある。
- **公の所の例**：英国政府の頁はどの種類にも見直しの日を付けられ、その日に知らせが来る。米国の政府の案内所は、大事な入り口の頁を四半期ごとに見直す。
- **小さな直しで時計を戻さない**：字を少し直しただけでは「新しい」にしない。改めて確かめた時だけ印を新しくする。
- **文献の例**：系統的レビュー 100 本を調べた研究では、改める知らせが来るまでの中央値は約 5.5 年だった。ただし 1 年以内に 15%、2 年以内に 23% で知らせが出ていた。分野によって速さが違う。
- **ここでの決め方の案**：版や値段・道具の使い方は 30 日、手順は 90 日、考え方は 365 日。過ぎたら「古い」の印を付け、確かめ直した日を別に書く。

**元の URL**
- https://www.docsie.io/blog/glossary/content-freshness/
- https://www.docsie.io/blog/glossary/content-freshness-doc-verification/
- https://docs.document360.com/docs/documentation-lifecycle-create-maintain-retire
- https://www.gov.uk/guidance/content-design/content-maintenance
- https://digital.gov/about/manage-content
- https://www.docsie.io/blog/glossary/doc-verification-freshness-tracking/ （「小さな直しで時計を戻さない」はこの元一つだけなので**未確かめ**）
- https://pubmed.ncbi.nlm.nih.gov/17638714/

## 4. 調べたのに使われないまま終わる物を減らす形

**答え**
- **仕事の札に結び付ける**：調べ物は、それを使う札の下に置く。そうすれば札を閉じる時に必ず読まれる。どの札にも結び付かない物は「しまう棚」へ回し、受け箱に残さない。
- **決めた事の控えを残す（ADR の形）**：調べ物から決めた事を「状態・わけ・決めた事・その結果」の短い紙にし、一覧の表に並べる。状態は「案／決めた／やめた／○番に置き換え」のどれか。決めた紙は書き直さず、新しい紙を作って古い方から「○番に置き換え」とつなぐ。消さずに残す。こうすると、調べ物が「どの決めた事に使われたか」を後からたどれる。
- **使われた印**：一枚ごとに「使った先（札の番号）」の欄を設ける。ある期間を過ぎても空のままの物は、3 の「古い」印と一緒に閉じる。この欄の形は私の案で、元はない。

**元の URL**
- https://fortelabs.com/blog/progressive-summarization/
- https://www.martinfowler.com/bliki/ArchitectureDecisionRecord.html
- https://learn.microsoft.com/en-us/azure/well-architected/architect-role/architecture-decision-record
- https://playbook.microsoft.com/code-with-engineering/design/design-reviews/decision-log/
- https://backstage.io/docs/architecture-decisions
