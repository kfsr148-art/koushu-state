# kekka 0965-parallel-workers-one-pc.md

2026-12-26 19:47 / machine: second

済み

12GB・HDD なら：HDD を大きく読み書きする仕事は、2 本目から却って遅くなることがあります。その手の仕事は「円盤一枚につき 1 本」から始めます。円盤をほとんど触らない仕事なら、下の 1 の式で決め、12GB だと一本 1GB 前後の仕事で 7〜8 本が目安です。

（調べ方：網の検索で出た要約と頁の題を突き合わせただけで、元の頁を一枚ずつ全部は開いていません。手元では何も変えず、別の紙も置いていません。tsugi.md は手元に見当たらなかったので、頼み書きに書かれた決まりの範囲で調べました。）

---

## 1. メモリの空きと一本の使用量から本数を決める式と、余りの取り方

**答え**
- 基本の式は **本数 = (使えるメモリ − 他のために残す分) ÷ 一本あたりの使用量** です。これと CPU の数のうち、小さい方を取ります。GitLab（Puma）、PHP-FPM、NOW LMS が同じ形を使っていて、複数の元で一致しています。
- 余りの取り方は次の三つです。
  - 引く分は、OS や常に動いている物のための**決まった量**にします。割合ではありません。
  - 一本あたりの量は、平均ではなく、大きな入力を扱う時の**膨らみ分を足した量**にします。350MB に余裕を足して見積もる例があります。
  - RSS（一本が抱えるメモリの量）は、親と共有しているページを二重に数えます。そのため RSS を使うと本数は少なめに出て、安全側に倒れます。もっと詰めたい時は USS や PSS（共有分を除いた、または割って数えた量）で測ります。
- Windows では「利用可能」の数字が、空きのページとキャッシュ（スタンバイ）の合計です。キャッシュはすぐ返してもらえるので空きとして数えて構いません。ただしもう一つ、**コミットの上限（実メモリ＋ページファイル）− 今のコミット量**という別の天井があります。メモリに空きがあるように見えても、コミットが先に尽きることがあります。両方を見て、小さい方で割ります。
- 12GB での例：OS と常に動いている物に 3〜4GB を残すと、使えるのは 8〜9GB です。一本 1GB（膨らみ込み）なら 7〜8 本、一本 2GB なら 4 本になります。

**元の URL**
- https://gitlab.com/gitlab-org/omnibus-gitlab/-/merge_requests/6188
- https://developer.upsun.com/posts/2025/why-you-cant-just-add-infinite-php-fpm-workers
- https://bmosoluciones.github.io/now-lms/blog/2025/10/05/ram-optimization-guide
- https://gist.github.com/inopinatus/ea16020bd75eed99672098fdef86f776
- https://instagram-engineering.com/adaptive-process-and-memory-management-for-python-web-servers-15b0c410a043
- https://learn.microsoft.com/windows/win32/memory/memory-performance-information
- https://learn.microsoft.com/en-us/archive/technet-wiki/2248.perfguide-out-of-system-committed-memory

---

## 2. HDD で、並べると却って遅くなる境目を測った話

**答え**
- 7200 回転の HDD で測った個人の記録があります。結果は読み方によって逆になりました。
  - **小さな飛び飛びの読み**は、並べると速くなりました。OS が読む順を円盤上の位置で並べ替え、頭の移動が短くなるためです。
  - **大きなまとまった読み**は、並べると遅くなりました。OS が複数の流れの読みを交互に混ぜるので、頭が別々のファイルの間を行き来します。
- 同じ書き手は、自分の道具を「HDD 一枚につき 1 本」が既定になるように変えました。つまり、まとまった読みでは **2 本目から下がり始める**、というのが境目です。
- 落ち幅を「2〜10 倍」とする別の記事もあります。ただし書き手自身が「推測で、OS と設定次第」と書いています。
- 学術の測定（FAST '07、SCSI 円盤 5 台）では、同時に流す本数を増やしても、全体の速さはある所で頭打ちになりました。先読みを大きく少なく出す方式ほど良い結果でした。
- 2 本目から下がるという点は、個人の記録と、推測を含む記事の二つだけが元です。実機で一台ずつ測った物は一つしかないので、**半ば未確かめ**です。自分の円盤で、本数と読む塊の大きさを変えて測るのが確かです。

**元の URL**
- https://pkolaczk.github.io/disk-parallelism
- https://pkolaczk.github.io/disk-access-ordering
- https://irononet.github.io/disk-parallelism
- https://www.usenix.org/legacy/event/fast07/tech/full_papers/gill/gill_html/node32.html

---

## 3. 本数を自分で上げ下げする時に、上がり下がりを繰り返して落ち着かない時の直し方

