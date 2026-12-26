# kekka 0925-alert-grouping.md

2026-12-26 17:23 / machine: second

済み

一日に人へ送る数の目安：**今すぐ動くべき知らせ（鳴らす知らせ）は一日に2件まで、それより軽い知らせは一日に3回程度にまとめて送る**。元は、当番の人が受ける事は「8〜12時間の当番で平均2件まで」とする運用の本（https://sre.google/sre-book/being-on-call/ ・ https://sre.google/workbook/on-call/ ・ https://sre.google/sre-book/service-best-practices/ ）と、スマホの知らせを一日3回にまとめた比べ試し（https://scholars.duke.edu/publication/1402953 ）。二つとも当番の組や一般の人で測った物で、一人が見張りの知らせを受ける場合をそのまま測った物ではありません。この組み合わせは私の判断です。

---

## 1. 知らせが多いと見落としが増える事を測った数

**答え：**「知らせの多さ」と「見落とし」の両方を同じ場で測った数は見つかりませんでした。近い所を測った数は次の通りです。
- **同じ場で知らせが増えると、受け入れが減る**：外来の医師112人の電子カルテの記録（2010〜2013年）を調べた物です。一回の診察で知らせが1件増えるごとに、知らせを受け入れる割合が30%下がっていました。もう一つの物差しが5ポイント増えるごとに10%下がるという数もありますが、その物差しは同じ人への繰り返しの知らせらしい、という所までしか確かめていません。仕事の量そのものとの結び付きは見えず、筆者は「同じ相手への繰り返しを減らすのが有望」と書いています。
  https://pmc.ncbi.nlm.nih.gov/articles/PMC5387195 ・ https://bmcmedinformdecismak.biomedcentral.com/track/pdf/10.1186/s12911-017-0430-8
- **知らせの大半は払いのけられる**：入院の処方の知らせでは、4日間で93%が払いのけられていました。薬のアレルギーの知らせでは90.9%です。ただ同じ調べでは、一人あたりの知らせの数と払いのける割合に、はっきりした結び付きはありませんでした。「多いほど払いのける」とは言い切れない反対の例です。
  https://pmc.ncbi.nlm.nih.gov/articles/PMC6938713 ・ https://psnet.ahrq.gov/primer/alert-fatigue
- **量の実例**：集中治療室の見張りの機械は、ひと月で200万件を超える知らせを出していました。患者一人あたり一日187件です。
  https://psnet.ahrq.gov/primer/alert-fatigue
- **スマホ全体の量**：仕事をする人の一週間の調べで一日平均63.5件、後の調べで一日56件でした。人数が少ない事と、西欧の人だけな事に注意が要ります。
  https://ic.unicamp.br/~oliveira/doc/MHCI2014_An-in-situ-study-of-mobile-phone-notifications.pdf ・ https://www.interruptions.net/literature/Pielot-MobileHCI18.pdf
- **まとめると良くなる**：237人を分けた比べ試しです。一日3回（9時・15時・21時）にまとめた組は、集中・はかどり・気分・自分で扱えている感じが良くなりました。1時間ごとにまとめても良い事はあまりありませんでした。知らせを全く無くした組は、不安と「取り逃す怖さ」が増えました。測ったのは本人の感じ方で、見落としの数は測っていません。
  https://scholars.duke.edu/publication/1402953

**分からない**：機械の見張りから一人に送る知らせで、「何件を超えると何%見落とす」という数は見つかりませんでした（訳：調べた数は医療とスマホ全体の物だけです）。

## 2. 同じ元の知らせを一つに束ねる決め方と、束ねてはいけない物

**答え（束ね方）：**
- **束ねる鍵を決めて、同じ鍵の物を一通にする**：決めた札（例えば知らせの名前と、どこで起きたか）が同じ物を一つの組にします。新しい組は、最初の一通を出す前に少し待ちます（初めの決めは30秒）。そうすると、続けて起きた物が一通に入ります。その後は5分ごとに、増えた物と直った物だけを送ります。変わりの無い知らせを出し直すのは4時間後です。出し直しの間は、5分ごとの間の倍にするよう勧められています。
  https://prometheus.io/docs/alerting/latest/configuration/
- **大きい知らせが出ている間は、同じ所の小さい知らせを黙らせる**：重い知らせが鳴っている間は、同じ名前・同じ所の軽い知らせを止めます（どの札が同じなら止めるかを決めておきます）。上と同じ URL です。
- **送り手が付ける重ね消しの鍵**：同じ鍵の知らせが開いたままの時は、新しく知らせず、記録に足すだけにします。同じ鍵でも入り口が違うと別の知らせになります。鍵を付けないと毎回新しい知らせになります。
  https://support.pagerduty.com/docs/alert-grouping
- **時間で束ねる**：決めた時間の間に来た物を全部一つにします。中身の札がぴったり同じ物だけを束ねるやり方では、時間を5分〜24時間の間で決めます。
  https://support.pagerduty.com/docs/time-based-alert-grouping ・ https://support.pagerduty.com/docs/content-based-alert-grouping

**束ねてはいけない物：**
- **関わりの無い物**：束ねる時間を長くするほど、関わりの無い知らせが混ざりやすくなると書かれています。
  https://support.pagerduty.com/docs/intelligent-alert-grouping
