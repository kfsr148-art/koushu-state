# kekka 1030-quota-pacing.md

2026-12-27 00:54 / machine: second

済み

調べ終わりました。結果の紙をまとめて出します。

---

**急ぎの分は何割残すか：2割（20%）残す。戻る刻が近づいたら、残した分も少しずつ急がない仕事に回す。**

（網の検索結果の抜き書きだけを読んで書きました。どの頁も全文は開いていません。数の細かいところは元の頁で確かめてください。手元のファイルや設定は何も変えていません。）

---

## 1. 戻る刻が決まっている量を、最後まで均して使う計算の仕方

**答え**
- 基本の式は **「今の目標の速さ ＝ 残りの量 ÷ 戻る刻までの残りの時間」** です。一度決めて終わりにせず、区切りごと（例えば 30 分ごと）に計算し直します。予定より使いすぎた後は目標が自然に下がり、使い足りなかった後は上がります。
  - 例：10 日で 10,000 の量なら、1 日目の目標は 1,000 です。1 日目が終わって 9,000 残り、あと 9 日なら、目標はまた 1,000 です。
- 予定の線は **「全体の量 ÷ 全体の長さ × 経った時間」** です。実際に使った量をこの線と比べ、上なら絞り、下なら足します。こうして目標と実際の比で調整し続けると、使う速さが一つの値に落ち着くことが論文で示されています。
- 急ぎの分を残す場合は、式の「残りの量」から先に残す分を引いて **(残りの量 − 残す分) ÷ 残りの時間** とします。
- 終わりの数時間だけ均しをゆるめ、余りを使い切る形（fast finish）もあります。
- 量が刻ごとにまとめて戻る形では、戻った直後に一気に使ってしまいがちです。その山を避けるには、間を空けて少しずつ流す仕組み（leaky bucket・GCRA）が勧められています。
- 注意：均して使う仕組みを入れても、ぴったり同じ量ずつ使えることや、全部を使い切れることまでは約束されません。

**元の URL**
- https://support.google.com/displayvideo/answer/3114676
- https://www.ama.org/toolkits/ama-campaign-pacing-calculator/
- https://www.southampton.ac.uk/~eg/AAMAS2023/pdfs/p2709.pdf
- https://arxiv.org/html/2509.07929v1
- https://brandur.org/rate-limiting
- https://help.openai.com/en/articles/20001515
- （使う量の戻り方）https://support.claude.com/en/articles/11647753-understanding-usage-limits ：5 時間ごとに戻る分と、週ごとに決まった刻に戻る分の二つがあります。

## 2. 戻る前に余りそうな時に回す、急がない仕事の選び方

**答え**
- 回してよいのは次のような仕事です。
  - **細かく分けられる**
  - **途中で止められても困らない**（止まったら、そこからやり直せる）
  - **いつ終わってもよい**
- 余った枠を使う仕組みでは、急ぎの仕事が来るとこちらは止められます。そのため、途中で止めると全部やり直しになる仕事は避け、短く区切れる仕事を選びます。
- 仕事に急ぎの度合いの札を付けておき、量が足りなくなったら札の低い仕事から断る、という分け方があります。四段の札の例もあります（この段の名前は要約の頁から取ったもので、元の本の文では確かめていません）。
- 急がない仕事を半額で受け付け、24 時間以内に返す仕組みもあります。多くは 1 時間以内に終わります。
- 選び方の目安：調べもの、整理、見直しのように「後で読めばよい」もの。一つずつが小さく、止まってもやり直せるもの。

**元の URL**
- https://azure.microsoft.com/en-us/blog/announcing-public-preview-of-azure-batch-low-priority-vms/
- https://research.google/blog/scheduling-in-a-changing-world-maximizing-throughput-with-time-varying-capacity/
- https://arxiv.org/pdf/2008.02223
- https://sre.google/sre-book/handling-overload/
- https://platform.claude.com/docs/en/build-with-claude/batch-processing

