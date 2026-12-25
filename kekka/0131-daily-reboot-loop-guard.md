# kekka 0131-daily-reboot-loop-guard.md

2026-12-26 08:42 / machine: second

済み

一日一回だけ起動し直す一番安全な順序：今日の日付をまず「試み」として印のファイルに書き、ディスクに書き終えた事を確かめてから読み直し、同じ日付なら `shutdown /r /t 60 /d p:… /c "…"` を一度だけ出して、その後は何もしない。起動し直した後の仕事はイベント ログの 1074 と 6005 を見て、うまく行ったかだけを記録する。

---

## 1. `shutdown /r /t 秒 /c "理由"` の書き方、/d の決まり、`shutdown /a` が効く間

**答え**
- 今の公式の頁では、`/t` は 0〜315360000 秒（10 年）で、何も付けなければ 30 秒です。「/t が 0 より大きいと /f も付いた事になる」とあり、開いている物は保存されずに閉じられます。
- `/c` は 512 字までで、二重引用符で囲みます。古い頁（2012 R2 の頃）では 511 字までで、「先に /d で理由を付けなければならない」と書いてあります。
- `/d [p|u:]xx:yy` の p は予定した物、u は使う人が決めた物です。どちらも付けないと「予定外」として記録されます。xx は 256 未満、yy は 65536 未満の正の整数です。
- 古い頁には、予定した理由の番号に `p:` を付けないと起動し直しが行われない、逆に予定外の番号に `p:` を付けても行われない、という注意があります。今の頁にはこの文はなく、代わりに「/d を付けないと理由なしで記録される事がある」とあります。
- 理由の番号が機械の側で決められていないと、正しい理由の文が記録されません。
- `shutdown /a` は待ちの間（`/t` の秒数の間）だけ効き、別の窓から打ちます。古い頁には「/m も付けなければならない」と書いてありますが、変に見える書き方なので、実機で確かめるまで頼らない方がよいです。
- **Windows 7 について**：二つの頁とも Windows 7 の名を出していません。古い頁の対象にも Windows 7 は入っていません。その上、古い頁では `/t` が 0〜600 秒です。なので Windows 7 での `/t` の上限と /d が要るかどうかは**未確かめ**です。安全のため、`/t` は 600 以下にし、`/d p:xx:yy` と `/c` を両方付ける形を勧めます。

**元の URL**
- https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/shutdown
- https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2012-r2-and-2012/cc732503(v=ws.11)

## 2. 日付の印を、起動し直す前に書いて確かめる型の落とし穴

**答え**
- **書いた直後に電源が落ちる**：書いた物が、まだ溜め置き（キャッシュ）の中にあるだけで、ディスクには届いていない事があります。`FlushFileBuffers` の頁は「溜めた物を全部その機器へ書く」とだけ言い、大事な物には `FILE_FLAG_WRITE_THROUGH` か `FILE_FLAG_NO_BUFFERING` を勧めています。
  - 対しかた：まず一時のファイルに書いて流し出し、それから `MoveFileEx` に `MOVEFILE_WRITE_THROUGH` を付けて本物の名に置き換えます。この印の意味は「ディスク上で本当に動き終わるまで戻らない」です。こうすると、半分だけ書けた印が残りません。
  - もっと大事なのは、**印を「試みた日」として書き、起動し直しの前に書く**事です。こうすれば、落ちて戻った後に同じ日の印を見つけて、もう一度起動し直す事を止められます。何度も起動し直す輪を防ぐ芯はここです。
- **時計がずれている**：公式の頁は**見つかりませんでした（分からない）**。理屈で言える対しかたは、「同じ日付なら止める」だけでなく「印の日付が今日より先なら、それも止めて記録だけ残す」ようにする事です。時計が戻った時に何度も起動し直す事を防げます。日付は ISO の形（yyyy-MM-dd）の文字で比べます。
- **印のファイルが読み取り専用**：書けない時に止めず先へ進むと、毎回「まだ印がない」と見えて、起動し直しを繰り返します。決まりは「**書けなかった・読み直して合わなかった時は起動し直さない**」（安全な側に倒す）です。これを書いた公式の頁は**未確かめ**で、理屈から出した物です。

**元の URL**
- https://learn.microsoft.com/en-us/windows/win32/api/fileapi/nf-fileapi-flushfilebuffers
- https://learn.microsoft.com/en-us/windows/win32/api/winbase/nf-winbase-movefileexa

