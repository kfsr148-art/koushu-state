# kekka 0905-memory-8plus4-check.md

2026-12-26 14:42 / machine: second

済み

# 0905 8GB＋4GB を混ぜたノート用メモリが安定しているかの確かめ方（網で調べた結果）

**再起動しないで今すぐ見られる印を三つ：** ① `Win32_PhysicalMemory` で二枚とも認識され、8GB と 4GB がそれぞれ出ているか ② System ログに Kernel-Power 41・BugCheck 1001・WHEA-Logger の記録があるか ③ 前に走らせたメモリ診断の結果（MemoryDiagnostics-Results の 1101 か 1201）と、`C:\Windows\Minidump` に .dmp があるか。

※ 手元では何も変えていません。外の頁にある命令も走らせていません。下の PowerShell は読むだけの形として書いたもので、こちらでは試していません。

---

## 1. 大きさの違う二枚を差した時の動き（Intel Flex Memory）と速さへの響き

**答え：**
- Intel 第三世代 Core の公式データシートには「Flex Memory」の節があります。メモリは「対称の区画」と「非対称の区画」に分かれます。対称の区画は各チャネルの一番低い番地から、小さい方のチャネルの上端までです。ここは二チャネルが交互に動き、64 バイトの単位で二枚から同時に読めます。残りは一チャネルだけで動きます。
- 8GB＋4GB に当てはめると、**8GB 分（4GB＋4GB）が二チャネル、8GB の板の残り 4GB が一チャネル**になります。合計は 12GB として普通に使えます。Tom's Hardware の FAQ も、この 8GB＋4GB の組を例に同じ説明をしています。
- 速さへの響き：二チャネルの帯域が出るのは対称の区画だけです。非対称の区画を使う時は、ほとんどの読み書きで帯域が一チャネル並みに落ちます（Intel の資料にこの趣旨の記述あり）。容量が足りない場面では、二チャネルの差より容量が増えた効き目の方が大きい、という意見が Intel のコミュニティに多くあります。ただし、これは公式の見解ではなく利用者の意見です。
- 「容量が違うから不安定になる」という記述は、公式の頁には見当たりませんでした。混ぜ差しは仕様の内です。
- 規格の違い（DDR3L 1.35V と DDR3 1.5V の混在）や速さの違いがある時は、遅い方に合わせて動くのが普通と言われます。ただ、3世代 Core の資料でここは確かめられていません → **未確かめ**

**元の URL：**
- Intel 第三世代 Core モバイル データシート Vol.1：https://www.intel.com/content/dam/www/public/us/en/documents/datasheets/3rd-gen-core-family-mobile-vol-1-datasheet.pdf
- Intel 第三世代 Core デスクトップ データシート Vol.1：https://www.intel.com/content/dam/www/public/us/en/documents/datasheets/3rd-gen-core-desktop-vol-1-datasheet.pdf
- Intel E7221 メモリ構成の資料（非対称は一チャネル並み）：https://www.intel.com/content/dam/doc/white-paper/e7221-chipset-memory-configuration-guide-paper.pdf
- Tom's Hardware DDR FAQ（8GB＋4GB の例）：https://www.tomshardware.com/uk/reviews/ddr-dram-faq,4154-7.html
- Intel コミュニティ：https://community.intel.com/t5/Mobile-and-Desktop-Processors/Asymmetric-DRAM-on-Ivy-Bridge-and-later/m-p/594490/highlight/true

※ データシートは検索結果の抜き書きで読みました。節の番号と頁は確かめていません。

---

## 2. 不安定な時に出る印と、読むだけで見る PowerShell 5.1 の形

**答え（event の番号）：**

| 印 | 出どころ | 意味 |
|---|---|---|
| System の **41**（Kernel-Power） | 公式 | 正しく終わらずに再起動した。中の **BugcheckCode** が 0 以外なら青い画面だった。0 なら電源の側を疑う |
| System の **1001**（BugCheck / WER-SystemErrorReporting） | Microsoft Q&A の回答 | 青い画面の番号と、ダンプの在り処が書かれる → **未確かめ**（公式頁では未確認） |
| System の **6008** | Microsoft Q&A の回答 | 前回の終了が予期しないものだった → **未確かめ** |
| **WHEA-Logger 19 / 47 など** | フォーラム | ハードの誤りを直した記録。19 は CPU やキャッシュ由来の例が多い → **未確かめ** |
| **MemoryDiagnostics-Results 1101 / 1201** | 複数の解説頁 | メモリ診断の結果（3 で詳しく） |

