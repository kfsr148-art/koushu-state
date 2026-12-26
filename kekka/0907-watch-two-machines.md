# kekka 0907-watch-two-machines.md

2026-12-26 15:02 / machine: second

済み

見張り役の作りで先に決めておくべき事を三つ: ①「黙った」と見なすまでの長さ（印の間の何倍か）　②見張り役自身が黙った事を誰が気づくか　③起こし直しの頼みに通し番号と期限を付けるか

---

## 1. 印が途切れた時、相手が止まったのか、自分の網が切れたのかを見分ける手

**答え**
- まず、印が来ないという事だけでは「相手が止まった」のか「網が切れて相手は生きている」のかは見分けられません。この事ははっきり書かれていて、見張りだけで済ませず、柵（後で述べる通し番号）か多数決と組み合わせるように、と勧められています。
- よく使われる手は「幾つかの場所から確かめる」事です。外から見張る売り物の仕組みは、一か所で落ちたと見えても、別の場所から確かめ直すか、決めた数の場所が同時に落ちたと見た時だけ鳴らします。何回か続けて落ちた時だけ鳴らす（一回では鳴らさない）事も組み合わせます。
- 自分の網を確かめる手もあります。いつも鳴り続ける見張りの印（Watchdog と呼ばれる形）を、知らせの道の端から端まで流します。それが外で受け取れているかで、知らせの道そのものが生きているかを確かめます。
- この形に当てはめると（ここは私の推し量りで、そのままの元はありません）：見張り役は相手二台の印と一緒に、自分が出した印も公開の口から読み戻します。
  - 自分の印も読めない → 自分の網が切れた。
  - 自分の印は読めて、一台だけ来ない → その一台が止まった見込みが高い。
  - 二台とも同時に来ない → まず口の側か自分の側を疑う。
- 心配な点（推し量り）：公開の知らせの口は誰でも書き込めるので、偽の印を見分ける方法も要ります。

**元**
- https://alivedise.github.io/backend-engineering-essentials/distributed-systems/failure-detection
- https://www.site24x7.com/solutions/use-multi-location-http-checks-to-cut-alert-noise.html
- https://hyperping.com/blog/reduce-false-positive-monitoring-alerts
- https://runbooks.prometheus-operator.dev/runbooks/general/watchdog
- https://pekko.apache.org/docs/pekko/1.0/typed/failure-detector.html （一時の止まりや網の一時の切れに耐えるための余白を取る、という書き方）

## 2. 見張り役が黙った時に気づく形（dead man's switch）の例と、鳴らす線の決め方

**答え**
- **公に書かれた例**
  - いつも鳴り続ける Watchdog の知らせを外の受け口へ送り続け、届かなくなったら外の受け口が鳴らす作り。見張りの道の運用書として公開されています。
  - 見張り役の外（別の計算機の上）で、決まった時刻に印が来たかを確かめる作り。見張り役が落ちても鳴ります。
  - 印を受ける売り物の仕組みは、決まった間（Period）と余白（Grace）の二つを持ちます。Period を過ぎると「遅れ」、Period＋Grace を過ぎると「落ちた」と見なして鳴らします。はっきり「失敗」の印が来た時は、余白を待たずにすぐ鳴らします。
- **鳴らす線（何倍か）**
  - 「何倍」と決まった数を書いた公の決まりは見つかりませんでした。分からない（本の決まりが無い）です。
  - 書かれている考え方は二つです。
    - 余白は、実際の動く長さと、ずれ（揺れ）を測ってから決める。長すぎる余白は本当の抜けを隠す。
    - 毎分一回の取り込みで「5分続いたら鳴らす」と決めると、5回続けて抜けた時に鳴る。その分、短い途切れは見落とす。
  - この二つから、「間の2〜3倍、少なくとも続けて2回抜けたら」と決める人が多い見込みです。ただし、これは未確かめの推し量りです。

**元**
- https://runbooks.gitlab.com/monitoring/prometheus-snitch/
- https://training.promlabs.com/training/monitoring-and-debugging-prometheus/metrics-based-meta-monitoring/end-to-end-watchdog-alerts/
- https://github.com/adamdecaf/deadcheck
- https://healthchecks.police.uga.edu/docs/configuring_checks （同じ仕組みの使い方の頁の写し）
- https://crontap.com/heartbeats
- https://www.openstatus.dev/guides/what-is-a-cron-heartbeat-monitor
- https://grafana.com/docs/grafana/latest/alerting/guides/missing-data/

## 3. 起こし直しの頼みを二度出さない・古い頼みを後から実行しない、の決め方

**答え**
- **二度出さない（二度目が来ても一度しか効かせない）**
  - 頼みごとに、一つきりの印（idempotency key）を付けます。同じ印で同じ頼みが来たら、受ける側は最初の結果を返すだけにします。
  - 同じ印なのに中身が違う頼みは、受け付けずに誤りとして返します。
  - 印に人の名など、人を特定できる中身を使ってはいけません。
  - 物を変える頼み（起こし直しも当たります）は、この形が無い限り、やり直してはいけないと書かれています。
