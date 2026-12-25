# kekka 0086-ps2-signed-signal.md

2026-12-25 22:12 / machine: second

済み

# 0086 古い Windows（PowerShell 2.0）で短い合図に署名を付ける・確かめる道（読むだけ）

**一番気をつける所：** 署名が正しくても、それだけでは合図が新しいことも一度目であることも分かりません。刻・一度だけの番号・決まった種類を全部署名の中に入れ、受ける側は「署名を時間が一定の比べ方で確かめる → 刻が幅の中か見る → 番号が初めてか見る → 決まった種類の表と照らす」の順で通します。字は命令として走らせません。

手元の物は何も書き替えていません。調べたのは公の頁の検索結果だけで、頁を開いて読み通した物はありません。書いた言い分は、検索結果に出た要旨から取りました。元が一つしか無い物と、私の知識だけで元が無い物には「未確かめ」と付けました。

## 1. .NET 3.5 の HMACSHA256 と、PowerShell 2.0 からの呼び方
- HMACSHA256 は .NET Framework 2.0・3.0・3.5 以降で使えると、公式の頁の対応表に出ています。 https://learn.microsoft.com/dotnet/api/system.security.cryptography.hmacsha256
- 鍵を渡さずに作ると 64 バイトの鍵がその場で作られます。二台で同じ値を出すには、鍵のバイト列を渡して作る必要があります。 https://learn.microsoft.com/dotnet/api/system.security.cryptography.hmacsha256
- ComputeHash はバイト列・Stream・バイト列の一部を受け取れます（HashAlgorithm から受け継いだ物）。 https://msdn.microsoft.com/en-us/library/7a0y9t11(v=vs.95).aspx
- PowerShell では `New-Object System.Security.Cryptography.HMACSHA256` で作り、鍵と合図をバイト列にして ComputeHash に渡し、結果を Base64 か 16 進の字にする形がよく使われています。 https://gist.github.com/jokecamp/2c1a67b8f277797ecdb3
- 鍵のバイト列をそのまま渡すには `-ArgumentList @(,$Key)` と書きます（頭のコンマで、配列がばらばらの引数に分かれないようにする）。（未確かめ） https://www.powershellgallery.com/packages/AnsibleVault/0.2.0/Content/Private/Get-HMACValue.ps1
- 落とし穴：16 進の字で書いた鍵を UTF-8 の字のまま渡すと、他の言語と値が合いません。鍵を字からバイト列に戻す手順を二台でそろえる必要があります（スレッドでは原因までは確かめられていません）。（未確かめ） https://community.veracode.com/s/question/0D53n00008QBG7vCAH/is-there-an-example-of-using-hmac-to-access-the-api-from-powershell
- 一度だけの番号は RNGCryptoServiceProvider.GetBytes で作れます。.NET 3.5 で使え、強い乱数でバイト列を埋めます（新しい .NET ではこの型は古い物扱いですが、3.5 ではこれしかありません）。 https://learn.microsoft.com/en-us/dotnet/api/system.security.cryptography.rngcryptoserviceprovider.getbytes
- 刻を秒の数にする DateTimeOffset.ToUnixTimeSeconds は .NET 4.6 からなので、3.5 では使えません。代わりに `[DateTime]::UtcNow` から 1970-01-01（UTC）を引いた秒数を自分で出します（この書き方そのものは未確かめ）。 https://learn.microsoft.com/dotnet/api/system.datetimeoffset.tounixtimeseconds
- 時間が一定の比べ方をする CryptographicOperations.FixedTimeEquals は .NET Core 2.1 以降の物で、3.5 にはありません。全部のバイトを XOR して最後に一度だけ判定するループを自分で書く形になります。 https://learn.microsoft.com/dotnet/api/system.security.cryptography.cryptographicoperations.fixedtimeequals
- 署名を `-eq` のような普通の比べ方で照らすと、最初に違ったバイトで止まるので、かかった時間から本物の署名を当てられるおそれがあります。長さが違う時はすぐ捨てて構いません（長さは秘密ではないため）。 https://paragonie.com/blog/2015/11/preventing-timing-attacks-on-string-comparison-with-double-hmac-strategy/source ／ https://mirrors.edge.kernel.org/CPAN/authors/id/F/FR/FRACTAL/String-Compare-ConstantTime-0.321.readme

## 2. 合図の形と、古い合図・二度目の合図の捨て方
- よく使われる形は、版の印・刻・中身を区切り字でつないだ字に HMAC-SHA256 をかけ、`v0=16進` の形で送る物です（Slack の形）。 https://docs.slack.dev/authentication/verifying-requests-from-slack ／ https://hookdeck.com/webhooks/slack/verify
- 刻と一度だけの番号は署名の中に入れておきます。外に置くと、途中で差し替えられてしまいます。 https://tyk.io/docs/basic-config-and-security/security/authentication-authorization/hmac-signatures
- 受ける側は、刻が幅の外にある合図と、もう見た番号の合図を捨てます。二つを合わせて「新しいこと」を保証します。 https://informatika.stei.itb.ac.id/~rinaldi.munir/Kriptografi-dan-Koding/2025-2026/ （頁は ITB の授業の論文 "Implementation of HMAC-SHA256 and Timestamp Nonce in REST API Headers…"）
- 見た番号の控えは刻の幅の間だけ持てばよく、幅を過ぎた物は消してよい、という作りがあります。 https://Hackage.haskell.org/package/hsoz-0.0.1.0/docs/Network-Hawk-Server-Nonce.html ／ https://docs.rs/truthlinked-sdk/0.1.0/src/truthlinked_sdk/signing.rs.html
- 番号を見て控えるのは、割り込まれない一度の手順でする作りがあります（二つ同時に来た時の抜け道を防ぐため）。（未確かめ） https://docs.rs/crate/agentmesh/3.7.0/source/src/mcp/signing.rs
- 正しい署名の合図でも、もう一度送られれば通ってしまいます。同じ合図が二度効かない作りが別に要ります。（未確かめ） https://builder.aws.com/content/3LoZdV4AKL7DjnEBMBQ08pa6BsJ/hmac-webhook-verification-a-valid-signature-can-still-be-a-replay
- 番号を控えるのは署名を確かめた後にします。そうしないと、偽の合図で控えが埋められてしまいます。（未確かめ・元なし、私の考え）
- 署名は受けた字そのままにかけて確かめます。読み直して並べ替えた字にかけると合わなくなります。 https://hookdeck.com/webhooks/slack/verify ／ https://dev.to/eventdock/how-to-verify-slack-request-signatures-and-not-get-your-endpoint-disabled-4jp2

