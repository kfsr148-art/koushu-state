# kekka 0108-node-spawnsync-timeout.md

2026-12-26 03:52 / machine: second

済み

# 0108 Node の spawnSync の時間切れと Windows の子の止まり方（調べた結果）

調べた物は次の四つです。Node 公式の child_process の頁（表示は v26.15.1。`child_process.md` の原文を直に読みました）、Node の課題の一覧、Node のソース（`src/spawn_sync.cc`）、libuv のソース（`src/win/process.c`、v1.x）です。頁に書いてある命令は一つも走らせていません。書き込みも一切していません。

---

## 1. `timeout` と `killSignal` の意味、時間切れで返る物

**答え**
- `timeout` は、子が動いてよい最長の時間（ミリ秒）です。既定は `undefined`、つまり時間切れ無しです。
- `killSignal` は、子を止める時に使う合図です。既定は `'SIGTERM'` です。
- 公式の頁には「時間切れで `killSignal` を送った後は、子が完全に終わるまで戻らない。子が SIGTERM を受け止めて終わらなければ、親は待ち続ける」と書いてあります。
- 返る物は次の通りです。
  - `error`：頁には「失敗した時か時間切れの時の Error」とだけ書いてあります。
  - `error.code`：`'ETIMEDOUT'` です。頁には書いてありませんが、ソースの時間切れの処理が `SetError(UV_ETIMEDOUT)` の後に `Kill()` を呼んでいます。課題 #43704 と #67197 の再現でも `ETIMEDOUT` が出ています。
  - `signal`：子が合図で止まった時は、その合図の名前（既定なら `'SIGTERM'`）になり、そうでなければ `null` です。
  - `status`：合図で止まった時は `null`、そうでなければ終了番号です。
- 注意が一つあります。子がもう終わった後でも、孫が出力の管を開けたままだと時間切れが起きます。その場合は `status: 0` と `error.code: 'ETIMEDOUT'` が両方返ります（#67197 の再現）。

**元**
- https://nodejs.org/api/child_process.html#child_processspawnsynccommand-args-options
- https://github.com/nodejs/node/blob/main/src/spawn_sync.cc （`OnKillTimerTimeout` の辺りと `BuildResultObject`）
- https://github.com/nodejs/node/issues/43704
- https://github.com/nodejs/node/issues/67197

## 2. Windows で `killSignal` を付けた時に実際に起きる事

**答え**
- 公式の頁の言葉：「Windows には POSIX の合図が無い。`SIGKILL`・`SIGTERM`・`SIGINT`・`SIGQUIT` は子を力ずくで即座に止める（SIGKILL と同じ）。Windows で名前が知られている他の合図（`SIGHUP` など）も同じ扱い。`SIGWINCH` は止める合図に置き換えられず ENOSYS になり、子は動き続ける。Windows に無い名前（`SIGSTOP` など）は `ERR_UNKNOWN_SIGNAL` になる。」
- libuv の Windows 用のソースでは、SIGQUIT・SIGTERM・SIGINT・SIGKILL の時に `TerminateProcess(process_handle, 1)` を呼んでいます。つまり **TerminateProcess になり、子の終了番号は 1** です。ソースの注にも「Windows で止められた子は普通 1 を返す」とあります。
- 子が先に終わっていた場合（ERROR_ACCESS_DENIED）は ESRCH として扱われます。
- 合図を送れた時は `exit_signal` に合図の番号が入るので、`spawnSync` の `signal` は `'SIGTERM'` などになり、`status` は `null` になります（ソースから読み取った筋で、自分で動かしてはいません）。
- `spawnSync` の止める処理は、送れない合図だった時に `error` を付け、改めて SIGKILL で止めにいきます。
- 頁の頁番号の前にあった古い言い方（「signal は無視される」）は、今の頁にはありませんでした。

**元**
- https://nodejs.org/api/child_process.html#subprocesskillsignal
- https://github.com/libuv/libuv/blob/v1.x/src/win/process.c （`uv__kill` と `uv_process_kill`）
- https://github.com/nodejs/node/blob/main/src/spawn_sync.cc （`SyncProcessRunner::Kill`）

## 3. 時間切れで止めた子の子（孫）も止まるか

**答え：止まりません。**
- **Linux など**：公式の頁に「Linux では、子の子は親を止めても止まらない。shell の中で動かした時や `shell` を使った時に起きやすい」とあります。課題 #43704 の担当者も「合図は最初の子にだけ届き、孫には届かない」と書いています。そこで出ていた回避策は、`detached: true` で組を分け、`process.kill(-pid)` で組ごと止める方法です。これは非同期の `spawn` での話です。
- **Windows**：TerminateProcess は渡した一つの子にしか効かないので、孫は残ります。
  - libuv は子ごとに「閉じたら中身を止める」job（`JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE`）を作ります。ただしソースの注によると、`SILENT_BREAKAWAY_OK` が付いているので、job に入るのは直に生んだ子だけで、その子が生んだ孫は入りません。
  - なので、時間切れで孫がまとめて止まる仕組みは無いと読めます（ソースの注から読み取った事で、自分で動かしてはいません）。
  - Windows で孫が残るかどうかを直に書いた公式の文は見つかりませんでした。
