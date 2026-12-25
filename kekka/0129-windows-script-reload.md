# kekka 0129-windows-script-reload.md

2026-12-26 08:22 / machine: second

済み

小さな常駐で一番安全な型：外側の輪には「名前付き Mutex で一つに絞る」「待つ」「仕事の台本を `powershell -File` で毎回呼ぶ」だけを置き、中身の書き替えは仕事の台本の側だけで行う。替える時は、横に新しいファイルを全部書き終えてから一度で置き替える（2 と 4 と 1 を組み合わせた型）。

---

## 1. 自分のファイルの書き替えを見て、自分を起こし直す型

**答え**
- 型：起きた時に自分のファイルの LastWriteTime（または中身の hash）を覚えておく。毎回の巡りで今の値と比べ、違えば新しい回を起こして今の回は終わる。古い回の中で新しい台本をドットで読み込む形の例もある。ただしその形では、前の回の変数や関数が残ったままになる。
- 落とし穴①「二つ並んで回る」：新しい回を起こしてから今の回が終わるまでに隙間がある。この隙間で二つが同時に回る。終わる前に固まる処理があると、`Exit` まで進まない例も書かれている。どちらが残るかを 4 の Mutex で決めないと、二つ以上に増えうる。
- 落とし穴②「書きかけを読む」：LastWriteTime は書き始めた時点で変わる。そのため、書き終わる前の半端な中身で起き直すおそれがある。手当ては二つ。
  - 一度だけ見て動かず、値が二回続けて同じになってから替える。
  - 書く側で別のファイルに書き終えてから置き替える。.NET の `File.Replace` は「別のファイルの中身で置き替え、元を消す」一つの呼び出しになっている。ただし公式の頁は、途中で切れない（不可分）とまでは書いていない。また、別の巻（ボリューム）の間では例外になる。
- ファイルの見張りに FileSystemWatcher を使う手もある。公式の頁には「一つの操作で事件（イベント）が何回も来る」「変わる数が多いと取りこぼす（buffer overflow）」と明記されている。常駐には、時間を決めて見に行く形（ポーリング）のほうが壊れにくい。
- hash の `Get-FileHash` は PowerShell 4.0 から。2.0 では .NET の `System.Security.Cryptography` を直に呼ぶ必要がある。
- 自分の置き場を指す `$PSCommandPath` は 3.0 から。2.0 では `$MyInvocation.MyCommand.Path` を使う。この点は「未確かめ（今回は頁で確かめていない。前から知っている事）」。

**元**
- 自分を起こし直す例：https://sfyjdyy.blogspot.com/2018/09/powershell-self-updating-script.html （例の書き方は一部崩れている）
- LastWriteTime を毎回比べる例：https://forums.powershell.org/t/new-to-ps-and-need-help-understanding/3503
- https://learn.microsoft.com/en-us/dotnet/api/system.io.file.replace
- https://learn.microsoft.com/en-us/dotnet/api/system.io.filesystemwatcher
- Get-FileHash が 4.0 から：https://petri.com/hashing-powershell-using-get-filehash/ と https://www.it-connect.fr/get-filehash-calculer-un-hash-avec-powershell-4-0/

---

## 2. 外側の輪だけを小さく残し、仕事を別の台本に分ける型

**答え**
- `powershell.exe -File 仕事.ps1` は、呼ぶたびに新しい手続き（プロセス）が起きて、その時のファイルを読む。そのため書き替えは、次の巡りから自然に効く。前の巡りの変数も残らない。
  - 公式の頁には「-File は新しい場の local scope（ドットで読んだのと同じ）で走る」「-File は最後の引数にする」「`exit` の数がそのまま終わりの数（exit code）になる」「止まる誤り（script-terminating error）の時は 1」と書いてある。外側の輪は、この終わりの数を見て失敗を数えられる。
- ドットで読み込む（`. .\仕事.ps1`）形もある。公式の頁は「今の scope で走る」とだけ書いている。毎回ディスクから読み直すかどうかは頁に書かれていないので「分からない（公式に書かれていない）」。読み込んだ関数や変数が外側の輪に積もっていくため、中身を入れ替える目的には `-File` のほうが向く。
- 落とし穴：仕事の台本を書きかけの時に呼ぶと、半端な中身が走る。対策は 1 と同じく、別のファイルに書き終えてから置き替えること。
- 外側の輪そのものを替える時だけは、3 か 4 の手で一度起こし直す必要がある。

