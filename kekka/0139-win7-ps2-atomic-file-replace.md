# kekka 0139-win7-ps2-atomic-file-replace.md

2026-12-26 10:02 / machine: second

済み

PowerShell 2.0 で一番手堅い置き替えの形：元と同じフォルダ（同じ駆動器）に仮の物を `FileOptions.WriteThrough` を付けた FileStream で書いて閉じ、`[IO.File]::Replace(仮, 元, 控え)` で置き替えます。元がまだ無い初回だけ `[IO.File]::Move` を使います。立ち上がった時は、元が無ければ仮か控えから戻します。

---

## 1. .NET 2.0 で `[IO.File]::Replace(新, 元, 控え)` が使えるか・同じ場所の決まり

**答え：使えます。ただし三つの物はどれも同じ駆動器（ボリューム）に置く決まりです。**

- File.Replace の頁の版の一覧には netframework-2.0 が入っています。2.0 から後の版で使えます。
  - 頁の「Applies to」の表は取り出した字の中に出てこなかったので、頁の版の札（メタデータ）で確かめました。
- 違う駆動器だと落ちます。頁の文は「If the sourceFileName and destinationFileName are on different volumes, this method raises an exception.」です。
- 控えだけが違う駆動器にある時は、控えは消されます。頁の文は「If the destinationBackupFileName is on a different volume from the source file, the backup file will be deleted.」です。控えが要らない時は null を渡せます。控えが既にある時は上書きされます。
- 中で使われる Win32 の ReplaceFile の頁には「The backup file, replaced file, and replacement file must all reside on the same volume.」とあります。この関数が使える一番古い Windows は XP です。
  - `REPLACEFILE_WRITE_THROUGH`（書き切ってから戻る印）は「not supported」と書かれています。
- 落ちる時の例外は FileNotFoundException、IOException（元と新が同じ物の時など）、UnauthorizedAccessException（読み取り専用・今の OS で使えない時を含む）などです。
- 置き替える先（元）が無い時に落ちる事は、公式の頁の本文では確かめていません。検索結果にまとめられた話として見ただけなので、未確かめです。初回は Move で置くのが無難です。
- 置き替えが一気に（途中の形を見せずに）起きるとは、公式の頁には書いてありません。
  - 公式の頁で言えるのは、TxF（取引付き NTFS）をやめる話の頁が「新しい物に書いてから元と置き替える。その一つの方法が ReplaceFile」と勧めている事までです。

元の URL
- https://learn.microsoft.com/en-us/dotnet/api/system.io.file.replace?view=netframework-4.8.1
- https://learn.microsoft.com/en-us/windows/win32/api/winbase/nf-winbase-replacefilew
- https://learn.microsoft.com/en-us/windows/win32/fileio/deprecation-of-txf
- 一気に起きる事が書かれていない、という話の参考：https://zenn.dev/arika/articles/20251010-csharp-replace-is-atomic （元が一つだけなので未確かめ）

## 2. `[IO.File]::Move` は元がある時に落ちる事と、よく使われる手順

**答え：.NET Framework（2.0 も）の `Move(元, 先)` は、先が既にあると IOException で落ちます。上書きの印が付いた `Move(元, 先, true)` は .NET Core 3.0 から後と .NET 5 から後にしか無く、.NET Framework にはありません。**

- 頁の文は「destFileName already exists.」です。Move は違う駆動器の間でも使え、その時は写してから消す動きになります。
- .NET Framework 向けに頁が挙げる手は二つです。
  - Copy(…, true) で上書きしてから Delete する。これは頁自身が「not atomic」（一気ではない）と書いています。
  - Delete してから Move する。
- よく使われる手順は次の通りです。
  1. 仮の物に書く。
  2. 元を控えの名に替える。
  3. 仮の物を元の名に替える。
  4. 控えを消す（消さずに残してもよい）。
  - これは公式の技術ブログの記事（2019年）に、名前の付け替えの手順として載っています。
  - 同じ記事は、これを手で書くより ReplaceFile を使う事を勧めています。ReplaceFile ならファイルの番号（識別子）が引き継がれるからです。
- 古い公式ブログ（2005年の保存版）も同じ順を書いています。元を写して仮を作る→仮に書く→円盤へ落とす（flush）→元を Alt の名に替える→仮を元の名に替える→Alt を消す。
- Win32 の MoveFileEx に `MOVEFILE_REPLACE_EXISTING | MOVEFILE_WRITE_THROUGH` を付ける手もあります。PowerShell 2.0 から使うには Add-Type で Win32 を呼ぶ事になります。この組み合わせは個人の記事で使われている形で、その記事も「あまり試していない」と書いているので未確かめです。

元の URL
- https://learn.microsoft.com/en-us/dotnet/api/system.io.file.move?view=netframework-4.8.1
- https://devblogs.microsoft.com/oldnewthing/20190612-00/?p=102588
- https://learn.microsoft.com/en-us/archive/blogs/adioltean/how-to-do-atomic-writes-in-a-file
- https://learn.microsoft.com/en-us/windows/win32/api/winbase/nf-winbase-movefileexw （印の意味）
- https://antonymale.co.uk/windows-atomic-file-writes.html （MoveFileEx を使う形。個人の記事一つだけなので未確かめ）

