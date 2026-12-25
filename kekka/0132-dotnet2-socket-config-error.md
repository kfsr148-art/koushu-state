# kekka 0132-dotnet2-socket-config-error.md

2026-12-26 08:52 / machine: second

済み

一番よくある訳と、読むだけで見分ける一手：**多くは CLR 2.0 側の `machine.config`（`%WINDIR%\Microsoft.NET\Framework(64)\v2.0.50727\CONFIG\machine.config`）が壊れているか、XML として正しくない字が入っている事です。** 見分けるには、落ちた直後に `$Error[0].Exception` から `InnerException` を辿り、`Filename` と `Line` を読みます。そこに壊れたファイルの道と行が出ます。

---

## 1. 2.0 で UdpClient / TcpClient を作る所で ConfigurationErrorsException が出る、よく書かれている訳

**答え**
- **なぜ網の器を作るだけで構成ファイルを読むのか。** .NET の `Socket` のコンストラクタは `InitializeSockets()` を呼んだ後、`SettingsSectionInternal.Section.IPProtectionLevel` を読みます。これは構成の `system.net` の設定です。そのため初めて器を作る時に構成の仕組みが立ち上がり、そこで壊れたファイルに当たると「構成システムを初期化できませんでした」になります。
  - ただし読めたのは .NET 4.x の公開ソースの最初の約1000行だけで、`InitializeSockets()` の中身は読めていません。CLR 2.0 の System.dll も同じ形かは**未確かめ**です。
- **訳1：machine.config の壊れ（2.0 で一番よく書かれている）。** Microsoft の記事に、.NET 3.5／WCF の更新の後に `v2.0.50727\Config\machine.config` へ不正な中身が残る例があります。
  - 典型の字は `Unrecognized configuration section system.serviceModel. (…\v2.0.50727\Config\machine.config line 146)` と `A section using 'configSource' may contain no other attributes or elements.` です。
  - 他に、Config 置き場の権限不足（`Access to the path ... machine.config is denied`）や、NUL 字の混入による壊れの報告もあります。
- **訳2：利用者ごとの user.config の壊れ。** Microsoft の記事では、壊れた user.config があると、その利用者だけで .NET の物が起動時に落ちます。
  - 記録には Event ID 5000、`clr20r3`、`P4 system.configuration`、`P5 2.0.0.0` が残ります。
  - 他の頁で報告されている内側の字は `Root element is missing`、`hexadecimal value 0x00, is an invalid character`（中身が NUL 字で埋まった物）です。
  - 網の器を作るだけで user.config まで読み込まれるのかは**分からない**です。user 範囲の設定を読む時だけ読まれる様にも思えますが、確かめた頁がありません。
- **訳3：`powershell.exe.config` の壊れ。** 物の構成ファイルは `<物の名>.exe.config` という名で、machine.config の次に読まれます。PowerShell の場合は `$PSHOME\powershell.exe.config` です。ただ、PowerShell の .config が壊れたためにこの例外が出たという公式の頁は見付かりませんでした（**未確かめ**）。

**元の URL**
- https://learn.microsoft.com/en-us/archive/blogs/wenlong/why-does-machine-config-contain-invalid-xml-content-after-installing-net-3-5-patches
- https://learn.microsoft.com/en-us/troubleshoot/developer/dotnet/framework/installation/applications-crash-at-startup
- https://github.com/microsoft/referencesource/blob/master/System/net/System/Net/Sockets/Socket.cs
- https://learn.microsoft.com/en-us/dotnet/framework/configure-apps/
- https://www.veeam.com/kb1199
- https://epiusers.help/t/configuration-system-failed-to-initialize/41474
- https://techcommunity.microsoft.com/t5/microsoft-teams/microsoft-teams-error/m-p/1525549

## 2. 同じ機械でも 5.1（CLR 4）では出ない時、どの違いが効くか

**答え**
- 一番効く違いは **machine.config が版ごとに別のファイルである事**です。machine.config は「その実行環境を入れた置き場の Config」にあると公式に書かれています。
  - CLR 2.0 は `v2.0.50727\CONFIG\machine.config` を読みます。
  - CLR 4 は `v4.0.30319\CONFIG\machine.config` を読みます。
  - 32ビットは `Framework`、64ビットは `Framework64` の下で、これも別のファイルです。
  - よって「2.0 だけで落ちる」なら、v2.0.50727 側（使っているビット数の方）が一番怪しいです。上の WCF 3.5 の例も v2.0 側だけの壊れでした。
- 版ごとの道（v2.0.50727 と v4.0.30319）は、確かめた公式の頁には並べて書かれていませんでした。一般によく知られた置き場で、v2.0 側は上の Microsoft の頁に出てきます。4.0 側の例は Microsoft Q&A にあります。
- user.config は、物の名・版ごとの置き場（`…\Local Settings\Application Data\<物の名>\…\user.config`）にあります。2.0 と 5.1 で別のファイルを読むか同じ物を読むかは**分からない**です（確かめた頁なし）。
- `powershell.exe.config` は 2.0 と 5.1 で同じファイルを読むと考えられます。それなら、このファイルの違いで「片方だけ落ちる」事は起きにくい筈ですが、**未確かめ**です。

