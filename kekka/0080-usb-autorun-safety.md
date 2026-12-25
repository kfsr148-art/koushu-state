# kekka 0080-usb-autorun-safety.md

2026-12-25 20:42 / machine: second

済み

朝の一回で一番落ちやすい所：管理者の窓は始めの場所が System32 なので、`.cmd` や `.ps1` の中の相対の道は USB ではなく System32 を指します。Windows 7 の PowerShell 2.0 では `.ps1` の中で `$PSScriptRoot` が使えません（モジュールの中だけ）。このため、台本の中で道を組む所が最初に落ちやすいです。 https://www.codeproject.com/Tips/119828/Running-a-bat-file-as-administrator-Correcting-cur ／ https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_automatic_variables

## 1. %~dp0 と道の括り
- 管理者として走らせると、今いる場所が `C:\Windows\System32` に替わります。`.cmd` の頭に `@cd /d "%~dp0"` を置くのが広く使われる直し方です。 https://www.codeproject.com/Tips/119828/Running-a-bat-file-as-administrator-Correcting-cur ／ https://shortfastcode.blogspot.com/2012/07/running-bat-file-as-administrator.html
- `%~dp0` は今いる場所ではなく `%0`（台本そのものの道）から作るので、System32 の窓から打っても USB の字（例 `E:\`）と所を返します。USB の字が機械ごとに違っても追えます。 https://www.codeproject.com/Tips/160147/Batch-file-caveat-when-running-as-administrator
- `%~dp0` は必ず `\` で終わり、空白を含むことがあるので、`"%~dp0台本.ps1"` のように二重の引用符で全体を括ります。 https://www.codeproject.com/Tips/119828/Running-a-bat-file-as-administrator-Correcting-cur
- `"%~dp0"` を所だけで powershell に渡すと、末尾の `\"` が「閉じの引用符の打ち消し」と読まれて道が壊れます。所だけを渡す時は `\` を二つにするか、末尾の `\` を落とします。 https://forums.powershell.org/t/powershell-not-interpreting-spaces-correctly/10945
- `-File` で渡す道に空白があれば二重の引用符で括る、と公式の頁にあります。`%~dp0` は powershell に届く前にコマンド プロンプトが展開します。 https://learn.microsoft.com/en-ca/powershell/module/microsoft.powershell.core/about/about_powershell_exe?view=powershell-5.1
- `.ps1` の中で自分の所を取るには、2.0 では `Split-Path -Parent $MyInvocation.MyCommand.Path` を使います。`$PSScriptRoot` は 2.0 ではモジュールの中だけで効きます。 https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_automatic_variables
- 引用符つきで呼ばれた台本の中で所を替えた後に `%~dp0` がずれる、という話があります（未確かめ）。`%~dp0` は頭で一度だけ変数に写しておくと安全です。 https://www.dostips.com/forum/viewtopic.php?p=9175

## 2. 実行の決まり（Restricted）と Bypass
- Windows の手元の機械の既定は Restricted で、台本も profile も止められます。 https://learn.microsoft.com/en-us/previous-versions/bb648601(v=vs.85)
- `-ExecutionPolicy Bypass` はその powershell の一回（Process の幅）だけに効き、手元の機械の設定は書き替えません。機械や人の登録の設定より強いです。 https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_execution_policies
- グループ ポリシーの「Turn on Script Execution（スクリプトの実行を有効にする）」が決まっている時は、そちらが全ての幅より強くなります。`-ExecutionPolicy` で与えた物も負けます。 https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_execution_policies ／ https://learn.microsoft.com/en-nz/archive/blogs/poshchap/execution-policy-and-group-policy
- このポリシーを「無効」にすると Restricted と同じで、台本は走りません。「未構成」なら効きません。 https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_group_policy_settings
- 止められた時に出る字は、2.0 では英語版で「File … cannot be loaded because the execution of scripts is disabled on this system. Please see "get-help about_signing" for more details.」です。 https://learn.microsoft.com/en-nz/archive/blogs/doxley/powershell-script-executionpolicy
- 日本語版の字は「このシステムではスクリプトの実行が無効になっているため、ファイル … を読み込めません」に近い物です（未確かめ・原文の頁は見つけていません）。
- ポリシーが AllSigned の時は「デジタル署名されていない」という旨の字で止まります（未確かめ）。
- ポリシーで止まっているかは `Get-ExecutionPolicy -List` で見られ、MachinePolicy と UserPolicy の行に値があればポリシーが決めています。これは読むだけの命令です。 https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_execution_policies