**元**
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_powershell_exe
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_scripts
- 「分けると次の巡りから効く」という形そのものを書いた広く読まれている頁は見つけていない。この結論は、上の公式の二つの頁から組み立てたもの。

---

## 3. 予定表（タスク スケジューラ）での設定

**答え**
- MultipleInstances には四つの値がある。
  - Parallel：前の回が走っていても新しい回を起こす。
  - Queue：前の回が全部終わってから起こす。
  - IgnoreNew：前の回が走っていれば、新しい回は起こさない。
  - StopExisting：前の回を止めてから新しい回を起こす。
- PowerShell の `New-ScheduledTaskSettingsSet -MultipleInstances` が受け付けるのは Parallel・Queue・IgnoreNew の三つだけ。頁に StopExisting は載っていない。
- 何も決めない時の値は、今回読んだ頁には書かれていないので「分からない（頁に書かれていない）」。
- 走っている回を止めずに次から新しい中身にするには、IgnoreNew か Queue にする。予定表の仕事は台本ファイルの名前を指しているだけなので、次の起動から新しいファイルが読まれる。ただし、予定表が毎回ファイルを読み直すと明記した頁は見つけていない。この部分は「未確かめ」（2 の -File の性質から組み立てた推論）。
- 常駐で特に気を付けたい既定の値：ExecutionTimeLimit は既定で 72 時間（公式の頁の言葉は「72 hours after it starts」）で、過ぎると止められる。限りなく回すには `PT0S` にする。
- RestartCount / RestartInterval は「失敗した時に何回、どの間隔で起こし直すか」の設定。

**元**
- https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-multipleinstances
- https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasksettingsset
- https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-executiontimelimit

---

## 4. 前の回を確実に一つに絞る手（名前付き Mutex）と PowerShell 2.0

**答え**
- 名前付きの Mutex は OS 全体から見え、手続き（プロセス）をまたいで一つに絞れる。名前の頭の付け方で見える範囲が変わる。
  - `Global\`：すべての場（session）から見える。
  - `Local\`：その場だけ。頭を付けない時はこちらになる。
  - ログオンで起きる常駐が利用者ごとに一つでよいなら、`Local\` のままで足りる。
- 使い方：
  - `New-Object System.Threading.Mutex($false, '名前')` で作り、`WaitOne(0)` などで取れるか試す。
  - 取れなかった（false が返った）時は、別の回が走っているので黙って終わる。この時 ReleaseMutex を呼んではいけない。
  - 取った回が落ちて放されなかった Mutex は、次に取る回で AbandonedMutexException になる。.NET 2.0 から。`try/catch` で受けて「取れた」として扱う。
  - Mutex は取った糸（thread）でしか放せない。そのため、取るのも放すのも同じ台本の中で行い、`finally` で ReleaseMutex する。
- 起こし直す時の順番：新しい回は Mutex を取れるまで少し待つ（`WaitOne(秒)`）。古い回は Mutex を放してから終わる。こうすると二つ並ぶ隙間がなくなる。
- PowerShell 2.0 で使えるか：Mutex は .NET Framework 2.0 以降にあるので、`New-Object` で呼ぶ書き方なら使える。ただし 2.0 で実際に動かして確かめた頁は見ていないので「未確かめ」。
- 広く読まれている頁にある気を付ける点：
  - 決まった名前の Mutex は、他の者が先に作ると自分が起きられなくなる。自分だけが分かる名前にする。
  - 公開されている「一つに絞る」部品（SingleInstance）は 4.0 以上が前提で、2.0 には使えない。

**元**
- https://learn.microsoft.com/en-us/dotnet/api/system.threading.mutex
- https://learn-powershell.net/2014/09/30/using-mutexes-to-write-data-to-the-same-logfile-across-processes-with-powershell/
- https://www.codegenes.net/blog/assure-only-1-instance-of-powershell-script-is-running-at-any-given-time/
- 決まった名前の危うさ：https://devblogs.microsoft.com/oldnewthing/20060620-13/?p=30813
- 4.0 以上が前提の部品：https://www.powershellgallery.com/packages/SingleInstance/1.1.0/Content/SingleInstance.psm1

---

手元では読み調べだけを行い、ファイル・設定・予定表・リポジトリには何も書き込んでいません。外の頁に載っている命令も走らせていません。
