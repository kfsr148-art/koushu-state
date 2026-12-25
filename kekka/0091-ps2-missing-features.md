# kekka 0091-ps2-missing-features.md

2026-12-25 23:37 / machine: second

済み

# 0091 PowerShell 2.0 で使えない書き方の一覧

調べたのは Microsoft の公式の頁（learn.microsoft.com）だけです。命令は一つも走らせていません。

**確かめの印**
- 「確かめ済み（2元）」は、Microsoft の頁二つで版が合った物です。
- 「未確かめ」は、元が一つだけの物です。
- 「新機能の頁」は Windows PowerShell 5.0 の新機能の頁です。取り込みの途中で切れたため、3.0 の節は文の要約だけで読みました。この頁だけを元にした行は弱い元です。
- 「2.0 での代わり」の多くは頁の文ではなく、私の知っている事から書きました。頁に無い物には【頁外】と付けました。

## 1. 命令（cmdlet）

- ConvertFrom-Json｜3.0（"This cmdlet was introduced in PowerShell 3.0."）｜.NET 3.5 の `System.Web.Script.Serialization.JavaScriptSerializer` を使う（`Add-Type -AssemblyName System.Web.Extensions` で読み込む。ただし Add-Type も 2.0 にあるかは未確かめ）。または自分で字を切り分ける【頁外】｜https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/convertfrom-json?view=powershell-5.1 ・ 新機能の頁（3.0 の新しい命令の中にある）｜確かめ済み（2元、片方は要約）
- ConvertTo-Json｜3.0（"introduced in Windows PowerShell 3.0."）｜JavaScriptSerializer の `.Serialize()`、または字をつなげて作る【頁外】｜https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/convertto-json?view=powershell-5.1｜未確かめ
- Invoke-RestMethod｜3.0（"This cmdlet is introduced in Windows PowerShell 3.0."）｜`New-Object System.Net.WebClient` の `.DownloadString()` / `.UploadString()` の後に JSON を自分で解く【頁外】｜https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/invoke-restmethod?view=powershell-5.1 ・ 新機能の頁（要約）｜確かめ済み（2元、片方は要約）
- Invoke-WebRequest｜3.0（"This cmdlet was introduced in Windows PowerShell 3.0."）｜`System.Net.WebClient`、または `[System.Net.HttpWebRequest]`【頁外】｜https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/invoke-webrequest?view=powershell-5.1｜未確かめ
  - 参考：同じ頁に、2025-12-09 の更新の後は `-UseBasicParsing` を付けないと確かめの問いが出る、と書いてあります（5.1 の話）。
- Get-Content -Raw｜3.0（"This parameter was introduced in PowerShell 3.0."）｜`[System.IO.File]::ReadAllText($p)` か `(Get-Content $p) -join "`r`n"`【頁外】
  - 注意：.NET の関数は相対の道筋をプロセスの今の場所で解くので、`(Resolve-Path $p).Path` で絶対の道筋にして渡します【頁外】。
  - 元：https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-content?view=powershell-5.1｜未確かめ
- Set-Content -NoNewline｜5.0（新機能の頁 5.0 節の原文："The Out-File, Add-Content, and Set-Content cmdlets now have a new -NoNewline parameter."。命令の頁には版が書いていない）｜`[System.IO.File]::WriteAllText($p, $s, $enc)`【頁外】｜https://learn.microsoft.com/en-us/powershell/scripting/whats-new/what-s-new-in-windows-powershell-50｜未確かめ
- Out-File -NoNewline｜5.0（上と同じ一文）｜同じく `WriteAllText`。足していくなら `[System.IO.File]::AppendAllText`【頁外】｜上と同じ URL｜未確かめ
- Add-Content -NoNewline｜5.0（上と同じ一文）｜`AppendAllText`【頁外】｜上と同じ URL｜未確かめ
- Where-Object の短い書き方（`Where Name -eq x`）と -EQ・-In などの比べの引数｜3.0（"The simplified syntax was introduced in Windows PowerShell 3.0." と、各引数の "This parameter was introduced in Windows PowerShell 3.0."）｜`Where-Object { $_.Name -eq 'x' }`｜https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/where-object?view=powershell-5.1 ・ 新機能の頁（短い書き方は 3.0、と要約にある）｜確かめ済み（2元、片方は要約）

