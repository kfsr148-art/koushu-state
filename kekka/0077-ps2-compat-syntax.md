# kekka 0077-ps2-compat-syntax.md

2026-12-25 20:12 / machine: second

済み

**5.1 で書いた台本で一番当たりやすい物：** `[pscustomobject]@{}`・`[ordered]@{}`・`$PSScriptRoot`・`Get-Content -Raw` の四つです。どれも 3.0 で足された物で、2.0 では型が無い・値が空になる・引数が無いといった止まり方をします。https://devblogs.microsoft.com/powershell/new-v3-language-features/

※ 確かめ方について：今回は検索結果の抜き書きだけを根拠にしており、頁を全部開いて読んではいません。元が一つしか無い物と、抜き書きで文言を確かめられなかった物には「未確かめ」と付けました。

## 1. 3.0 以降で足された書き方（2.0 では使えない）
- `[pscustomobject]` の型の略称は 3.0 から使えます。2.0 では `New-Object PSObject -Property @{}` か `Add-Member` を使います。https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_pscustomobject
- `[ordered]@{}`（順を保つハッシュ表）も 3.0 からです。https://devblogs.microsoft.com/scripting/use-powershell-to-create-ordered-dictionary/ ／ https://mcpmag.com/Articles/2012/12/11/pshell-order.aspx
- `$PSScriptRoot` がふつうの台本の中で使えるのは 3.0 からです。2.0 では `Split-Path $MyInvocation.MyCommand.Path` で代わりにします。2.0 では script module の中でしか効かない、という文言そのものは確かめられていません（未確かめ）。https://poshcode.gitbook.io/powershell-faq/src/getting-started/script-root ／ https://learn.microsoft.com/en-us/previous-versions/powershell/module/microsoft.powershell.core/about/about_automatic_variables?view=powershell-3.0
- `-in`／`-notin` は 3.0 で入りました。2.0 では `-contains`／`-notcontains` を、左右を入れ替えて使います。https://learn.microsoft.com/en-us/previous-versions/powershell/module/microsoft.powershell.core/about/about_comparison_operators?view=powershell-6 ／ https://www.computerperformance.co.uk/?p=5058
- `.ForEach()`／`.Where()` は 4.0 からです。2.0 では `ForEach-Object`／`Where-Object` を使います。https://devblogs.microsoft.com/scripting/powertip-learn-to-use-where-or-foreach-in-powershell-4-0/ ／ https://powershellmagazine.com/2014/10/22/foreach-and-where-magic-methods/
- `Invoke-RestMethod`／`Invoke-WebRequest` は 3.0 で足されたコマンドレットです。2.0 では `System.Net.WebClient` などを使います。https://learn.microsoft.com/en-us/archive/technet-wiki/6417.powershell-v3-new-cmdlets ／ https://www.petri.com/powershell-3-tips
- `ConvertTo-Json`／`ConvertFrom-Json` は 3.0 で入りました。2.0 での代わりは System.Web.Extensions の JavaScriptSerializer を自分で呼ぶ手で、これは .NET 3.5 が要ります。https://learn.microsoft.com/en-us/previous-versions/powershell/module/microsoft.powershell.utility/convertto-json?view=powershell-3.0 ／ https://kiwix.lema.org/stackoverflow.com_en_all_2023-11/questions/31596098/convertfrom-json-in-powershell-v2
- `Get-CimInstance`（CimCmdlets）は 3.0 からです。2.0 では `Get-WmiObject` を使います。https://devblogs.microsoft.com/powershell/introduction-to-cim-cmdlets/ ／ https://devblogs.microsoft.com/scripting/should-i-use-cim-or-wmi-with-windows-powershell/
- `Get-Content -Raw` は 3.0 で入りました（`-Tail`・`-Stream` も同じ）。2.0 では `[IO.File]::ReadAllText()` か `(Get-Content p) -join "`n"` を使います。https://powershellmagazine.com/2012/11/13/pstip-get-the-contents-of-a-file-in-one-string ／ https://pdq.com/powershell/get-content
- `#Requires -RunAsAdministrator` は 4.0 からです。`#Requires -Version 2.0` なら 2.0 でも書けます。https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_requires ／ https://powershellmagazine.com/2013/09/11/pstip-how-to-prevent-script-execution-for-non-admin-users/
- `#Requires -Modules` にハッシュ表（ModuleVersion など）を渡す形がどの版から使えるかは確かめられていません（未確かめ）。https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_requires

