# kekka 0098-ntfs-symlink-privilege.md

2026-12-26 01:36 / machine: second

済み

# 0098 Windows で symlink を作れる条件と、作れない時の振る舞い（読んで調べただけ）

公式の頁は learn.microsoft.com と nodejs.org の二つだけを読みました。外の頁に書いてある命令は一つも走らせていません。「未確かめ」は元が一つだけの答え、「分からない」は公式の頁に書いていない事です。

## 1. Windows 10 で symlink を作るのに要る物と、ジャンクションとの違い

**答え**
- 「Create symbolic links」という利用者の権利が要ります。字は `SeCreateSymbolicLinkPrivilege` です。初めから持っているのは Administrators だけで、頁の原文は「By default, members of the Administrators group have this right.」です。頁は「標準の利用者には与えないこと」と勧めています。
  - https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-10/security/threat-protection/security-policy-settings/create-symbolic-links
- 開発者モードの時は、`CreateSymbolicLinkW` に `SYMBOLIC_LINK_FLAG_ALLOW_UNPRIVILEGED_CREATE`（0x2）を渡すと、昇格していない手順でも作れます。原文は「allow creation of symbolic links when the process is not elevated. Developer Mode must first be enabled」です。
  - https://learn.microsoft.com/en-us/windows/win32/api/winbase/nf-winbase-createsymboliclinkw
  - 開発者モードを入れるには管理者が要ります。ただし開発者モードの頁には symlink の事は書いていません。https://learn.microsoft.com/en-us/windows/apps/get-started/enable-your-device-for-development （今は …/windows/advanced-settings/developer-mode の頁が出ます）
  - 未確かめ：この仕組みが Windows 10 のどの版から入ったかは、読んだ公式の頁に書いていないので分かりません。
- 許しが無い時の誤り：`CreateSymbolicLinkW` の頁には「GetLastError を呼べ」としか書いていません。考えられる字は `ERROR_PRIVILEGE_NOT_HELD`（1314、「A required privilege is not held by the client.」）ですが、symlink の頁がこの字を名指ししているわけではありません。
  - https://learn.microsoft.com/en-us/windows/win32/debug/system-error-codes--1300-1699-
  - 未確かめ（二つの頁を突き合わせて推したもの）。
- ジャンクションについて：ジャンクションは reparse point で作られ、別々のフォルダ同士をつなぎます。同じ機械の別のローカルの卷にはつなげますが、網の卷にはつなげません。mklink では `/j` で作ります。
  - https://learn.microsoft.com/en-us/windows/win32/fileio/hard-links-and-junctions
  - https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/mklink
  - フォルダにしか向けられない事は、Node.js の頁にも「Junction points on NTFS volumes can only point to directories」とあります（2 の URL）。
  - 分からない（訳：「ジャンクションは管理者が要らない」と書いた公式の頁が見つかりませんでした。ジャンクションの頁にも mklink の頁にも、権利や管理者の事は書いてありません）。

## 2. `fs.symlinkSync` の許しが無い時の誤りと、`type: 'junction'`

**答え**
- `type` が効くのは Windows だけで、他の OS では無視されます。渡せるのは `'dir'`・`'file'`・`'junction'` です。
  - `null` か省いた時は、Node.js が行き先を見て `'file'` か `'dir'` を選びます。行き先が無い時は `'file'` になります。
  - `'junction'` を渡すと、行き先が自動で絶対の道に直されます。ジャンクションはフォルダにしか向けられません。
  - `fs.symlinkSync` の項は「非同期の `fs.symlink()` を見よ」とだけ書いてあります。
  - https://nodejs.org/api/fs.html （`fs.symlink` と `fs.symlinkSync` の項）
- 許しが無い時の誤りの字：分からない（訳：fs の頁の symlink の項には EPERM も権利の事も書いていません）。
  - errors の頁の EPERM は「An attempt was made to perform an operation that requires elevated privileges.」という一般の説明だけで、symlink と結び付けてはいません。https://nodejs.org/api/errors.html
  - よく EPERM になると言われますが、公式の頁ではそう確かめられませんでした。

## 3. `fs.writeFileSync(p, x, { flag: 'wx' })` が p が symlink・ジャンクション・フォルダの時に出す誤り

**答え**
- `'wx'` は「Like 'w' but fails if the path exists」、つまり p がもうあれば失敗します。
  - Windows では `O_EXCL|O_CREAT` が `CreateFileW` の `CREATE_NEW` に直されます。
  - POSIX では、p が symlink なら、向かう先が無くても誤りになります。原文は「On POSIX, if the path is a symbolic link, using O_EXCL returns an error even if the link is to a path that does not exist.」です。
  - https://nodejs.org/api/fs.html （File system flags の項）
- 誤りの字：EEXIST の意味は errors の頁に「An existing file was the target of an operation that required that the target not exist.」とあります。https://nodejs.org/api/errors.html
  - ただ「`'wx'` なら EEXIST」と名指しした所は fs の頁にありません。未確かめ。
- フォルダの時：頁にある例は別の flag のものです。macOS と Linux ではフォルダを `'a+'` で開くと `EISDIR` になり、Windows と FreeBSD では誤りにならず fd が返ります。このように OS で違うと書いてあります（fs の頁、同じ項）。
  - `'wx'` でフォルダを開いた時の字：分からない（訳：頁に書いてありません。`CREATE_NEW` の働きからは EEXIST が考えられますが、確かめていません）。
- Windows で p が symlink かジャンクションの時：分からない（訳：頁の注は POSIX の事だけです）。
- 別の話として、Windows で隠しファイルがもうある時に `'w'` で開くと `EPERM` になります（同じ項）。

## 4. `fs.renameSync` が Windows で、行き先が他所に開かれている時に出す誤り

**答え**：分からない（訳：公式の頁にどちらの字も書いてありません）。
- fs の頁には次の事しかありません。https://nodejs.org/api/fs.html
  - 行き先がもうあれば上書きします。
  - 行き先がフォルダなら誤りになります。
  - 詳しくは POSIX の rename(2) を見よ。
- Windows の事、開いている行き先の事、EPERM・EBUSY は rename の項にありません。
  - `fs.rm` の項には、EBUSY・EPERM などの時にやり直す選び（`maxRetries`）が書いてあります。Windows でこれらの字が出る事がある手がかりにはなりますが、rename の話ではありません。
- errors の頁の「Common system errors」には EBUSY が載っていません。
- Microsoft の `MoveFileExW` の頁にも、他所に開かれている時の誤り（ACCESS_DENIED や SHARING_VIOLATION）は書いてありません。書いてあるのは ACL と削除の権利の事だけです。https://learn.microsoft.com/en-us/windows/win32/api/winbase/nf-winbase-movefileexw

---
この紙は読むだけなので、ファイルは書いておらず、git や gh api で何かを載せる事もしていません。手元で試して確かめる事もしていません（試すとファイルが書かれるため）。
