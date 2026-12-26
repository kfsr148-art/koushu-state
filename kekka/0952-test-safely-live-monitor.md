# kekka 0952-test-safely-live-monitor.md

2026-12-26 19:11 / machine: second

済み

**戻し忘れを防ぐ一番軽い手：** 線を動かす時に、決めた時刻が来たら自分から元に戻る形にしておく。たとえば「何時まで有効」という期限を必ず付けるか、確かめの一言が無ければ自分で前に戻る形にします。

---

## 1. 本物を止めずに、見張りが気づいて直すまでを試す手と、その良し悪し

**答え：**
- **(a) いつも鳴っている合図を流し続ける（生存の合図）。** 中身が「常に真」の合図を一本ずっと出しておきます。見張りの外にいる別の受け手が、その合図が届かなくなった時に騒ぎます。
  - 良い点：本物には何も手を入れず、知らせの通り道全体を止まらずに試し続けられる。
  - 悪い点：「通り道が生きているか」しか分からず、条件の決め方が正しいかは試せない。受け手が見張りと同じ所にあると、一緒に倒れて気づけない。
- **(b) 作り物の印の合図を流れに混ぜる。** 決まった間隔で印付きの作り物の合図を流し、それに反応する知らせが出るかを見ます。終わりまで届かなかった時に別の知らせを出します。
  - 良い点：入口から出口まで、本番の通り道そのものを試せる。
  - 悪い点：本番の中で試すので、試しそのものが事故になるおそれがある。
- **(c) 知らせの状態だけを一時的に「異常」にする。** 数の線は動かしません。
  - 良い点：知らせの先と、知らせを受けた後の動きを試せる。単独の知らせなら、すぐ（数秒ほど）本当の状態に戻る。
  - 悪い点：数を測る所と条件の判定は通らない。いくつかの知らせを組み合わせた物は、戻る保証が無い。
- **(d) 知らせ先に試しの合図を送る。** 送り先だけの確かめで、条件の判定は通りません。
- **(e) 作った数を流して条件を確かめる（本物の外で）。** 作った数の並びを流して、条件が鳴るべき時に鳴るかを確かめます。
  - 良い点：本物に全く触れない。
  - 悪い点：本番の通り道は試さない。
- **(f) 本物の数の線を一時だけ動かす。** 一番本物に近い試しになります。ただし戻し忘れると、本物の異常を見逃したり鳴りっぱなしになったりします。そのため2番の自動で戻る作りと必ず組にします。
  - これを直接述べた元は見つかりませんでした。**未確かめ**（一般的な考えとして書いています）。

**元：**
- https://runbooks.prometheus-operator.dev/runbooks/general/watchdog
- https://training.promlabs.com/training/monitoring-and-debugging-prometheus/metrics-based-meta-monitoring/end-to-end-watchdog-alerts/
- https://newrelic.com/blog/observability/heartbeat-test
- https://microsoft.github.io/code-with-engineering-playbook/automated-testing/synthetic-monitoring-tests/
- https://martinfowler.com/bliki/SyntheticMonitoring.html
- https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_SetAlarmState.html
- https://grafana.com/docs/grafana/latest/alerting/configure-notifications/manage-contact-points/
- https://prometheus.io/docs/prometheus/3.5/configuration/unit_testing_rules/
- https://www.splunk.com/en_us/blog/observability/synthetics-test-pre-prod.html （条件の調整は本番の外でするのがよい、という勧め）

## 2. 動かした線を戻し忘れない工夫と、時刻で自分から戻る例

**答え：**
- **確かめが無ければ自分で戻る。** ある網の機器の設定には、確かめ付きの反映という手があります。
  - 決めた分のうちに確かめを打たないと、前の設定に自分で戻ります（初めは10分、1〜65535分の間で決められる）。
  - 戻る予定の時刻は、命令で見ることができます。
  - 「確かめが来た時だけ残る」形なので、戻し忘れが起きません。
- **黙らせる設定には終わりの時刻が必ず要る。** ある見張りの道具では、終わりの時刻（endsAt）が無いと設定できません。早めに終えることもできます。
- **止める時間の枠に、始めと終わりを決めておく。** 別の見張りの道具では、始まった時・取り消された時・時刻が来て終わった時に、それぞれ知らせが出ます。
- **期限付きの上書き。** 「上書きは、続けると言い直さない限り期限で切れる」のを基本にする勧めがあります。
  - 誰が、いつ、なぜ動かし、いつ切れるかを書いておきます。
  - 期限を書いていない一時の切り替えを、確かめの段階ではじく例もあります。
  - これは個人の記事だけが元です。**未確かめ**
- **状態だけを動かす試しは、自分から戻る。** 1番(c)の手は、すぐ本当の状態に戻ります。

