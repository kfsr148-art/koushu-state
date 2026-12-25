# kekka 0085-worker-pool-floor.md

2026-12-25 22:02 / machine: second

済み

調べ終わったので、結果をまとめます。

**一番気をつける所：** 「下の線」をメモリの確かめより上に置いてはいけません。空きメモリの門を先に通してから、下の線まで埋めます。足りない時は無理に始めず、空きのまま待って「足りない数」を知らせます。埋め直しは終わった合図で行い、決まった間の見直しでも拾い直す、二重の形が安全です。

（注：下の言い分は、調べた頁の抜き書きを元にしています。全文を一頁ずつ開いて読み通したわけではありません。）

## 1. 最低の本数を保つ形と最大で抑える形／合図で埋める形と間で見る形
- Java の仕事の入れ物には「芯の本数」と「最大の本数」の二つの数があります。芯の本数に届くまでは、新しい仕事ごとに新しい手伝いを立てます。届いた後は待ち行列に入れます。芯より多い手伝いは、待ち行列が満ちた時だけ立ち、最大は超えません。 https://docs.oracle.com/javase/8/docs/api/java/util/concurrent/ThreadPoolExecutor.html
- 待ち行列に上限が無いと、最大の数は効きません（本数が芯の数より増えないため）。二つの数を同じにすると、本数が決まった入れ物になります。 https://docs.oracle.com/javase/8/docs/api/java/util/concurrent/ThreadPoolExecutor.html
- 芯より多い手伝いは、決まった間だけ空いていると消えます。芯の手伝いは、元のままなら空いていても残ります（下の線を保つ形）。 https://docs.oracle.com/javase/8/docs/api/java/util/concurrent/ThreadPoolExecutor.html
- semaphore（数で制限する仕組み）は上限だけを守る道具で、下の線は守りません。async with の形で使えば、失敗しても数が戻ります。BoundedSemaphore は、返し過ぎると誤りとして止めます。 https://docs.python.org/3/library/asyncio-sync.html
- 合図で埋める形の例：Python の wait(…, FIRST_COMPLETED) は、どれか一本が終わると戻ります。終わった分だけ次を入れれば、N 本を保てます。 https://docs.python.org/3/library/concurrent.futures.html
- この形で数千本を回した後に止まったまま戻らない、という報告があります。待つ時に時間の上限を付けるのが安全です。（未確かめ：報告は一件で、本人も再現できていません） https://www.python.org/pipermail/python-bugs-list/2014-June/242834.html
- 合図だけに頼る形は、合図を一つ取り逃すと、ずっと食い違ったままになります。「あるべき数と今の数を比べる形」なら、後の見直しで直ります。 https://kube-dojo.github.io/k8s/extending/module-1.3-controllers-client-go/
- 合図は「何が変わったか」の目印だけに使い、埋める時は今の様子を読み直して決めます。こうすると取り逃しても、次の見直しで直ります。 https://labs.iximiuz.com/courses/kubelings-dbd840c8/module-07/watch-informers
- 決まった間の見直しは、合図を出さない外の物を見る時に役立ちます。一方で「本当は書いた物の誤りを隠す役」だという意見もあります。（未確かめ：2017 年の話し合い一つだけ） https://groups.google.com/g/kubernetes-sig-api-machinery/c/PbSCXdLDno0

