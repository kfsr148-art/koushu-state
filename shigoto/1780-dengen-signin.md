# 1780 電源から立ち上がった時も、自動でサインインする形の下ごしらえ（優先）

- 見：nidaime:kekka/1773-saikidou-to-signin.md（電源断の後は AutoAdminLogon が無いと、サインインの画面で止まる）と、kekka/0014-login-shitami.md（勘定はこの機械だけの物・PIN が入っている形）を読んだ
- 本人の決め（12-29 14:50）：二代目に、サインインのパスワードを覚えさせてよい。1774 の紙の「パスワードを置く形は使わない」は、この件では取りやめ。置き方は Microsoft の道具 Autologon だけ（パスワードは暗号にして仕舞われる。DefaultPassword に平の字で置く形は使わない）

## する事
1. `winget install --id Microsoft.Sysinternals.Autologon --exact --source winget` で入れる。入れる前に、発行元が Microsoft なのを winget の表示で見る。入った実行ファイルの署名が Microsoft で有効なのも見る。違えば入れずに止まる。
2. デスクトップに、その実行ファイルへの近道を一つ置く。名は「自動サインイン」。
3. 読むだけで確かめる：
   - 今の勘定は、この機械だけの物か、Microsoft の勘定か（名前は書かない）
   - 自動サインインを止める物が無いか：PasswordLess の値、Policies\System の legalnoticecaption／legalnoticetext、Exchange ActiveSync のパスワードの縛り
   - サインインの後に Claude Code を起こす予定が、有効のままか
   - 電源が戻った時に機械が自分で点くかが分かる記録（イベントの記録・機種の設定）。分からなければ「分からない」と書く

## 守る事
- 道具は起こさない。近道を開いて、パスワードを打つのは本人。
- パスワードと PIN は、読まない・訊かない・書かない・写さない。勘定の名前と機械の名前も返りに書かない。
- 再起動しない。UAC・Defender・PIN の設定は変えない。
- 許しの窓が出たら触らずに、出た刻と何の窓かを書いて止まる。断られた物を別の道で通さない。

終わったら `MARK: OWARI`、止まったら出た字を書いて `MARK: TOCHUU`。
