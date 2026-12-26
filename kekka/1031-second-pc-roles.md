# kekka 1031-second-pc-roles.md

2026-12-27 00:54 / machine: second

済み

# 1031 二台のうち、どちらに仕事を回すかの決め方（網で調べた結果）

**二台なら、速い方の重みを大きくした「重み付きの順番回し」に、落ちた台を外す点検を足す形が一番簡単です。**

（手元に tsugi.md が見つからなかったので、守る事は頼み書きの決まりに沿いました。手元の物は何も変えていません。外の頁の命令も走らせていません。人の名、機械の名、鍵は書いていません。）

---

## 1. 速さが少し違う二台に仕事を振る簡単な形三つと、その弱い所

**答え**
- **形A：重み付きの順番回し（weighted round robin）**
  - 速い方に重み 3、遅い方に重み 2 のように、決めた割合で交互に渡します。いちばん簡単で、決まった割合で回るので読みやすい形です。
  - 弱い所：重みは決め打ちです。仕事の重さが大きくばらつくと、重みの大きい方が分を超えて抱えることがあります。今の混み具合も見ていません。
- **形B：手の空いている方へ（least connections / 重み付き least connections）**
  - 今かかえている仕事が少ない方へ渡します。
  - 重みなしの弱い所：台ごとの力の差を見ないので、遅い方が先にあふれることがあります。
  - 重みありの弱い所：戻ってきた台は「抱えている数が 0」に見えるので、そこへ一度に全部が流れ込みます。また、「つながっているが何もしていない」仕事も数に入るので、数が実際の重さを表さないことがあります。
- **形C：返事の速さで選ぶ（least time）、または二つを引いて比べる（P2C）**
  - 返事の速い方を選びます。速さの違いに自動で合わせてくれます。
  - 弱い所：混んでくると、速い方に寄りすぎて偏ることがあります。P2C は台が多いとき向けの形で、二台だと毎回両方を比べるので、形B とほぼ同じになります（ここは私の見立てです）。

**元の URL**
- https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/5/html/virtual_server_administration/s1-lvs-scheduling-VSA （形A の弱い所、形B の流れ込み）
- https://community.f5.com/t/it-rsquo-s-2am-do-you-know-what-algorithm-your-load-balancer-is-using/67829 （形B で遅い方があふれる例、形C の偏り）
- https://docs.oracle.com/en-us/iaas/private-cloud-appliance/cmn/lbaas/load-balancing-policies.htm （数が重さを表さない点）
- https://traefik.io/blog/choose-the-right-load-balancing-strategy （形C、P2C）

## 2. 空いている方へ寄せる時の、行ったり来たりの防ぎ方

**答え**
- **起きる理由**：混み具合の知らせが古いと、「空いて見える台」に皆が一度に寄ります。するとその台があふれ、次の知らせでまた逆へ寄ります。これを繰り返します（群れの動き）。
- **防ぎ方1：「一番空いている所」へ全部を寄せない**
  - 知らせが古い時は、いちばん短い列を選ぶ形がひどく崩れます。ランダムに二つ引いて短い方を選ぶ形は崩れにくいです。知らせが古いほど、比べる数は少ない方が良いとされます。
  - 二台に当てはめると、「重みで決めた割合は守ったまま、混み具合で少しだけずらす」くらいに抑えるのが安全です（ここは私の見立てです）。
- **防ぎ方2：上げと下げに違う関門をつける（ヒステリシス）**
  - HAProxy の点検では、「何回続けて失敗したら外す（fall、初期は 3）」と「何回続けて成功したら戻す（rise、初期は 2）」を別々に決めます。点検の間隔（inter）も合わせて調整し、見つける速さとバタつきの釣り合いを取ります。
  - rise が fall より小さいと、外すより戻す方が早くなります。バタつく時は rise を大きくします。
- **防ぎ方3：断られた側が自分で送る量を絞る**
  - 送る側が、最近（約二分）に断られた数を見て、自分の送る量を下げる形です（adaptive throttling）。

**元の URL**
- https://brooker.co.za/blog/2012/01/17/two-random/
- https://www.cs.utexas.edu/ftp/techreports/tr98-20.pdf
- https://www.eecs.harvard.edu/~michaelm/NEWWORK/postscripts/oldinfo-jver-submit.pdf
- https://www.haproxy.com/documentation/haproxy-configuration-tutorials/reliability/health-checks/
- https://www.mail-archive.com/haproxy@formilux.org/msg42016.html （rise と fall の向きの違い）
- https://sre.google/sre-book/handling-overload/ （防ぎ方3。これは元が一つだけなので**未確かめ**）

