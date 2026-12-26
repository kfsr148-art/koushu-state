# kekka 1020-shigoto-junban-kimekata.md

2026-12-27 00:50 / machine: second

済み

…待ちの仕事は一つ済むたびに並べ直す。決めるのは「遅れの値段 ÷ かかる時間」。ほかの仕事を動かせる物は値段に足す。走っている仕事は区切りまで割り込まない。漏れは台帳との差で毎回見る。これが外の元からまとめたよくある形です。

（「tsugi.md」は手元で見つからず、中身は読めていません。守る事は頼み書きの決まりの通りにしました。手元では何も変えておらず、足しの書き物も置いていません。）

---

## 1. 待ちの仕事の順の決め方と、向き不向き

**答え**
- **遅れの値段（Cost of Delay）**：その仕事を一週間遅らせると、どれだけ損をするか。
  - 損の出方には型があります。「ずっと同じ損」「ある日を過ぎると急に損」「売り時を逃すと山が低くなる」などです。
  - 型が違う仕事を同じ物差しで比べられるのが強みです。
  - 弱みは、勘で見積もると人によって大きくぶれる事です。元の一つは、値段のぶれが 50 倍にもなると書いています。
- **CD3 ／ WSJF（遅れの値段 ÷ かかる時間）**：割った値の大きい物から始めます。
  - 限られた手で、一定の間に出せる値打ちを一番大きくする並べ方です。
  - 向く場合：かかる時間がばらばらな時。
  - 向かない場合：
    - 見積もりが少しずれるだけで順が大きく入れ替わる。
    - 依存が込み入っていると、点数より依存の方が効く。
    - 手の大きさを時間の代わりにしているが、実際はずれる。
  - このため、出た順は「仮の順」として扱うのがよいとされます。
- **短い物から（SPT）**：仕事がたまっている平均の時間を最短にします。
  - 弱みは締めを見ない事で、長い仕事が後回しのまま置かれやすくなります。
  - 重みを付けた形（WSPT）は、全部が締めに間に合わない重い混み具合の時に強い、とされます。
- **締めの近い物から（EDD）**：一つの手で回すなら、一番ひどい遅れを最小にします（決まった結果）。
  - 混み具合がきつめの時に強いとされます。
  - ただし、遅れの合計や流れの速さが一番になるわけではありません。
- **先に来た物から（FIFO）**：手間がかからず公平です。ただし、元の例題では遅れが一番大きく出ました。
- **選び分けの目安**：
  - 時間も遅れの値段もばらばら → CD3。
  - 時間だけそろっている → 遅れの値段の高い物から。
  - 値段だけそろっている → 短い物から。
  - 全部似ている → 先に来た物から。
  - この表は元が一つです（未確かめ）。

**元の URL**
- https://blackswanfarming.com/urgency-profiles/
- https://blackswanfarming.com/why-bother-quantifying-the-cost-of-delay
- https://en.wikipedia.org/wiki/Cost_of_delay
- https://www.productplan.com/glossary/weighted-shortest-job-first
- https://failfastmoveon.blogspot.com/2021/03/why-wsjf-is-nonsense.html
- https://scaledagile.com/the-challenge-of-economic-prioritization/
- https://www.ams.org/publicoutreach/feature-column/machines4.html
- https://archive.nptel.ac.in/content/storage2/courses/112102107/mod9/Examples/p1.htm
- https://pubsonline.informs.org/doi/pdf/10.1287/educ.1073.0031?download=true

---

## 2. 「済むとほかがどれだけ動くか」を順に入れる形

**答え**
- **並べ直しの仕組み（list scheduling）**：「前の仕事が全部済んだ物」だけを「すぐ始められる箱」に入れ、その中で順の一番上を取ります。
  - 仕事が一つ済むたびに、後ろの仕事の待ちを外して箱を作り直します。
  - これが「済むたびに決め直す」の基本の形です。
- **一番長い道から（critical path）**：そこから終わりまでの一番長い道にある仕事を先にします。
  - 引き分けの時は、すぐ後ろに続く仕事が多い物を先にします（CP/MISF）。
  - 続く仕事の総数が多い物から、という決め方（MTS）もあります。
  - 一番長い道だけで決めると、ほかの道の重さを見落とす、という批判があります。
- **WSJF の中に入れる形**：遅れの値段の三つ目の足し物「危うさを減らす・ほかを動けるようにする」として、ほかを動かす値打ちを点に足します。
- **台所の決めでの形**：急ぎの枠や日付の決まった枠などの「扱いの組」を決めます。
  - 手が空いた時（足し込みの時）に、組の決まりに沿って次を取ります。
  - 日付の決まった物は、締めから逆に数えて手を取っておきます。

**元の URL**
- https://Www.wikipedia.org/wiki/List_scheduling
- https://w3.cs.jmu.edu/lam2mo/cs432_2025_08/files/13-list_scheduling.pdf
- https://personal.morris.umn.edu/~mcquarrb/teachingarchive/M1001/Resources/CritPathSched.html
- https://www.cut-the-knot.org/Curriculum/Combinatorics/CriticalPath.shtml
- https://hal.archives-ouvertes.fr/hal-00082670/file/HakemButelle.pdf
- https://webarchive.library.unt.edu/web/20161225031923mp_/http://www.scaledagileframework.com/wsjf
- https://kanban.university/wp-content/uploads/2023/04/The-Official-Kanban-Guide_Glossary.pdf
- https://www.scrum.org/resources/blog/classes-service-kanban-what-are-they

