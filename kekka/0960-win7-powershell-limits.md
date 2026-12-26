# kekka 0960-win7-powershell-limits.md

2026-12-26 19:35 / machine: second

済み

# 0960 Windows 7 の古い PowerShell で、できない事と代わりの手

**一番つまずく物を三つ：** ① 通信で TLS 1.2 が使えない（版 2 の下地が古い .NET 3.5 のため）／② 日本語の字が化ける（.ps1 を BOM なしの UTF-8 で保存している）／③ 版 2 には JSON と Web の命令（ConvertFrom-Json・Invoke-RestMethod）が無く、Win7 には 5.1 を入れても予約の仕事の命令（Register-ScheduledTask）が無い。

※ 網で調べただけです。外の頁にある命令は走らせておらず、手元では何も変えていません。下の書き方の例は、紙の上の例です。この作業の場所に tsugi.md は見つからなかったので、頼みに書かれた決まりを守りました。元が一つしか無い物と、元が見つからず覚えで書いた物には「未確かめ」と付けています。

---

## 1. 版 2 と版 5.1 で違う所（見張りの台本でつまずきやすい物、十）

Windows 7 に始めから入っているのは版 2.0 です。5.1 にするには WMF 5.1（KB3191566）を入れます。

| # | 違い | 答え・代わりの手 | 元 |
|---|---|---|---|
| 1 | **ConvertFrom-Json / ConvertTo-Json が版 2 に無い** | 版 3.0 で入った命令。版 2 では、JSON を手で組み立てるか、.NET の JavaScriptSerializer を使う（後者は覚えで書いた） | https://learn.microsoft.com/powershell/module/microsoft.powershell.utility/convertfrom-json ／ https://learn.microsoft.com/en-us/previous-versions/powershell/module/microsoft.powershell.utility/convertfrom-json?view=powershell-5.0 |
| 2 | **Invoke-RestMethod / Invoke-WebRequest が版 2 に無い** | 版 3.0 で入った。版 2 では `New-Object System.Net.WebClient` を使う（覚え）。5.1 では JSON の返事が自動で物に変わるので、ConvertFrom-Json は要らない。**未確かめ** | https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/invoke-restmethod |
| 3 | **`[pscustomobject]@{}` と `[ordered]@{}` が版 2 に無い** | どちらも版 3.0 から。版 2 では `New-Object PSObject -Property @{}` を使う。ただし項目の並び順は保たれない | https://devblogs.microsoft.com/powershell/new-v3-language-features/ ／ https://mcpmag.com/Articles/2012/12/11/pshell-order.aspx |
| 4 | **`Where-Object Name -eq x` の短い書き方と `$PSItem` が版 2 に無い** | 版 3.0 から。版 2 では、いつも `{ $_.Name -eq 'x' }` と波かっこで書く | https://devblogs.microsoft.com/scripting/my-five-favorite-powershell-3-0-tips-and-tricks/ ／ https://learn.microsoft.com/en-us/archive/blogs/mvpawardprogram/working-with-the-new-psitem-automatic-variable-in-windows-powershell-3-0 |
| 5 | **`$PSScriptRoot` が版 2 の台本の中では空になる** | 版 2 では、台本の置き場所を `Split-Path -Parent $MyInvocation.MyCommand.Definition` で取る。予約の仕事で今いる場所が変わる時に事故になりやすい。**未確かめ**（覚えのみ。元は見つからなかった） | — |
| 6 | **Win7 には ScheduledTasks の命令の集まり（Register-ScheduledTask など）が無い。5.1 を入れても無い** | Windows 8 / 2012 からの物。Win7 では `schtasks.exe` を使う（細かい設定は XML を作って `/XML` で渡す） | https://devblogs.microsoft.com/scripting/windows-8-1-and-the-land-of-forgotten-modules-part-5/ ／ https://forums.powershell.org/t/cant-find-new-scheduledtasksettingsset-cmdlet/7641 |
| 7 | **下地の .NET が違う**（版 2 は CLR 2 で .NET 3.5 の系統、5.1 は .NET 4.5 以上が下地で、Win7 では 4.5.2 以上が要る） | TLS・字の種類・使える .NET の型がすべてここで変わる。WMF 5.1 は 4.5.2 が無くても入ってしまうが、大事な働きが壊れる | https://learn.microsoft.com/powershell/scripting/whats-new/differences-from-windows-powershell ／ https://support.microsoft.com/en-us/topic/update-for-windows-management-framework-5-1-for-windows-7-and-windows-server-2008-r2-918077a1-ebc1-289f-bc04-8cc4546eafd0 |
| 8 | **書き出しの字の種類の決まり（既定）がばらばら** | `Out-File` と `>` は UTF-16LE、`Set-Content` は ANSI（日本語の機械では CP932）。いつも `-Encoding` を書く（3 の項） | https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_character_encoding ／ https://qiita.com/SAITO_Keita/items/3c89f1feec148e5e8a33 |
| 9 | **5.1 の ConvertFrom-Json は 7 より厳しい** | JSON の中に注釈（コメント）があると 5.1 は読めない。7 で通った設定の書き物が 5.1 で落ちる。**未確かめ** | https://techcommunity.microsoft.com/discussions/windowspowershell/powershell-7-compatible-to-powershell-5/2031338/replies/2033330 |
| 10 | **WMF 5.1 を入れる時の落とし穴** | 先に WMF 3.0 が入っていると、それを外すか、PSModulePath を控えて後で戻す必要がある。最新の SP も要る。**未確かめ**（第三者の写しの頁だけ） | https://dotnet.territoriali.olinfo.it/en-us/previous-versions/powershell/scripting/windows-powershell/wmf/setup/install-configure |