**元の URL**
- https://learn.microsoft.com/en-us/dotnet/framework/configure-apps/
- https://learn.microsoft.com/en-us/archive/blogs/wenlong/why-does-machine-config-contain-invalid-xml-content-after-installing-net-3-5-patches
- https://learn.microsoft.com/en-us/answers/questions/1690386/how-to-fix-parser-returned-error-0x80004005-for-mi

## 3. どの構成ファイルが壊れているかを、読むだけで見分ける手

**答え**
- **例外の中身を読む。** ConfigurationErrorsException 系の例外には、壊れたファイルの道（`Filename`）と行（`Line`）が入っています。Wenlong の頁の字も `(…machine.config line 146)` と、道と行が付く形です。落ちた後に `$Error[0].Exception` から `InnerException` を辿って `Message`・`Filename`・`Line` を読めば、どのファイルの何行目か分かります。
  - `Filename`・`Line` を持つ事は型の性質から書いています。公式の頁で文字通り確かめた訳ではありません。
- **典型の字で見分ける。**

| 字 | 疑う物 |
|---|---|
| `Unrecognized configuration section …` | machine.config に余計な節が残っている（WCF 3.5 の例） |
| `A section using 'configSource' may contain no other attributes or elements.` | 同上（WCF 3.5 の例） |
| `Root element is missing` | user.config などが空か途中で切れている |
| `hexadecimal value 0x00, is an invalid character` | NUL 字の混入 |
| `Access to the path … machine.config is denied` | 置き場の権限 |

- **読む道**（中を開いて読むだけ）
  - `%WINDIR%\Microsoft.NET\Framework\v2.0.50727\CONFIG\machine.config`
  - `%WINDIR%\Microsoft.NET\Framework64\v2.0.50727\CONFIG\machine.config`
  - `$PSHOME\powershell.exe.config`
  - 利用者の `%LOCALAPPDATA%` の下の user.config
- **事象の記録を読む。** user.config の壊れなら、Event ID 5000 で `P4 system.configuration` が残ります。

**元の URL**
- https://learn.microsoft.com/en-us/archive/blogs/wenlong/why-does-machine-config-contain-invalid-xml-content-after-installing-net-3-5-patches
- https://learn.microsoft.com/en-us/troubleshoot/developer/dotnet/framework/installation/applications-crash-at-startup
- https://epiusers.help/t/configuration-system-failed-to-initialize/41474

## 4. 構成ファイルを触らずに、名前引きと 443 への繋ぎを試す別の道（2.0 で）

**答え**
- **名前引き：** `nslookup` は .NET を使わない Windows の道具なので、構成の壊れの影響を受けない筈です。出力の `Name:` と `Address(es):` の行を読めば足ります。この点は一般の知識で、確かめた頁はありません（**未確かめ**）。
  - .NET の `System.Net.Dns.GetHostAddresses` は、`<ipv6 enabled>` など `system.net` の設定に関わる型です。同じ構成を読む恐れがあるので、別の道としては当てになりません（**未確かめ**）。
- **ping：** `Test-Connection` は PowerShell 2.0 にあり、中身は WMI の `Win32_PingStatus` です（`Get-WmiObject Win32_PingStatus` と同じ）。.NET の網の型を通らないので、構成の壊れを避けて相手に届くかを見られる見込みがあります。ただし ICMP だけで、443 は試せません。
- **443 への繋ぎ：** 2.0 の中には、.NET の網の器を使わずに TCP 443 を試す組み込みの道は**分からない**です。
  - `Test-NetConnection -Port 443` は 4.0 からの物で、2.0 にはありません。ただし公式に「4.0 以上」と書いた頁は見付かっていません。
  - 同じ機械で 5.1（CLR 4）が正しく動くなら、そちらで `Test-NetConnection` を使うのが一番素直な別の道です。

**元の URL**
- https://learn.microsoft.com/en-us/previous-versions/dd315259(v=technet.10)
- https://msdn.microsoft.com/en-us/library/aa394350.aspx
- https://learn.microsoft.com/en-us/powershell/module/nettcpip/test-netconnection
- https://www.serverwatch.com/guides/powershells-test-netconnection-a-versatile-tool-for-network-diagnostics/
- https://learn.microsoft.com/dotnet/framework/configure-apps/file-schema/network/defaultproxy-element-network-settings

---

手元では何も変えず、何も入れていません。外の頁に書いてある命令は一つも走らせていません。winhelponline の頁（PowerShell が machine.config の解析の誤りで閉じる例）は 403 で読めませんでした。