## 3. 起動し直した刻と戻った刻を、イベント ログで後から確かめる道

**答え（System のログ）**
- **1074**（元は USER32）：人か仕事が止める・起動し直すを頼んだ記録で、どの仕事が頼んだかと理由が入ります。一度の起動し直しで 1074 が二つ出る事があり、一つ目に正しい理由が入るとサポートの記事にあります。
- **6006**：きれいに止まった記録（ログの働きが止まった時）です。
- **6005**：ログの働きが始まった記録で、立ち上がった刻と同じ物として使えます。
- **6008**：前にきれいに止まらなかった時、次に立ち上がった時に出ます。**41**（Kernel-Power）と組で出れば、予定外の落ちです。
- **6013**：立ち上がってからの秒数です。
- 見分けの目安は「1074 → 6006 → 6005 なら予定どおり」「1074 がなく 41・6008 なら予定外」ですが、元は外の解説一つだけです。

**PowerShell 2.0 の `Get-EventLog` で読む形**
- 書き方は `Get-EventLog -LogName System -Source User32 -After (日時) -Newest 数` です（`-LogName`・`-InstanceId`・`-Source`・`-After`・`-Newest` は公式の頁にあります）。Microsoft のブログ（2016 年・古い記事）は `-Source user32` で 1074 だけを取り出していました。
- **気を付ける事**：`-InstanceId` はイベント ビューアーの番号と同じとは限りません。公式の頁の例 9 では、EventID 63 の InstanceId は 1073741887 です。なので、`-InstanceId 1074` ではなく `Where-Object { $_.EventID -eq 1074 }` か `-Source User32` で絞る方が確かです。6005・6006 も同じく EventID で絞ります。
- 公式の頁は 5.1 の版しか読めませんでした。2.0 で使えるかは、ブログの「1.0 からある」という文だけで、**未確かめ**です。今の頁は「この命令は古い仕組みを使うので、結果が正しくない事がある。Get-WinEvent を勧める」と書いています。

**元の URL**
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-eventlog?view=powershell-5.1
- https://devblogs.microsoft.com/scripting/use-powershell-to-parse-event-log-for-shutdown-events/
- https://support.microsoft.com/kb/2001061 （1074 が二つ出る事）
- https://learn.microsoft.com/en-us/answers/questions/2198328/windows-server-2008-system-occured-event-id-6006-p （6006）
- https://www.manageengine.com/uk/products/eventlog/kb/event-6008-shutdown-unexpected-help.html （6008・外の頁）
- https://adamtheautomator.com/event-id-1074-windows-server-restart/ （見分けの目安・外の頁で一つだけ、未確かめ）

## 4. 予定の仕事の中から起動し直す時、仕事が途中で切られて印が半端にならない順序

**答え**
1. 印を読みます。今日以降の日付なら、何もせず終わります。
2. 印に「今日・試み」を、一時のファイルから書き通しの置き換えで書きます（2 の形）。
3. 読み直します。合わなければ起動し直しません。
4. 記録を書いて閉じます。
5. **一番最後に** `shutdown /r /t 60 /d p:xx:yy /c "…"` を一度だけ出し、仕事はすぐ終わります。

- `/t` を 0 より大きくすると、仕事が自分から終わる間ができ、間違えた時に `/a` で止める間もできます。ただし /f も付いた事になり、他の物は保存されずに閉じられます。
- 「済んだ」という印は、起動し直した後に、別の仕事（立ち上がった時の物）がイベント ログの 1074・6005 を見て書きます。起動し直す仕事の中では書きません。
- 予定の仕事の設定で見られた物：何もしなければ 72 時間で止められる（ExecutionTimeLimit）、予定の刻を過ぎても後で始められる（StartWhenAvailable）、失敗した時にやり直す回数（RestartCount）、同じ仕事を二つ重ねて動かさない決まり（MultipleInstances）。輪を防ぐには、やり直す回数を 0 にし、重ねて動かさない形が向いています。ただ、値の名前を一つずつの頁で確かめてはいません。
- **予定の仕事が起動し直しの時にどう切られるか**は、読んだ公式の頁に書いてありませんでした（**分からない**）。そのため、上の順序は「どこで切られても、印は前の形か新しい形のどちらかで残り、同じ日に二度起動し直さない」ように組んであります。

**元の URL**
- https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings
- https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/shutdown

---
手元では何も変えていません。外の頁にある命令も走らせていません。