(他に、`Get-Content -Raw`（3.0〜）、`Get-FileHash`（4.0〜）、`Expand-Archive`（5.0〜）も版 2 には無いはずです。ただし覚えで書いたので**未確かめ**です。)

**台本の頭で版を確かめる（例）：** `if ($PSVersionTable.PSVersion.Major -lt 3) { ... 版 2 の道 ... }`。命令がある事を `Get-Command 名前 -ErrorAction SilentlyContinue` で確かめてから使うと安全です。

---

## 2. TLS 1.2 が使えない時の訳

| 訳 | 中身 | 代わりの手 | 元 |
|---|---|---|---|
| A. **Win7 の OS 側（Schannel）で TLS 1.1 / 1.2 が既定では有効になっていない** | Win7 は TLS 1.2 を持っているが、受け手（クライアント）側は登録簿（レジストリ）で有効にする必要がある | SCHANNEL\Protocols\TLS 1.2\Client の Enabled=1 と DisabledByDefault=0 | https://docs.cpanel.net/knowledge-base/security/how-to-configure-microsoft-windows-7-to-use-tls-version-1.2 ／ https://medium.com/@bonguides25/how-to-enable-tls-version-1-2-on-windows-7-3d9476ee8440 |
| B. **版 2 は .NET 3.5 の上で動くので、`[Net.SecurityProtocolType]::Tls12` という名前自体が無い** | 直す更新（KB3154518。今は .NET の新しい更新に含まれている）が無い所で値を入れると、`NotSupportedException` で落ちる | 更新を当ててから `[Net.ServicePointManager]::SecurityProtocol = 3072` と数字で書く（3072 = 0xC00 は自分で計算した値）。または登録簿の SystemDefaultTlsVersions=1 | https://support.microsoft.com/kb/3154518 ／ https://mskb.pkisolutions.com/kb/3154518 |
| C. **.NET 4.x（5.1 の下地）が古い既定のまま SSL3 / TLS 1.0 を使う** | .NET 4.6 より前の決まりでは、強い暗号を自分から選ばない | 台本の頭で `[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12`。または .NETFramework の登録簿に SchUseStrongCrypto=1（32 ビット用の Wow6432Node 側も） | https://technet.microsoft.com/library/mt773991.aspx ／ https://learn.microsoft.com/en-us/intune/configmgr/core/plan-design/security/enable-tls-1-2-client |
| D. **WinHTTP を使う物（BITS など、PowerShell の外の道具）は TLS 1.0 のまま** | WinHTTP は更新を当てるまで TLS 1.0 だけ | KB3140245 を当て、WinHTTP の DefaultSecureProtocols を登録簿に入れる | https://support.microsoft.com/en-us/help/3140245 ／ https://learn.microsoft.com/en-us/archive/blogs/schrimsher/enabling-tls-1-1-and-1-2-in-outlook-on-windows-7 |
| E. **更新が当たっていない所では、黙って古い版に落ちる**（SslStream） | 落ちずに古い版で話すので、気づきにくい | 当て忘れの更新が無いか確かめ、相手の側の記録で版を見る | https://support.microsoft.com/kb/3154518 |
| F. **相手が求める暗号の組（新しい ECDHE-GCM の一部、TLS 1.3）を Win7 が持っていない** | TLS 1.2 にしても、つながらない場がある。**未確かめ**（覚えのみ） | どうしても無理なら、7 以降の別の道具（例えば curl の新しい版）を中継に使う | — |

