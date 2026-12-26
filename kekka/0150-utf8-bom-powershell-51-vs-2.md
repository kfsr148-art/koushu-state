# kekka 0150-utf8-bom-powershell-51-vs-2.md

2026-12-26 11:52 / machine: second

済み

**2.0 と 5.1 の両方で同じに読まれる台本の一番手堅い書き方：** 台本は ASCII の字だけで書き、注釈も英字にする。どうしても日本語を入れるなら「BOM 付き UTF-8」で保存する（BOM の無い UTF-8 は使わない）。

---

## 1. 台本（.ps1）を読む時の既定の符号

**答え**
- **5.1（Windows PowerShell）：** BOM が無いと、その機械の古い「ANSI」の符号（地域ごとの符号）として読む。公式の頁には「Without the BOM, Windows PowerShell misinterprets your script as being encoded in the legacy "ANSI" codepage.」「ANSI is also what the PowerShell engine uses when it reads source code from files.」とある。英語の機械では Windows-1252 で、ほかの地域では別の符号になる、とも書いてある。
  - そのため、BOM の無い UTF-8 の日本語は 5.1 で**化ける**（「may break in Windows PowerShell if the file contains non-Ascii characters」）。
  - 日本語の機械の ANSI が CP932（Shift-JIS）だという事は、今回読んだ頁には書いていなかった。一般によく知られた事だが、この調べでは**未確かめ**。
- **7（PowerShell 6 以降）：** 「the default encoding is UTF-8 without BOM on all platforms」とある。BOM の無い UTF-8 の日本語は**化けない**。
- **2.0：** **分からない**（公式の頁に 2.0 の記述が無い。今の版の頁は 2.0 を扱っておらず、3.0 の古い頁にも読み込みの話は無かった）。5.1 より前の版なので同じく ANSI で読むと考えるのが自然だが、元は見つかっていない。
- 公式の勧め：「If you need to use non-Ascii characters in your scripts, save them as UTF-8 with BOM.」

**元**
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_character_encoding?view=powershell-5.1
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_character_encoding?view=powershell-7.4
- https://learn.microsoft.com/en-us/powershell/scripting/dev-cross-plat/vscode/understanding-file-encoding

## 2. Get-Content・Set-Content の -Encoding の既定と、選べる値

**答え**
- **5.1：** Get-Content と Set-Content の既定は `Default`（地域の ANSI の符号）。
  - 選べる値は ASCII, BigEndianUnicode, BigEndianUTF32, Byte, Default, OEM, String, Unicode, Unknown, UTF7, UTF8, UTF32。
  - **utf8NoBOM は無い。** `UTF8` は「Uses UTF-8 (with BOM)」で、必ず BOM が付く。
  - 注意：5.1 の Get-Content の頁は、中身に 7 の形が混じって見えた。既定と値の並びは about_Character_Encoding の 5.1 の頁と合っている。
- **7：** Set-Content の既定は `utf8NoBOM`。
  - 選べる値は ASCII, BigEndianUnicode, BigEndianUTF32, OEM, Unicode, UTF7, UTF8, UTF8BOM, UTF8NoBOM, UTF32 と ansi（7.4 から）。
  - ここでは `utf8` が BOM 無しの意味になる。
  - Get-Content の 7 の頁は読んでいないので、Get-Content の既定は**未確かめ**（Set-Content と同じ utf8NoBOM だろうと思われるが、元は無い）。
- **2.0：** 2.0 そのものの頁は見つからず、**分からない**。一番近い 3.0 の古い頁（Out-File）では、値が ASCII, BigEndianUnicode, Default, OEM, String, Unicode, Unknown, UTF7, UTF8, UTF32 で、既定は Unicode（Out-File の場合）。utf8NoBOM は 3.0 にも無い。このため、2.0 に utf8NoBOM が無い事はほぼ確かだと言える（ただし 2.0 の頁そのものでは**未確かめ**）。