- **古い頼みを後から実行しない**
  - 印には持ちの期限があります（ある例では24時間）。期限を過ぎて結果が分からない頼みは、古い印でも新しい印でもやり直しません。いまの様子を見に行って確かめるように、と書かれています。
  - 柵の番号（fencing token）を使う手もあります。頼む権利を渡すたびに一つずつ増える番号を付け、実行する側は、前に見た番号より古い番号の頼みを断ります。これで、止まっていた古い頼み手が後から動き出しても実行されません。
- **この形に当てはめると（推し量り）**：頼みに「通し番号・出した時刻・期限」を付けます。止められる側は次の三つを守ります。
  - 最後に実行した番号より古い頼みは捨てる。
  - 期限を過ぎた頼みは捨てる。
  - 実行した番号を書き残す。

**元**
- https://docs.stripe.com/idempotency
- https://docs.stripe.com/error-low-level
- https://aws.amazon.com/builders-library/timeouts-retries-and-backoff-with-jitter
- https://docs.hazelcast.com/hazelcast/5.6/data-structures/fencedlock
- https://alivedise.github.io/backend-engineering-essentials/distributed-systems/fencing-tokens

## 4. 三台が同じ時刻に再起動する時の、時刻のずらし方の勧め

**答え**
- **ゆらぎを足す**：決まった時刻に、0から上限までのでたらめな遅れを足して、動く時を広げます。でたらめな遅れで同時の押し寄せを防ぐ事は、やり直しの決まりでも勧められています。
- **台ごとに決まった遅れにする（FixedRandomDelay）**：遅れの長さを、機械ごと・予定ごとに毎回同じ値に固定できます。こうすると台ごとの持ち時刻がぶれません。
- **注意**
  - 仕組みには、近い時刻の予定をまとめて動かす働きがあり、それが既定で効いています。ずらしを本当に効かせたい時は、まとめる幅も小さくします。
  - 決まった順に動く必要がある仕事（片方が作った物を片方が読むなど）には、ゆらぎを掛けないでください。順が崩れた例が報告されています。
- **この形に当てはめると（推し量り）**
  - 見張り役と見張られる二台は、少なくとも「黙ったと見なすまでの長さ」以上離れた、固定の持ち時刻にします。
  - 予定した再起動の間は、その台の知らせを前もって静かにしておきます（5番の「静かにする」）。

**元**
- https://www.freedesktop.org/software/systemd/man/latest/systemd.timer.html
- https://manpages.debian.org/bullseye/systemd/systemd.timer.5.en.html
- https://aws.amazon.com/builders-library/timeouts-retries-and-backoff-with-jitter
- https://zenn.dev/techquant/articles/randomized-delay-systemd-thundering-herd

## 5. 知らせが多すぎて見なくなるのを防ぐ決め方

**答え**
- **元になる考え（広く読まれている運用の本）**：人を呼ぶ知らせは「急ぎ・大事・人が何かできる・本物」の物だけにします。ただ決まった手順を機械のように繰り返すだけで済む物は、人を呼ぶ知らせにしません。
- **まとめる**
  - 同じ件の繰り返しは、同じ印で一つに畳みます。
  - 似た知らせは一つの件にまとめます。
  - まとめた知らせは、最初は少し待ってから一度に出し、その後は件に変わりがあった時だけ出します。変わりが無い時の繰り返しは長い間を空けます。既定は、最初の待ちが30秒、変わった時の間が5分、繰り返しが4時間です。
- **静かにする**
  - 決めた間だけ止めておく形（silence）と、上の知らせが出ている間は下の知らせを止める形（inhibition）があります。
  - 記録は残すが人は呼ばない形と、いつもすぐ治る知らせを少し寝かせておく形もあります。
- **上げる**：件の種類ごとに受け手を決め、返事が無ければ次の段へ上げます（エスカレーション）。
- **注意**：まとめすぎると、別々の困り事が一つに見えて隠れてしまいます。まとめ方は控えめに始めて、様子を見ながら直す事が勧められています。
- **この形に当てはめると（推し量り）**
  - 「網が切れた」を上の知らせにして、その間は「相手が止まった」の知らせを止めます。
  - 予定の再起動の間は静かにします。

**元**
- https://sre.google/sre-book/monitoring-distributed-systems/
- https://sre.google/workbook/alerting-on-slos/
- https://prometheus.io/docs/alerting/latest/configuration/
- https://www.pagerduty.com/ops-guides/ops-practices/reduce-noise/
- https://www.pagerduty.com/resources/learn/alert-fatigue/

---

付け: 網で探して、出てきた要旨を元に書きました。どの頁も全文までは開いていません。手元では何も変えておらず、紙の名で外に載せる別の物もありません。
