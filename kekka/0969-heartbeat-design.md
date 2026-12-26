# kekka 0969-heartbeat-design.md

2026-12-26 19:51 / machine: second

済み

印に書く物を四つ：**①最後に仕事が進んだ刻（単調な時計の値）　②仕事の数え（済んだ件数・今の仕事の番号）　③待ちの数と、一番古い待ちの年齢　④印を書いた刻（壁の時計と、眠りを数える単調な時計の二つ）**

（守る事の tsugi.md はこの機械の手元に見当たらなかったので、頼みの文にある決まりに従った。手元の物は何も変えていない。足し物の書類も出していない。）

---

## 1. 印が出ているのに仕事が進んでいない見逃しの例と防ぎ方

**答え**
- **例A（Kafka の受け手）**：Kafka 1.0 から、生きている印を別の糸（スレッド）が出すようになった。このため、本の糸が固まっていても印は出続ける。Kafka はこれを二つの時間切れに分けて防いでいる。
  - `session.timeout.ms`：印が途切れた＝死んでいる、を見る。
  - `max.poll.interval.ms`：次の受け取り（poll）までが長すぎる＝固まっている、を見る。超えたら群れから外す。
- **例B（ありがちな形）**：印は新しいのに、待ちに残った古い仕事がどんどん古くなる。この形は「生きているが詰まっている」の見分けとして紹介されている。
- **例C（Kubernetes）**：Kubernetes の文書と Kubernetes Patterns の本は、どちらも同じ点を挙げている。行き詰まり（デッドロック）になったアプリでも、続きを見るだけの見張りでは健やかに見えてしまう。
- **防ぎ方**：「生きているか」の印とは別に、「最後に仕事が一つ済んだ刻」を印に書く。見張りは、その刻が古すぎたら止まったとみなす。仕事の糸だけがその刻を書き換えるようにすると、見張りが仕事の糸の進みまで確かめられる。また、立ち上げ直す前に「何で止まっていたか」を記録に残す（立ち上げ直すと手がかりが消えるため）。

**元**
- https://cwiki.apache.org/confluence/display/KAFKA/KIP-62:+Allow+consumer+to+send+heartbeats+from+a+background+thread
- https://issues-test.apache.org/jira/browse/KAFKA-15818
- https://docs.conduktor.io/learn/advanced/consumers/consumer-important-settings
- https://dev.to/robertpaschal/liveness-lies-a-heartbeat-is-not-progress-2hf0
- https://oneuptime.com/blog/post/2026-02-09-liveness-probes-detect-deadlocks/view
- https://kubernetes.io/docs/concepts/workloads/pods/probes/
- https://oreilly.com/library/view/kubernetes-patterns-2nd/9781098131678/ch04.html

## 2. 三つの手がかりのうち、固まりの見分けに効いた物

**答え**
- **最後に仕事が進んだ刻：一番効く。** Kafka（受け取りの間隔）も Temporal（印に進みを載せる）も、これを中心にしている。Temporal は、印の時間切れは仕事全体の時間切れより早く固まりを見つける、と書いている。また印に「どこまで進んだか」を載せられ、やり直しのときはそこから続けられる。
- **待ちの数・一番古い待ちの年齢：二番目に効く。** 待ちが増え続ける、または一つの仕事が長すぎる、のどちらかで詰まりと見分けられる。暇で待ちがないときを固まりと間違えないためにも要る。
- **使った計算の量（CPU 時間）：単独では弱い。** 外を待って CPU を使わないのは正しい暮らしでもある。逆に、忙しい仕事は何時間も CPU を使い続けることがある。効くのは「CPU が伸びない ＋ 待ちが増える ＋ 知っている待ちの状態ではない」と組み合わせたときだけ。
- **まとめ**：止まったと判断する目印は「進んだ刻が古い」。待ちの数でそれを確かめる。CPU は補いにだけ使う。

**元**
- https://docs.temporal.io/encyclopedia/detecting-activity-failures
- https://docs.temporal.io/design-patterns/long-running-activity
- https://community.hpe.com/t5/operating-system-linux/how-to-identify-a-hang-process-in-linux/m-p/4215304
- https://dev.to/robertpaschal/liveness-lies-a-heartbeat-is-not-progress-2hf0
- CPU だけでは弱い、という点の元は HPE の掲示板の一つだけ。**未確かめ**

