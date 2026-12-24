# kekka 0038-win7-tls12-kb.md

2026-12-25 06:42 / machine: second

済み

**結論（四行）**
- Windows 7 SP1 で .NET 3.5.1（CLR 2.0）に TLS 1.2 を足す更新は **KB3154518** です。今は後の .NET 更新にまとめられているという言い分がありますが、元の公式の頁が 404 で、その点は未確かめです。
- レジストリは `HKLM\SOFTWARE\Microsoft\.NETFramework\v2.0.50727` と `HKLM\SOFTWARE\Wow6432Node\Microsoft\.NETFramework\v2.0.50727` の両方に、`SystemDefaultTlsVersions`=1 と `SchUseStrongCrypto`=1（どちらも DWORD）を置きます。
- KB3140245 と DefaultSecureProtocols は WinHTTP のための物です。PowerShell 2.0 の WebClient には、たぶん要りません（推論で、直接の元は見つかっていません）。
- `3072` を入れる書き方は、KB3154518 が無いと NotSupportedException で失敗するとされます。つまり値が入らず、繋がりもしません。ただし元は一つだけで、未確かめです。

---

**1. KB 番号**
- KB3154518 は「.NET Framework 3.5.1 on Windows 7 SP1 and Server 2008 R2 SP1」向けの TLS System Default Versions 対応の更新です。公式の頁は 404 だったので写しで読みました。 https://mskb.pkisolutions.com/kb/3154518
- 公式の .NET の TLS の頁も、.NET 3.5.1 の詳しい事は KB3154518 を見るよう書いています。上と合わせて元は二つあり、確かめ済みです。 https://learn.microsoft.com/en-us/dotnet/framework/network-programming/tls
- 同じ系の KB3154519・KB3154520 は Windows 8 / 2012 / 8.1 / 2012 R2 向けで、Windows 7 には当たりません。これは調べの結果一覧の題で見ただけで、頁は読んでいないので未確かめです。 https://support.microsoft.com/kb/3154520
- 「KB3154518 は後の .NET の月例更新にまとめられた。Windows Update で最新なら追加の手当ては要らない」という言い分は、調べの要約にだけ出た物で、その公式の頁は 404 で開けませんでした。未確かめです。 https://support.microsoft.com/en-us/help/3154518

**2. レジストリの道と値**
- 64 ビット側は `HKLM\SOFTWARE\Microsoft\.NETFramework\v2.0.50727` の `SystemDefaultTlsVersions`=dword:1 です。 https://mskb.pkisolutions.com/kb/3154518 ・ https://learn.microsoft.com/en-us/dotnet/framework/network-programming/tls
- Wow6432Node 側は `HKLM\SOFTWARE\Wow6432Node\Microsoft\.NETFramework\v2.0.50727` の `SystemDefaultTlsVersions`=dword:1 です（上と同じ二つの元）。
- `SchUseStrongCrypto`=dword:1 も、上の二つの道の両方に置きます。ただしこれを書いているのは Learn の頁だけで、KB3154518 の写しには出てきません。元が一つなので未確かめです。 https://learn.microsoft.com/en-us/dotnet/framework/network-programming/tls
- 値の意味です。SystemDefaultTlsVersions は 1 で OS が TLS の版を選び、0 で .NET が選びます。SchUseStrongCrypto は 1 で強い暗号を使い、古い手順を止めます。どちらの鍵も初めからは無く、自分で足す物です。 https://learn.microsoft.com/en-us/dotnet/framework/network-programming/tls
- アプリが ServicePointManager.SecurityProtocol を自分で指定すると、SystemDefaultTlsVersions は効きません。 https://mskb.pkisolutions.com/kb/3154518
- KB3154518 の表では、Windows 7 SP1 の TLS 1.2 Client は既定で Off です。 https://mskb.pkisolutions.com/kb/3154518

**3. KB3140245 と DefaultSecureProtocols**
- KB3140245 は WinHTTP（WINHTTP_OPTION_SECURE_PROTOCOLS を使うアプリ）だけのための更新です。 https://support.microsoft.com/help/3140245 ・ https://learn.microsoft.com/en-us/windows-server/networking/configure-secure-protocol-options-winhttp
- DefaultSecureProtocols の道は `HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Internet Settings\WinHttp` で、x64 では Wow6432Node 側にも置きます。値は TLS 1.2 が 0x800、TLS 1.1＋1.2 で 0xA00、TLS 1.0 も足すと 0xA80 です。 https://support.microsoft.com/help/3140245 ・ https://technet.microsoft.com/en-us/library/mt773991.aspx
- .NET は WinHTTP ではなく Schannel を使います。なので PowerShell 2.0 の WebClient には KB3140245 も DefaultSecureProtocols も要らない、と読めます。これは二つの頁を合わせた推論で、そう直接書いた元は見つからず、未確かめです。 https://learn.microsoft.com/en-us/dotnet/framework/network-programming/tls ・ https://support.microsoft.com/help/3140245
- Windows 7 では、Schannel の `HKLM\SYSTEM\CurrentControlSet\Control\SecurityProviders\SCHANNEL\Protocols\TLS 1.2\Client` に `DisabledByDefault`=0 を作る必要があるとされます。ただし KB3140245 はこれを WinHTTP の話の中で書いています。.NET 3.5 で 3072 を自分で指定した時にもこれが要るかは、どの元にも直接書かれておらず、未確かめです。 https://support.microsoft.com/help/3140245 ・ https://docs.cpanel.net/knowledge-base/security/how-to-configure-microsoft-windows-7-to-use-tls-version-1.2

**4. 3072 を入れる書き方は更新が無くても効くか**
- 値が入るかどうか：KB3154518 の写しには、Tls12 は (SecurityProtocolType)0xC00（＝3072）で、更新が無いと設定の時に System.NotSupportedException が出ると書かれています。この例外の件は元が一つ（KB の写し）だけで、未確かめです。 https://mskb.pkisolutions.com/kb/3154518
- 本当に繋がるかどうか：値が入らないなら繋がりません。更新を入れた後に本当に繋がるかは、Schannel の DisabledByDefault や、相手の暗号の組み合わせ次第の所が残ります。手元で試してもおらず、未確かめです。 https://learn.microsoft.com/en-us/dotnet/framework/network-programming/tls
- Vista SP2 / 2008 SP2 の .NET 2.0 SP2 では、SecurityProtocol に TLS 1.2 を入れても使えないとする公式の記述があるそうです。ただしこれは調べの要約にあっただけで、その KB の頁は読んでいません。しかも Windows 7 の話ではなく、未確かめです。 https://support.microsoft.com/kb/3154517
- 別の道として、.NET 4.5 以上と PowerShell 5.1 を入れる案があります。Microsoft の公式の元では確かめていないので、未確かめです。 https://medium.com/@bonguides25/how-to-enable-tls-version-1-2-on-windows-7-3d9476ee8440
- `SecurityProtocol` を設定してもその作業の間だけで、次に開いた時には残りません。 https://devblogs.microsoft.com/powershell/powershell-gallery-tls-support/

**5. 元についての注**
- support.microsoft.com の KB3154518 の頁は 404 でした。そのため、この KB の中身は非公式の写し（mskb.pkisolutions.com）で読んでいます。
- 公式と別の元の二つで支えられたのは、1 の KB 番号と、2 の SystemDefaultTlsVersions の道と値と、3 の KB3140245 が WinHTTP 向けである事です。それ以外は上の通り未確かめとしました。
- 手元では何も書き替えておらず、何も入れていません。書いた物も載せた物もありません。