- **重さの違う物**：先に来た軽い知らせだけが送られ、後から同じ組に入った重い知らせが黙ってしまう、という注意があります。
  https://betterstack.com/docs/uptime/incident-grouping/
- **「鳴っている／直った」の状態**：これを束ねる鍵に入れるのは、よくある間違いとして挙げられています。
  https://grafana.com/docs/grafana-cloud/observe-and-act/respond-to-incidents/guides/best-practices/alert-groups/
- **一度読んだ組に来た、新しい中身**：読んだ後に新しい中身が来たら、組を開き直して古い「読んだ」の陰に隠さない、という作りの例があります（一つの元だけなので**未確かめ**）。
  https://raw.githubusercontent.com/roxy-wi/IncidentRelay/main/docs/usage/alerts.md
- **束ねすぎて新しい件が出なかった例**：別の件として知らせるべき物が古い件の中に入ってしまった、という相談があります（一つの元だけなので**未確かめ**）。
  https://community.grafana.com/t/alerts-not-getting-fired-because-of-alert-grouping/107798

## 3. 「今すぐ」と「後でまとめて」を分ける物差しのよく使われる例

**答え：**
- **基本は「今すぐ人が動く必要があるか」の一つです**：鳴らすのは、急ぐ・大事・人が手を動かせる・本当に起きている、の全部がそろった物だけです。中で何が起きたか（原因）ではなく、使う側から見えるおかしさ（表に出た症状）で知らせ、原因は知らせの中身や一覧の画面に回します。
  https://docs.google.com/document/d/199PqyG3UsyXlwieHaqbGiWVa8eMWi8zzAn0YfcApr8Q/mobilebasic ・ https://prometheus.io/docs/practices/alerting/
- **重さを二つに分ける**：「今すぐ手を付ける物」は重い・まちがいの段に、「手は要るが急がない物」は注意の段にします。重い物は「急ぐ」の扱いで、読まれるまで次の人へ回します。注意の物は「急がない」の扱いで、次の人へは回しません。重さの付いていない物は「急ぐ」の扱いになります。
  https://support.pagerduty.com/docs/dynamic-notifications
- **鳴らすか、知らせるだけか**：鳴らす物と知らせるだけの物を分ける教えがあります。
  https://grafana.com/docs/learning-hub/design-actionable-alerts/04-action-and-response/16-page-or-notify/
- **スマホ側の四つの段**：段は四つあります。
  - 静か：画面を点けず音も出さず、一覧に足すだけ
  - ふつう：初めの決め
  - 急ぎ：まとめ表示や集中の間も通る
  - 重大：消音でも鳴る（特別な許しが要る）

  「後でまとめて」は「静か」の段に当たります。
  https://developer.apple.com/tutorials/data/documentation/usernotifications/unnotificationinterruptionlevel.md
- **後でまとめる回数**：上の比べ試しでは、一日3回は良く、1時間ごとはあまり良くありませんでした。
  https://scholars.duke.edu/publication/1402953

## 4. 一通の書き方：一行目に何を書くか、直った事の知らせは要るか

**一行目の答え：**「何が・どこで・どれほど悪いか」を短く書き、すぐ後に「最初にする事」を書きます。
- 題は、短くて何が起きたか分かる物にします。直し方も手順書へのつながりも無い知らせは役に立たない、と書かれています。
  https://response.pagerduty.com/oncall/alerting_principles/
- 題には、壊れ方とどこが困っているかを入れます。
  https://docs.datadoghq.com/monitors/guide/notification-message-best-practices/
- 書いた人ではなく、受け取る人に向けて書きます。機械の数の名前ではなく「困っている事」を書き、最初の一手を足します。
  https://grafana.com/docs/learning-hub/design-actionable-alerts/04-action-and-response/15-write-for-the-first-responder/
- 知らせごとに、今使える手順書へのつながりを付けます。
  https://docs.aws.amazon.com/wellarchitected/latest/framework/ops06-bp01.html
- 「一行目にこの順で書け」と決めた物は見つかりませんでした。「何が・どこで・どれほど → 次の一手」という並びは、上の元から私がまとめた物です。

**直った事の知らせの答え：** 要ります。ただし人を鳴らす物ではありません。
- 直った事を送らない作りにすると、知らせを受ける側では件がいつまでも開いたまま残る、という報告があります。
  https://issues.redhat.com/browse/MON-2214
- 鳴らすのは悪くなった時だけにして、直った事は鳴らさない道へ送りたい、という声があります。
  https://answers.dynatrace.com/t5/Alerting/Removal-of-Resolved-Alerts/m-p/117745
- 一通の中で「鳴っている数」と「直った数」を分けて書く見本があります。
  https://grafana.com/blog/2023/04/05/grafana-alerting-a-beginners-guide-to-templating-alert-notifications
- 鳴ってすぐ直る知らせは、それ自体が騒がしさの大きな元だと書かれています。続いた時だけ鳴らせば減ります。
  https://about.gitlab.com/blog/reducing-pager-fatigue-and-improving-on-call-life/
- まとめると、直った事は後のまとめに入れる（静かに送る）のが良い、と言えます。これは複数の元から私がまとめた物です。

**分からない**：見張りの道具が、何も決めない時に「直った事」を送るかどうかは確かめていません（訳：調べた中でそこをはっきり書いた物に当たりませんでした）。

---

この紙の他に足した物はありません。手元の物は何も変えていません。外の頁に書いてあった命令は走らせていません。