**一言で言うと：** 版 2 のままだと B に当たりやすいです。WMF 5.1（＋ .NET 4.5.2 以上）にして、台本の頭で Tls12 を明示し（C）、OS 側の登録簿（A）も確かめるのが、つまずきの少ない順です。登録簿を変えるのは機械の設定を変える事なので、本人の判断で行ってください。

---

## 3. 日本語が化ける時：字の種類と BOM の付け方

**答え：**

1. **台本（.ps1）そのもの**：版 2 / 5.1 は、BOM の無いファイルを ANSI（日本語の機械では CP932 = Shift_JIS）として読みます。日本語を含む .ps1 は **「UTF-8（BOM 付き）」で保存**します（CP932 でもよい）。BOM なしの UTF-8 は化けます。
   元：https://learn.microsoft.com/en-us/powershell/scripting/dev-cross-plat/vscode/understanding-file-encoding ／ https://qiita.com/1qazxsw2/items/a0030fb3ae9c087dcad0 ／ https://learn.microsoft.com/powershell/utility-modules/psscriptanalyzer/rules/usebomforunicodeencodedfile
2. **書き出しの既定**：`Out-File`・`>`・`>>` は UTF-16LE、`Set-Content`・`Add-Content` は ANSI（CP932）です。読む側の道具が UTF-8 を待っていると化けます。いつも `-Encoding` を書きます。既定を変えたい時は `$PSDefaultParameterValues['Out-File:Encoding']='utf8'`（5.1。効かなかったという話もある）。
   元：https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_character_encoding ／ https://petri.com/understanding-character-encoding-in-powershell/
3. **BOM を付けたい時**：5.1 では `-Encoding UTF8` で書けば、必ず BOM 付きになります。
   元：https://qiita.com/SAITO_Keita/items/3c89f1feec148e5e8a33 ／ https://github.com/python/cpython/pull/119503
4. **BOM を付けたくない時**（相手が Linux の道具・JSON を読む物など）：5.1 の命令の旗だけではできません。.NET を直に使います。
   `[IO.File]::WriteAllText($path, $text, (New-Object System.Text.UTF8Encoding $false))`
   この書き方は版 2 でも動くはずです（覚え）。
   元：https://qiita.com/warrobotsxyz/items/7e566614a04fa87cb340 ／ https://gist.github.com/mklement0/8689b9b5123a9ba11df7214f82a673be
5. **読む時**：BOM なしの UTF-8 を読むなら `Get-Content -Encoding UTF8`。CP932 のファイルをうまく読めない時は、`[IO.File]::ReadAllText($p, [Text.Encoding]::GetEncoding(932))` を使います。**未確かめ**（Qiita の一つだけ）
   元：https://qiita.com/Tadataka_Takahashi/items/9171baabc532d28ba304
6. **画面（コンソール）と外の道具とのやりとり**：日本語の機械では画面の字が CP932 です。外の道具が UTF-8 で返す時は、`[Console]::OutputEncoding = [Text.Encoding]::UTF8` を台本の頭で設定します（`chcp 65001` は古い画面で崩れる事がある）。**未確かめ**（元が一つ）
   元：https://qiita.com/Tadataka_Takahashi/items/9171baabc532d28ba304

---

## 4. 予約の仕事が黙って止まる・二重に走るのを防ぐ書き方

