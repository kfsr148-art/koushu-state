# 0014 結果（黒い窓・koushu-nidaime の会話が取った）

- 始めた刻：2026-12-24 12:06 ／ 終えた刻：2026-12-24 12:10
- 読むだけ。何も変えていない。DefaultPassword は値を読まず、名が在るかだけを見た（無い）。

## 見た事

1. 自動ログイン：Winlogon に AutoAdminLogon の値は**無い**（＝入っていない）。DefaultPassword・AutoLogonCount の名も無い。
2. 今の使う人：この機械だけのアカウント（Get-LocalUser の PrincipalSource = Local）。PasswordRequired = True。
   PIN：PIN の資格の働き（{D6886603-…}）の下に今の使う人の鍵が在る＝ PIN が入っている形に見える。ただし Ngc の置き場は読めない（権限なし）ので、確かではない。
3. PasswordLess\Device の DevicePasswordLessBuildVersion：**無い**（値も鍵も無い）。
4. 今朝の起動 08:25:44 の後：
   - Winlogon 7001（ログオンの知らせ）08:27:58、User Profile Service 1（読み込み始め）08:27:59 → 起動から約 2 分 14 秒。
   - Security の 4624 は読めない（管理者の権限が要る）。なので打ち方の形（Interactive か RemoteInteractive か等）は分からない。
   - 再起動の前の 1074：08:22:26、shutdown.exe による「再起動」（更新による再起動ではない）。
   - 自動ログインの値が無く、パスワードが要る設定なので、**自動で入った形ではなく、誰かが（画面か Chrome リモート デスクトップで）打って入った形と見られる**。記録だけでは確かめていない。
5. ARSO：方針の DisableAutomaticRestartSignOn・AutomaticRestartSignOnConfig は**どちらも無い**（既定のまま）。使う人ごとの UserARSO の OptOut も無い。なお ARSO は更新による再起動の時だけ効く物で、今朝のは shutdown.exe による再起動。
6. Chrome リモート デスクトップ：サービス chromoting は 起こし方 = 自動（遅らせ無し）、今 = 動いている、身分 = LocalSystem。ログインの前（サインインの画面）から動く形。
7. ClaudeCodeAtLogon：様子 Ready、ログオンの鉤（LogonTrigger）が有効のまま。最後に回ったのは 2026-12-24 08:28:28、結果 0。

## 出来なかった事

- Security の記録（4624）は権限が無く読めなかった。
- PIN が入っているかは、鍵の在る無しからの見立てで、確かめてはいない。
