# kekka 0926-file-claim-lock.md

2026-12-26 17:26 / machine: second

済み

# 0926 同じ置き場の仕事の紙を、何本かの手が取り合わない形（網で調べた結果）

**一番よくある穴を三つ**：①「紙が有るか見てから作る・動かす」を二手に分けて間に割り込まれる ②戻す役が古い錠を名前で消して作り直し、二本とも「自分が持ち主」と思い込む ③持ち主の生き死にを番号（PID）だけ、または時間切れだけで決める。

---

## 1. ファイルの作りで取り合いを防ぐ形と、NTFS での確かさ

**答え**
- **形A：新しく作れた者だけが取る。** `CreateFile` を `CREATE_NEW` で呼ぶと、同じ名前のファイルがもう有れば失敗し、`ERROR_FILE_EXISTS (80)` が返ります。これは Microsoft の公式の頁に書いてあります。「先に作れた一本だけが取った」と決める形です。
  - ただし、「有るかを見る事」と「作る事」が割り込めない一つの動きだとは、公式の頁に**はっきり書いてありません**。Microsoft の開発者の日記（Old New Thing）の書き込み欄では Unix の `O_CREAT|O_EXCL` と同じだと言われていますが、公式の約束ではありません。実際には広く頼られている動きです。
- **形B：名前の付け替えで取る。** `todo\紙` を `doing\紙.<手ごとの印>` へ `MoveFileEx` で動かし、**`MOVEFILE_REPLACE_EXISTING` は付けません**。動かせた一本だけが持ち主になり、残りの手は「もう無い」という失敗で終わります。
  - 公式の頁で確かめられたのは二つです。別の卷（ドライブ）への移動は中で写してから消すので、一つの動きにならない事。置き換えの旗を付けると、相手のファイルを上書きしてしまう事。
  - 同じ卷の中の付け替えが割り込めない一つの動きかは、公式には書いてありません。外の議論（Python・GHC・CBMC など）でも、意見が分かれています → **未確かめ**（公式の元が無いため）。
  - `FILE_RENAME_INFO` の `POSIX_SEMANTICS` 旗は、公式の頁に説明が無く、外の話にしか出てきません → **未確かめ**。