- ECC のないノート用メモリでは、メモリ自体の誤りが WHEA に記録されないことが多い、とされます。WHEA に何も無くても安心はできません → **分からない（公式の記述が見つからない）**

**答え（青い画面の番号）：**
- **0x1A MEMORY_MANAGEMENT**：メモリ管理の重い誤り（公式）。ダンプの分類に `MEMORY_CORRUPTION_ONE_BIT` と出れば、メモリの板そのものを疑う、という回答が Microsoft Q&A にあります。
- **0x50 PAGE_FAULT_IN_NONPAGED_AREA**：無効なメモリを読もうとした（公式）。公式に挙がっている原因は、壊れたドライバや常駐ソフト、NTFS の破損です。メモリだけが原因とは限りません。
- **0x124 WHEA_UNCORRECTABLE_ERROR**：直せないハードの誤り（公式）。CPU 側のこともあります。
- 0x0A IRQL_NOT_LESS_OR_EQUAL、0x3B SYSTEM_SERVICE_EXCEPTION、0x12B FAULTY_HARDWARE_CORRUPTED_PAGE もメモリ不良でよく見る、と言われます → **未確かめ**（今回は元を開いていない）
- 判断の目安：番号が毎回ばらばらで、関わるドライバも毎回違うならメモリを疑います。毎回同じドライバなら、ドライバ側を疑います。

**読むだけで見る PowerShell 5.1 の形（何も書き換えません）：**
```powershell
# 板の数・大きさ・速さ
Get-CimInstance Win32_PhysicalMemory | Select-Object BankLabel,DeviceLocator,@{n='GB';e={$_.Capacity/1GB}},Speed,ConfiguredClockSpeed

# 予期しない再起動と青い画面の記録（直近 30 件）
Get-WinEvent -FilterHashtable @{LogName='System'; Id=41,1001,6008} -MaxEvents 30 -ErrorAction SilentlyContinue | Format-List TimeCreated,Id,ProviderName,Message

# 41 の BugcheckCode だけ取り出す（0 以外なら青い画面）
Get-WinEvent -FilterHashtable @{LogName='System'; ProviderName='Microsoft-Windows-Kernel-Power'; Id=41} -ErrorAction SilentlyContinue | ForEach-Object { '{0}  0x{1:X}' -f $_.TimeCreated, $_.Properties[0].Value }

# ハードの誤りの記録
Get-WinEvent -FilterHashtable @{LogName='System'; ProviderName='Microsoft-Windows-WHEA-Logger'} -MaxEvents 20 -ErrorAction SilentlyContinue | Format-List TimeCreated,Id,Message

# 前に走らせたメモリ診断の結果
Get-WinEvent -FilterHashtable @{LogName='System'; ProviderName='Microsoft-Windows-MemoryDiagnostics-Results'} -ErrorAction SilentlyContinue | Format-List TimeCreated,Id,Message

# ダンプの有無
Get-ChildItem C:\Windows\Minidump -ErrorAction SilentlyContinue | Select-Object Name,LastWriteTime
```
- 該当の記録が一件も無い時、`Get-WinEvent` は誤りを出します。そのため `-ErrorAction SilentlyContinue` を付けています。何も出なければ「記録なし」と読みます。
- `Properties[0]` が BugcheckCode に当たるという並び順は、公式頁では確かめていません → **未確かめ**

**元の URL：**
- Event 41 の公式の調べ方：https://docs.microsoft.com/en-us/windows/client-management/troubleshoot-event-id-41-restart
- Event 41 の KB：https://support.Microsoft.com/kb/2028504
- 0x1A：https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/bug-check-0x1a--memory-management
- 0x50：https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/bug-check-0x50--page-fault-in-nonpaged-area
- 0x124：https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/bug-check-0x124---whea-uncorrectable-error
- Microsoft Q&A（0x1A と ONE_BIT）：https://learn.microsoft.com/en-us/answers/questions/4071604/memory-corruption-bsod
- WHEA 19 の例：https://community.intel.com/t5/Mobile-and-Desktop-Processors/WHEA-Logger-Event-ID-19-Corrected-Machine-Check/m-p/279404

---

## 3. Windows メモリ診断の三つの種類・12GB での所要の目安・結果の読み方

**答え（三つの種類）：**
- **基本（Basic）**：MATS+、INVC、SCHCKR
- **標準（Standard）**：基本に LRAND、Stride6、CHCKR3、WMATS+、WINVC を足したもの。**これが既定**です。
- **拡張（Extended）**：標準にさらに多くの試験を足したもので、一番長くかかります。足される試験の名前（Stride38、WSCHCKR、CHKCKR4、ERAND、CHCKR8 など）は、今回の元で全部を確かめられていません → **未確かめ**
- 診断の画面で F1 を押すと、種類・キャッシュの扱い・回数（既定は 2 回とされる）を選べる、と言われます → **未確かめ**

