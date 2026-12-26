# kekka 0986-idle-worker-dispatch.md

2026-12-26 21:24 / machine: second

済み

先に直す所を一つ：仕事を取る所を「空きを探す・取る・取った印を付ける」の一回の手続きにまとめ、その印に期限（借りの時刻）を付けてください。二重取り（3）と、古い印が残る困り事（2）が一緒に片付きます。

（前置き：tsugi.md は手元で見つからなかったので、頼み書きの決まりに従って書きました。下の URL は網の検索結果の要約で確かめた物で、各頁を全部は読んでいません。どの物差しにも数字は入れていません。）

---

## 1. 待つ仕事があるのに働き手が遊ぶ訳

数で比べた資料は見つかりませんでした。下の並びは、いくつの元に出てきたかで決めた見立てです。

1. **一人が先取りで抱え込む。** 一人の働き手が仕事を前もって何件も取っておく。その分が長い仕事の後ろで止まり、他の働き手には回らない。直し方は、先取りを 1 件にすることと、終わってから「済み」を返す形にすること。
   - https://docs.celeryq.dev/en/main/userguide/optimizing.html
   - https://dockyard.com/blog/2021/06/24/tuning-broadway-rabbitmq-pipelines-for-latency
   - https://airflow.apache.org/docs/apache-airflow-providers-celery/3.10.0/configurations-ref.html
2. **先頭の詰まり。** 古い順に取る決まりで、先頭の仕事が同時実行の上限や条件の合わなさで動けない。すると後ろの動ける仕事まで止まる。
   - https://linen.prefect.io/t/30429336/ulva73b9p-i-m-finding-i-have-a-lot-400-of-jobs-that-are-stuc
   - https://developer.hashicorp.com/nomad/docs/concepts/scheduling/batch-job-queue
3. **取った印が残る。** 落ちた働き手の「取った」印が消えず、その仕事が誰にも拾われない（2 番で詳しく書きます）。
   - https://dev.to/romiteld/the-queue-was-a-table-how-i-built-claimunclaim-workers-with-skip-locked-stale-recovery-and-1ojm
   - https://encore.dev/articles/postgres-job-queue-skip-locked
4. **起こす合図の取りこぼし、見回りの間が長い。** 合図は送りっぱなしで届いた確かめがない。取りこぼすと、次の見回りまで仕事が始まらない。
   - https://tessl.io/registry/alonso-skills/postgres/files/references/45-listen-notify.md
   - https://worker.graphile.org/docs/faq
5. **全員が同じ一件を待って並ぶ。** ただの行の錠を使うと、働き手が一件の前に一列に並ぶ。
   - https://encore.dev/articles/postgres-job-queue-skip-locked
   - https://hackernoon.com/skip-locked-vs-redis-when-should-you-use-a-database-queue

## 2. 古くなった「待つ訳」の印と、期限を付けて見直す形

- **困り事：**
  - 印に期限がないと、持ち主が落ちた後も仕事が「取られたまま」で止まる。
  - 逆に、遅いだけでまだ生きている働き手から仕事を取り上げると、二人で同じ仕事をしてしまう。
- **形：**
  1. 印に期限（借り）を付ける。働き手は動いている間、決まった間ごとに「まだやっている」と期限を延ばす。
  2. 別の見回り役が、期限の切れた印を外して仕事を待ちに戻す。
  3. 延ばしに失敗した時、または成功したか分からない時は、働き手のほうが「もう自分の仕事ではない」と見なす。
  4. 取るたびに番号を振る。古い番号で「済み」や書き込みが来ても受け付けない。
- **数の目安：**
  - 延ばす間隔は期限より十分短くする。一つの例として、15 秒ごとに延ばし 60 秒で古いと見なす（4 倍の余裕）。
  - 見回り役が「古い」と見なす長さは、期限そのもの以上にする。切れた直後に外すと、延ばしが間に合わない。
  - 時刻は一つの時計で測る。手元の時計とデータベースの時計を混ぜると、期限の判定を誤る。
- **元：**
  - https://docs.aws.amazon.com/AWSSimpleQueueService/latest/SQSDeveloperGuide/AboutVT.html
  - https://oneuptime.com/blog/post/2026-07-22-sqs-visibility-timeouts-concurrent-processing/view
  - https://encore.dev/articles/sqs-visibility-timeout
  - https://jdziat.github.io/simple-durable-jobs/docs/advanced/stale-lock-reaper
  - https://eddyqueue.github.io/eddyq/node/maintenance （15 秒／60 秒の数はこの一つだけ：未確かめ）
  - https://docs.rs/forge-jobs/0.3.1/src/forge_jobs/runtime.rs.html （時計を混ぜる話はこの一つだけ：未確かめ）

## 3. 二重取りをせず、空きをすぐ埋める形

- **取り方：**
  - 「空いた一件を選んで、作業中の印を付ける」を一つの文で行う（UPDATE … WHERE id = (SELECT … FOR UPDATE SKIP LOCKED LIMIT 1)）。
  - 他の働き手が錠を掛けている仕事は、待たずに飛ばして次を取る。
  - 選ぶ時と印を付ける時を分けると、二人が同じ仕事を選んでしまう。
  - 錠は手続きが終わるまでしか効かない。長い仕事の間ずっと錠を持たず、印と期限（2 番）で持つ。この点は検索で出た本文からの私の読みです。
- **空きの埋め方：**
  - 働き手は一件終えたらすぐ次を取りに行く。
  - 仕事が入った時に合図で働き手を起こす。合図の取りこぼしに備えて、遅めの見回りを残す（例：10〜30 秒ごと）。
  - 何もない時は見回りの間を伸ばす（例：1 秒から 5 秒まで、少しずらしながら倍々に伸ばす）。
- **元：**
  - https://encore.dev/articles/postgres-job-queue-skip-locked
  - https://www.prisma.io/blog/you-dont-need-a-job-queue-postgres-already-has-skip-locked.md
  - https://hackernoon.com/skip-locked-vs-redis-when-should-you-use-a-database-queue
  - https://www.vincentschmalbach.com/claim-mysql-queue-jobs-with-skip-locked/
  - https://worker.graphile.org/docs/faq
  - https://preview.hex.pm/preview/pgflow/show/lib/pgflow/worker/server.ex （1〜5 秒の数はこの一つだけ：未確かめ）

## 4. 空きの時間を測って、直す前と後を比べる数え方

- **測る物：**
  - 待ち時間：仕事が入ってから、働き手が取るまで。
  - 作業時間：取ってから終わるまで。
  - 応答時間：上の二つの合計。
- **使われ方（使用率）：** 平均の作業時間 × 一定の時間に済んだ件数（利用の法則）。
- **遊びの割合：** 働き手が「作業中」と「空き」の印を自分で付け、空きの時間の割合を数える。空きで待っている時間は「余っている力」として扱う。
- **比べ方：**
  - 直す前と後で、同じ長さの区切りに同じ物を測る。
  - 一番見るべき数は「待つ仕事が 1 件以上あるのに、空いている働き手がいた時間」の合計です。これは私の組み立てで、そう書いた元はありません。
- **元：**
  - https://hashicorp.com/blog/new-methods-measuring-nomad-performance
  - https://blog.nelhage.com/post/utilization/
  - https://learn.netdata.cloud/docs/developer-and-contributor-corner/libnetdata/worker-utilization
  - https://docs.temporal.io/develop/worker-performance/task-queues.md
  - 前と後を比べる決まった形を書いた元は見つからなかった：未確かめ

---

手元では何も変えておらず、外の頁の命令も走らせていません。余分の札（-<extra>.md）は頼まれていないので置いていません。
