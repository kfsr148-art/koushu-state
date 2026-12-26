# kekka 0903-hdd-parallel-limits.md

2026-12-26 14:22 / machine: second

済み

調べはほぼ終わりました。いまは答えを書いています。

---

**上げる線と下げる線を、数で一つずつ：** 一回の読み書きの秒数（`Avg. Disk sec/Transfer`）が **15ms 未満** の状態が続いたら一本上げる。**25ms 以上** が続いたら一本下げる。

（出所は Microsoft の古い資料です。15ms は「注意」、25ms は「重大」とされています。仮想メモリの補助の線は、空きメモリ 10%、ここでは約 1.2GB です。詳しくは 4 に書きます。）

---

## 1. ディスクの詰まりを見る値と、詰まりと見る線

**答え**
- **一回の読み書きの秒数**（`Avg. Disk sec/Read`・`sec/Write`・`sec/Transfer`）がいちばん頼れる値です。
  - Microsoft の性能の手引き（PFE Performance Guide）は「15ms 未満であるべき」「15ms を超えると問題に向かう」と書いています。この線は、一回の大きさが 64KB 以下の時を前提にしています。
  - 別の Microsoft の古い記事（PFE ブログ）は、15ms が続いたら「注意」、25ms が続いたら「重大」としています。
  - Microsoft の質問の場（Q&A）では「10ms 未満は良い、10〜20ms は並、50ms を超えると悪い」という答えもあります。これは公式の手引きではありません。
- **平均の待ち行列**（`Avg. Disk Queue Length`）
  - 古い手引きでは「2〜3 にディスクの台数を足した数」を超えると詰まりとしています。ハードディスク 1 台なら 3〜4 くらいです。
  - SQL Server の古い記事は「2 という古い線は当てにならない。この値だけで決めるな」と書いています。補助の値として使うのがよいです。
- **使っている割合**
  - `% Disk Time` は 100% を超えることがあり、当てになりません。代わりに「100 − `% Idle Time`」を使うのが一般的です。
  - Microsoft の公式の頁で、これに線を数で書いた物は見つかりませんでした。
- **最新の公式の頁で線を数で決めた物は、見つかりませんでした。** どれも保管庫に移った古い記事です。15ms と 25ms は複数の元で一致しています。

**元**
- https://learn.microsoft.com/en-us/archive/technet-wiki/1549.disk-in-depth-pfe-performance-guide
- https://learn.microsoft.com/en-us/archive/blogs/technet/mspfe/how-to-talk-to-san-administrators-about-disk-performance-issues
- https://learn.microsoft.com/en-us/archive/blogs/askcore/measuring-disk-latency-with-windows-performance-monitor-perfmon
- https://learn.microsoft.com/en-us/archive/blogs/askcore/windows-performance-monitor-disk-counters-explained
- https://learn.microsoft.com/en-us/archive/blogs/askjay/troubleshooting-slow-disk-io-in-sql-server
- https://learn.microsoft.com/en-us/answers/questions/198798/disk-queue-length-vs-sec-read-or-write

## 2. PowerShell 5.1 で軽く読む形と、日本語の Windows で名が変わる件

**答え**
- **英語の名の形**
  - `\PhysicalDisk(_Total)\Avg. Disk sec/Transfer`
  - `\PhysicalDisk(_Total)\Avg. Disk Queue Length`
  - `\PhysicalDisk(_Total)\% Idle Time`
  - `\Memory\Available MBytes`
  - `\Memory\Pages Output/sec`
- **名が変わる件**
  - Get-Counter の公式の頁（5.1 版）に「カウンターの名は各国語になっている。ほかの言語の機械では名が違う。`Get-Counter -ListSet` で現地の名を見よ」とはっきり書いてあります。
  - 日本語の Windows で、それぞれの名が実際に何になるかは分かりません（手元で `-ListSet` を開いていないため）。
- **避け方（言語に左右されない読み方）**
  - (a) **WMI/CIM の形で読む。** 例：`Get-CimInstance Win32_PerfFormattedData_PerfDisk_PhysicalDisk` の `AvgDiskSecPerRead`・`AvgDiskQueueLength`、`Win32_PerfFormattedData_PerfOS_Memory` の `AvailableMBytes`。
    - 項目の名は英語のまま変わらず、軽く読めます。
    - `PercentIdleTime` は Raw 版の形に載っていることを確かめました。Formatted 版の一覧では見えていません。
  - (b) **番号から現地の名に直す。** 登録簿の英語の名の表（`HKEY_PERFORMANCE_TEXT`）と現地語の表（`HKEY_PERFORMANCE_NLSTEXT`）を突き合わせ、番号で引きます。Microsoft の公式の説明があります。
  - (c) **英語の名で直接足す。** C の層には `PdhAddEnglishCounter` があり、公式の説明があります。ただし、ワイルドカードは展開されません。

**元**
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.diagnostics/get-counter?view=powershell-5.1
- https://learn.microsoft.com/ja-jp/windows/win32/perfctrs/retrieving-counter-names-and-help-text
- https://learn.microsoft.com/windows/win32/api/pdh/nf-pdh-pdhaddenglishcounterw
- https://learn.microsoft.com/en-us/previous-versions/aa394308(v=vs.85)
- https://learn.microsoft.com/en-us/answers/questions/1075798/how-to-use-performance-counters-in-different-langu

## 3. 二本から自分で上げ下げする時の、よく使われる決め方

