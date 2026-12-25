# kekka 0096-net35-process-timeout.md

2026-12-26 01:03 / machine: second

済み

# 0096 .NET 3.5 で外の命令を時間で切る書き方：調べた結果

Microsoft の公式の頁（learn.microsoft.com の System.Diagnostics.Process）を 6 つ読みました。頁に書いてある命令は走らせていません。.NET Framework 3.5 で使えるかどうかは、頁の表が取り出せなかったため、頁の中の版の目印（moniker）で見ました。

## 1. `ReadToEnd()` を `WaitForExit(ミリ秒)` より先に呼ぶと時間の切りが効かない訳

**答え：** 公式は、同期の読み取りは「子がそのストリームに書くか、ストリームを閉じるまで終わらない」と書いています。
- 原文：*"These synchronous read operations do not complete until the associated Process writes to its StandardOutput stream, or closes the stream."*
- このため `ReadToEnd()` は、子が出力を閉じるまで（ふつうは子が終わるまで）返りません。
- その間 `WaitForExit(ミリ秒)` には進めないので、時間の切りは働きません。

**ただし：**
- 「ReadToEnd を先に呼ぶと時間の切りが効かない」とそのまま書いた文は、公式の頁にはありません。
- 「子が終わるとストリームが閉じる」という文もありません。
- 上の筋道は、「閉じるまで返らない」という文からの推し量りです。

**元の URL：**
- https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.standardoutput
- https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.standarderror （同じ文があります）

**確かさ：** 「閉じるまで返らない」は二つの頁で一致しています。「時間の切りが効かない」の部分は推し量りで、**未確かめ**です。

## 2. .NET 3.5 で出力を読みながら時間で切る形

**答え：**
- `BeginOutputReadLine` と `OutputDataReceived` は、どちらも .NET Framework 2.0 と 3.5 の版の目印に入っています。
- 使うには `RedirectStandardOutput = true` と `UseShellExecute = false` が要ります。
- 出力の終わりに来ると、`e.Data` が `null` でイベントが一度起きます。
  - 原文：*"The event is also raised when the end of the redirected stream is reached. In that case, the Data property ... is null."*
- `WaitForExit(Int32)` も 2.0 と 3.5 で使えます。
  - 戻り値は「子が終わっていれば true、そうでなければ false」です。
  - `TimeSpan` を渡す形は .NET 7 以降だけで、3.5 にはありません。
- 非同期で読むときの注意（公式）：
  - `WaitForExit(Int32)` が返った時点では、出力の処理が終わっていない事があります。
  - そのため、**true が返った後に、引数なしの `WaitForExit()` をもう一度呼ぶ**よう書かれています。
  - 原文：*"call the WaitForExit() overload that takes no parameter after receiving a true from this overload."*
- 3.5 だけの注意：
  - 3.5 以前では、引数なしの `WaitForExit()` と `WaitForExit(-1)` は無限には待たず、`MaxValue` ミリ秒（約 24 日）で切れます。
- 同じストリームで、同期の読み取りと非同期の読み取りを混ぜてはいけません。
  - ただし、出力と誤りを別々のやり方で読むのは構いません。
- 形の流れ（説明だけで、走らせていません）：
  1. `OutputDataReceived` に受け取り口を付け、`Start()` の後に `BeginOutputReadLine()` を呼ぶ。
  2. `if (!p.WaitForExit(ミリ秒)) { 時間切れの処理 } else { p.WaitForExit(); }` とする。
- `ReadToEnd` を別の糸で回す形：
  - 公式は、デッドロックをよける方法として「二つの糸を作り、それぞれのストリームを別の糸で読む」と書いています。
  - 時間で切るための形として説明した文はありません。
  - 別の糸で読みながら本の糸で `WaitForExit(ミリ秒)` を呼ぶ形は、その文を当てはめた推し量りです。

**元の URL：**
- https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.beginoutputreadline
- https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.outputdatareceived
- https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.waitforexit
- https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.standardoutput （別の糸の文）