---

## 3. 走っている仕事に割り込むと全体が延びる事への扱い方

**答え**
- **割り込みには値段があります**：
  - 機械の場合：止める・しまう・入れ替える・出し直すの手間がかかります。
  - 人の場合：割り込みのあと、元の仕事に戻るまでに間ができます（resumption lag）。
    - 割り込みが長いほど、その間も延びます。
    - 戻った時の間違いも増えます。
- **やり方は三つ**：
  - **割り込まない**：入れ替えが少なく手間が軽い。ただし、急ぎの物への返しが遅れ、長い仕事が手を占めてしまいます。
  - **いつでも割り込む**：急ぎにすぐ応じられる。ただし、入れ替えの手間がかさみます。
  - **間の形（限られた割り込み）**：
    - 「決めた区切りでだけ止める（固定の割り込み点）」
    - 「急ぎが来ても、決めた長さまでは待たせる（遅らせ割り込み）」
    - 手間を減らしつつ、待たせる長さに上限を付けるやり方です。
    - ただし、割り込みの数がいつも減るわけではない、という報告もあります。
- **人の仕事で効く事**：
  - きりのよい所で割り込むと、戻るまでの間が短くなります。
  - 割り込みが来ると前もって分かれば、人は戻るための備えをします。
  - したがって「区切りまで待つ」「割り込みを前もって知らせる」が効きます。
- **台所の決めでは**：
  - 急ぎの枠だけは手の上限を超えてよい、ただし一度に一つまで、とします。
  - そのほかは手の上限を守り、空いた時だけ次を取ります。
  - 急ぎはまれにし、あとで見直す、とされます。

**元の URL**
- https://www.geeksforgeeks.org/preemptive-and-non-preemptive-scheduling
- https://ls12-www.cs.tu-dortmund.de/daes/media/documents/teaching/courses/rts/non-preemptive-scheduling.pdf
- https://iris.santannapisa.it/retrieve/dd9e0b31-c093-709e-e053-3705fe0a83fd/TII-13-Survey.pdf
- https://www-users.cs.york.ac.uk/rd17/papers/RTSS2012_FPDS.pdf
- https://core.ac.uk/works/131941105
- https://research-portal.uu.nl/ws/files/64000028/Brumby2019_Chapter_HowDoInterruptionsAffectProduc.pdf
- https://www.ncbi.nlm.nih.gov/pmc/articles/PMC11775001/
- https://www.ncbi.nlm.nih.gov/pmc/articles/PMC10896823/
- https://medium.com/@thorbjorn.sigberg/classes-of-service-940aa9056bf5
- https://www.scrum.org/resources/blog/classes-service-kanban-what-are-they

---

## 4. 頼まれた物が並びから漏れていないかを、台帳と突き合わせて見つける形

**答え**
- **基本は「片側だけにある物を出す」突き合わせ（anti-join）**：
  - 台帳（頼まれた物の記録）を左に、並び（待ち・走り中・済み）を右に置きます。
  - 同じ札の番号でつなぎ、右に相手のいない物が「漏れ」です。
  - 書き方は `NOT EXISTS` や `LEFT JOIN … IS NULL` を使います。
- **両方向で見ます**：
  - 逆向きに見ると、「台帳にないのに並びにある物（出どころ不明の物）」も見つかります。
- **間違って漏れと出ないための注意**：
  - 同じ番号が二つある → 数が狂います。
  - 番号が空 → 名寄せできないので外すのが普通です。
  - 両側の締めの時刻をそろえる → 途中で動いている物を漏れと数えないためです。
  - 消された物 → 片側にだけ残るので、消した記録と照らします。
- **漏れを見つけた時の見方**：
  - 番号を順に並べ、大きく飛んでいる所を探します。
  - 消された物でないかを記録で見ます。
  - 数えない種類にされていないかを確かめます。
  - これらは道具の手引きからの例です。
- **一時の漏れの扱い**：
  - 記録が届く前に知らせだけが来た「親のない物」は、すぐ漏れとせず、あとでもう一度つなぎ直します。
  - この形は元が一つです（未確かめ）。
- **並べ直しとの合わせ方**：仕事が一つ済むたびの並べ直しの時に、この突き合わせを一回走らせます。漏れはその場で待ちに戻すか、外した理由を記録します。
  - この合わせ方は上の元を組み合わせた一つの形で、元が直接こう書いているわけではありません（未確かめ）。

**元の URL**
- https://www.puppygraph.com/blog/left-anti-join
- https://www.mssqltips.com/sqlservertip/11565/find-missing-sql-server-data-with-not-exists/
- https://support.microsoft.com/en-us/access/compare-two-tables-and-find-records-without-matches
- https://thelinuxcode.com/anti-join-in-r-a-practical-guide-for-real-world-data-reconciliation/
- https://www.fivetran.com/learn/data-reconciliation
- https://appfire.atlassian.net/wiki/spaces/FD/pages/1802371266/Finding+missing+tickets
- https://pitstop.manageengine.com/portal/en/kb/articles/request-is-missing
- https://hexdocs.pm/mailglass/Mailglass.Events.Reconciler.md （親のない物の扱い。元一つ、未確かめ）

---

**読み方の注意**
- どの元も、調べの返しに付いた抜き書きで読みました。頁の全文は開いていません。
- 1 の CD3 の選び分けの表と、4 の親のない物の扱い、4 の並べ直しとの合わせ方は、元が一つだけかまとめての形なので「未確かめ」です。