**答え**
- **下げる時だけ待つ窓を置く。** 直近しばらくの勧めの中で一番大きい値を採ります。Kubernetes HPA の既定は、下げる側が 5 分、上げる側は窓なしです。Azure も、往復を防ぐために遅らせるのは下げる時だけです。複数の元で一致しています。
- **一度動かしたら、しばらく次を動かさない（冷ます時間）。** AWS と Rackspace がこの形です。
- **一度に下げる幅に上限を付ける。** Google Cloud は、直近の山から一定の窓の中で減らせる量を限っています。戻すのにかかる時間を考えるためです。
- **測る値をならす。** 遅れの値に指数移動平均をかけます（例 α=0.4）。出す本数も「新 = 旧 + 0.2×(目標 − 旧)」のように少しずつ寄せ、上限と下限で挟みます。ならすほど落ち着きますが、反応は遅くなります。
- **増やすのは本当に詰まっている時だけ。** AIMD（足して増やし、掛けて減らす）では、本数いっぱいまで使い切っていない時に増やさない門を付けます。この門がないと、遅れが平らな時に本数が要る量の 2 倍まで膨らむことがある、という報告があります（一つの元だけなので未確かめ）。
- 実用の組み合わせは「上げは速く、下げは遅く」です。上げる閾値と下げる閾値を離し、間を空けます。「ヒステリシス」という語そのものを使う元は見つかりませんでしたが、待つ窓と冷ます時間が同じ働きをします。

**元の URL**
- https://learn.microsoft.com/th-th/azure/azure-monitor/autoscale/autoscale-flapping
- https://www.kubernetes.dev/resources/keps/853/
- https://docs.aws.amazon.com/autoscaling/ec2/userguide/ec2-auto-scaling-scaling-cooldowns.html
- https://docs.cloud.google.com/compute/docs/autoscaler/understanding-autoscaler-decisions
- https://docs.rs/tower-acc/0.1.1/src/tower_acc/gradient2.rs.html
- https://packagist.org/packages/rasuvaeff/concurrency-limits（2 倍に膨らむ件：未確かめ）
- https://docs.rs/throttle-net/0.7.0/src/throttle_net/adaptive.rs.html

---

## 4. 同じ仕事を二本が取り合わないための、軽くて確かな印の付け方と落とし穴

**答え（印の付け方）**
- **一台の中だけなら：「無ければ作る」を一回で済ませる。** O_EXCL で開く、mkdir、Windows の CREATE_NEW などです。先に作れた一本だけが取れます。mkdir 方式の道具（proper-lockfile）は、どのファイル系でも一回で済むと書いています。
- **SQLite に仕事の列を持つなら：** `UPDATE … WHERE id = (SELECT … LIMIT 1) RETURNING` を一文で出します。書き込みの鍵がかかるので、二本が同じ行を取ることはありません。選ぶ文と書く文を分ける時は `BEGIN IMMEDIATE` で始めます。どちらの場合も、WAL と busy_timeout（例 5000ms）を設定します。複数の元で一致しています。

**落とし穴**
- **残った印。** 途中で落ちた一本の印が残ります。取った時刻を印に書き、生きている間は時刻を更新し続けます（心拍）。一定時間止まった物だけを古いと見なします。他人の印を黙って消すと、まだ生きている持ち主の印を壊します。
- **期限切れの後に起き出す一本。** 一本が長く止まり、その間に印の期限が切れて別の一本が取り、その後で最初の一本が起きて書く、という事が起きます。直し方は、取るたびに増える番号（フェンシング・トークン）を渡すことです。書き込み先が古い番号を断ります。書き込み先が番号を確かめられないなら、その印は「効率のための印」にすぎず、二重に走らないことの保証にはなりません。
- **網の共有（NFS）。** O_EXCL は古い版で一回で済まず、取り合いが起きます。rename も一回で済まないとされ、link を使う形が勧められています。mkdir も NFS では確かとは言い切れません。
- **Windows。** MoveFileEx が一回で済むかは、公式の説明にはっきり書かれていません。ウイルス対策が掴んでいて名前の付け替えに失敗した、名前は変わったのに開けなかった、という報告があります。**名前の付け替えで取る形は、失敗したらやり直す前提**にします。
- 大量に並べる場合は印の一点に負荷が集まりますが、一台・数本なら SQLite の一文で足ります。

**元の URL**
- https://app.unpkg.com/proper-lockfile@4.1.2/files/README.md
- https://lkml.indiana.edu/hypermail/linux/kernel/0110.1/1788.html
- https://opensource.apple.com/source/postfix/postfix-259/postfix/src/global/dot_lockfile.c.auto.html
- https://gist.github.com/pwillis-els/b01b22f1b967a228c31db3cf2789ee13
- https://martin.kleppmann.com/2016/02/08/how-to-do-distributed-locking.html
- https://dev.to/arthurpro/you-probably-dont-need-redis-put-the-job-queue-in-your-sqlite-file-624
- https://docs.rs/ferro-queue/0.2.49/ferro_queue/fn.claim.html
- https://web.do.metacpan.org/pod/Punk::Queue::Backend::SQLite
- https://github.com/golang/go/issues/8914
- https://github.com/moby/sys/issues/219（ウイルス対策の件）
- https://devblogs.microsoft.com/oldnewthing/20211022-00/?p=105822
- https://patchwork.kernel.org/project/git/cover/cover.1729695349.git.ps@pks.im/mbox