**元**
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/set-content?view=powershell-5.1
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-content?view=powershell-5.1
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/set-content?view=powershell-7.4
- https://learn.microsoft.com/en-us/previous-versions/powershell/module/microsoft.powershell.utility/out-file?view=powershell-3.0

## 3. BOM の無い UTF-8 を 2.0 で書く、よく使われる手

**答え：** .NET の符号の物を作り、`[System.IO.File]::WriteAllLines`（または `WriteAllText`）に渡す形がよく使われる。
- Microsoft Q&A の答えに載っていた形はこれ（そのまま写した物。走らせてはいない）：
  ```
  $Utf8NoBomEncoding = New-Object System.Text.UTF8Encoding $False
  [System.IO.File]::WriteAllLines("<全部の道筋>", $文字列, $Utf8NoBomEncoding)
  ```
- .NET の公式の頁によると、`UTF8Encoding(false)` では BOM が出ない（「If false, it returns a zero-length byte array.」）。引数の無い作り方でも BOM は出ない。
- 2.0 では `[System.Text.UTF8Encoding]::new($false)` の形は使えず、`New-Object` を使う。これは一般に知られた事だが、今回読んだ頁には書いておらず**未確かめ**。
- 気を付ける事：
  - 広く読まれている GitHub gist「Out-FileUtf8NoBom.ps1」（URL は投稿者の名を含むので載せない）に「.NET's working dir. usually differs from PowerShell's」とある。.NET の命令には、相対の道筋ではなく全部の道筋を渡す。
  - 同じ gist に「Windows PowerShell … using -Encoding UTF8 invariably prepends a BOM」ともある。
  - ただしこの gist 自体は「PowerShell version 3 or above」向けなので、2.0 で動く事は確かめられていない。
  - 2.0 での動きを確かめた元は見つからなかった。手の形が 2.0 で使える事は、元が一つ足りず**未確かめ**。

**元**
- https://learn.microsoft.com/en-us/answers/questions/187676/poweshell-sc-with-arabic-support
- https://learn.microsoft.com/en-us/dotnet/api/system.text.utf8encoding.-ctor

## 4. ASCII だけで書けば、どの版でも同じに読まれるか／注釈だけ日本語にした時

**答え**
- **ASCII だけの時：** 公式の頁は「non-Ascii characters が入ると 5.1 で壊れうる」という書き方をしている。ASCII の字は ANSI の符号でも UTF-8 でも同じ並びなので、どの版でも同じに読まれる、と考えてよい。ただし「ASCII だけなら移しても大丈夫」とはっきり書いた頁は無く、上の書き方からの推し量りになる。**未確かめ**。
- **注釈だけ日本語にした時：** 公式の頁は注釈を分けて扱っておらず、「ファイルに ASCII 以外の字があれば」とひとまとめに注意している。
  - 5.1 では BOM の無い UTF-8 の注釈が化けて読まれる。これは 1. からそうなる。
  - 化けた注釈が行の終わりや引用符を巻き込み、構文の誤りになるかどうかは**分からない**。書いた元が見つからず、Qiita の記事も化けるとだけ書いている。
  - 手堅くするなら、注釈も英字にするか、BOM 付き UTF-8 で保存する。
  - 符号を変えると、署名した台本は署名し直しが要る。

**元**
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_character_encoding?view=powershell-5.1
- https://qiita.com/watahani/items/3cb6a9d00d5dc1e2ba73（日本語の台本が BOM 付き UTF-8 か SJIS でないと化ける、という話）
- https://learn.microsoft.com/en-us/powershell/scripting/dev-cross-plat/vscode/understanding-file-encoding

---

**読めなかった物：** Stack Overflow の二つの頁（BOM の無い UTF-8 の書き方と、UTF-8 の台本が化ける話）は、こちらから取りに行けず読めなかった。手元では何も変えず、外の頁にある命令も走らせていない。