- **NTFS で実際によく出る穴。** ウイルス検査や索引作りの手がファイルを一瞬開いていると、付け替えが `ERROR_SHARING_VIOLATION (32)` や `ERROR_ACCESS_DENIED (5)` で失敗します。これを「他の手に取られた」と読み違えないようにします。「少し待ってやり直す」扱いにするのが筋です。
- **書きかけの紙を拾わない。** 紙は `*.tmp` として書き終えてから、付け替えで `todo\` に出します（公式の「TxF の代わり」の頁が勧める「別のファイルに書いてから置き換える」形）。拾う側は `*.tmp` を見ません。
- **置き場は一台の中の同じ卷に置きます。** 同期フォルダや網の上の共有フォルダは、この確かさの外です。

**元の URL**
- https://learn.microsoft.com/windows/win32/api/fileapi/nf-fileapi-createfilea
- https://learn.microsoft.com/en-us/windows/win32/api/fileapi/nf-fileapi-createfilew
- https://devblogs.microsoft.com/oldnewthing/20240722-00/?p=110026
- https://learn.microsoft.com/windows/win32/api/winbase/nf-winbase-movefileexa
- https://learn.microsoft.com/sv-se/windows/win32/FileIO/deprecation-of-txf
- https://learn.microsoft.com/windows/win32/api/winbase/ns-winbase-file_rename_info
- https://devblogs.microsoft.com/oldnewthing/20211022-00/?p=105822
- https://gitlab.haskell.org/ghc/ghc/issues/2298
- https://github.com/diffblue/cbmc/pull/5261

---

## 2. 取った手が途中で落ちた時に紙を戻す決め方と、戻す役が二本同時に動いた時の穴

**答え**
- **決め方。** 戻す役も、紙を戻す事そのものを**付け替え一回**で行います（`doing\紙.<持ち主の印>` → `todo\紙`）。名前に持ち主の印が入っているので、戻す役が二本同時に動いても、成功するのは一本だけです。遅れた方は「もう無い」で失敗し、何も壊しません。
- **穴1：名前を消して作り直す形。** 「古い錠だから消して、自分の錠を作り直す」形では、A が古いと見た後、B が先に消して作り直し、その B の新しい錠を A が消す、という事が起きます。結果、二本とも持ち主になります。Mercurial はこれを防ぐために、消す動き自体を別の錠（`.break`）で囲みました。Borg でも同じ穴が指摘されています。
  - 防ぎ方は二つです。消す直前に「見た時と同じ物か」を確かめ直す事。消して作り直す形をやめ、付け替え一回にする事。
- **穴2：時間切れだけで死んだと決める形。** 遅いだけで生きている手の紙を戻すと、二重の仕事になります。生き死には 3 の方法で見て、時間は補いに留めます。そのうえで、仕上がりの置き場への書き込みを `CREATE_NEW` にして、二度目の書き込みを失敗させます（二度やっても害が無い形にしておく）。
- **穴3：戻す役同士が「相手がやる」と思い込む形。** SQLite には Windows で、二つの手が互いに「相手が直している」と判断して食い違う穴が 2004 年からありました。
- **OS が錠を外してくれる仕組みを使う。** 持ち主が錠を握ったまま落ちた時、OS が外してくれる仕組みを使えば、戻す判断が楽になります。
  - 名前付きミューテックスは、持ち主が落ちると、次に待った手に `WAIT_ABANDONED` で渡ります（公式）。この時「守っていた物の状態は分からない」ので、紙の中身を確かめ直すよう公式が書いています。
  - `LockFileEx` の範囲錠も、手が落ちれば OS が外します。ただしこれは古い頁の書き方で、いつ外れるかは約束されていません。

**元の URL**
- https://repo.mercurial-scm.org/hg/file/039fbd14d4e2/mercurial/lock.py
- https://www.python.org/pipermail/borgbackup/2020q1/001504.html
- https://www.sqlite.org/src/tktview/7ff3120e4f?plaintext
- https://cdn.jsdelivr.net/npm/@openclaw/fs-safe@0.4.0/docs/sidecar-lock.md
- https://learn.microsoft.com/en-us/windows/win32/sync/using-mutex-objects
- https://learn.microsoft.com/windows/win32/api/synchapi/nf-synchapi-waitforsingleobject
- https://msdn.microsoft.com/en-us/aa365203
- https://learn.microsoft.com/windows/win32/api/fileapi/nf-fileapi-lockfileex

---

## 3. 錠の持ち主が生きているかを、番号の使い回しに騙されずに見る手

**答え**
- **一番確かな手：番号を使わない。** 持ち主に OS の物（名前付きミューテックス、または開いたままの錠ファイルと `LockFileEx`）を握らせます。他の手は「それが取れるか」で生き死にを見ます。取れれば持ち主は死んでいます。ミューテックスなら `WAIT_ABANDONED` で、落ちた事まで分かります。番号の使い回しとは関係がありません。
- **番号を使う時の手。** 錠に「PID と、その手が生まれた時刻」の組を書いておきます。見る側は `OpenProcess`（`PROCESS_QUERY_LIMITED_INFORMATION`）と `GetProcessTimes` で生まれた時刻を読み、両方が合う時だけ「生きている」とします。psutil も PID と生まれた時刻の組で一つの手を見分けています。
  - 開く権限が無い（例えば管理者として動く手）時は、「死んだ」ではなく「分からない＝生きている扱い」にします。
  - 終わった時刻は、終わるまで決まっていないので使えません。
  - 生まれた時刻がたまたま同じ別の手、という事も理屈の上ではあり得るので、手の名前も合わせて比べる案があります（CodeProject。元が一つ → **未確かめ**）。
- **補い。** 相手の手の柄（handle）を開いたままにしておくと、その間は番号が使い回されません（Old New Thing。Cygwin の作り手も同じ事を書いています）。

**元の URL**
- https://learn.microsoft.com/pl-pl/windows/win32/procthread/process-handles-and-identifiers
- https://msdn.microsoft.com/zh-tw/windows/desktop/ms683223 （GetProcessTimes）
- https://devblogs.microsoft.com/oldnewthing/20150403-00/?p=44313
- https://devblogs.microsoft.com/oldnewthing/20110107-00/?p=11803
- https://bugs.python.org/issue36067GH-msg336262
- https://groups.google.com/g/microsoft.public.win32.programmer.kernel/c/iLAngUwUCaA
- https://www.codeproject.com/Articles/21926/Getting-Process-ID-from-Process-Handle

---

## 4. 試しの作り方：わざと同時に取らせて、二重取りが出ないのを確かめる形

**答え**（設計の案です。網の元がまとまって有る物ではありません。下の 1〜3 の元から組み立てた物です）
- **一斉に走らせる。** 手を 2〜4 本、別の手として立てます。全員を一つの名前付きイベントで待たせ、合図で同時に動かします。紙は千枚ほど置き、これを何十回も繰り返します。
- **記録の取り方。** 手ごとに**自分専用の記録**へ「取った紙の番号」を書きます。共有の記録にすると、記録そのものが取り合いになるからです。終わった後で、全員の記録を合わせて確かめます。
  - 同じ番号が二度出ない事。
  - 合わせた枚数が置いた枚数と同じ事（取りこぼしが無い事）。
  - 仕上がりの置き場への `CREATE_NEW` の失敗が 0 である事。
- **わざと揺さぶる。**
  - 「見る」と「動かす」の間に、ばらばらな待ちを入れる。
  - 仕事の途中の手を、無作為に強制終了する。
  - 戻す役を二本同時に走らせる。
  - 錠の PID に、生きている別の手の番号を書いて、使い回しを真似る。
- **ふだんの条件のまま試す。** ウイルス検査はふだん通りの設定のまま試します（設定は変えません）。エラー 32 や 5 が出た時に「やり直し」に回るかも見ます。
- **当てにならない試しの見分け。** 間に割り込みを入れない限り二重取りを出せない試しは、穴を見つける力が弱い試しです。わざと二段構え（見てから作る）の壊れた版を一度走らせ、二重取りがちゃんと出る事を先に確かめておくと、試しそのものが当てになるかが分かります。
- 元が無い所 → **未確かめ**（自分で組み立てた案のため）。

**元の URL**（組み立ての根拠）
- https://learn.microsoft.com/windows/win32/api/fileapi/nf-fileapi-createfilea
- https://learn.microsoft.com/en-us/windows/win32/sync/using-mutex-objects
- https://devblogs.microsoft.com/oldnewthing/20211022-00/?p=105822

---

## 分からない物
- **NTFS の同じ卷の中の付け替えが割り込めない一つの動きか。** 分かりません。公式の頁に約束が無く、外の議論でも意見が分かれているためです。
- **`FILE_RENAME_FLAG_POSIX_SEMANTICS` の正確な動き。** 分かりません。公式の頁に説明が見当たらないためです。

手元では何も変えていません。外の頁に書いてある命令も走らせていません。
