# kekka 0941-many-small-files-hdd.md

2026-12-26 18:29 / machine: second

済み

**一番効く手を一つ：** 写すのをやめて、元の 2.2GB を読み取り専用にし、ジャンクションで指す。どうしても写すなら、2 回目からは robocopy で変わった分だけ写す（`/E /XO` か `/MIR`、ログは `/LOG`）。

---

## 1. 写さずに済ませる手と、書き換えの事故を防ぐ形

**答え**
- **ジャンクション**（`mklink /j`）：フォルダを別の名で指す仕組みです。同じ機械の中なら、別のドライブのフォルダも指せます。ネットワークのドライブは指せず、ファイルも直接は指せません。作るのは一瞬で、容量も増えません。
- **固い名（ハードリンク、`mklink /h`）**：同じドライブの中のファイルにだけ作れます。フォルダには作れません。中身は一つしかないので、**どの名から書き換えても、ほかの全部の名に同時に出ます。** 確かめの途中で声のファイルが書き換わると、元も壊れるということです。一つのファイルに付けられる名は 1024 までです。
- **つなぎの名（シンボリックリンク、`mklink /d`）**：フォルダもファイルも指せます。何も付けないとファイル用のものが作られます。Windows 10 では、管理者か開発者モードが要るのが普通です。ただし mklink の公式の頁には権限の話が書かれていないので、ここは**未確かめ**です。
- **事故を防ぐ形**
  - 元のフォルダは読み取り専用にしておき、確かめる道具には読むことだけをさせます。書き出す先は別のフォルダに分けます。
  - 固い名は、書き換える使い方には向きません。読むだけの時に限って使います。
  - 公式の頁には読み取り専用の印の注意もあります。固い名の一つで印を外しても、ほかの名からはしばらく印が付いたまま見えます。もう一度付ける時は、残っている名から付け直す必要があります。
  - リンクを消しても元のデータは消えません。消す時は、ファイルのリンクは `del`、フォルダのリンクは `rmdir` を使います。消し方は Microsoft の頁から直接は読んでおらず、検索結果の抜き書きだけなので**未確かめ**です。
- **元の URL**
  - https://learn.microsoft.com/en-us/windows/win32/fileio/hard-links-and-junctions
  - https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/mklink
  - https://learn.microsoft.com/en-us/windows/win32/fileio/file-and-directory-linking

## 2. 写す時に速い道具と旗、ハードディスクでの良い数

**答え**
- **道具は robocopy です。** 公式の頁にある旗の意味は次の通りです。
  - `/MT:n`：同時に写す数。1〜128 で、何も付けないと 8 です。公式の頁には「速くしたい時は `/log` で画面の出力をログに回す」と書かれています。`/IPG`、`/EFSRAW`、`/LFSM` とは一緒に使えません。
  - `/J`：大きいファイル向けの読み書きの仕方です。細かいファイルにはあまり効かないと考えられます（推測です）。
  - `/NP /NFL /NDL`：進み具合の表示と、ファイル名・フォルダ名の記録を止めます。細かいファイルが多い時の無駄が減ります。
  - `/R:n /W:n`：失敗した時のやり直しの回数と待ち時間。何も付けないと 100 万回・30 秒です。`/R:1 /W:1` くらいに小さくしておかないと、一つの失敗で長く止まります。
  - `/XJ`：ジャンクションを辿らないようにします。1 番のリンクを使った時に、二重に写したり輪になったりするのを防げます。
- **ハードディスクでの良い数**
  - Microsoft の公式の頁には、ハードディスク向けの数は**書かれていません。**
  - Azure の移行の手引きには「数を増やせば速くなるとは限らない」「CPU の芯の数に合わせる」とあります。Q&A にも「多すぎると読み書きが混む」とあります。
  - ここからの推測ですが、**写す元と先が同じハードディスクの時は `/MT:1`〜`4` あたりで試す**のが良いと考えます。針の往復が増えて遅くなるためです。**未確かめ**なので、1・4・8 で時間を測り比べてください。