## 3. `Flush(true)` は .NET 2.0 にあるか・無い時の代わり

**答え：ありません。`FileStream.Flush(Boolean)` は .NET Framework 4.0 からです。PowerShell 2.0 が使う .NET 2.0 系では引数の無い `Flush()` しか使えません。**

- 引数の無い `Flush()`（2.0 からある）の頁には「the operating system I/O buffer is also flushed」とあります。ただし円盤まで確かに落ちるとは書いてありません。
  - 円盤まで確かに落としたい時は Flush(Boolean) を使うよう、頁自身が案内しています。
- 代わりの手は二つです。
  - **`[IO.FileOptions]::WriteThrough`**（2.0 からある）を付けて FileStream を開く。頁の文は「the system should write through any intermediate cache and go directly to disk」です。
    - 例：`New-Object IO.FileStream($path,'Create','Write','None',4096,[IO.FileOptions]::WriteThrough)`。この例は公式の頁の文ではなく、私が書いたものです。
  - **Win32 の `FlushFileBuffers`** を開いた物の取っ手（SafeFileHandle）に呼ぶ。頁の文は「writes all the buffered information for a specified file to the device」です。XP から使えます。
    - PowerShell 2.0 から呼ぶには Add-Type で Win32 を呼ぶ形になります。PowerShell 2.0 に Add-Type がある事は今回の頁では確かめていないので、未確かめです。
- 古い公式ブログ（2005年）も同じ二つ（write-through の印か FlushFileBuffers）を挙げています。

元の URL
- https://learn.microsoft.com/en-us/dotnet/api/system.io.filestream.flush?view=netframework-4.8.1
- https://learn.microsoft.com/en-us/dotnet/api/system.io.fileoptions?view=netframework-4.8.1
- https://learn.microsoft.com/en-us/windows/win32/api/fileapi/nf-fileapi-flushfilebuffers
- https://learn.microsoft.com/en-us/archive/blogs/adioltean/how-to-do-atomic-writes-in-a-file

## 4. 電源が切れた・起動し直しで切られた時に残り得る状態と、立ち上がった時の直し方

**答え：電源が切れた時にどの状態で残るかを、公式が約束した文はありません。下の形がよく使われます。**

ReplaceFile の頁には、途中で失敗した時に残る形が書いてあります。これは失敗して戻った時の話で、電源が切れた時の話ではありません。ただ、途中でどんな形があり得るかの手がかりになります。
- **元のまま＋仮の物**：失敗した時のふつうの形です（`ERROR_UNABLE_TO_REMOVE_REPLACED` や、ほかの失敗）。
- **控え＋仮の物で、元の名の物が無い**：`ERROR_UNABLE_TO_MOVE_REPLACEMENT_2` の時です。元は控えの名に替わり、新は仮の名のまま残ります。
- **元が無く、新が仮の名のまま**：控えの名を渡さなかった時の `ERROR_UNABLE_TO_MOVE_REPLACEMENT` です。

自分で名を替える手順（2 の手順）なら、切られた場所によって次の三つの形があり得ます。古い公式ブログの直し方が、そのまま立ち上がった時の手になります。
- 元が無く、控え（Alt）と仮（Tmp）がある → 控えに替えた所と仮を元の名に替える所の間で切られた形です。仮を元の名に替える所からやり直します。
- 元と仮がある → 控えに替える前に切られた形です。仮は書きかけかもしれないので消し、元を使います。
- 元と控えがある → 仮を元の名に替えた所と控えを消す所の間で切られた形です。控えを消します。

足しておく事
- 仮だけがあって元も控えも無い形は、その記事に書いてありません。仮の中身が確かかどうか分からないので、どう扱うかは分かりません。
- 名を替える事自体は NTFS が記録の段で守ります。けれども中身の字は貯めてから書かれるので、名を替える前に円盤へ落とさないといけません。だから 3 の WriteThrough か FlushFileBuffers が要ります。
- 上の三つの形と直し方は、一つの記事にしか書かれていないので未確かめです。

元の URL
- https://learn.microsoft.com/en-us/windows/win32/api/winbase/nf-winbase-replacefilew
- https://learn.microsoft.com/en-us/archive/blogs/adioltean/how-to-do-atomic-writes-in-a-file （直し方は一つの記事だけなので未確かめ）
- 一気に起きる事は約束されていない、という話：https://kaweah.freedombox.rocks/kiwix/stackoverflow.com_en_all_2023-11/questions/34667770/c-file-replace-protecting-against-a-crash （Stack Overflow の写しで、元が一つだけなので未確かめ）

---

分からない事
- File.Replace・ReplaceFile が電源が切れても一気に置き替わるか。公式の文書に書いていないので分かりません。
- 名を替えた後に、フォルダの側の記録まで円盤へ落とす要りがあるか。どの頁にも書いていないので分かりません。

注：Stack Overflow の頁は取りに行けなかったので、検索で出た写しで代わりにしました。手元では何も変えておらず、何も走らせていません。