| 困り事 | 答え | 元 |
|---|---|---|
| **二重に走る** | 予約の仕事の「複数の起動」の決まりを **IgnoreNew（既定）** にする。前の回が走っている間は新しい回を起こさない。StopExisting にすると前の回が殺され、Parallel にすると二重に走る | https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-multipleinstancespolicy-settingstype-element ／ https://learn.microsoft.com/en-us/dotnet/api/microsoft.powershell.scheduledjob.taskmultipleinstancepolicy |
| **二重を台本の中でも防ぐ** | 名前付きの Mutex を使う。手で起こした回と予約の回が重なっても止められる。下の例を参照 | https://www.codegenes.net/blog/assure-only-1-instance-of-powershell-script-is-running-at-any-given-time/ ／ https://dexterposh.blogspot.com/2016/02/powershell-use-case-for-mutex.html ／ https://github.com/ryan-leap/GreenMeansGoMutexDemo |
| **黙って止まる：時間切れ** | 走る時間の上限を決めないと、既定の **3 日（PT72H）** で止められる。ずっと走る見張りは上限を外す（PT0S）。短い仕事は、短い上限を決めて固まりを止める（PT0S が上限なしという点は覚えで書いた） | https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasksettingsset ／ https://learn.microsoft.com/en-us/answers/questions/1329194/launch-request-ignored-instance-already-running-wi |
| **黙って止まる：結果が 0x1 や 2147942401** | 動作の引数の引用符の付け方、「開始（作業）の場所」が空、権限、「ログオンしていなくても走る」に設定した時の場の違いが訳になる。`powershell.exe -NoProfile -ExecutionPolicy Bypass -File "C:\...\x.ps1"` と **-File** で呼び、開始の場所を書く | https://learn.microsoft.com/en-us/answers/questions/1143663/getting-powershell-return-code-2147942401 ／ https://learn.microsoft.com/en-us/archive/msdn-technet-forums/57c65328-d8c8-4e13-9b51-e017ae6c298c |
| **終わりの数（終了コード）が伝わらない** | `-Command` で呼ぶと正しい数が返らない事がある。`-File` で呼び、台本の最後で `exit 0` や `exit 1` をはっきり書く。「もう走っているので飛ばした」時は `exit 0` にして、失敗と見分ける | https://learn.microsoft.com/en-us/answers/a/1143811 ／ https://learn.microsoft.com/en-us/answers/questions/1333041/error-code-0x1-when-running-batch-file-from-task-s |
| **Win7 での設定の仕方** | Register-ScheduledTask が無い（1 の 6 番）ので、上の設定を書いた XML を作り、`schtasks /Create /XML` で入れる | https://devblogs.microsoft.com/scripting/windows-8-1-and-the-land-of-forgotten-modules-part-5/ ／ https://learn.microsoft.com/en-us/windows/win32/TaskSchd/tasksettings-multipleinstances |
| **電池の時に止まる** | 既定で「電源につながっている時だけ走る」「電池に変わったら止める」が入っている。ノートの機械では外す。**未確かめ**（覚えのみ） | — |

**台本の中の二重防ぎと記録（例。版 2 でも動く書き方。走らせてはいない）：**

```powershell
$created = $false
$m = New-Object System.Threading.Mutex($false, 'Global\mihari-0960', [ref]$created)
if (-not $m.WaitOne(0)) { exit 0 }          # もう走っている → 飛ばす（失敗にしない）
try {
    # 本体。始めと終わりの時刻を、日付つきでファイルに書いておく
    exit 0
} catch {
    # $_ を記録に書く
    exit 1
} finally {
    $m.ReleaseMutex(); $m.Dispose()          # 放し忘れると次から入れない
}
```

（「放し忘れると、ある回数から後は入れなくなった」という話があるので、`finally` で必ず放します。元：https://forums.powershell.org/t/powershell-mutex-not-working-as-expected/7213 ）

**黙って止まった事に気づく手：** 台本は走るたびに記録のファイルへ時刻を一行書くようにし、別の見張りが「最後に書かれた時刻」が古すぎないかを見ます。これは覚えで書いた案で、元は見つからなかったので**未確かめ**です。

---

## 元の一覧（Sources）

