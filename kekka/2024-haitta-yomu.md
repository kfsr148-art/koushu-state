# kekka 2024-haitta-yomu.md

2026-12-31 20:28 / machine: second

済み

次の再起動では、自分でサインインできる見込みです。止まる訳になりそうな物は、読める範囲には見つかりませんでした。ただ、パスワードの覚え（LSA）は守る事にしたがって読んでいないので、そこだけは確かめていません。

**1. 自動サインインの値**
- `AutoAdminLogon` は 1 です。
- `AutoLogonCount` と `ForceAutoLogon` はどちらも在りません。回数の上限が無いので、毎回自動でサインインします。
- `AutoLogonSID` も在り、今の利用者の SID と合います。`DisableCAD` は 1 です。

**2. 名が合うか**
- `DefaultUserName` は `$env:USERNAME` と合います。
- `DefaultDomainName` は `$env:USERDOMAIN` とも `$env:COMPUTERNAME` とも合います。

**3. 利用者と家の道**
- その名のローカルの利用者はこの機械に居て、有効です（締め出しも無く、状態は OK）。
- その利用者の SID は、今 Claude Code を動かしている利用者の SID と同じです。
- その SID の家の道（`Win32_UserProfile`）は、今の `$env:USERPROFILE` と合います。
- パスワードなしでサインインする設定（PasswordLess の鍵）は在りません。これが在ると自動サインインが効かないことがあるので、別に読みました。

**4. `DefaultPassword`**
- 在りません。Autologon の道具はパスワードを LSA の覚えに入れるので、無いのが普通です。中身も LSA も読んでいません。

**5. `ClaudeCodeAtLogon` の予定**
- 在り、状態は Ready で、サインインの引き金も有効です。
- 動かす利用者も引き金の利用者も、2 の名と合います。サインインの種類は Interactive です。
- 前に走ったのは 12-31 19:34 で、結果は 0（成功）です。下の 19:25:41 のサインインから 9 分後で、引き金に遅れは付いていません。なぜこの刻に走ったのかは調べていません。

**6. 19:15〜20:00 の System の記録**
- **19:22:05 再起動の求め**（id 1074）：出したのは `C:\WINDOWS\system32\shutdown.exe` で、今の利用者の名前で出ています。訳の札は「nidaime-jibun-saiki: Claude Code stopped 30 min」で、Claude Code が 30 分止まったのを見て再起動する仕組みからの物です。
- 19:23:19 にサインアウト、19:23:59 に止まりました。
- **19:24:11 起動**（id 12）。今の機械が起動した刻もこれと同じ 19:24:10 です。
- **19:25:41 サインイン**（Winlogon id 7001）。本人が Enable を押した 20:25 より前なので、自動のサインインではありません。
- 20:00 より後には、再起動もサインインも記録されていません。なので、自動サインインが実際に効くかは次の再起動で初めて分かります。

何も変えていません。commit も push もしておらず、関門（commit 前の検査・push-mine.ps1）は一つも回していません。読んだのは、名前を挙げた値・予定・記録だけです。

確かめ：git ls-files CLAUDE.md
出るはず：CLAUDE.md
MARK: OWARI
