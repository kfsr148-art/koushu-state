# kekka 1780-dengen-signin.md

2026-12-29 14:53 / machine: second

済み

電源断の後も自動でサインインするための下ごしらえは、全部終わりました。道具を入れ、デスクトップに近道を置き、読むだけの確かめも済ませました。この紙は直しを求めていないので、koushu-handan には何も変えておらず、コミットも push もしていません。

## 1. Autologon を入れた
- **入れる前**：winget の表示は、ID が `Microsoft.Sysinternals.Autologon`、版は 3.11、配る元は `download.sysinternals.com` でした。ただ「公開元」の欄の字は **Sysinternals** で、「Microsoft」とは書かれていません。Sysinternals は Microsoft の配下で、案内とライセンスの頁も learn.microsoft.com です。それでも念のため、入れる前に一時の空のフォルダーへ `winget download` で落として中身を見ました。
  - 落とした zip の SHA256 は、winget に載っている値と同じでした。
  - 中の Autologon.exe・Autologon64.exe・Autologon64a.exe の署名は、どれも `Valid` で、署名者は `CN=Microsoft Corporation` でした。
  - 確かめた後、一時のフォルダーは消しました。
- **入れた**：`winget install --id Microsoft.Sysinternals.Autologon --exact --source winget` で「インストールが完了しました」と出ました。
  - 一度目は、時間切れを 300 秒にしたため手元の見張りに弾かれました。60 秒に直して同じコマンドを流し、通りました。
- **入った後**：入った 3 つの exe の署名も、`Valid` で `Microsoft Corporation` でした。

## 2. 近道
- デスクトップに「自動サインイン.lnk」を一つ置きました。行き先は入った所の `Autologon64.exe` です（この機械は 64 ビット）。
- 道具は起こしていません。近道を開いてパスワードを打つのは本人です。

## 3. 読むだけの確かめ
- **勘定**：この機械だけの物です（ローカル勘定。Microsoft の勘定ではありません）。
- **自動サインインを止める物**
  - PasswordLess：`PasswordLess\Device` の鍵そのものが無く、値もありません。
  - Policies\System の legalnoticecaption：空でした。
  - Policies\System の legalnoticetext：長さ 1 ですが、中身は NUL の一字だけで、実際は空です。サインイン前の知らせの窓は出ないはずです。
  - Exchange ActiveSync のパスワードの縛り：`Services\EAS\Policies` が無く、縛りはありません。
  - 今の Winlogon は、AutoAdminLogon が空で、DefaultPassword もありません。平の字のパスワードは置かれていません。
- **サインインの後に Claude Code を起こす予定**：`ClaudeCodeAtLogon` は有効です。サインインで動く引き金も有効で、前に流れたのは 12-29 11:52、結果は 0 でした。`ClaudeOskAtLogon-w963` も有効です。
- **電源が戻った時に機械が自分で点くか**：**分かりません。**
  - 機種は Sony VAIO（SVJ20238CJW、持ち運ぶ形）で、電池があり、今は 100% です。家の電源だけが切れても、電池で動き続ける見込みがあります。
  - 電池が尽きた後に、AC が戻って自分で点く設定（BIOS は AMI R1041F5）は、Windows の側からは読めません。
  - 今の起動の理由として機械が記録しているのは「Power Switch」（電源ボタン）でした。「AC が戻ったので点いた」形ではありません。
  - この 30 日の記録には、電源断の後に勝手に点いた跡は見当たりませんでした。12-26 の思わぬ止まり（イベント 41 と 6008）はどちらも、再起動を頼んだ直後の物でした。

## 守った事
- 再起動はしていません。UAC・Defender・PIN の設定は変えていません。
- パスワードと PIN は読んでいません。勘定の名前と機械の名前も書いていません。
- 許しの窓は出ませんでした。

## 関門
- 関門 (1)：`core.hooksPath` は `.githooks` でした。
- 関門 (2) から (4)：コミットも push もしていないので、流していません。
- 安定の目印には触っていません。

MARK: OWARI