## 3. 片方が落ちた時に、もう片方だけで続ける形

**答え**
- **形1：受け身の点検で外す**
  - nginx では、`fail_timeout`（初期 10 秒）の間に `max_fails`（初期 1 回）だけ失敗したら、その台を「使えない」とします。
  - `fail_timeout` が過ぎると一件だけ試しに送り、それが通れば戻します。
  - 全部の台が使えなくなった時は、「使えない」の印が消えます。
- **形2：予備の台（backup）**
  - 普段は片方だけを使い、主の台が使えない時だけ予備へ回します。
  - 予備の動きをくわしく書いた元は今回見つかりませんでした。設定例があるだけなので**未確かめ**です。
- **注意1：残った一台に全部が載る**
  - 一か所があふれると、残りへ回された分で全体があふれる連鎖が起きることがあります。
  - そのため、残った一台では「軽い答えに落とす」「入りきらない分は断る」を用意しておきます。
- **注意2：二台では「外せる割合」の決まりに引っかかりやすい**
  - Envoy の外れ値検出には「外してよいのは全体の何 % まで（初期 10%）」という上限があります。
  - 二台の 10% は一台に満たないので、「最低一台は外す」設定（always_eject_one_host）がないと外れない、という読みになります。ここは私の読みなので**未確かめ**です。

**元の URL**
- https://docs.nginx.com/nginx/admin-guide/load-balancer/http-health-check/
- https://mailman.nginx.org/pipermail/nginx/2016-February/049755.html
- https://sre.google/sre-book/addressing-cascading-failures/
- https://sre.google/sre-book/service-best-practices/
- https://www.envoyproxy.io/docs/envoy/latest/api-v3/config/cluster/v3/outlier_detection.proto

## 4. 戻ってきた台へ、仕事を少しずつ戻す例

**答え**
- **例1：nginx（NGINX Plus）の `slow_start=30s`**
  - 戻った台の重みを、決めた時間をかけて 0 から元の値まで上げます。初期は 0 で、この働きは切れています。
  - `hash` の振り方とは一緒に使えません。台が一台だけの時は効きません。
  - 無料版の nginx にあるかどうかは、元どうしで食い違っていて**未確かめ**です。
- **例2：HAProxy の `slowstart`（ミリ秒で指定）**
  - 重みを 1 から元の重みまで、まっすぐ上げます。点検のたびに上げ直すので、点検の間隔（inter）を slowstart の時間より短くして、段を何回か踏ませます。
  - 起動した時には効かず、一度落ちたと見られた台にだけ効きます。
  - 「長く落ちていた台では、ならし運転が飛ばされる」という不具合の報告があり、直しも出ています。
- **例3：Envoy の slow start mode**
  - 決めた時間（window）の間、重みに時間の係数を掛けて上げます。aggression で、上がる速さの曲がり方を変えられます。
  - 新しい版には、重みの下限（初期 10%）があります。
  - 使えるのは順番回し（Round Robin）と Least Request です。仕事の少ない時は、急に重みが跳ねることがあるので勧めない、と書かれています。
- **二台に当てはめた見立て**：こうしないと、1 で書いた「戻った台は抱えている数が 0 に見えて流れ込む」が起きます。戻った台の重みを数十秒かけて上げる形なら、それを防げます。

**元の URL**
- https://docs.nginx.com/nginx/admin-guide/load-balancer/http-load-balancer/
- https://www.getpagespeed.com/server-setup/nginx/nginx-slow-start
- https://git01.mediatek.com/plugins/gitiles/haproxy/+/9909fc13f1e1c7c443068070b48dc703c6aa61ff
- https://go.mail-archive.com/haproxy@formilux.org/msg44809.html
- https://www.envoyproxy.io/docs/envoy/latest/intro/arch_overview/upstream/load_balancing/slow_start
- https://projectcontour.io/docs/1.28/config/slow-start/

---

**まとめ**：二台なら、速さの比で重みを決めた順番回しが土台です。落ちた台は「続けて何回失敗したら外す／続けて何回成功したら戻す」で扱います。戻った台は、重みを数十秒かけて上げてから元の割合に戻します。これで 1 から 4 の弱い所をおおよそ避けられます。混み具合で振り先を大きく変える形は、二台では行ったり来たりの元になりやすいので、使うとしても小さくずらす程度に留めます。