**答え**
- **よく使われるのは AIMD** です。足して上げ、掛けて下げます（調子が良ければ一本ずつ上げ、悪くなったら割合で一気に下げる）。
- **下げる時の割合**
  - GitLab の設計書（Gitaly）：0.75 倍
  - Rust の部品（tower-acc）：既定 0.9 倍（0.5〜1.0 の間で決められる）
  - 半分にする例もあります。
- **上げる条件の工夫**
  - Netflix の部品を写した物の決まりに「上限の半分も使っていない時は上げない」があります。今の上限まで実際に使い切っている時だけ上げる形です。
- **遅れで決める型**
  - Netflix の Gradient は「負荷のない時の遅れ ÷ 今の遅れ」で上げ下げを決めます。
  - 遅れが元の値の約 1.5 倍を超えたら下げる、という許し幅を置く実装もあります。
- **揺れを防ぐ間（何秒待つか）**
  - 調べた元には、変えた後に何秒待つかを数で書いた物は見つかりませんでした。分かりません。
  - 使える形としての私の案は次の通りです（元はありません）。
    - 値は数回の平均で見る。
    - 上げるのは「15ms 未満が数回続いた時」だけにする。
    - 下げるのは「25ms 以上が続いた時」にする。
    - 15〜25ms の間は動かさない。この幅が揺れ止めになります。
    - 変えた後は、走っている仕事が一回終わるまで次の判断をしない。

**元**（どれも公式の決まりではなく、実装と設計書です）
- https://handbook.gitlab.com/handbook/engineering/architecture/design-documents/gitaly_adaptive_concurrency_limit/
- https://docs.rs/crate/tower-acc/latest/source/src/aimd.rs
- https://netflixtechblog.medium.com/performance-under-load-3e6fa9a60581
- https://packagist.org/packages/rasuvaeff/concurrency-limits

## 4. 仮想メモリがハードディスクにある時、空きのメモリがいくつを割ると遅くなるか

**答え**
- **空きの線**
  - Microsoft の古い手引きは「空き（`Available MBytes`）が積んだメモリの 10% 未満なら調べる。10% 以上なら良い」としています。12GB なら **約 1.2GB** です。
  - 別の古い頁は 5% 未満を最初の目安にしています（12GB なら約 600MB）。
  - 「64MB 未満」と書いた古い頁もありますが、これは目安にすぎないと断っています。
- **空きだけでは決められない**
  - 公式の手引きは、仮想メモリへの書き出しが詰まりかを見るには `Pages Output/sec` が要だとしています。
  - 空きが少なくても、この値がほぼ 0 なら大きな問題はない、という書き方です。
- **ハードディスクの時の数**
  - 「遅いディスクで `Pages/sec` が毎秒 40 を超え続けたら調べる（速いディスクなら 300）」という数があります。
  - 元は古い記事の一つだけです。**未確かめ**。
- **「急に遅くなる点」の数**は、ハードディスク専用の物も、12GB の機械専用の物も見つかりませんでした。分かりません。

**元**
- https://learn.microsoft.com/en-us/archive/technet-wiki/1514.perfguide-low-available-physical-memory-ram
- https://learn.microsoft.com/en-us/archive/blogs/perfguide/low-available-ram
- https://learn.microsoft.com/en-us/windows-server/administration/performance-tuning/subsystem/cache-memory-management/troubleshoot
- https://learn.microsoft.com/en-us/troubleshoot/windows-server/performance/ram-virtual-memory-pagefile-management

## 5. Defender の実時間の見張りが、小さいファイルを多く作る仕事に与える重さ

**答え**
- **公式の数は一つだけ**です。Microsoft によると、Dev Drive と Defender の性能の型（ファイルを先に開いて、調べは後で行う）を組み合わせると、ビルドの時間が **最大 30% 良く** なります。
  - 比べた相手は、Windows 11 22H2 の既定（Defender の実時間の見張りが有効）です。
  - 測った機械は Surface Laptop 4 の一台だけです。
  - 「ファイルの読み書きが多い仕事ほど得が大きい」と書いてあります。
- **この数をそのまま使えない理由**
  - 30% の中には ReFS への切り替えの得も混じっていて、Defender だけの重さではありません。
  - Dev Drive は Windows 11 の機能です。この機械の **Windows 10 では使えず**、この数はそのまま当てはまりません。
- **小さいファイルを作る仕事だけで Defender の重さを数で示した公式の測り**は、見つかりませんでした。分かりません。
- **外部の一回だけの試し**では、約 59 秒の仕事で、NTFS に Defender ありの時が約 8 秒遅く出ました（およそ 1 割強）。元は一つで、本人も科学的な試しではないと断っています。**未確かめ**。
- 公式の重さの調べ道具（Performance Analyzer for Microsoft Defender Antivirus）はあります。ただし、手元の設定は変えない約束なので、名を挙げるだけにします。

**元**
- https://blogs.windows.com/windowsdeveloper/2023/06/01/dev-drive-performance-security-and-control-for-developers/
- https://learn.microsoft.com/en-us/defender-endpoint/microsoft-defender-endpoint-antivirus-performance-mode
- https://learn.microsoft.com/en-us/windows/dev-drive/
- https://learn.microsoft.com/id-ID/microsoft-365/security/defender-endpoint/tune-performance-defender-antivirus
- https://computingforgeeks.com/?p=198760

---

**読めなかった物：**
- Visual Studio の Dev Drive の記事（https://aka.ms/vsdevdrive）は、取りに行く許しが出ず開けていません。作業ごとの改善の割合は読めていません。
- Windows Server の記憶装置の調整の頁は 404 でした。

手元では何も変えていません。外の頁に書かれた命令も走らせていません。