## 2. 言葉の書き方

- [ordered]｜3.0（"The [ordered] type accelerator was introduced in PowerShell 3.0."）｜`$h = New-Object System.Collections.Specialized.OrderedDictionary` の後に `$h.Add('k','v')`【頁外】｜https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_hash_tables?view=powershell-5.1 ・ 新機能の頁（"ordered dictionaries"、要約）｜確かめ済み（2元、片方は要約）
- [pscustomobject]@{...}｜3.0（"The [pscustomobject] type accelerator was added in PowerShell 3.0."）
  - 2.0 での代わり：`New-Object PSObject -Property $h`。ただし並びは守られないので、並びが要る時は `Add-Member -MemberType NoteProperty` を順に足すか、`Select-Object` で並べ直す【頁外】
  - 参考：並びが守られるのは、ハッシュの字そのものを直に型変換した時だけ、と頁にあります。
  - 元：https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_pscustomobject?view=powershell-5.1 ・ 新機能の頁（"PSCustomObject casting"、要約）｜確かめ済み（2元、片方は要約）
- `[型名]@{...}`（ハッシュを型に変えてオブジェクトを作る）｜3.0（"This feature was added in PowerShell version 3.0"）｜`New-Object 型名` の後に性質を一つずつ入れる【頁外】｜https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_object_creation?view=powershell-5.1｜未確かめ
- `[型名]::new()`｜5.0（同じ頁の静的 new() の節："This feature was added in PowerShell 5.0"）｜`New-Object 型名 引数`｜上と同じ URL｜未確かめ
- class / enum の言葉｜5.0（"Class, Enum, and other keywords have been added"）｜無い。C# は Add-Type で入れる（2.0 にあるかは未確かめ）か、PSObject で代える【頁外】｜新機能の頁 5.0 節｜未確かめ
- -in / -notin｜3（"The -in and -notin operators were introduced in PowerShell 3"）｜左右を入れ替えて `$list -contains $x` / `$list -notcontains $x`｜https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_comparison_operators?view=powershell-5.1｜未確かめ
- $PSItem｜3.0（新機能の頁の要約に "PSItem automatic variable" とある。about_Automatic_Variables には版が書いていない）｜`$_`｜新機能の頁｜未確かめ（要約だけが元）
- .Where({...})｜4.0（新機能の頁 4.0 節の原文："Collection filtering using a method syntax is now supported"）｜`... | Where-Object { ... }`｜新機能の頁｜未確かめ
- .ForEach({...})｜4.0（about_Arrays で版が書いてあるのは引数付きの重ねだけ："This method was added in PowerShell v4."。素の .ForEach() には版の記載が無い）｜`... | ForEach-Object { ... }`｜https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_arrays?view=powershell-5.1｜未確かめ
- メンバーを集まりにまとめて使う書き方（`$list.Name` で全部の Name を取る）｜3.0（"Starting in PowerShell 3.0, the member-access enumeration feature ..."）｜`$list | ForEach-Object { $_.Name }` か `Select-Object -ExpandProperty Name`｜https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_member-access_enumeration?view=powershell-5.1 ・ 新機能の頁（"property enumeration"、要約）｜確かめ済み（2元、片方は要約）
- 一つだけ／空の物に .Count / .Length がある事｜3.0（about_Arrays："Beginning in Windows PowerShell 3.0, a collection of zero or one object ..."）｜`@(...)` で包んでから `.Count` を取る【頁外】｜about_Arrays（上と同じ URL）｜未確かめ
- $using:変数｜3.0（"The Using: scope modifier was introduced in PowerShell 3.0."）｜`-ArgumentList` と `param()` で値を渡す【頁外】｜https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_scopes?view=powershell-5.1 ・ 新機能の頁（要約）｜確かめ済み（2元、片方は要約）
- $PSScriptRoot（モジュールの外の台本で使う）｜3.0（about_Automatic_Variables の中で、3.0 と書いてあるのはこれだけ）｜`Split-Path -Parent $MyInvocation.MyCommand.Definition`（台本の一番上の層で取る）【頁外】｜https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_automatic_variables?view=powershell-5.1｜未確かめ