**確かさ：**
- 非同期の形と 3.5 で使える事は、複数の頁で一致しています。
- 「true の後に引数なしの `WaitForExit()` を呼ぶ」と「3.5 は約 24 日で切れる」は waitforexit の頁だけにあり、**未確かめ**です。
- 「別の糸で ReadToEnd を回して時間で切る」は推し量りで、**未確かめ**です。

## 3. 出力と誤りの両方を読む時に止まる訳と、公式のよけ方

**止まる訳（公式）：**
- 子が、出力を受ける入れ物をいっぱいにするほど書くと、子は親が読むのを待つようになります。
  - 原文：*"When the child process writes enough data to fill its redirected stream, it is dependent on the parent."*
- 親と子が互いに相手を待ち、どちらも進めなくなるのがデッドロックです。
  - 原文：*"...the caller and child process wait on each other to complete an operation, and neither can proceed."*
- 例 1：親が `StandardOutput.ReadToEnd` の次に `StandardError.ReadToEnd` を呼ぶ。子が誤りの側をいっぱいにすると止まります。
- 例 2：親が `WaitForExit` を `StandardOutput.ReadToEnd` より先に呼ぶ。子が出力をいっぱいにすると止まります。

**公式のよけ方：**
- *"To avoid deadlocks, use an asynchronous read operation on at least one of the streams."*（少なくとも片方を非同期で読む）
- *"...creating two threads and reading the output of each stream on a separate thread."*（二つの糸で別々に読む）
- 例のコードの中の注：*"always read the output stream first and then wait."*（先に読み、後で待つ）
- 気づいた事：standarderror の頁の最初の例では、誤りの側を読んでいるのに注は「output stream first」のままです（写し間違いと見えます）。

**元の URL：**
- https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.standardoutput
- https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.standarderror

**確かさ：** 二つの頁で一致しています。

## 4. 時間切れの時の `Kill()` は子の子まで止めるか

**答え：**
- 引数なしの `Kill()` の説明は「関わるプロセスをすぐ止める」だけです。
  - 原文：*"Immediately stops the associated process."*
  - 子の子については何も書いてありません。
- 同じ頁の `Kill(bool entireProcessTree)` の説明は「true で子孫まで、false で関わるプロセスだけ」です。
  - 原文：*"true to kill the associated process and its descendants; false to kill only the associated process."*
  - ここから、引数なしの `Kill()` は子の子を止めないと推し量れます。
- `Kill(bool)` の版の目印は .NET Core 3.0 / 3.1 と .NET 5 以降だけで、.NET Framework は入っていません。**3.5 では使えません。**
- `Kill()` は非同期で働きます。呼んだ後は `WaitForExit` で待つか、`HasExited` を見るよう書かれています。
- `Kill()` で、子が書きかけていた物や子の持つ資源が失われる事があります。
- 例外：
  - `Win32Exception`：止められなかった時、またはもう終わりかけている時。
  - `NotSupportedException`：別の機械のプロセスに使った時。
  - `InvalidOperationException`：関わるプロセスが無い時。

**元の URL：**
- https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.kill

**確かさ：** 元は一つだけで、**未確かめ**です。「引数なしの `Kill()` は子の子を止めない」は、公式がはっきり書いておらず、`Kill(bool)` の説明からの推し量りです。

**分からない事：** 3.5 で子の子まで止める公式の方法は、今回読んだ頁には書いてありません（Process の頁の外は調べていないため）。

---

## 読んだ頁（6 つ、すべて読めました）
1. https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.standardoutput
2. https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.waitforexit
3. https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.beginoutputreadline
4. https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.outputdatareceived
5. https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.kill
6. https://learn.microsoft.com/en-us/dotnet/api/system.diagnostics.process.standarderror

この紙は読むだけ（yomu-dake）なので、ファイルの書き込み、commit、push、PUT は何もしていません。
