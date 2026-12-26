# kekka 0991-quiet-window-alerts.md

2026-12-26 21:26 / machine: second

済み

調べた結果を書きます。

余りは何割か：**網の上に「何割」と決めた元は見つからず「未確かめ」。** 見つかったのは、前後に決まった分（例：15分）を足す形と、「見込みの時間より多めに取る」という言い方だけです。私の勧めは、毎日測った戻りの時間の一番遅い日の値に**5割（×1.5）**を足し、前にも数分足すことです。ただしこれは私の判断で、元はありません。

---

### 1. 予定の止まりの時間に、余りをどれくらい足すか
- **答え：**
  - 終わりだけでなく、**始まりの前にも**余りを足します。Splunk の例は、始まりから15分引き、終わりに15分足しています。
  - Hyperping は「網の不具合・戻しの遅れ・データの多さで、作業は見込みより延びる。余りの時間を取れ」と書いています。早く終わったら、黙らせる時間は早めに閉じてよい、とも書いています。
  - 何割足すかを決めた元はありません。「割」の数は未確かめです。
- **元：**
  - https://www.splunk.com/en_us/blog/observability/synthetics-planned-downtime-management.html
  - https://hyperping.com/blog/maintenance-windows-monitoring-guide

### 2. 黙らせている間に起きた本物の止まりを、後から見つける
- **答え：**
  - **止めるのは「知らせ」だけにし、見張りの調べ自体は止めない形**にします。Grafana の mute timing（決まった時刻の消音）も silence（一度だけの消音）も、調べと画面の表示は続け、知らせを作らないだけです。だから黙らせている間の異常も、画面と記録に残ります。
  - **黙らせる時間が終わった時に、まだ悪い物を知らせる**設定を選びます。
    - Datadog は、黙らせる時間が終わるか取り消されると、繰り返しの知らせと戻りの知らせが出せるようになります。終わった時に知らせる状態も選べます（`notify_end_states` / `notify_end_types`）。
    - Instana は、終わった時にまだ開いている警報を知らせます。
    - Elastic は逆で、黙らせた間に始まった警報は、戻った時も知らせません。道具ごとに違うので、使う道具でどちらになるか試してから頼ります。
  - **黙らせる範囲を狭く**します。黙らせるのは「再起動で止まる物」の警報だけにし、他の警報は普段通り流します。Dynatrace の相談の場では、全部を黙らせて本物の異常を見落とした例が出ています。incident.io は、黙らせる警報を条件で選べます。
  - 黙らせる時間が終わった直後に、確かめを一回走らせます（Splunk、Hyperping）。
- **元：**
  - https://grafana.com/docs/grafana/latest/alerting/configure-notifications/mute-timings/
  - https://grafana.com/blog/2025/09/24/mute-timing-vs-silences-in-grafana-alerting-how-to-pick-the-best-fit-for-your-use-case
  - https://docs.datadoghq.com/monitors/guide/prevent-alerts-from-monitors-that-were-in-downtime/
  - https://docs.datadoghq.com/api/latest/downtimes/
  - https://www.ibm.com/docs/en/SSE1JP5/src/pages/events_alerts/maintenance-window.html
  - https://www.elastic.co/guide/en/serverless/main/maintenance-windows.html
  - https://community.dynatrace.com/t/excessive-process-availability-alerts-due-to-nightly-restarts-need-recommendation/54547
  - https://docs.incident.io/alerts/maintenance-windows

### 3. 時刻を変えた時に、黙らせる側の直し忘れを防ぐ
- **答え：**
  - **黙らせる時間を一か所に書き、名で呼びます。** Prometheus Alertmanager は、上の段の `time_intervals` に時間を一度だけ書き、各経路が `mute_time_intervals` / `active_time_intervals` で名を指して使います。時刻を変える時は、その一か所を直すだけで済みます。
  - **気をつける点：**
    - この設定は親の経路から受け継がれません。根の経路には付けられません。
    - 古い版では、上の段の名が `mute_time_intervals` でした。版によって名が違います。
    - 時の地域（タイムゾーン）を書かないと、見張りの機械の時刻（たいてい UTC）で動きます。必ず書きます。
  - 似た形で、Healthchecks.io は crontab と**同じ書き方**の予定と時の地域を受け付けます。cron に書いたのと同じ式を見張り側にも渡せば、ずれにくくなります。
  - 「再起動の予定」と「黙らせる時間」を一つの元から作る仕組みそのものを書いた元はありません。未確かめです。
- **元：**
  - https://prometheus.io/docs/alerting/latest/configuration/
  - https://grafana.com/docs/grafana/latest/alerting/configure-notifications/mute-timings/
  - https://blog.healthchecks.io/hp-rewrite/0bec28aadd7c33efcf4bc43f1b6d6f9a
  - https://healthchecks.sre.cfainstitute.org/docs/configuring_checks/

### 4. 毎日の戻りの時間を測って、遅くなってきたのに気づく
- **答え：**
  - **始まりと終わりに合図を送って、かかった時間を測ります。** Healthchecks.io は、`/start` の合図とその後の成功の合図の間を、かかった時間として出します（72時間以内に限る）。始まりの合図の後、猶予の時間内に成功の合図が来なければ「止まり」として知らせます。猶予の時間は、見込みのかかる時間より少し長くします。
  - **かかった時間に上限を決めて警報にする**こともできます。Cronitor は「かかった時間 < 30分」のような決まりを書けます。
  - **ゆっくり遅くなるのに気づく**には、Prometheus の次の二つを使います。
    - `predict_linear`：過去の伸び方から、この先の値を一直線で見積もります。急な変わり方には弱いです。
    - `offset 1w`：先週の平均と比べます。例：`値 / avg_over_time(値[1w] offset 1w)`
  - 1の余りも、ここで測った値の一番遅い日に合わせて直していけば、余りが足りなくなるのを防げます。これは私の判断で、元はありません。
- **元：**
  - https://healthchecks.sre.cfainstitute.org/docs/measuring_script_run_time/
  - https://healthchecks.sre.cfainstitute.org/docs/monitoring_cron_jobs/
  - https://cronitor.io/docs/cron-job-monitoring
  - https://grafana.com/docs/grafana/latest/alerting/guides/alerting-on-forecasts/
  - https://community.grafana.com/t/alert-based-on-percentage-change-of-aggregated-weekly-averages/37721

---
- 頁の中身を見たのは、検索で返ってきた要約と抜き書きだけです。頁を開いて全部は読んでいません。
- 決まりにある `tsugi.md` は、手元の中を探しましたが見つからず、読めていません。
- 手元では何も変えていません。外の頁の命令も走らせていません。