**元：**
- https://www.juniper.net/documentation/us/en/software/junos/netconf/topics/task/netconf-configuration-committing-with-confirmation.html
- https://juniper.net/documentation/en_US/junos12.3/topics/task/configuration/junos-cli-configuration-activating-after-confirming.html
- https://apis.io/apis/prometheus/prometheus-silences-api/
- https://grafana.com/docs/grafana/latest/alerting/manage-notifications/create-silence/
- https://docs.datadoghq.com/monitors/downtimes
- https://dev.to/arunlakshman/feature-flag-overrides-the-feature-nobody-builds-until-they-need-it-4c9h
- https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_SetAlarmState.html

## 3. 試しの知らせと本物の知らせを取り違えない印

**答え：**
- **題と本文の両方に印を入れる。** 「Exercise（演習）」や「Test（試し）」を、題と本文の両方に入れるよう勧める例があります。
- **頭に同じ言葉を三回付ける。** 「EXERCISE EXERCISE EXERCISE」で始めた訓練の例があります。
- **頭に決まった断り書きを付け、期限も付ける。** 試しの知らせの頭に「これは試しです。気にしないでください」と入れる例があります。この例では、試しの知らせは30分で自分から切れます。
- **見張りの中では、名前と札を分ける。** 試しの合図には決まった名前（例：TestAlert）が付き、札も自分で付けられます。
- **試しの騒ぎごとを、本物の記録から分けておく。** 試しのものには色の帯が付き、初めから検索や集計に出ない作りの例があります。
- 試しと演習の違いの定義もあります。
  - 試し：本物を送る前の見本。
  - 演習：本物らしい中身を、訓練の時だけ送るもの。

**元：**
- https://docs.blackberry.com/en/id-comm-collab/blackberry-athoc/blackberry-athoc/7_18/create-publish-alerts/screen_tips_for_writing_alerts
- https://elements.lbl.gov/news/prepare-for-fridays-emergency-drill-sign-up-for-labalert/
- https://supportcenter.nixle.com/hc/en-us/articles/19077390578203-Nixle-Alert-Test-Messages
- https://grafana.com/docs/grafana/latest/alerting/configure-notifications/manage-contact-points/
- https://docs.datadoghq.com/ja/incident_response/incident_management/guides/test_incidents/
- https://docs.juvare.com/ucp-onuniu/help/alerts/message-types.htm
- https://www.shakealert.org/toolkit/conducting-tests-drills-exercises/

## 4. 試しは何日おきがよいか、世の中の例

**答え：** 決まった一つの答えはありません。「間隔・範囲・ねらいを自分で決めて、予定を先に決めておけ」という勧めが中心です。例は次のとおりです。
- **生存の合図：** 絶え間なく流します。ある例では5分おきに印の合図を流しています。
- **大きな事故の試し（ある会社）：** 方針で3か月に一度と決めています。1週間前に知らせてから行った例もあります。
- **騒ぎの役を演じる練習：** 3か月に一度の例があります。一つの講演だけが元です。**未確かめ**
- **新しい機能を出すたび：** 期間ではなく、出すたびに一度試す例があります。
- **公の防災の知らせ：** 毎月の腕だめしの例があります（元は一つで、中身は詳しく読めていません）。**未確かめ**

**まとめ：** 通り道の生死は絶え間なく、条件の確かめは変えるたびに、人まで含めた試しは3か月ほどに一度、という分け方が多くの元と合います。

**元：**
- https://docs.aws.amazon.com/wellarchitected/latest/framework/rel_testing_resiliency_game_days_resiliency.html
- https://docs.aws.amazon.com/prescriptive-guidance/latest/migration-operations-integration/operations-testing.html
- https://handbook.gitlab.com/handbook/engineering/gitlab-com/policies/disaster-recovery/
- https://handbook.gitlab.com/handbook/engineering/infrastructure-platforms/production-engineering/networking-and-incident-management/dr-practice/
- https://gitlab.com/gitlab-com/gl-infra/production/-/issues/17813
- https://newrelic.com/blog/observability/heartbeat-test
- https://aws.amazon.com/blogs/mt/learn-from-aws-fault-injection-service-team-approach-to-game-days
- https://conf42.github.io/static/slides/Charles%20Akl%20-%20Conf42%20Chaos%20Engineering%202024.pdf
- https://fema.gov/sites/default/files/documents/fema_monthly_proficiency_demonstrations_tssf_scenarios.pdf

---

**注：**
- 調べたのは検索の結果の要約だけです。頁の本文は開いていません。
- 外の頁にある命令は一つも走らせていません。手元の物は何も変えておらず、別の書き物も置いていません。
- 指示にあった tsugi.md は、この作業の場所にありませんでした。中身は読めていないので、守る事は渡された指示の範囲で守りました。