- **元の URL**
  - https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/robocopy
  - https://learn.microsoft.com/en-us/azure/storage/files/storage-files-migration-robocopy
  - https://learn.microsoft.com/en-us/answers/questions/115875/robocopy-multithread-option-not-working-as-expecte

## 3. 守りのソフトの見回りが与える重さの、測った数

**答え**
- **AV-Comparatives の試験（2026 年 4 月）**
  - 測り方：いろいろな種類のファイル、合わせて数 GB を、ハードディスクから別のハードディスクへ写しています。
  - Microsoft Defender の「ファイルを写す」の結果は、初回も 2 回目以降も「とても速い」の段でした。
  - 表は絵で、秒の数は載っていません。どの列が初回かは表の並びから読んだものです。
  - 全体の数は Procyon という測りで 97.1 点（守りのソフトなしが 100 点）、重さの点は 12.9 で、19 本の中の 11 位でした。
- **Microsoft 自身が出した数**
  - 「Dev Drive に性能モードを合わせると、組み立ての時間が最大 30% 良くなる」という数です。
  - これは Windows 11 の機能で、**Windows 10 では使えません。** Microsoft 自身の数でもあり、ファイルを写す時の測りではありません。
- **自分の機械で測る手**
  - 公式の道具 `New-MpPerformanceRecording` と `Get-MpPerformanceReport` で、どのファイル・拡張子・プロセスが重いかを記録できます。
  - 管理者の権限が要ります。
  - この道具は除外を勧めるものではない、と公式の頁に書かれています。除外を付けると、見回りがまったく止まります。
  - この依頼では守りの設定を変えないので、ここは調べただけです。
- 細かいファイルを写す時の重さを、守りあり・なしで並べて比べた公の数は、**見つかりませんでした。**
- **元の URL**
  - https://www.av-comparatives.org/tests/performance-test-april-2026/
  - https://blogs.windows.com/windowsdeveloper/2023/06/01/dev-drive-performance-security-and-control-for-developers/
  - https://learn.microsoft.com/en-us/defender-endpoint/tune-performance-defender-antivirus
  - https://learn.microsoft.com/en-us/defender-endpoint/microsoft-defender-endpoint-antivirus-performance-mode

## 4. 変わった分だけ写す形と、揃ったかを軽く確かめる手

**答え**
- **変わった分だけ写す**
  - robocopy は、何も付けなくても大きさと時刻が同じファイルを飛ばします。2 回目からは変わった分だけ写るので、2.2GB を毎回まるごと写さずに済みます。
  - `/MIR` は `/E` と `/PURGE` を合わせたものです。元から消えたファイルは、写し先からも消えます。初めて使う時は `/L` を付けて、何が起きるかを先に見るのが安全です。
  - `/XO` は、写し先より古いファイルを写しません。
  - `/FFT` は時刻を 2 秒の粗さで比べます。FAT 形式のドライブが混じる時に使います。
  - `/MON:n` は、元で n 回より多く変わると自動でもう一度写します。
- **揃ったかを軽く確かめる**
  - 写し終えた後に、同じ旗に `/L` を付けてもう一度流します。写す物が何も出なければ揃っています。
  - 終わりの番号でも分かります。0 は全部もう揃っている、1 は写せた、8 以上は失敗が一つ以上ある、という意味です。
  - 中身まで確かめたい時は、`Get-FileHash` で元と先の指紋を並べて比べます。重いので、変わった分だけにします。`Get-FileHash` の頁はこの調べで直接読んでいないので、**未確かめ**です。
- **元の URL**
  - https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/robocopy
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/get-filehash

---

- 手元の機械では何も走らせず、何も変えていません。
- 外の頁の命令は一つも試していません。
- 追加のファイルは置いていません。
- tsugi.md はこの仕事のフォルダの中に見つからなかったので、依頼の文に書かれた決まりに沿いました。
