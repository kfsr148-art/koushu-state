# kekka 0109-ps51-utf8-output.md

2026-12-26 04:02 / machine: second

済み

# 0109 Windows PowerShell 5.1 で日本語の字を読み書きする時の決まり

Microsoft の公式の頁を読んで確かめた。頁の中の命令は走らせていない。確かめに使った頁は次の通り（以下はこの略し名で書く）。

- [AC-5.1] https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_character_encoding?view=powershell-5.1
- [AC-7.5] https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_character_encoding?view=powershell-7.5
- [OF-5.1] https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/out-file?view=powershell-5.1
- [SC-5.1] https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/set-content?view=powershell-5.1
- [GC-5.1] https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-content?view=powershell-5.1
- [PV-5.1] https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_preference_variables?view=powershell-5.1
- [PV-7.5] https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_preference_variables?view=powershell-7.5
- [FE] https://learn.microsoft.com/en-us/powershell/scripting/dev-cross-plat/vscode/understanding-file-encoding
- [RD-5.1] https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_redirection?view=powershell-5.1

---

## 1. 5.1 で書く時の既定の字の形と BOM

- **`>`・`>>`・`Out-File`：UTF-16LE**
  - [AC-5.1] に "`Out-File` and the redirection operators `>` and `>>` create UTF-16LE" と書いてある。
  - [OF-5.1] にも "The default value is `unicode`" と書いてある。
  - 元は二つある。ただし食い違いが一つある（下の注意）。
- **`Set-Content`・`Add-Content`：ANSI**
  - 置き先が無い時と空の時は `Default`（ANSI）を使う。[AC-5.1] と [SC-5.1] に書いてある。
  - `Add-Content` で今ある置き先に BOM が無い時も ANSI になる。BOM がある時は、その置き先の字の形に合わせる。ここは [AC-5.1] だけに書いてあるので**未確かめ**。
  - `Out-File -Append` と `>>` は、今ある置き先の字の形に合わせない。これも [AC-5.1] だけなので**未確かめ**。
- **`-Encoding utf8` を付けた時：頭に BOM が付く**
  - [AC-5.1] に "`UTF8` Uses UTF-8 (with BOM)" と書いてある。さらに "In Windows PowerShell, any Unicode encoding, except `UTF7`, always creates a BOM" とも書いてある。
  - [OF-5.1] と [SC-5.1] は "Uses UTF-8" とだけ書いていて、BOM の事に触れていない。BOM と書いてあるのは [AC-5.1] だけなので**未確かめ**。
  - 5.1 の字の形の一覧に `utf8NoBOM` は無い。[AC-5.1]・[OF-5.1]・[SC-5.1] の三つで確かめた。
  - BOM の無い UTF-8 になる道として頁に書いてあるのは "`New-Item -Type File -Value` creates a BOM-less UTF-8 file" だけ。[AC-5.1] と [AC-7.5] に書いてある。
- **既定を変えるやり方**
  - [AC-5.1] によると、5.1 から `>` と `>>` は中で `Out-File` を呼ぶ。そのため `$PSDefaultParameterValues['Out-File:Encoding']` や `$PSDefaultParameterValues['*:Encoding']` で既定を変えられる。
  - ただし 5.1 で `utf8` を選ぶと BOM が付く。
  - 元は [AC-5.1] だけなので**未確かめ**。
- **注意（公式の頁の食い違い）**
  - [RD-5.1] は 5.1 の頁なのに "the redirection operators use `UTF8NoBOM` encoding" と書いてある。これは [AC-5.1] と [OF-5.1] の UTF-16LE と合わない。
  - 新しい版の書き方が混じったものと思われるが、**分からない**（頁どうしが食い違っていて、手元でも試していないため）。
  - 二つの頁が UTF-16LE と書いているので、5.1 の `>` は UTF-16LE と考えるのが多い方の見方。

## 2. 5.1 が BOM の無い UTF-8 の .ps1 を読む時

- **答え：ANSI のコードページ（日本語の Windows なら CP932 / Shift_JIS）として読む**
  - [AC-5.1] に "ANSI is also what the PowerShell engine uses when it reads source code from files" と書いてある。
  - 同じく [AC-5.1] に "Without the BOM, Windows PowerShell misinterprets your script as being encoded in the legacy "ANSI" codepage" と書いてある。
  - [FE] にも "PowerShell 5.1 and below … defaults to Windows-1252 encoding when there's no BOM" と書いてある。これは en-US の機械の例なので、日本語の機械では CP932 になる。この部分は推し量り。
  - 元は二つ。
