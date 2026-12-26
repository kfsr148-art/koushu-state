# kekka 0994-short-video-to-notes.md

2026-12-26 21:27 / machine: second

済み

**点の付け方を三つ：** ①今やっている作業に使えるかで決める（行動に結びつくか） ②「効き目・確かさ・手軽さ」をそれぞれ1〜10で付けて掛ける（ICE式） ③最後に使った日から時間がたつほど点を下げる（新しさ）

---

## 1. 集めた情報のうち、実際に使われた割合

**答え：** 短い動画の要点メモについて、使われた割合を測った調べは見つかりませんでした。近い話は次の三つです。

- **しおり（ブックマーク）：** 後でもう一度見る目的のページ250件のうち、しおりから開かれたのは41件（16%）だけでした。目に入りやすい所に置いていないと使われない、という結論です。ただしこれは「しおりから開いた割合」で、読んだかどうかではありません。数字は検索の要約に出ただけで、元の論文の頁は開けていません。（未確かめ）
- **あと読みに保存した記事：** 保存した記事を開いた割合は、書き手によって約10%から80%以上まで大きく違います。よく見る「82%は読まれない」という数字は、出どころがありません。
- **メール：** 長く使っている345人による8万5千回以上の探し直しを見た調べがあります。前もってフォルダに分けて整理するより、検索や話の流れでたどる方がよく見つかりました。

**元の URL：**
- https://cris.biu.ac.il/en/publications/out-of-sight-and-out-of-mind-bookmarks-are-created-but-not-used-b/
- https://glasp.co/articles/save-now-read-never
- https://research.ibm.com/publications/am-i-wasting-my-time-organizing-email-a-study-of-email-refinding
- 参考（数字なし）：https://people.csail.mit.edu/msbernst/papers/TOIS-final-with-refs.pdf

**まとめ：** 「保存はしても、ほとんどは開かない」という傾向は、調べの間で一致しています。

## 2. 使う物を選ぶ軽い点の付け方と、その当たり外れ

**答え：**
- **行動に結びつくか（①）：** 中身の意味ではなく「今の仕事・目標に使えるか」で一瞬で振り分け、置いたらそのままにします。判断が速いのが当たりです。外れは、今の仕事にない物はまず残らないことです。
- **ICE式（②）：** 当たりは、すぐ数字にでき、話をまとめやすいことです。外れは三つあります。
  - 主観に頼り、付ける人によって点が大きく違う。
  - 中でも「確かさ」は勘になりやすい。
  - 掛け算なので、一つでも低い点があると全体が下がりすぎる。
  - 加えて、手軽な物ばかり選ぶ癖がつきます。
  - 対策として出ているのは、各自が別々に点を付けてから見比べる方法です。
- **自動の振り分け：** 要約の後に「関係あるか」を見分ける仕組みを足し、取るに足らない項目や重なった項目を自動で落とした実例があります。

**元の URL：**
- https://fortelabs.com/blog/progressive-summarization-iii-guidelines-and-principles/
- https://every.to/praxis/progressive-summarization-a-practical-538062
- https://www.productplan.com/?p=8439
- https://airfocus.com/glossary/what-is-the-ice-scoring-model/
- https://geteppo.com/blog/ice-scoring-method
- https://arxiv.org/html/2510.06677v1

## 3. 似た要点を一つにまとめる時の目の付け所

**答え：**
- **二段で見る：** まず全く同じ物を落とし、次に意味の近さ（埋め込みの類似度）で比べます。
- **境目は決まった値がない：** 資料ごとに0.70〜0.93とばらつきます。境目を下げると、話題の言葉が同じだけの別の物まで一つにされます。逆に0.90のように高すぎると、ふつうの文章ではほとんど当たらなくなるという指摘もあります。自分の要点の組で、いくつかの値を試して決めるのが良いです。
- **三つに分ける：** かなり高い組だけ自動でまとめ、中くらいの組は人が見る列に回し、低い組はそのまま残します。
- **残す一つの選び方：** 一番早く入った物を残すか、出どころの重さの順で決めます。A＝B、B＝C なら三つを一まとめにします（推移でつなぐ）。

**元の URL：**
- https://arxiv.org/pdf/2503.15055
- https://arxiv.org/pdf/2606.19819
- https://arxiv.org/pdf/2606.11222
- https://arxiv.org/pdf/2606.12594
- https://docs.nvidia.com/nemo/curator/v26.07/curate-text/process-data/deduplication/semdedup.md
- https://image-ppubs.uspto.gov/dirsearch-public/print/downloadPdf/12579107

## 4. 三か月たっても使わなかった物の扱い

**答え：**
- **消さずにしまう：** 定番のやり方は、消さずに「しまい場所」へ移すことです。新しい仕事を始める時に役立つからです。ただし、ずっと続く関心ごとの物は資料の場所に残します。
- **見直しの間：** 見つかった目安は「六か月見ていない物をしまう」で、三か月という決まった数字の元は見つかりませんでした。
- **しまい場所を散らかさない：** 大きく散らかると価値がなくなる、という注意があります。
- **大掃除の整理は効きにくい：** メールの調べで、まとめて大掃除する整理は効きが悪く、作ったフォルダの半分以上が使われなかったという報告があります。数字は検索の要約で見ただけです。（未確かめ）
- **結び：** 上の1でも、探す時は検索が強いと出ています。なので使わなかった物は消さずにしまって検索で引ければ十分で、手をかけて整理し直す必要は薄いと言えます。

**元の URL：**
- https://thomasjfrank.com/productivity/books/the-para-method-by-tiago-forte-summary-and-book-notes/
- https://glukhov.org/knowledge-management/methods/para-method-for-engineers/
- https://www.taskade.com/blog/the-para-method
- 大掃除の話：https://research.ibm.com/publications/am-i-wasting-my-time-organizing-email-a-study-of-email-refinding （未確かめ）

---

**断り：**
- 調べたのは網の検索の要約までで、頁を一つずつ開いて読み通してはいません。
- 守る事に挙がっている tsugi.md は、この作業のフォルダと「.claude」の浅い所を探しましたが見つかりませんでした。そのため中身は確かめられていません。
- 手元のファイルは何も変えていません。追加のファイルも作っていません。
