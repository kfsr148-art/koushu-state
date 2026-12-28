# 1763 書く・commit・押すまでに、許しの設定で断られる所を全部見る（枠 1166・読むだけ）

枠 1154 が「書ける場所の外」で断られて止まりました。設定を足すのは本人だけなので、本人に一回で頼めるように、今の設定を見ます。**この紙は読むだけです。何も変えず、設定も足さず、断られた書き込みを別の道で試さないでください。** 鍵・印・通知の名・住所は書かないでください。

1. `~/.claude/settings.json` の `permissions` の中の鍵の名を全部と、`additionalDirectories` の中身、`blockWritesOutsideWorkingDirectories` が何のファイルの何行目に有るか（`settings.json`・`settings.local.json`・管理の設定のどれか）。`additionalDirectories` の周りの形（前後の行）をそのまま写す。
2. `permissions` の `deny` と `ask` を全部写す。`allow` は、`git add`・`git commit`・`git -c`・`git merge`・`powershell`・`push-mine`・`local-run`・`kumo-set`・`node`・`Edit`・`Write` に関わる行だけ写す。
3. `koushu-handan` を書ける場所に足した時、枠 1154 の残り（Edit で直す → `node --check` と split-build → `git add` 名指し → `git commit` → `push-mine.ps1` を `local-run.ps1` と `kumo-set.ps1` で切り離す → `git ls-remote`）の中で、まだ断られる物が有るか。設定の行を根拠に、一つずつ「通る・断られる・分からない」で書く。
4. `settings.json` は BOM 付きか、改行は CRLF か LF か、`node -e "JSON.parse(...)"` で読めるか。
5. この設定を最後に書き替えた時刻と、`~/.claude` に有る `settings.json` の写し（名と時刻）。