- [ConvertFrom-Json](https://learn.microsoft.com/powershell/module/microsoft.powershell.utility/convertfrom-json) ／ [ConvertFrom-Json 5.0](https://learn.microsoft.com/en-us/previous-versions/powershell/module/microsoft.powershell.utility/convertfrom-json?view=powershell-5.0)
- [Invoke-RestMethod](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/invoke-restmethod)
- [New V3 Language Features](https://devblogs.microsoft.com/powershell/new-v3-language-features/) ／ [Prof. PowerShell ordered](https://mcpmag.com/Articles/2012/12/11/pshell-order.aspx)
- [Five Favorite PowerShell 3.0 Tips](https://devblogs.microsoft.com/scripting/my-five-favorite-powershell-3-0-tips-and-tricks/) ／ [$PSItem in 3.0](https://learn.microsoft.com/en-us/archive/blogs/mvpawardprogram/working-with-the-new-psitem-automatic-variable-in-windows-powershell-3-0)
- [Forgotten Modules part 5](https://devblogs.microsoft.com/scripting/windows-8-1-and-the-land-of-forgotten-modules-part-5/) ／ [forums.powershell.org](https://forums.powershell.org/t/cant-find-new-scheduledtasksettingsset-cmdlet/7641)
- [Differences 5.1 / 7](https://learn.microsoft.com/powershell/scripting/whats-new/differences-from-windows-powershell) ／ [WMF 5.1 for Win7 更新](https://support.microsoft.com/en-us/topic/update-for-windows-management-framework-5-1-for-windows-7-and-windows-server-2008-r2-918077a1-ebc1-289f-bc04-8cc4546eafd0) ／ [WMF install（写し）](https://dotnet.territoriali.olinfo.it/en-us/previous-versions/powershell/scripting/windows-powershell/wmf/setup/install-configure)
- [JSON 5.1 と 7](https://techcommunity.microsoft.com/discussions/windowspowershell/powershell-7-compatible-to-powershell-5/2031338/replies/2033330)
- [cPanel Win7 TLS1.2](https://docs.cpanel.net/knowledge-base/security/how-to-configure-microsoft-windows-7-to-use-tls-version-1.2) ／ [Medium Win7 TLS1.2](https://medium.com/@bonguides25/how-to-enable-tls-version-1-2-on-windows-7-3d9476ee8440) ／ [KB3140245](https://support.microsoft.com/en-us/help/3140245) ／ [KB3154518](https://support.microsoft.com/kb/3154518) ／ [KB3154518 写し](https://mskb.pkisolutions.com/kb/3154518) ／ [SharePoint TLS](https://technet.microsoft.com/library/mt773991.aspx) ／ [ConfigMgr TLS1.2 client](https://learn.microsoft.com/en-us/intune/configmgr/core/plan-design/security/enable-tls-1-2-client) ／ [Outlook Win7 TLS](https://learn.microsoft.com/en-us/archive/blogs/schrimsher/enabling-tls-1-1-and-1-2-in-outlook-on-windows-7)
- [about_Character_Encoding](https://learn.microsoft.com/powershell/module/microsoft.powershell.core/about/about_character_encoding) ／ [understanding file encoding](https://learn.microsoft.com/en-us/powershell/scripting/dev-cross-plat/vscode/understanding-file-encoding) ／ [UseBOMForUnicodeEncodedFile](https://learn.microsoft.com/powershell/utility-modules/psscriptanalyzer/rules/usebomforunicodeencodedfile) ／ [Petri](https://petri.com/understanding-character-encoding-in-powershell/) ／ [Qiita SAITO_Keita](https://qiita.com/SAITO_Keita/items/3c89f1feec148e5e8a33) ／ [Qiita 1qazxsw2](https://qiita.com/1qazxsw2/items/a0030fb3ae9c087dcad0) ／ [Qiita warrobotsxyz](https://qiita.com/warrobotsxyz/items/7e566614a04fa87cb340) ／ [Qiita Tadataka_Takahashi](https://qiita.com/Tadataka_Takahashi/items/9171baabc532d28ba304) ／ [gist mklement0](https://gist.github.com/mklement0/8689b9b5123a9ba11df7214f82a673be) ／ [cpython PR](https://github.com/python/cpython/pull/119503)
- [MultipleInstancesPolicy](https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-multipleinstancespolicy-settingstype-element) ／ [TaskMultipleInstancePolicy](https://learn.microsoft.com/en-us/dotnet/api/microsoft.powershell.scheduledjob.taskmultipleinstancepolicy) ／ [TaskSettings.MultipleInstances](https://learn.microsoft.com/en-us/windows/win32/TaskSchd/tasksettings-multipleinstances) ／ [New-ScheduledTaskSettingsSet](https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasksettingsset) ／ [Q&A 0x800710E0](https://learn.microsoft.com/en-us/answers/questions/1329194/launch-request-ignored-instance-already-running-wi)
- [Mutex 解説](https://www.codegenes.net/blog/assure-only-1-instance-of-powershell-script-is-running-at-any-given-time/) ／ [dexterposh Mutex](https://dexterposh.blogspot.com/2016/02/powershell-use-case-for-mutex.html) ／ [GreenMeansGoMutexDemo](https://github.com/ryan-leap/GreenMeansGoMutexDemo) ／ [Mutex not working](https://forums.powershell.org/t/powershell-mutex-not-working-as-expected/7213)
- [2147942401 Q&A](https://learn.microsoft.com/en-us/answers/questions/1143663/getting-powershell-return-code-2147942401) ／ [2147942401 答え](https://learn.microsoft.com/en-us/answers/a/1143811) ／ [0x1 technet](https://learn.microsoft.com/en-us/archive/msdn-technet-forums/57c65328-d8c8-4e13-9b51-e017ae6c298c) ／ [0x1 batch](https://learn.microsoft.com/en-us/answers/questions/1333041/error-code-0x1-when-running-batch-file-from-task-s)

（別のファイルは求められていないので、作っていません。PUT も、送り出し（push）も、手元の変更もしていません。）
