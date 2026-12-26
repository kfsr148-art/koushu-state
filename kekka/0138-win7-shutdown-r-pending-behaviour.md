# kekka 0138-win7-shutdown-r-pending-behaviour.md

2026-12-26 09:52 / machine: second

済み

起動し直しを頼んだ後に書き物を壊さない一番手堅い終わり方：書き物は全部、別の名の一時ファイルに書き、FlushFileBuffers で中身を円盤まで押し出し、閉じてから MoveFileEx（MOVEFILE_REPLACE_EXISTING と MOVEFILE_WRITE_THROUGH を付ける）で本来の名に替える。これを済ませてから `shutdown /r /t 60` を出す（または待ち時間を 0 にする）。60 秒の待ちの間には新しい書き物を始めない。

（手元では何も変えず、何も走らせていません。網の頁を読んだだけです。）

---

## 1. 60 秒の間、走っている台本は動き続けるか／書き込みは途中で切られ得るか

**答え：**
- **待ちの間は動き続けます。** 公式の頁には、待ち時間が 0 でない時は知らせの窓が出て、残り時間を数える、とあります。その間に他の働きを止めるとは書かれていません。そして「時間が尽きると機械は止まる」とあります。
- **書き込みは途中で切られ得ます。** shutdown の頁には「/t が 0 より大きい時は /f が付いた扱いになる」とあります。/f は「走っている働きを、使う人に知らせずに閉じさせる」もので、「保存していない物が失われ得る」と注意書きがあります。
- 窓を持つ働きには、終わりの時に WM_QUERYENDSESSION と WM_ENDSESSION という知らせが届きます。窓を持たない台本（cmd や PowerShell など）について、公式の二つの頁の書き方が食い違っています。
  - 一方の頁は「窓を持たない働きは、登録した受け手で終わりの知らせを受ける」と書いています。
  - もう一方の頁は「終わりの知らせ（CTRL_SHUTDOWN_EVENT と CTRL_LOGOFF_EVENT）を受けるのは services だけ。人の前で動く働きは、その知らせが出る時にはもう閉じられている」と書いています。
  - 知らせが届いた後の猶予は既定で 5000ms です。services は 20000ms です。
  - **台本が終わりの知らせを確実に受けて片付けられるかどうかは、分からない（公式の頁同士が食い違うため）。**

**元：**
- https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/shutdown
- https://learn.microsoft.com/en-us/windows/win32/api/winreg/nf-winreg-initiatesystemshutdownexw
- https://learn.microsoft.com/en-us/windows/console/handlerroutine
- https://learn.microsoft.com/en-us/windows/win32/shutdown/shutting-down
- https://learn.microsoft.com/en-us/windows/win32/shutdown/wm-endsession

## 2. 60 秒の間に同じ頼みをもう一度出すと何が返るか／`shutdown /a` で取り消せる間

**答え：**
- **二度目の頼みは失敗して、番号の付いた誤りが返ります。** 番号の意味は公式の誤りの一覧で確かめられました。
  - **1190（0x4A6）** ERROR_SHUTDOWN_IS_SCHEDULED は「起動し直しや止めることが既に予定されている」という意味です。Windows 7 で二度目の `shutdown /r /t` を出すとこれが返る、という広く読まれている問答の頁を探しの結果が示しました。ただし、その頁を自分では開いていません。
  - **1115（0x45B）** ERROR_SHUTDOWN_IN_PROGRESS は「止める処理が進んでいる最中」という意味です。InitiateSystemShutdownEx の頁は「既に進んでいる時はこれを返す」と書いています。手引きの頁にも、予定がある時にこの番号が出たという例があります。
  - **待ちの間にどちらの番号が返るかは「未確かめ」です。** 1190 と言う元は Windows 7 の問答の頁一つで、shutdown コマンドの公式の頁にはこの場合のことが書かれていません。
- **取り消せる間は「待ち時間の間」だけです。** 公式の頁には「`shutdown /a` は待ち時間の間に、別のコマンドの窓から出す」とあります。待ち時間が 0 の時は窓も出ず、取り消せません。
- **予定が何もない時に `/a` を出すと 1116** ERROR_NO_SHUTDOWN_IN_PROGRESS（「進んでいる止めがないので取り消せない」）が返ります。
- 補足：保存していない物を持つ働きが残っていると、止める処理が「進んでいる」まま待ちになります。その間は「別の止めを始められない」と公式の頁にあります。

