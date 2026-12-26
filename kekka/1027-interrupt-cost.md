# kekka 1027-interrupt-cost.md

2026-12-27 00:52 / machine: second

済み

# 1027 割り込みで仕事が延びる量と、減らし方（網で調べた結果）

**同時に手を付ける数は「1つ」。待ちが出る仕事なら「2つまで」がよい（数で決めた研究はなく、どの調べもこの向きを指す）。**

注：手元にも同じ置き場にも tsugi.md は見つかりませんでした。そのため、紙に書かれた決まりだけを守って調べました。手元では何も変えていません。外の頁にある命令も走らせていません。

---

## 1. 途中で別の仕事に移ると、終わるまでの時間はどれだけ延びるか

**答え：** 「何倍になる」とまで言えるほどの延びは、測った研究では出ていません。延びは数割までです。その代わり、間違いと疲れが倍ほどに増えます。

- **仕事の途中で割り込まれた場合（2006年の実験、50人）：** 終わるまでの時間は、割り込みが仕事の区切りに来た時と比べて約3〜27%長くなりました。間違いは約2倍、いらいらは約31〜106%増え、不安は約2倍になりました。同じ割り込みでも、区切りに回せば害はずっと小さくなります。
  - 二つの元で確かめました。
  - https://interruptions.net/literature/Bailey-CHB06_1.pdf
  - https://cse.umn.edu/cs/news/we-interrupt-message
- **職場を見て回った調べ（2005年、24人）：** 割り込まれた仕事の約82%は、その日のうちに戻られていました。ただ、戻るまでに平均で約23分15秒かかっていました。この数は元によって違い、25分26秒と書く元もあります。
  - 数の細かい所は元同士で食い違うので、確かめ切れていません。
  - https://www.fastcompany.com/944128/worker-interrupted-cost-task-switching
  - https://news.gallup.com/businessjournal/23146/too-many-interruptions.aspx
  - https://scienceblog.com/23-minutes-return-focus-interruption/
- **約2.8秒だけの割り込み（2014年の実験）：** 手順の間違いが2倍になりました。報道では、約4.5秒の割り込みで間違いが3倍になったとも書かれています。この3倍の数は論文の要旨では確かめられていません。
  - 2倍の方は二つの元で確かめました。
  - https://msutoday.msu.edu/news/2013/brief-interruptions-spawn-errors
  - https://psnet.ahrq.gov/issue/momentary-interruptions-can-derail-train-thought
- **割り込まれた人は速く仕上げた（2008年の実験）：** 題は「中断された仕事の代償：速さとストレスが増す」です。割り込まれた人は速く仕上げて時間の損を埋めましたが、その分ストレスが増えた、という向きです。
  - **未確かめ**です。同じ論文の写しを見ただけで、本文の数は読めていません。
  - https://www.interruptions.net/literature/Mark-CHI08.pdf

## 2. 同時に手を付ける仕事の数を絞った時の効き目

**答え：** 絞れば、仕事が終わるまでの時間は短くなる向きです。ただ、はっきりした数で示した研究は少ないです。

- **よく引かれる目安（1992年の本）：** 仕事が2つなら切り替えで約20%を失い、3つなら約40%、4つなら約60%、5つなら約75%を失う、というものです。測った数ではなく、経験からの目安です。
  - 二つの元で確かめました（どちらも又聞き）。
  - https://blog.codinghorror.com/the-multi-tasking-myth/
  - https://drdobbs.com/multitasking-overhead/184415019
- **実際に測った研究（2017年）：** 2つ以上の仕事を持つ開発者は、切り替えに平均で約17%の手間を使っていました。上の目安は損を大きく見すぎていました。また、仕事の数と失う手間のつながりは弱く、仕事の数と割り込みの回数のつながりは強い、という結果でした。
  - 二つの元で確かめました。ただ17%という数は紹介記事で見たもので、論文の表では確かめていません。
  - https://www.isi.edu/results/publications/19175/impact-of-task-switching-and-work-interruptions-on-software-development-processes/
  - https://neverworkintheory.org/2021/09/19/impact-of-task-switching-and-work-interruptions.html
