# kekka 0976-ps51-ps20-lock-createnew-mutex.md

2026-12-26 20:06 / machine: second

済み

**今夜の用に向く方：** FileStream の錠です。ただし、ファイルが「有るか無いか」で決めるのではなく、手元の NTFS の上で **FileShare.None で開いた口を、仕事が終わるまで手放さずに持つ**作り方にします。手順が落ちると OS がその口を閉じるので古い錠が残りにくく、5.1 と 2.0 で同じ書き方が使えます。

（付け加え：「tsugi.md」は手元の仕事の場所・koushu-state・research のどこにも見つからず、読めていません。守る事は頼みの文に書かれた決まりに従いました。手元では何も変えず、外の頁の命令も走らせていません。）

---

## 1. FileStream を CreateNew と FileShare.None で開く錠

**答え**
- **CreateNew：** 同じ名のファイルが既に有ると IOException になります。Win32 の CreateFile では CREATE_NEW にあたり、「無い時だけ作る。有れば ERROR_FILE_EXISTS (80) で失敗」と書かれています。どちらの頁にも「確かめと作りが一度に行われる」という言葉ははっきりとは無いので、この点は未確かめです。ただ、OS が一回の呼び出しで有る無しを確かめて作るので、`Test-Path` してから作るより安全です。
- **FileShare.None：** 公式の頁では「この手順からでも他の手順からでも、ファイルを閉じるまで開く頼みはすべて失敗する」とされています。
- **FileOptions.DeleteOnClose：** 使われなくなった時に自動で消える印です。CreateFile 側の説明は「すべての口が閉じた直後に消す」です。手順が落ちても OS が口を閉じるので、書き物が残りにくくなります（ここは私の推し量りで、頁にこの通りの言葉はありません）。
- **CreateNew だけに頼る時の弱み：** 落ちるとファイルが残り、次の手順が永く入れなくなります（3 番の問題）。OpenOrCreate と FileShare.None を合わせて「口を持っているか」で決めると、残ったファイルは邪魔になりません。
- **5.1 と 2.0 の違い**
  - FileMode・FileShare・FileOptions はどれも .NET Framework 2.0 と 3.5 の版の一覧に入っています。効き方の違いは頁には書かれていません。
  - 書き方は違います。`[System.IO.FileStream]::new(...)` は PowerShell 5.0 から入った書き方なので、2.0 では使えません。2.0 でも動くのは `New-Object System.IO.FileStream(...)` か `[System.IO.File]::Open(path, 'OpenOrCreate', 'ReadWrite', 'None')` です。
  - PowerShell 2.0 は 2025 年 8 月以降、Windows 11 24H2 から外されました（Windows Server 2025 は 9 月）。`-Version 2` で走らせる予定の仕事は、その OS では動きません。
  - 2.0 が CLR 2.0（.NET 3.5 まで）の上で動くことは、元が見つからず未確かめです。

**元の URL**
- https://learn.microsoft.com/en-us/dotnet/api/system.io.filemode
- https://learn.microsoft.com/en-us/dotnet/api/system.io.fileshare
- https://learn.microsoft.com/en-us/dotnet/api/system.io.fileoptions
- https://learn.microsoft.com/en-us/windows/win32/api/fileapi/nf-fileapi-createfilew
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_object_creation （`::new()` は 5.0 から）
- https://devblogs.microsoft.com/scripting/creating-instances-of-powershell-5-classes/
- https://support.microsoft.com/help/5065506 （2.0 を外す件）

## 2. 名前付き Mutex

