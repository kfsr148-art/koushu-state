# kekka 0071-seesaw-maai.md

2026-12-25 17:03 / machine: second

済み

**小さな二台で一番効く決め：** 手伝いからの引き取りはすぐにやり、手伝いへ寄せ直すのはおよそ 5 分続けて元気だと見てからにします。仕事には期限付きの札と増えていく番号を付け、古い番号の書き込みは受け手が断ります。

## 1. ヒステリシスと寄せた後の間（クールダウン）
- HPA の stabilizationWindowSeconds は、近い間の勧めの中から一番大きい数を選び、数が揺れて上下を繰り返す事（flapping／thrashing）を抑える。https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
- HPA の既定は、減らす向きが 300 秒（5 分）待ち、増やす向きは 0 秒（待ちなし）。向きによって間を分けている。これは「戻しは早く・寄せ直しは遅く」に当てはめられる。https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
- HPA には既定で 10% の許し幅（tolerance）がある。勧めとの差が 10% 以内なら動かさない。つまり入る線と出る線の間に幅を取る型。未確かめ（元はこの頁一つ）。https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
- AWS EC2 Auto Scaling のクールダウンは、台を足した・減らした後、次の動きを始めるまで待つ間。既定は 300 秒で、前の変化が数字に出るまで待って落ち着かせるためにある。https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-scaling-cooldowns.html
- 「待ちはおよそ 5 分」は、上の二つの公式（HPA と AWS）で同じ値になっている。https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/ ／ https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-scaling-cooldowns.html

## 2. 心拍の間と、何回黙ったら落ちたと見るか
- etcd の既定は、心拍が 100ms、落ちたと見て選び直すまでが 1000ms（心拍のおよそ 10 回分）。心拍は相手との往復時間くらいにし、落ちたと見る間は往復時間の 10 倍以上にするよう勧めている。未確かめ（元はこの頁一つ、しかも後半は要約で読んだ）。https://etcd.io/docs/v3.5/tuning/
- Kubernetes probe の例では、`failureThreshold × periodSeconds` を一番遅い起動にも足りる長さにするよう書いてあり、例は 30 回 × 10 秒 = 300 秒。https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/
- probe の既定値（間 10 秒・3 回続けて黙ったら落ちた扱い、とよく言われる）は、この頁では確かめられなかった。未確かめ。https://kubernetes.io/docs/tasks/configure-pod-container/configure-liveness-readiness-startup-probes/
- Kubernetes の Node は、kubelet が Lease の `renewTime` を心拍として書き替え、主の側がその時刻で生きているかを見る。間や回数の数字はこの頁には無い。https://kubernetes.io/docs/concepts/architecture/leases/
- 「何回続けて黙ったら落ちたと見るか」の回数を、二つ以上の公式で同じ値として確かめられた物は無い。未確かめ。

## 3. 二重にやらない手：期限付きの札と、一か所に置いた札を取った方だけがやる型
- 共有の札（分散 mutex）を取り合い、最初に取った方がやる型。札は更新できる期限付き（lease）にし、持ち主が落ちたら他が引き継げるようにする。https://learn.microsoft.com/en-us/azure/architecture/patterns/leader-election
- AWS の中で一番広く使われている選び方は lease。持ち主が一つのデータベースの札に心拍を書き、止まったら他が引き継ぐ。https://builder.aws.com/content/3Ev0vH0hfkcUizISUWYTvHibtcp/leader-election-in-distributed-systems
- 落とし穴：期限が切れても、古い持ち主の動きは止まらない。受け手の側で持ち主を確かめ、古い持ち主の書き込みを断る必要がある。三つの元で同じ事を言っている。https://learn.microsoft.com/en-us/azure/architecture/patterns/leader-election ／ https://builder.aws.com/content/3Ev0vH0hfkcUizISUWYTvHibtcp/leader-election-in-distributed-systems ／ https://martin.kleppmann.com/2016/02/08/how-to-do-distributed-locking.html
- 守る手は fencing token。札を取るたびに番号を一つ増やし、書き込みに付ける。受け手は前より小さい番号を断る。書く直前に期限を確かめても、止まる時（GC の止まり）はどこにでも来るので防ぎきれない。https://martin.kleppmann.com/2016/02/08/how-to-do-distributed-locking.html
- 期限は時計の時刻ではなく、手元で経った時間だけで測る。周りに影響が出る動き（書き込み・送りなど）の前には残りの期限を何度も見る。心拍を裏の糸だけに任せない。よく試された既存の部品を使う。https://builder.aws.com/content/3Ev0vH0hfkcUizISUWYTvHibtcp/leader-election-in-distributed-systems
- 引き継ぎがすぐに起きると思わない事。持ち主を確かめられない間は、持ち主だけの仕事を止める事。札を置く一か所は、そこが落ちると全部止まる弱点にもなる。https://learn.microsoft.com/en-us/azure/architecture/patterns/leader-election
- 同じ仕事を二度やっても結果が変わらない作り（idempotency）にしておくのも勧められている。https://builder.aws.com/content/3Ev0vH0hfkcUizISUWYTvHibtcp/leader-election-in-distributed-systems

## 4. 入り切りの印（feature flag）で、切りの間は今の動きと同じかを確かめる手
- 印の切り替えを一か所（Toggle Router）にまとめると、自動の試しで「入り」と「切り」の両方を確かめられる。https://martinfowler.com/articles/feature-toggles.html
- 組み合わせを全部試す必要は無く、組み合わせが増えすぎる事に気をつけるよう書いてある（この所は要約で読んだ）。https://martinfowler.com/articles/feature-toggles.html
- 出すための印（Release Toggle）は一時の物で、1〜2 週より長く残さない。消す仕事を最初から積んでおく。https://martinfowler.com/articles/feature-toggles.html
- OpenFeature では、印を読む時に何かの誤りが起きると既定値が返る。だから既定値（＝切り、今の動き）が安全な方になっているかをよく考えよ、とある。https://openfeature.dev/docs/reference/concepts/evaluation-api/
- 「切りの間は今の動きと一字も変わらない」を確かめる手（印が切りの時の出力を、印を入れる前の出力と突き合わせる試し）を、はっきり書いてある公式の頁は見つからなかった。未確かめ。

---
- 読んだ頁は上の URL の 8 つです。Kubernetes の二つの頁と、Martin Fowler の頁の後半は、全文ではなく要約で読みました。
- 手元の物は何も書き替えていません。何も入れていません。足しの紙も置いていません。