## 3. 時計がずれた二台の間の、刻の幅の取り方
- Kerberos で時計のずれを許す幅は、初めの設定が 5 分で、Microsoft も 5 分を勧めています。幅を短くするほど、合図の使い回しはしにくくなります。 https://learn.microsoft.com/windows/security/threat-protection/security-policy-settings/maximum-tolerance-for-computer-clock-synchronization ／ https://tenable.com/audits/items/CIS_Microsoft_Windows_Server_2019_STIG_v2.0.0_STIG_DC.audit:b354e927e7ee935252b84e9a1e36fe18
- Slack も、受けた刻と自分の時計が 5 分より離れた合図は捨てます。ライブラリの中には 60 秒や 100 秒にしている物もあります。 https://docs.slack.dev/authentication/verifying-requests-from-slack ／ https://pkg.go.dev/github.com/andreswebs/slackverifier
- AWS の署名は、送った側と受けた側の時計が 15 分ほど違うと通らなくなります（この 15 分は二次の頁からで、AWS の公式の頁では確かめていません）。 https://aws.amazon.com/es/blogs/developer/clock-skew-correction/ ／ https://help.2brightsparks.com/support/solutions/articles/43000336089-request-time-and-current-time-difference-too-large
- 幅が広すぎると、盗まれた合図をその幅の間ずっと使い回されます。狭すぎると本物の合図まで捨ててしまいます。幅を広げるより、NTP で時計を合わせて直すのがよい、とされています。 https://www.svix.com/resources/glossary/timestamp-tolerance/ ／ https://tyk.io/docs/basic-config-and-security/security/authentication-authorization/hmac-signatures
- 刻は前にずれた分も後ろにずれた分も、両方とも幅の中なら通す作りが多く見られます。 https://tyk.io/docs/basic-config-and-security/security/authentication-authorization/hmac-signatures
- Windows の時計合わせ（W32Time）は、もともと Kerberos が動く程度に合わせるための物です。機械どうしの間の精度は保証されていません。 https://support.microsoft.com/kb/939322 ／ https://learn.microsoft.com/windows-server/networking/windows-time-service/support-boundary
- 1 秒の精度が出るのは Windows 10・Server 2016 以降で条件がそろった時だけです。PowerShell 2.0 が載るような古い Windows で細かく合わせるのは、作りの外とされています。古い機械が相手なら、幅は分の単位に取り、その分を番号の控えで補うのが無理のない組み合わせです（後半は私の考え）。 https://learn.microsoft.com/windows-server/networking/windows-time-service/support-boundary
- 比べる刻は、二台とも UTC で出します（時間帯や夏時間の差を避けるため）。（未確かめ・元なし、私の考え）

## 4. 受ける側が、字を命令として走らせない作り
- OWASP は、受けた字で OS の命令を呼ばないことを第一の守りにしています。呼ぶ時も、許す値を前もって決めて照らすだけにします。 https://cheatsheetseries.owasp.org/cheatsheets/OS_Command_Injection_Defense_Cheat_Sheet.html
- 「駄目な字を並べて弾く」作りは、書き方を変えられると抜けられてしまうので弱い、とされています。（元は二次の頁で、OWASP の Validation Cheat Sheet を引いたもの） https://dipsylala.github.io/FlawFixingGuidance/CWE-78
- Invoke-Expression は受けた字を何でもそのまま走らせるので、字を流し込まれるおそれがあります。Microsoft は、実際に使う所では避けるよう書いています。 https://learn.microsoft.com/en-us/powershell/scripting/learn/deep-dives/avoid-using-invoke-expression ／ https://devblogs.microsoft.com/powershell/invoke-expression-considered-harmful/
- PowerShell 公式の「Preventing script injection」も、字をつないで走らせず、引数として渡す作りを勧めています。 https://learn.microsoft.com/en-us/powershell/scripting/security/preventing-script-injection
- PSScriptAnalyzer の AvoidUsingInvokeExpression という決まりも、これを危ない書き方として指します。 https://learn.microsoft.com/powershell/utility-modules/psscriptanalyzer/rules/avoidusinginvokeexpression
- 受けた種類の字は、決まった種類の表（ハッシュ表や switch）と字のまま一致するかだけを見ます。一致した時は、表に前もって書いておいた手順を呼び、合わない字は捨てます。（未確かめ・形は上の OWASP と Microsoft の勧めから組んだ物）

## 調べの限り
- 頁は開いておらず、どれも検索結果に出た要旨から取っています。
- PowerShell 2.0 で実際に動くかは、どの頁にも書かれていませんでした。試してもいません（読むだけの紙なので）。