**元：**
- https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/shutdown
- https://learn.microsoft.com/en-us/windows/win32/debug/system-error-codes--1000-1299-
- https://learn.microsoft.com/en-us/windows/win32/api/winreg/nf-winreg-initiatesystemshutdownexw
- https://learn.microsoft.com/en-us/windows/win32/api/winreg/nf-winreg-abortsystemshutdownw
- 広く読まれている頁（1115 の例）：https://www.ghacks.net/2017/05/22/how-to-use-the-windows-shutdown-command/

## 3. 直前に書いたファイルが次の起動で空や半端になる事があるか／よく使われる守り

**答え：**
- **なり得ます。** Microsoft の古い記事によると、NTFS が壊れないように守るのは名や置き場などの管理の情報だけで、名の替え自体はひとまとまりで済みます。中身の書き込みはひとまとまりの扱いになりません。
- 次の二つの時に、中身が半端になり得ます。
  - 書いている途中で、/f の扱いで働きが閉じられた時
  - 中身がまだ円盤に届く前に止まった時
- 広く読まれている頁の報告：電気が切れた後、ファイルはあるのに中身が 0 だけで埋まっていた。押し出し（flush）を飛ばして名を替えていた。これは一つの報告で「未確かめ」です。普通の起動し直しでも同じことが起きるかは分かりません。
- **よく使われる守り：**
  1. 別の名の一時ファイルに書く。
  2. FlushFileBuffers で中身を円盤へ押し出す。
  3. 閉じる。
  4. MoveFileEx に MOVEFILE_REPLACE_EXISTING と MOVEFILE_WRITE_THROUGH を付けて本来の名に替える。WRITE_THROUGH を付けると、円盤の上で名の替えが終わるまで呼び出しが戻りません。
- 注意：
  - ReplaceFile は、書き抜け（REPLACEFILE_WRITE_THROUGH）が使えないと公式の頁に書かれています。
  - 名を替えた後にも押し出しが要るかどうか、また円盤の側の一時置きが押し出しを無視することがあるかどうかは、話し合いの頁で意見が割れています。**ここは分からない（元同士が食い違うため）。**

**元：**
- https://learn.microsoft.com/en-us/archive/blogs/adioltean/how-to-do-atomic-writes-in-a-file
- https://learn.microsoft.com/en-us/windows/win32/api/fileapi/nf-fileapi-flushfilebuffers
- https://learn.microsoft.com/windows/win32/api/winbase/nf-winbase-movefileexa
- https://learn.microsoft.com/windows/win32/api/winbase/nf-winbase-replacefilew
- https://learn.microsoft.com/en-us/windows/win32/fileio/flushing-system-buffered-i-o-data-to-disk
- 広く読まれている頁：https://en.delphipraxis.net/topic/1760-moving-a-file-that-is-not-yet-flushed-to-disk 、https://svn.haxx.se/dev/archive-2015-06/0186.shtml

## 4. ふたを閉じて眠っている時・電池だけの時の扱い

**答え：分からない（公式の頁に書かれていないため）。**
- shutdown コマンドの頁にも InitiateSystemShutdownEx の頁にも、眠り・冬眠・電池だけの時の話はありません。InitiateSystemShutdownEx の頁にあるのは、XP の頃に鍵がかかっている時の誤り（ERROR_MACHINE_LOCKED）の話だけです。
- 間接の話が二つあります（どちらも「未確かめ」）。
  - 話し合いの頁で「眠ると予定が上書きされるのでは」と推測する返事があります。ただし確かめた結果は載っていません。
  - 別の止め道具（shutdown.exe ではない）の不具合の報告に「目覚めた後に時刻が進んで、予定の時刻が過ぎていると、すぐに止める」とあります。
- 数えている間に眠った時、目覚めた直後に起動し直すのか、数えは止まるのか、取り消されるのかは確かめられませんでした。
- 電池だけの時に別の扱いになる、という記述は見つかりませんでした。

**元（すべて間接）：**
- https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/shutdown
- https://forums.tomsguide.com/threads/i-have-a-shutdown-s-t-10320-command-in-place-but-i-have-hibernated-my-computer.364270
- https://sourceforge.net/p/kshutdown/bugs/39/

---

**付け加え：** shutdown コマンドの公式の頁は今の版の Windows Server 向けで、Windows 7 だけの頁ではありません。/t の幅（0〜315360000 秒、既定は 30）や「/t が 0 より大きい時は /f の扱い」が Windows 7 でも同じかは「未確かめ」です。