## 3. 並べる数を増やしても、使う量が同じだけは増えない訳

**答え**
問いは「並べる数を倍にしても、使える量は倍にならない」という意味に読みました。そう読むと、訳は次の四つです。
- **使える量は全体で一つ**：上限は鍵ごとではなく組全体にかかります。並べる数を増やしても上限は増えず、同じ上限を速く減らすだけです。上限は token bucket の形で、決まった最大まで少しずつ戻ります。
- **一つ一つが同じ物を読み直す**：並べた働き手はそれぞれ自分の文脈を持つので、同じ前置きや同じファイルを人数分読みます。使う量は「仕事の量」ではなく「人数 × 前置き」で増えます。一つのやり取りに比べ、道具を使う一人の働き手でおよそ 4 倍、複数の働き手を並べる形でおよそ 15 倍の量を使ったという報告があります。
- **同時に出すと控え（cache）が効かない**：控えは最初の返事が始まってから使えるようになります。同時に出した頼みは控えを読めず、全部が書き込む側になって高くつきます。控えを効かせたい時は、最初の返事を待ってから次を出すよう勧められています。
- **並べられない部分と、まとめの手間が残る**：並べて速くなる度合いは、順番にしかできない部分の割合で頭打ちになります（Amdahl の法則）。さらに、つなぎや取りまとめの手間は人数が増えるほど大きくなり、ある数を超えると逆に遅くなります。
- 補足：「並べると約 7 倍」「下請けで 3〜4 倍」といった数は外の記事の見積もりで、公式の頁では確かめていません。

**元の URL**
- https://www.anthropic.com/engineering/multi-agent-research-system
- https://docs.claude.com/en/api/rate-limits
- https://docs.claude.com/en/docs/build-with-claude/prompt-caching
- https://en.wikipedia.org/wiki/Amdahl%27s_law
- https://docs.oracle.com/cd/E19205-01/819-5265/bjaem/index.html
- https://arxiv.org/pdf/0809.2541

## 4. 急ぎの分として残しておく割合の例

**答え**
| 分野 | 残す割合の例 |
|---|---|
| 機械の余力の計画 | 15〜30%（初めの値は 20%）。安全に使えるのは最大の 85% まで（つまり 15% 残す） |
| 計算機の使い方の目安 | 平均で 70% を超え続けると危ない（つまり 30% 残す）※一つの頁のみ |
| 仕事の予算の予備 | 10〜15%（10% が多い）。上の人が持つ予備は 5〜10% |

- どの頁も「決まった割合をそのまま使わず、自分の山の大きさで決めよ」と書いています。平均ではなく、忙しい時の上の方（95〜99 番目の値）で考えるよう勧める頁もあります。
- 頭の行の「2割」は、この表の真ん中を取ったものです。戻る刻が近づいたら、残した分も 1 の fast finish の考えで急がない仕事に回すと、余りが出ません。

**元の URL**
- https://oneuptime.com/blog/post/2026-01-30-headroom-planning/view
- https://oneuptime.com/blog/post/2026-09-08-capacity-headroom-growth-maintenance-node-failure/markdown
- https://grokdatum.github.io/grokdevops-wiki/library/topics/sre-practices/primer
- https://ecampusontario.pressbooks.pub/essentialsofprojectmanagement/chapter/6-5-contingencies/
- https://www.projectmanager.com/blog/management-reserve
- https://www.pmi.org/learning/library/safety-numbers-contingency-planning-10120

---

**未確かめ（元が一つだけ、または要約の頁だけ）**
- 「平均で 70% を超え続けると危ない」は、上の grokdatum の頁一つだけです。
- 四段の札の名前は要約の頁だけで、元の本の文では見ていません。
- 「並べると約 7 倍」「下請けで 3〜4 倍」は外の記事だけで、公式の頁では確かめていません。