**答え**
- **Global と Local：** 名が `Global\` で始まると、すべてのログオンのまとまり（端末のセッション）から見えます。`Local\` で始まると、作ったセッションの中だけです。頭に何も付けないと `Local\` 扱いになります。前置きは「手順の間の範囲」ではなく「セッションの範囲」を決めるものです。この前置きは大文字と小文字を分けます。前置きの外で `\` を使うと、DirectoryNotFoundException になることがあります。
- **SeCreateGlobalPrivilege：** 頁でこの権利が要るとされているのは、ファイルの写し（file-mapping）とシンボリックリンクだけです。Mutex に要るとは書かれていません。
- **取った筋（スレッド）だけが放せる：** ReleaseMutex を呼べるのは、取った筋だけです。重ねて取ったら、同じ回数放す必要があります。
- **手放さずに落ちた時：** 持っていた筋が終わると、その Mutex は「捨てられた」状態になり、次に待っていた者が持ち主になります。.NET 2.0 からは、その時に AbandonedMutexException が出ます（2.0 より前は何も出ませんでした）。公式の見本の注には「例外が出ても出なくても今の筋が持ち主なので、放さねばならない」とあります。つまり catch したら「取れた」と扱い、守っていた中身が半端に残っていないか確かめてから ReleaseMutex します。
- **AbandonedMutexException を放っておくと：** catch の中で放さないままにした結果、同じ手順の別の筋から待つと、いつまでも時間切れになった実例があります（PSReadLine）。
- **名を先に取られる危うさ：** 悪い利用者が同じ名の Mutex を先に作ると、こちらの手順が起動できなくなる、と公式の頁に書かれています。
- **5.1 と 2.0 の違い**
  - Mutex と AbandonedMutexException は、どちらも .NET 2.0 から使えます。
  - 違うのは PowerShell の既定の筋の形です。2.0 は MTA、3.0 からは STA が既定です。5.1 も STA だというのは頁に直接の言葉が無いので、推し量りです。
  - 2.0 の `-Mta` は 3.0 から入った引数で、2.0 にはありません。
  - Start-Job や別の runspace で取った Mutex を、本の筋で放そうとすると、筋が違うので失敗します。
- **頼りない一つの書き込み：** 「Global を付けても別のセッションの間で効かなかった」という書き込みがあります。元が一つだけなので未確かめです。

**元の URL**
- https://learn.microsoft.com/en-us/dotnet/api/system.threading.mutex
- https://learn.microsoft.com/en-us/dotnet/api/system.threading.abandonedmutexexception
- https://learn.microsoft.com/en-us/windows/win32/termserv/kernel-object-namespaces
- https://learn.microsoft.com/en-us/windows/win32/api/synchapi/nf-synchapi-createmutexw
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_powershell_exe?view=powershell-5.1 （STA と MTA の既定）
- https://github.com/PowerShell/PSReadLine/pull/2867
- https://forums.powershell.org/t/powershell-mutex-not-working-as-expected/7213 （Global の件・未確かめ）

## 3. 錠の書き物が残ったまま落ちた時：古い錠の見分け方と落とし穴

**答え**
- **一番の落とし穴：** 「古いと見る」と「消す」の間が一度に行われないことです。たとえば次のように進みます。
  1. B が「持ち主の手順は死んでいる」と見る。
  2. その間に A が古い錠を消して、新しい錠を作る。
  3. B が、A の新しい錠を消してしまう。

  こうして二つが両方とも錠を取ります。GnuPG と pacman の話し合いに、同じ形が書かれています。
- **手順の番号（PID）が生きているかだけでは足りません。** 確かめる間があく点は同じで、番号が別の手順に使い回されることもあります。
- **後片付けの二重の削除も危ういです。** 片付けで二度消そうとすると、もう他の手順が持っている錠を消すことがあります。bitbake では、余計な削除を外して直しました。
- **よく勧められる手当て**
  - 錠の中に番号と機械の識別を書き、作った後に読み返して、自分の物か確かめてから進む（pacman の案）。
  - 消す時は、まず自分だけの名に一度で付け替え（rename）、中身を確かめてから消す。これは一般的なやり方ですが、上の元には直接書かれていないので未確かめです。
- **根本の手当て：** 「ファイルが有るか」でなく「OS が持つ口・錠」で決めることです。手順が死ねば OS が放すので、古いかどうかを見分ける必要がそもそも無くなります。Windows では FileShare.None の口か Mutex がこれにあたります。pacman の話し合いでも、flock のような OS の錠が代わりの道として挙がっています。

**元の URL**
- https://dev.gnupg.org/T5884
- https://lists.archlinux.org/archives/list/pacman-dev@lists.archlinux.org/message/F2K5A77ZLSMRFCEPIXKAXJLPN6HOYICW
- https://mailman.archlinux.org/pipermail/pacman-dev/2013-August/017747.html
- https://lore.kernel.org/all/20200712105516.507243-1-richard.purdie@linuxfoundation.org/

## 4. 円盤（HDD）や共有の置き場で当てにならなくなる場合

**答え**
- **手元の HDD（NTFS）そのもの：** 円盤か SSD かで錠の効き方が変わる、と書いた元は見つかりませんでした。円盤の種類より、ファイルのしくみと、そのファイルを開く他の手順の方が効きます。
- **他の手順に口を取られる：** その場で調べる見張りの道具（Defender などの守り）、索引作り、写しの道具、雲への同期（OneDrive など）、Explorer の小さい絵作りが、一時ファイルを開いて共有の違反（IOException、Win32 の 32 番）を起こすことがあります。錠を取る側では「他の手順が持っている」と見分けが付きません。IOException は広い例外なので、中の番号を見て分けるべきだ、と書かれています。錠の置き場は、同期の場所や見張りの的の外にするのが安全です。元は Microsoft の古いブログと二番手の頁だけで、強くはありません。
- **共有の置き場（SMB）：** 機会の錠（oplock）とリース（lease）で、他の機械が中身や錠を手元に溜めてしまいます。Samba の説明書には「速さのための軽い仕組みで、頑丈で頼れる手続きではない」とあり、溜めの解除の知らせが弱い所だとされています。一方、Azure Files の説明では、FileShare.None の時は他からの作成や読みは失敗するとされています。なので、CreateNew と FileShare.None はサーバー側では効く見込みですが、溜めや同期の遅れで食い違うことがあります。共有でリースを切る手（`Set-SmbShare -LeasingMode None`）は書き込みが一つだけで未確かめです。ここに書くだけで、走らせてはいません。
- **網の上の CreateFile：** 公式の頁には、網越しの書き込みでまれに ERROR_ACCESS_DENIED が返ること、古い OS（XP/2003）で消す権利の扱いが違うこと、SMB 3.0 の透明なフェイルオーバーや Scale-out の共有は「備考を見よ」とあることが書かれています（その備考の中身は読めていません）。
- **Mutex：** 一台の機械の中だけで効きます。名前付きの Mutex は他の機械の手順とは分け合えないので、共有の置き場で複数の機械を並べるなら使えません。公式の頁には「機械の間で使えない」とはっきりは書かれていません。分け合う方法が同じ機械の中のものしか挙がっていないこと、それに CodeProject の記事と StackOverflow の答えを合わせての判断です。複数の機械なら、共有の置き場の錠ファイルか、データベースのような真ん中の仕組みを使います。

**元の URL**
- https://web.mit.edu/samba/swat/help/Samba3-HOWTO/locking.html
- https://learn.microsoft.com/en-us/rest/api/storageservices/managing-file-locks
- https://learn.microsoft.com/windows/desktop/FileIO/opportunistic-locks
- https://learn.microsoft.com/en-us/windows/win32/api/fileapi/nf-fileapi-createfilew
- https://learn.microsoft.com/en-us/archive/blogs/markrussinovich/the-case-of-the-mysterious-locked-file
- https://www.codeproject.com/Articles/49670/Inter-Computer-Read-Write-File-Lock
- https://kiwix.lema.org/stackoverflow.com_en_all_2023-11/a/30205711
- https://www.newsoftwares.net/blog/content-file-locked-other-os-errors-causes-fixes/ （二番手）

---

**未確かめにした所**
- CREATE_NEW の「確かめと作りが一度に行われる」こと
- PowerShell 2.0 が CLR 2.0 の上で動くこと
- 5.1 の既定が STA であること
- Global を付けても別のセッションの間で効かなかったという書き込み
- 共有でリースを切る命令（`-LeasingMode None`）
- 付け替え（rename）で消す手当て

外に置いた別のファイルはありません。