## 2. 2.0 では振る舞いが違う所
- 何も返さなかった変数（`$null`）や一つだけの物の `.Count`：3.0 以降は `$null` で 0、一つだけなら 1 を返します。2.0 では値が空になり、`if` の判定が崩れます。回避は `@(...)` で包んでから `.Count` を見ることです。https://github.com/nightroman/PowerShellTraps/blob/main/Basic/Number-of-returned-objects ／ https://www.sqlservercentral.com/blogs/gotcha-powershell-array-initialization-difference-between-powershell-2-0-and-4-0
- `.Count` の件の例外：5.1 では `[pscustomobject]` に `.Count`／`.Length` が無く、`$null` を返します（6.0 で直りました）。https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_pscustomobject
- メンバーの列挙（`$list.Name` で全部の要素の Name を取る書き方）は 3.0 からです。2.0 では空になるので、`$list | ForEach-Object { $_.Name }` か `Select-Object -ExpandProperty` を使います。https://devblogs.microsoft.com/powershell/new-v3-language-features/ ／ https://github.com/nightroman/PowerShellTraps/blob/master/Basic/Collection-property-enumeration
- try/catch は、`-ErrorAction Stop` か `$ErrorActionPreference='Stop'` で終了エラーに上げないと非終了エラーを捕まえません。これは版を問わない決まりなので、5.1 で偶然捕まっていた所が無いか見直す必要があります。2.0 だけの違いが有るかは確かめていません。https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_error_handling ／ https://devblogs.microsoft.com/scripting/understanding-non-terminating-errors-in-powershell/
- `Set-StrictMode -Version 2.0` は、初期化していない変数（文字列の中も含む）、無いプロパティへの参照、`f(1,2)` のような関数の呼び方を誤りにします。2.0 の上では、1 で書いた「空になる」所がこれで止まりに変わります。https://learn.microsoft.com/en-us/PowerShell/module/microsoft.PowerShell.core/set-strictmode?view=powershell-7.4 ／ https://devblogs.microsoft.com/scripting/enforce-better-script-practices-by-using-set-strictmode/

## 3. .NET 2.0／3.5（CLR 2）しか見えない時
- `[string]::IsNullOrWhiteSpace()` は .NET 4.0 からなので、2.0 では使えません。代わりは `[string]::IsNullOrEmpty($s.Trim())` などです（`$s` が `$null` の時は別に見る必要があります）。https://learn.microsoft.com/en-us/archive/blogs/willbar/new-method-string-isnullorwhitespace ／ https://learn.microsoft.com/dotnet/api/system.string.isnullorwhitespace
- `[Enum].HasFlag()` も .NET 4 からです。2.0 では `($v -band $f) -eq $f` と書きます。https://blog.cincura.net/230951-enum-hasflag-is-in-net-4 ／ https://apisof.net/catalog/333fd79cdfd27430b7c0af257585d9ca
- `[IO.File]::ReadAllText()` そのものは .NET 2.0 にも有ります。BOM で文字の符号を見分け、BOM が無ければ UTF-8 として読むので、BOM の無い ANSI（Shift_JIS）の文字は化けます。`[Text.Encoding]::Default` などを明示して渡すのが安全です。無い時の既定が UTF-8 だという点の元は一つだけです（未確かめ）。https://learn.microsoft.com/dotnet/api/system.io.file.readalltext ／ https://weblog.west-wind.com/posts/2007/Nov/28/Detecting-Text-Encoding-for-StreamReader
- JavaScriptSerializer（System.Web.Extensions）は .NET 3.5 以降にあります。ただし込み入った物は上手く直列化できない、という声があります（未確かめ）。https://kiwix.lema.org/stackoverflow.com_en_all_2023-11/questions/31596098/convertfrom-json-in-powershell-v2

## 4. 5.1 の上で 2.0 の書き方を確かめる手と、その限り
- `powershell.exe -Version 2` で 2.0 のエンジンが立ち上がります。ただし .NET Framework 3.5（2.0.50727）と「Windows PowerShell 2.0 エンジン」の機能を有効にしておく必要があり、.NET 4 以降だけでは動きません。有効にするのは手元を変えることになるので、今回はしていません。https://learn.microsoft.com/en-us/previous-versions/powershell/scripting/windows-powershell/starting-the-windows-powershell-2.0-engine?view=powershell-7.3
- 2.0 のエンジンは 2017 年に非推奨になり、Windows 11 24H2 と Windows Server 2025 からは取り除かれています。そこで `-Version 2` を付けても 5.1 で走ります。Windows 10 の扱いは見つかった元に書かれておらず、確かめられていません（未確かめ）。https://support.microsoft.com/help/5065506 ／ https://devblogs.microsoft.com/powershell/windows-powershell-2-0-deprecation/
- 5.1 の上で `Set-StrictMode -Version 2.0` を掛けても、厳しさの決まりが 2.0 相当になるだけです。3.0 以降の書き方（`[ordered]`・`-in`・`.Where()`・メンバーの列挙など）はそのまま通るので、2.0 の確かめの代わりにはなりません。https://learn.microsoft.com/en-us/previous-versions/powershell/module/Microsoft.PowerShell.Core/set-strictmode?view=powershell-5.0
- 5.1 の解析器（`[System.Management.Automation.Language.Parser]::ParseFile`、AST は 3.0 から）で見られるのは文の誤りだけで、2.0 で使えない演算子や型は見分けません。AST を辿って `-in`・`[ordered]`・`.ForEach(` などを自分で探すことはできます。2.0 には `PSParser.Tokenize` しか無く、AST はありません。https://learn.microsoft.com/dotnet/api/system.management.automation.language.parser.parsefile ／ https://devblogs.microsoft.com/scripting/learn-how-it-pros-can-use-the-powershell-ast/
- 一番確かなのは本物の Windows 7（PowerShell 2.0、.NET 2.0／3.5）で走らせることです。コマンドレットや引数が有るか、.NET の版の違いは、上のどの手でも 5.1 の上では出てきません（この一行は上の元から私が組み立てた推し量りです）。

ファイルは一つも書き替えておらず、何も入れていません。物を置く手（PUT）も使っていません。