- **`Get-Content` の既定も `Default`（ANSI）**。[AC-5.1] と [GC-5.1] に書いてある。
- **字が化ける形**
  - [AC-5.1] には "may break in Windows PowerShell if the file contains non-Ascii characters" と "save them as UTF-8 with BOM" と書いてある。
  - 日本語の注釈や字が具体的にどう化けるかは、頁に書いていない。
  - 次の二つは推し量りで、頁には無い。UTF-8 の 3 バイトの字を CP932 の 2 バイトずつに切って読むので、意味の無い漢字の並びになる。切れ目がずれると、閉じの引用符や改行を飲み込んで構文の誤りになる事もある。
  - 具体的な化け方は **分からない**（公式の頁に例が無いため）。
- **直し方**：UTF-8 の BOM 付きで保存する。[AC-5.1] に書いてある。

## 3. `$OutputEncoding` と `[Console]::OutputEncoding`

- **外の命令へ渡す時（PowerShell → node.exe などへのパイプ）：`$OutputEncoding` が効く**
  - [PV-5.1] と [PV-7.5] に "Determines the character encoding method that PowerShell uses when piping data into native applications" と書いてある。
  - [AC-5.1] と [AC-7.5] には、外の命令とのやり取りに効くもので、ファイルへの書き出しには効かないと書いてある。
  - 元は二つ以上。
- **5.1 の既定は ASCIIEncoding**
  - [PV-5.1] に書いてある。ASCII なので日本語は `?`（0x3F）になる。
  - 頁の例でも、é が 3F になって出ている。
  - 同じ頁に「windows-1252 になる」とも書いてあって、少し食い違っている。
  - 元は一つなので**未確かめ**。
- **`$OutputEncoding` は `[Console]::InputEncoding` に合わせるのがよい**：[PV-5.1] と [PV-7.5] に書いてある。
- **外の命令から受ける時（node.exe の出力を PowerShell が字にする時）：分からない**
  - 一般には `[Console]::OutputEncoding` が効くと言われている。
  - しかし、読んだ公式の頁（[AC-5.1]・[AC-7.5]・[PV-5.1]・[PV-7.5]・[FE]・[RD-5.1]）のどれにも、その事を書いた文が無かった。
  - [PV] の頁の終わりの方は要約でしか読めていない。

## 4. PowerShell 7 で何が変わったか

- **答え：既定は BOM の無い UTF-8（utf8NoBOM）になった**
  - [AC-5.1] に "PowerShell (v6 and higher) defaults to `utf8NoBOM` for all text output" と書いてある。
  - [AC-7.5] に "PowerShell defaults to `utf8NoBOM` for all output" と書いてある。
  - [FE] にも "In PowerShell 6+, the default encoding is UTF-8 without BOM on all platforms" と書いてある。
  - 元は三つ。
- **`utf8` の意味が逆になった**
  - 7 では `utf8` は BOM 無しになった（[AC-7.5]）。5.1 では BOM 付き。
  - BOM 付きにしたい時は `utf8BOM`、BOM 無しをはっきり言いたい時は `utf8NoBOM` を使う。
  - 7.4 から `ansi` も足された。
  - 元は [AC-7.5] だけなので**未確かめ**。
- **`$OutputEncoding` の既定は UTF8Encoding になった**
  - [PV-7.5] に書いてある。5.1 の ASCII からの変わり目。
  - 頁の例では 'café' が `63 61 66 C3 A9` と出ていて、BOM は付いていない。
  - 元は一つなので**未確かめ**。
- **7 の `>` の既定**
  - 頁にはっきりした文は無い。
  - 「all output」が utf8NoBOM なので `>` も同じと推し量れるが、`>` について書いた文としては **分からない**。

---

**一言で言うと**
- 5.1 で日本語を入れた .ps1 は、UTF-8 の BOM 付きで保存する。
- 5.1 でファイルに書く時は `-Encoding utf8` を付ける（BOM が付く）。
- BOM の無い UTF-8 が要る時は 5.1 では難しい。7（pwsh）を使う。
- 外の命令へ日本語を渡す時は、5.1 では `$OutputEncoding` を UTF-8 にしておかないと `?` になる。
- 外の命令から受ける時にどちらが効くかは、公式の頁では確かめられなかった。
