# 紙 2024：自動サインインの設定が、入ったかと人の名が合うかを見る（読むだけ・印：最優先）

- 本人が待っている。5分くらいで返す。何も変えない・入れない・起こさない・消さない・再起動しない。commit も push もしない。
- 20:25 ごろに本人が Autologon で「Enable」を押し、済んだと出た。

## 見る事（Winlogon の値の名を、一つずつ名指しで読む。鍵の全部は出さない）
1. `AutoAdminLogon` が 1 か。`AutoLogonCount` と `ForceAutoLogon` が在るか。
2. `DefaultUserName` と `DefaultDomainName` が、今 Claude Code を動かしている利用者（`$env:USERNAME`・`$env:USERDOMAIN`・`$env:COMPUTERNAME`）と合うか。名は書かず、「合う・合わない」だけ書く。
3. その名の利用者がこの機械に居て、有効で、家の道が今の `$env:USERPROFILE` と同じか（`Win32_UserAccount` と `Win32_UserProfile` を SID で合わせる）。
4. `DefaultPassword` という名の値が在るか無いかだけ。中身は読まない。
5. サインインの後に Claude Code を起こす予定 `ClaudeCodeAtLogon` が有効か。その利用者と、2 の名が合うか。
6. 19:15〜20:00 の System の記録で、再起動を出した物・訳・起動の刻・サインインの刻。

## 守る事
- パスワード・PIN・LSA の覚えは読まない・書かない・試さない。利用者の名は書かない。
- 見張りに断られたら、別の書き方でやり直さず、出た字を書く。
- 次の再起動で自分で入れる見込みか、止まる訳が残るかを、初めの一行に書く。終わりに `MARK: OWARI`。