## 3. ほかの機械から来た印（Zone.Identifier）
- この印は NTFS の隠れた流れ（ADS）で、値 3 がインターネットから来た印です。`Unblock-File` はこの流れを消すだけの命令です。ただし `Unblock-File` は 3.0 からの物で、2.0 には無いと思われます（未確かめ）。 https://learn.microsoft.com/en-us/PowerShell/module/microsoft.powershell.utility/unblock-file?view=powershell-7.4
- RemoteSigned の下では、印つきで署名の無い台本が止まります。 https://devblogs.microsoft.com/powershell/how-does-the-remotesigned-execution-policy-work/
- Bypass は「何も止めず、警告も問いも出さない」ので、印があっても越えます。ただしグループ ポリシーが決まっていれば 2. の通りそちらが勝ちます。 https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_execution_policies
- FAT32 の USB は ADS を持てないので、NTFS から FAT32 へ写す時に印は落ちます。後で NTFS へ戻しても印は戻りません。 https://learn.microsoft.com/en-us/answers/questions/3845950/windows-creation-tool-changing-file-system-on-usb ／ https://textslashplain.com/2016/04/04/downloads-and-the-mark-of-the-web/
- USB が NTFS なら印は残ることがあります。exFAT の振る舞いは未確かめです。

## 4. 日本語の字化けと最後の行
- コマンド プロンプトは、今の符号の頁（日本語の Windows 7 なら既定で 932＝Shift_JIS）で表せる字しか出せません。 https://keepass.info/help/kb/console_encoding.html
- Windows PowerShell（2.0〜5.1）は BOM の無い `.ps1` を ANSI（日本語なら 932）として読みます。BOM の無い UTF-8 で書いた日本語は化け、読み取りの誤りも起きえます。`.ps1` は「UTF-8（BOM つき）」か Shift_JIS で書くのが安全です。 https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_character_encoding
- `chcp 65001` は Windows 7 でも効くとされます。 https://keepass.info/help/kb/console_encoding.html
- 一方、Windows 7 で 65001 のまま `.cmd` を走らせると途中で止まる・字が出ない、という話が広くあります（未確かめ）。`.cmd` の中では chcp を替えず 932 のままにして、`.cmd` 自身も Shift_JIS で書くのが無難です。
- 5.1 の例では chcp と合わせて `[Console]::OutputEncoding` と `$OutputEncoding` も UTF-8 に揃えています。2.0 で同じに効くかは未確かめです。 https://qiita.com/yokra9/items/e6b92653edde09302112
- CJK の Windows では、符号ではなく字の形（Consolas が固定されている）が原因で化けることもあります。 https://learn.microsoft.com/en-us/troubleshoot/windows-server/system-management-components/powershell-console-characters-garbled-for-cjk-languages
- 最後の行を人が読み取れる形にする手：
  - 最後の一行は ASCII だけにします（例 `RESULT: OK 2/2` / `RESULT: NG step2 code=1`）。どの符号の頁でも化けません。（手の提案・元の頁は無し）
  - 二本それぞれの `%ERRORLEVEL%` を `.cmd` で受けて、その一行に並べます。（手の提案・元の頁は無し）
  - `.ps1` からは `exit 0` か `exit 1` で返します。 https://learn.microsoft.com/en-ca/powershell/module/microsoft.powershell.core/about/about_powershell_exe?view=powershell-5.1
  - 2.0 では、`-File` で走らせた台本が読み取りの誤りで落ちても、終わりの番号が 0 になることがある、という話があります（未確かめ）。`.ps1` の最後で自分から `exit 0` を打ち、それが無ければ NG と見る作りにすると見落としません。

手元の物は何も書き替えず、何も入れず、どこにも PUT や push をしていません。