## 3. 印を出す役と、仕事をする役を分ける形の良し悪し

**答え**
- **良い所**
  - 一つの仕事が長くかかっても、印が途切れて「死んだ」と間違われない。Kafka が分けたのはこのため。
  - 「死んだ」と「固まった」を別々の時間切れで見分けられる。
- **悪い所**
  - 仕事の役が固まっていても印は出続けるので、固まりが隠れる。
  - だから分けるなら、印の役が仕事の役の「最後に進んだ刻」を読み、古すぎたら印を止めるか、自分から外れる仕組みが要る。Kafka の印の役は、受け取りの間隔が時間切れになっていないかを確かめ、超えたら群れを出る。
- **分けない形**：systemd の見張り（`WatchdogSec`）では、本の繰り返しの中から `WATCHDOG=1` を送る形が使われている。見張りの時間の半分ごとに送るのが勧め。中の仕事が詰まれば印も止まり、立ち上げ直しにつながる。ただし、長い仕事の間にも印を打てるよう、仕事を細かく区切る必要がある。
- **勧め**：分けてよい。ただし印の中身は、仕事の役が書いた「進んだ刻・数え」の写しにする。印の役が自分で刻を作らないこと。

**元**
- https://cwiki.apache.org/confluence/display/KAFKA/KIP-62:+Allow+consumer+to+send+heartbeats+from+a+background+thread
- https://issues-test.apache.org/jira/browse/KAFKA-15818
- https://man7.org/linux/man-pages/man3/sd_watchdog_enabled.3.html
- https://www.kubernetes.io/docs/reference/node/systemd-watchdog/
- 繰り返しの中で印を打つ実例は、docs.rs の fsmon の一つだけ。**未確かめ**（https://docs.rs/crate/fsmon/0.4.9/source/src/watchdog.rs）

## 4. 時計のずれと、眠りから覚めた後の間違いの避け方

**答え**
- **経った時間は単調な時計で測る。** 壁の時計（日付と時刻）は、時刻合わせで前後に飛ぶので使わない。壁の時計は人が読むための飾りとして、印に一緒に書くだけにする。
- **眠りを数えるかどうかを、時計を選んで決める。**
  - Linux：`CLOCK_MONOTONIC` は眠りの間止まる。`CLOCK_BOOTTIME` は眠りの間も進む。
  - Windows：`QueryUnbiasedInterruptTime` は眠り・休止の間を数えない。`GetTickCount64` は数える。
- **覚めた後の間違い**
  - 眠りを数えない時計：覚めた直後は「まだ時間切れでない」と見え、止まった相手をしばらく生きていると間違える。
  - 眠りを数える時計：覚めた瞬間に一斉に時間切れになり、ただ起き遅れただけの物を「死んだ」と間違える。
  - Linux 4.17 で二つの時計を一つにしようとしたところ、覚めた後に見張りが次々に時間切れを起こした。そのため変更は取り消された。
- **避け方（ここは元を組み合わせた私の判断）**
  1. 印に「眠りを数えない刻」と「眠りを数える刻」を両方書く。
  2. 二つの差が急に開いたら「今、眠りから覚めた」と分かる。そのときは一回分の猶予を置き、仕事が進むかを確かめ直してから判断する。
  3. 違う機械どうしで刻を比べない。見張りは「前に読んだ印から、数えがいくつ進んだか」を、自分の時計で測る。

**元**
- https://golang.org/issue/24595
- https://lwn.net/Articles/434239/
- https://lore.kernel.org/lkml/20180425065015.GA6222@amd/T/
- https://lkml.iu.edu/hypermail/linux/kernel/1804.3/00355.html
- https://github.com/axboe/liburing/issues/369
- https://learn.microsoft.com/windows/win32/sysinfo/interrupt-time
- https://learn.microsoft.com/windows/win32/api/realtimeapiset/nf-realtimeapiset-queryunbiasedinterrupttime
- 眠りと覚めの扱いの考え方は複数の元で同じ。避け方の1〜3は元を組み合わせた私の判断で、どれかの元に一字一句そのまま書かれてはいない。

---

**確かめの範囲**：上の元は網で探した結果の抜き書きで読んだ。頁を一つずつ全部は開いていない。外の頁の命令は走らせていない。
