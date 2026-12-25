# kekka 0128-ps2-safe-file-replace.md

2026-12-26 08:12 / machine: second

済み

小さな台本で一番安全な入れ替えの形：新しい中身を同じフォルダの別名のファイルに書き切り、SHA256 を確かめてから、控えの名を付けて `[IO.File]::Replace(新, 元, 控え)` で入れ替えます。元がまだ無い時だけ `[IO.File]::Move` を使います。

（ただし、電源が落ちた時にどうなるかは公式の頁に書かれていません。下の 1 を見てください。）

---

## 1. .NET Framework 3.5 の `[IO.File]::Replace(新, 元, 控え)` の働き

**答え**
- この関数は .NET Framework 2.0 から 4.8.1 まで載っていて、3.5 でも使えます。働きは「元のファイルの中身を新しいファイルの中身で入れ替え、元のファイルを消す」です。
- 3 つのファイルは同じドライブに置く決まりです。
  - 新と元が別のドライブにあると、例外が出ます。
  - 控えだけが別のドライブにあると、控えのファイルは消されます。
  - 控えの名のファイルがもうあると、元の中身で上書きされます。
  - 控えに null を渡すと、控えは作られません。
- .NET の頁には NTFS の話も、一度に全部済むかどうか（原子性）の話も、電源断の話もありません。
- 下で動いている Windows の ReplaceFile の頁には、失敗した時にファイルがどう残るかが書かれています。
  - **ERROR_UNABLE_TO_MOVE_REPLACEMENT（1176）**：新のファイルの名前を替えられなかった時です。
    - 控えを指定していれば、どちらのファイルも元の名のまま残ります。
    - 控えを指定していなければ、**元のファイルはもう無く**、新のファイルが新の名のまま残ります。
  - **ERROR_UNABLE_TO_MOVE_REPLACEMENT_2（1177）**：元のファイルは別の名（控えを指定していれば控えの名）で残ります。新のファイルは新の名のまま残ります。
  - **ERROR_UNABLE_TO_REMOVE_REPLACED（1175）**：どちらも元の名のまま残ります。
  - 書き込みを直ちにディスクへ落とす `REPLACEFILE_WRITE_THROUGH` は「対応していない」と書かれています。
- 書き込みが失敗した時に元のファイルが無くなる事は、控え無しの 1176 の場合に公式の頁で書かれています。控えを付ければ、元は元の名か控えの名で残ると読めます。
- **途中で電源が落ちた時については「分からない（公式の頁に電源断や原子性の記述が無いため）」。**
- 別の公式の頁（TxF をやめる案内）では、ファイル一つを全部入るか全く入らないかの形で更新したい時の普通のやり方として「新しいファイルに書いてから、ReplaceFile で元と入れ替える」が挙げられています。ただしそこでも、電源断で必ず無事だとは書かれていません。

**元の URL**
- https://learn.microsoft.com/en-us/dotnet/api/system.io.file.replace?view=netframework-3.5
- https://learn.microsoft.com/en-us/windows/win32/api/winbase/nf-winbase-replacefilew
- https://learn.microsoft.com/en-us/windows/win32/fileio/deprecation-of-txf

## 2. 同じフォルダの別名に書き切ってから名前を替える形の決まり

**答え**
- `[IO.File]::Move(元, 先)` は、先に同じ名のファイルがあると IOException を出して断ります。これは .NET Framework 1.1 から 4.8.1 まで同じで、3.5 も含みます。
- 上書きできる `Move(元, 先, true)` は .NET Core 3.0 以降と .NET 5 以降にしか無く、.NET Framework（3.5 を含む）にはありません。
- 公式の頁には、「先を消してから Copy する」形は原子的でなく、Copy の途中で止まると書きかけのファイルが残り得る、と書かれています。
- 別のドライブへの Move は「写してから元を消す」のと同じだと書かれています。だから一時のファイルは同じフォルダ（同じドライブ）に置きます。
- `[IO.File]::Copy(元, 先)` は上書きを断ります。`Copy(元, 先, true)` は上書きを許しますが、書きかけが残る心配は上と同じです。
- Windows の MoveFileEx について:
  - `MOVEFILE_REPLACE_EXISTING` を付けると、先にあるファイルを入れ替えます。
  - `MOVEFILE_WRITE_THROUGH` を付けると、ディスク上で実際に移し終わるまで戻りません。
  - ただし MoveFileEx の頁にも原子性の記述はありません。
  - これを PowerShell 2.0 から呼ぶには P/Invoke（Add-Type）が要ります。そこは未確かめです。
- 以上から、PowerShell 2.0 と .NET 3.5 の中だけで先に名のあるファイルを入れ替える公式の道は、1 の `File.Replace` になります。

**元の URL**
- https://learn.microsoft.com/en-us/dotnet/api/system.io.file.move?view=netframework-3.5
- https://learn.microsoft.com/en-us/dotnet/api/system.io.file.copy?view=netframework-3.5
- https://learn.microsoft.com/en-us/windows/win32/api/winbase/nf-winbase-movefileexw

## 3. PowerShell 2.0 で SHA256 を確かめる道

**答え**
- `System.Security.Cryptography.SHA256` は抽象の型です。`SHA256.Create()`、`SHA256Managed`、`ComputeHash(Stream)`（元の型 HashAlgorithm から受け継ぐ）はどれも .NET Framework 1.1 から 4.8.1 まで載っていて、3.5 で使えます。
- .NET Framework の `SHA256.Create()` は、FIPS の設定が無ければ SHA256Managed を作り、FIPS の設定があれば SHA256Cng を作ります。
  - 4.6.1 以前では、FIPS が有効だと TargetInvocationException が出る事があると書かれています。
- `ComputeHash(Stream)` が流れ（Stream）を閉じるか、読む位置を頭に戻すかは、頁に書かれていません。頁の例では、呼ぶ前に `Position = 0` に戻しています。
- 形としては「`[Security.Cryptography.SHA256]::Create()` で作り、ファイルを開いた流れを `ComputeHash` に渡し、結果の byte 列を 16 進の字に直して比べる」です。
- `Get-FileHash` の頁には、どの版から入ったかが書かれていません（5.1 と 7.x の版の欄はあります）。「4.0 から」は**未確かめ**です。

**元の URL**
- https://learn.microsoft.com/en-us/dotnet/api/system.security.cryptography.sha256?view=netframework-3.5
- https://learn.microsoft.com/en-us/dotnet/api/system.security.cryptography.sha256.create?view=netframework-3.5
- https://learn.microsoft.com/en-us/dotnet/api/system.security.cryptography.hashalgorithm.computehash?view=netframework-3.5
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/get-filehash

## 4. 走っている最中の .ps1 を入れ替えた時

**答え：分からない。** about_Scripts の頁には、.ps1 を全部読み込んでから走らせるのかも、走っている間ファイルに錠がかかるのかも書かれていません。ほかに公式の頁は見つかりませんでした（about_Script_Blocks などは開いていません）。

**元の URL**
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_scripts

---

ここに書いた事はどれも公式の頁で読んだだけで、手元の機械では何も試していません。
