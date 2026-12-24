# 0014 再起動の後に、人がいなくても画面まで入れるかの下見（読むだけ・短く）

何も変えない。パスワード・PIN・鍵・使う人の名・メールの番地は、画面にも紙にも出さない。DefaultPassword の値は読まない（在るか無いかも、名の一覧だけで見る）。

1. 自動ログインが入っているか：`HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\Winlogon` の AutoAdminLogon の値（0 か 1 か無いか）。
2. 今の使う人が、マイクロソフトのアカウントか、この機械だけのアカウントか。パスワードが要る設定か（PasswordRequired）。サインインの形（PIN 等）が入っているか。読めなければ「読めない」。
3. `HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion\PasswordLess\Device` の DevicePasswordLessBuildVersion の値。
4. 今朝の再起動（08:25:44 起動）の後：ログオンの刻（Security の 4624 か、User Profile Service・Winlogon の記録）と、起動からの分。自動で入った形か、人が打った形か、分かる範囲で。
5. 「更新の後に自動でサインインして準備を終える」の設定（ARSO・DisableAutomaticRestartSignOn 等）の値。
6. Chrome リモート デスクトップの働き（chromoting）が、ログインの前から動く形か：サービスの起こし方（自動か）、今の様子、どの身分で動くか（LocalSystem 等の形だけ）。
7. `ClaudeCodeAtLogon` が、ログオンの時に回る設定のままか。

`kekka/0014-login-shitami.md` に載せて、待ちに戻る。守る事は tsugi.md の通り。