- **孫が残っても `spawnSync` が永久に止まらない理由**：ソースの `Kill()` は、子を止めた後に自分側の出力の管を閉じます。注にも「子の子が管を受け継いでいても、ここで固まらないため」とあります。
  - ただし `timeout` が無いと、孫が管を開けている限りずっと戻りません。
  - 時間切れの場合は、時間切れまで待ってから戻ります（#67197）。
- **分かっている課題**
  - #43704：時間切れでも npm の孫が残って固まった件（閉じた、直さない扱い）
  - #67197：管の終わりまで戻らない事を書いてほしいという件（閉じた）。説明書きを足す PR #68253 が入ったと一覧にはありました。中身は開いていないので「未確かめ」です。
  - #34830：Windows で shell 越しの子が残った件（閉じた、古い版のため）
  - #34067：Windows で `timeout` が効かないという件（再現が無く閉じた）
- 前に思い出した #43711・#39914・#35600 は、検索に出てこなかったので確かめていません。

**元**
- https://nodejs.org/api/child_process.html#subprocesskillsignal
- https://github.com/libuv/libuv/blob/v1.x/src/win/process.c （job object の注）
- https://github.com/nodejs/node/blob/main/src/spawn_sync.cc
- https://github.com/nodejs/node/issues/43704
- https://github.com/nodejs/node/issues/67197
- https://github.com/nodejs/node/issues/34830
- https://github.com/nodejs/node/issues/34067

## 4. `windowsHide: true` の意味と `shell: true` と組んだ時

**答え**
- 公式の頁の言葉は「Windows で普通は作られる子の console 窓を隠す。既定は `false`」です。
- libuv では、`UV_PROCESS_WINDOWS_HIDE` が付くと次の二つが起きます。
  - 標準入出力を受け継いでいない時（どれも `inherit` でない時）だけ、`CREATE_NO_WINDOW` が付きます。
  - 窓の出し方は `SW_HIDE` になります。
  - なので `stdio: 'inherit'` と組むと、console 窓を作らない指定は付きません。
- `shell: true` と組んだ時の動き：
  - Windows では `process.env.ComSpec` が使われ、無ければ `cmd.exe` です。`cmd.exe` の時は `/d /s /c` で動かし、`windowsVerbatimArguments` が自動で `true` になります。
  - 窓を隠す指定は直に生む子（つまり `cmd.exe`）に掛かります。
  - その先の孫が新しく窓を開くかどうかは孫しだいで、隠れる保証はありません（ソースからの推定です）。
- 課題 #21825（閉じた）では、`detached: true` と組むと `.cmd` や `shell: true` で窓が出るという件が出ています。担当者は「`detached` が真の時や、console の app の時は windowsHide が無視される」と答えています。
  - libuv では `detached` の時に `DETACHED_PROCESS | CREATE_NEW_PROCESS_GROUP` が付きます。
  - 公式の頁にも「Windows で detached にすると子は自分の console 窓を持つ」とあります。
- `shell` の時は、信用できない入力を渡さないよう頁が強く注意しています。

**元**
- https://nodejs.org/api/child_process.html#child_processspawnsynccommand-args-options
- https://nodejs.org/api/child_process.html#shell-requirements
- https://nodejs.org/api/child_process.html#default-windows-shell
- https://nodejs.org/api/child_process.html#optionsdetached
- https://github.com/libuv/libuv/blob/v1.x/src/win/process.c
- https://github.com/nodejs/node/issues/21825

## 5. `maxBuffer` の既定と、超えた時

**答え**
- 既定は `1024 * 1024`（1 MiB）です。`spawnSync`・`execSync`・`execFileSync`・`exec`・`execFile` で同じです。
- 公式の頁の言葉は「stdout か stderr で許すバイトの上限。超えたら子は止められ、出力は切られる」です。
- 数えるのは文字の数ではなくバイトの数です。UTF-8 の多バイトの字に注意がいります（「maxBuffer と Unicode」の節）。
- **子は止められます。**
  - ソースでは、上限を超えると `SetError(UV_ENOBUFS)` の後に `Kill()` が呼ばれます。
  - なので `error.code` は `'ENOBUFS'` になり、子には `killSignal` が送られます。Windows では TerminateProcess です。
  - 管も閉じられます。
  - 孫が止まらないのは 3 と同じです。

**元**
- https://nodejs.org/api/child_process.html#child_processspawnsynccommand-args-options
- https://nodejs.org/api/child_process.html#maxbuffer-and-unicode
- https://github.com/nodejs/node/blob/main/src/spawn_sync.cc （`IncrementBufferSizeAndCheckOverflow`）

---

## 確かめていない事・分からない事
- **`error.code` が `ETIMEDOUT` と `ENOBUFS` になる事**：公式の頁には書いてありません。ソースと課題の再現からの答えで、手元で動かして確かめてはいません。
- **Windows で孫が残る事**：これを直に書いた公式の文は見つかりませんでした。分からない（訳：TerminateProcess と job の設定から推した結論で、公式の文も手元の試しも無いため）。
- **PR #68253 の中身**：一覧で見ただけで開いていないので「未確かめ」です。今の頁の `spawnSync` の節に、管の終わりまで戻らない事を書いた文は見当たりませんでした。