## 3. [System.Net.WebClient] で HTTPS を TLS 1.2 で読む（.NET 2.0／3.5 の上）

- 値｜Tls12 = 3072（0x0C00）。頁の C# の例に `Tls12 = (SslProtocols)3072;  // For .NET Framework 3.5` とある｜WebClient を作る前に `[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]3072` と書く
  - 3072 を型に変えるこの PowerShell の一行そのものは頁に無く、C# の例から移した物です【頁外】。
  - 元：https://learn.microsoft.com/en-us/dotnet/framework/network-programming/tls｜未確かめ
- 型の名 `[Net.SecurityProtocolType]::Tls12`｜.NET 3.5 には名が無い事がある。頁は "If you can't find the specified protocols in the enum, you can add them as an extension file." と書くだけで、3.5 で名が無いとは言い切っていない｜名ではなく数の 3072 で書く｜上と同じ URL｜未確かめ
- 登録簿の値｜`SystemDefaultTlsVersions`（v2.0.50727 が .NET 3.5 の分。1 で OS に選ばせる）と `SchUseStrongCrypto`（DWORD 1）。頁には "These registry keys don't exist by default. You must add them manually." とある｜—｜上と同じ URL｜未確かめ
  - 書く事は禁じられているので、手を付けていません。
- 要る更新｜頁は Windows 7 SP1 / Server 2008 R2 SP1 向けに KB3154518、Windows 8.1 / Server 2012 R2 向けに 3154520 へ繋いでいる。Server 2012 の番号は頁に無い｜これらの更新が無いと 3072 が効かないとされる。中身は読めていない｜KB の頁はどちらも 404 で読めず｜未確かめ

## 4. Set-StrictMode -Version 2 で落ちる書き方

元はどれも https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/set-strictmode?view=powershell-5.1 の一頁だけなので、全部「未確かめ」です。

- 値を入れていない変数を使う。字の中（`"$x"`）でも落ちる。-Version 1 は字の中なら通す｜前に `$x = $null` などで入れておく
- 無い性質を読む（`$obj.Missing`）｜`$obj.PSObject.Properties['Missing']` で有るか見てから読む【頁外】
  - 2.0 では一つだけの物に `.Count` が無いので、`$x.Count` もここで落ちる、と私は推し量ります。頁の文ではありません。
- 関数を method の様に呼ぶ（`f(1,2)`）｜`f 1 2`
- -Version 3 からは、範囲の外の番号を使う事も禁じる（`$a[99]`）。-Version 2 では止められない。3 より上の数はどれも Latest と同じで、今は 3.0 と同じ決まり
- 頁が警めている事：Latest は版によって中身が変わり得るので、決まった数（2.0）を書く方が良い

## 確かめられなかった物

- KB3154518 と KB3154520 の頁は 404 で読めませんでした。更新の番号と、OS ごとに何が要るかは未確かめです。
- 新機能の頁の 3.0 節は取り込みの途中で切れ、要約でしか読めていません。$PSItem と、命令の中で Invoke-WebRequest が 3.0 の新しい物として挙がっているかは、この頁では確かめられていません。Invoke-WebRequest が 3.0 である事は命令の頁が元です。
- 2.0 で何が「無い」かを、2.0 そのもので走らせて確かめてはいません。走らせないという取り決めの通りです。

ファイルや置き場には何も書いていません。足しのファイルも置いていません。