**答え（12GB の時の所要）：**
- **分からない（公式の数字が無い）**。Microsoft は「拡張が一番長い」としか書いていません。
- 利用者の報告：16GB の拡張を 2 回で 8 時間弱、8GB×2 の DDR3 で拡張 4 回が 26 時間。ここから 12GB に当てはめると、拡張 1 回でおよそ数時間、標準 2 回なら一時間前後から数時間と見込めます。ただし報告から引いた**推し量り**です。
- 進み具合の表示が止まって見えても、動いていることがあります（報告あり）。

**答え（結果の読み方）：**
- 終わってログインすると、System ログの **MemoryDiagnostics-Results** に記録が残ります。
  - **1201** = 誤りなし
  - **1101** = 誤りあり（場所の情報が付く、とする頁あり）
- 誤りが無い時に記録が出ない場合がある、とする頁もあり、記述が食い違っています → **未確かめ**
- この診断で「誤りなし」でも、不良が無いとは言い切れません。別の試験の道具でも一、二回試すよう勧める頁があります（Tom's Hardware）。

**元の URL：**
- Microsoft Learn「Diagnose memory problems」：https://docs.microsoft.com/en-us/learn/modules/troubleshoot-physical-failures-windows-clients/5-diagnose-memory-problems
- 試験の名前：https://maketecheasier.com/diagnose-memory-problems-in-windows-8
- 結果の読み方（1201 の例）：https://www.tenforums.com/tutorials/91178-read-memory-diagnostics-tool-results-event-viewer-windows-10-a.html
- イベント提供元の一覧：https://winevt-kb.readthedocs.io/en/latest/sources/eventlog-providers/Provider-Microsoft-Windows-MemoryDiagnostics-Results.html
- 所要の報告：https://forums.anandtech.com/threads/windows-memory-diagnostic-testing-very-long.2468169 ／ https://learn.microsoft.com/en-us/answers/questions/3973480/windows-memory-test
- 道具を二つ使う勧め：https://www.tomshardware.com/how-to/how-to-test-ram

---

## 4. 差し込みが浅い時の症状と、メモリ自体が悪い時の症状の違い

**答え：**
- **差し込みが浅い・接点が悪い時**
  - 一枚だけ認識されず、容量が 8GB や 4GB に減って見えます。タスク マネージャーの「使用中のスロット」が 1/2 になります。
  - 画面が出ない、電源は入るのに起動しない、ビープ音が鳴る、ことがあります。
  - 機械を動かしたり押したりした後に症状が変わります。
  - 浅い差し込みは、ちゃんと差さって動いているように見えることもあります（iFixit）。
- **メモリ自体が悪い時**
  - 容量は 12GB と正しく出ます。
  - そのうえで、重い作業や長い時間の後に、ばらばらの青い画面（0x1A・0x50 など）、ファイルの破損、アプリの異常終了が起きます。
  - メモリ診断で、同じ場所に毎回誤りが出ます。
- **見分けの目安（iFixit）**
  - 誤りの場所が**毎回同じ** → 板そのもの。
  - 誤りの場所が**毎回ばらばら** → 電源や熱など、メモリ以外の方が疑わしい。
- **今の状態に当てはめると**：いま 12GB と出ているので、二枚とも少なくとも認識はされています。「浅い差し込みで片方が見えない」状態ではありません。ただ、接点が時々外れる種類の不良まで無いとは言えません → **分からない（今の情報では区別できない）**
- 切り分けの順（元の頁による）：差し直す → 一枚ずつ差して試す → 板を入れ替える時は毎回電源を切る。※これは手元での作業になるので、今回はしていません。
- 「差し込みが浅いとビープ音、板の不良なら青い画面」ときれいに分ける公式の記述は見つかりませんでした。上の分け方は元の頁の記述を組み合わせたものです。

**元の URL：**
- iFixit：https://www.ifixit.com/Wiki/Troubleshooting_Computer_Memory
- NZXT：https://nzxt.com/blogs/news/how-to-tell-if-ram-is-failing
- Tom's Hardware：https://www.tomshardware.com/how-to/how-to-test-ram

---

追加のファイルは作っていません（この紙には追加ファイルの指示がありません）。どこにも PUT も push もしていません。