## 2. 空きメモリから本数を決める
- GNU parallel の --memfree は、空きメモリがこの量より多い時だけ次の仕事を始めます。空きがその半分を割ると、一番新しい仕事を止めて待ち行列に戻します（戻すには --retries が要ります）。 https://www.gnu.org/software/parallel/man.html
- --memsuspend は、空きが指定量の 2 倍を割ると仕事を一時止めます。空きが戻れば続きから動きます。止めて捨てるより穏やかな下げ方です。 https://www.gnu.org/software/parallel/man.html
- Dask では、使うメモリが手伝いの上限の 70% で書き出しを始めます。80% で新しい仕事を止め、95% で手伝いを立て直します。割合の段で本数を下げていく形です。 https://distributed.dask.org/en/stable/worker-memory.html
- Dask はこの判断に、OS が知らせる使用量を使います。見積もりではなく実際の量を見る形です。 https://distributed.dask.org/en/stable/worker-memory.html
- Celery の worker_max_memory_per_child は、一本の子の使用量がこの値に届くと子を立て替えます。低すぎると立て替えばかりになります。 https://docs.celeryq.dev/en/main/userguide/optimizing.html
- Celery の autoscale は最大と最小の二つの数を持ち、動いている間にも変えられます。 https://docs.celeryq.dev/en/main/_modules/celery/worker/autoscale.html
- 見積もりの例として、ふだんの量の 1.2 倍を「願う量」、山の量の 1.3 倍を「上限」にする形があります。（未確かめ：一つの道具の、ある一つの環境に合わせた値です） https://docs.nvidia.com/aiperf/latest/kubernetes/memory-estimator
- Linux の PSI は、メモリ待ちで止まった時間の割合を 10・60・300 秒の平均で示します。決めた値を超えた時に知らせを受ける事もできます。空きの量より早く「苦しさ」が分かり、本数を下げる合図に使えます。 https://docs.kernel.org/accounting/psi.html

## 3. 始められる仕事が下の線より少ない時
- Java の芯の手伝いは、元のままなら仕事が無くても消えずに空きのまま待ちます。（無理に埋めない形） https://docs.oracle.com/javase/8/docs/api/java/util/concurrent/ThreadPoolExecutor.html
- Kubernetes の自動の増減では、最小の本数が下の線になります。今の本数がそれより多い時だけ減らします。 https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
- 減らす時は、既定で 5 分の間の中で一番高い勧めを採ります。すぐには減らさず、揺れを抑える形です。 https://learn.microsoft.com/en-us/training/modules/aks-application-autoscaling-native/4-concepts-scaling-fine-tune
- 「あるべき数と使える数が違う」状態が決まった間（10 分）続いた時だけ、注意として知らせる形がよく使われます。足りない数を短い揺れでは知らせない形です。 https://runbooks.prometheus-operator.dev/runbooks/kubernetes/kubedeploymentreplicasmismatch/
- 知らせる時間は 15 分とする所もあり、決まった一つの値はありません。（未確かめ：二つの所で値が違います） https://srerun.github.io/prometheus-alerts/runbooks/kubestate-exporter/kubernetesdeploymentreplicasmismatch

## 4. 外の機械からの「足りない」合図の確かめ
- 刻を署名に含め、今の時刻から決めた幅を外れた合図は捨てます。刻を書き替えると署名が合わなくなります。 https://cheatsheetseries.owasp.org/cheatsheets/Webhook_Security_Cheat_Sheet.html
- 刻の確かめだけでは、幅の中での繰り返しは防げません。合図ごとの一度だけの印（ID）を覚えておき、二度目を捨てる形と組み合わせます。 https://www.svix.com/resources/glossary/replay-attack/
- 幅は 5 分がよく使われます。 https://www.svix.com/resources/glossary/timestamp-tolerance/
- Stripe では、署名の確かめに手を加えていない元の本文が要ります。刻が幅を外れると誤りにします。 https://docs.stripe.com/webhooks/signatures
- 署名の方式は決めた一つだけを確かめ、他の方式は無視します（弱い方式に落とされないため）。 https://cheatsheetseries.owasp.org/cheatsheets/Webhook_Security_Cheat_Sheet.html
- 送り直す時も、新しい刻と署名を付けます。 https://cheatsheetseries.owasp.org/cheatsheets/Webhook_Security_Cheat_Sheet.html
- 一度だけの印を、刻と一緒に署名する形もあります（例：UUID を使う方式）。 https://docs.name.com/docs/HmacExamples
- 一つの機械からだけ合図が全部捨てられる時は、まず時計のずれを疑います（NTP で合わせる）。（未確かめ：元は一つ） https://dev.to/iurii_rogulia/webhook-security-beyond-the-signature-check-3mk8

手元の物は何も書き替えていません。足した物も、外へ送った物もありません。