- **ある会社の4年分の記録（2018年、5チーム、8000件超）：** 手を付けている数が少ない時ほど、仕事は早く終わっていました。ただ、手を付けている数が多い時ほど、こなした量も多くなっていました。そのため、「いくつまでがよい」とは決められない、と書かれています。
  - **未確かめ**です（元は一つの論文だけ）。
  - https://www.sintef.no/en/publications/publication/1637884/
- **工場の仕事の流れの研究：** 手を付けている数を抑えると、一つの仕事が流れを通り抜ける時間は短くなりました。その代わり、全体でこなす量が減る事がありました。
  - **未確かめ**です（元は一つ）。
  - https://research.polyu.edu.hk/en/publications/does-regulating-work-in-process-increase-throughput-and-reduce-cy/

## 3. 急ぎの割り込みを受けながら、元の仕事を終わらせる形の例

**答え：** 割り込みを受ける役を一人に決めて、ほかの人を割り込みから守る形があります。もう一つは、割り込みを仕事の区切りまで待たせる形です。

- **割り込み番を決める形：** 呼び出しは「当番の一人」だけが受けます。急がない頼み事は、二番手が受けるか、別の列にまとめます。ある本の章には「割り込みだけに専念している人にとって、割り込みは割り込みでなくなる」とあります。割り込みの処理は、次のような事で分け方を決めます。
  - 何分以内に返すという約束
  - 溜まっている数
  - 重さ
  - 来る頻度
  - 人の数

  二つの元で確かめました（同じ本の二つの章）。
  - https://sre.google/sre-book/dealing-with-interrupts/
  - https://sre.google/sre-book/being-on-call/
- **区切りまで待たせる形：** 1番の2006年の実験と同じ研究から言える事です。知らせを数秒遅らせて仕事の区切りに出すだけで、不安と害が大きく減りました。
  - 二つの元で確かめました（1番と同じ元）。

## 4. 計算機の仕事の列でも同じ事が言えるか

**答え：** 言えます。切り替え一回の手間そのものは小さいですが、溜めていた作業用の記憶を失う損が大きいです。そのため、計算機でも「まとめて受ける」「同時に動かす数を絞る」が効きます。

- **切り替え一回の手間（2007年の測定）：** 切り替えそのものは約3.4マイクロ秒でした。しかし作業用の記憶（キャッシュ）を詰め直す分を足すと、数マイクロ秒から数百マイクロ秒になりました。扱うデータがキャッシュに収まらなくなると、38.6マイクロ秒から203.2マイクロ秒へ跳ね上がりました。
  - 二つの元で確かめました（同じ研究の論文と報告）。
  - https://www.cs.rochester.edu/~kshen/papers/expcs2007.pdf
  - https://web.eecs.umich.edu/%7Echshibo/files/microkiller_report.pdf
- **割り込みをまとめて受ける（ネットワークの受け口）：** 割り込みをまとめて受けると、全体でこなす量は上がります。その代わり、一件ごとの返事は遅れます。急ぎの返事を大事にするなら割り込みを多く、量を大事にするなら少なく、と使い分けます。これは人の「区切りまで待たせる」と同じ考えです。
  - 三つの元で確かめました。
  - https://docs.kernel.org/6.19/networking/napi.html
  - https://docs.redhat.com/en/documentation/red_hat_enterprise_linux/10/html/network_troubleshooting_and_performance_tuning/tuning-interrupt-coalescence-settings
  - https://people.kernel.org/kuba/easy-network-performance-wins-with-irq-coalescing
- **同時に動かす数が多すぎる場合：** 切り替えと奪い合いが増え、負荷が上がるほど、こなせる量がかえって下がります。数はいくつかの数で試して量を測り、山になる所を選ぶのがよい、とされています。
  - 二つの元で確かめました。
  - https://docs.oracle.com/cd/E35319_01/Platform.10-2/ATGInstallGuide/html/s0904threadcontextswitchingproblems01.html
  - https://infoq.com/articles/Java-Thread-Pool-Performance-Tuning

---

**まとめ：** 人でも計算機でも、割り込みの損は切り替えそのものより、頭（または作業用の記憶）に溜めていた途中の状態を失う事から来ます。減らし方は次の三つです。

- 同時に手を付ける数を絞る（1つ、待ちがあるなら2つ）
- 割り込みは区切りまで待たせて、まとめて受ける
- 急ぎを受ける役を一人に決めて、ほかの人を守る
