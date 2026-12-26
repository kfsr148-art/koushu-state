# kekka 0964-netplwiz-missing-check.md

2026-12-26 19:47 / machine: second

済み

# 0964 Windows 10 で自動サインインが効かない時の訳（網で調べた結果）

**一番多い訳：** 設定の「サインイン オプション」で「Windows Hello サインインのみを許可する」が入っていることです。これが入っていると netplwiz のチェックが隠れ、起動後も PIN を訊かれます。

この手元では何も変えていません。外の頁の命令も走らせていません。どの頁も中身までは開かず、検索結果の要約だけで書いています。そのため、元が二つ以上でも正確には言い切れない所があります。書き方の指定にある tsugi.md はこの作業場所に見当たらなかったので、指定の文面だけに従いました。

---

## 1. 「ユーザーがこのコンピューターを使うには、ユーザー名とパスワードの入力が必要」のチェックが出ない時

**答え**
- **主な訳：** Windows Hello のパスワードなしサインインが入っていることです。これが入っているとチェックが隠れます。
- **画面だけでの直し方：**
  1. 画面左下のスタートを**左**クリックし、歯車（設定）を**左**クリックします。
  2. 「アカウント」→「サインイン オプション」を**左**クリックで開きます。
  3. 「セキュリティ向上のため、このデバイスでは Microsoft アカウント用に Windows Hello サインインのみを許可する（推奨）」を**左**クリックで「オフ」にします。版によっては「デバイスをパスワードレスにする」という名前です。
  4. 再起動します。
  5. スタートを**右**クリックし、「ファイル名を指定して実行」を**左**クリックします。`netplwiz` と打って開き直すと、チェックが出ます。
- **他の訳：**
  - 職場または学校の勘定が繋がっている時も、チェックは出ません。設定の「アカウント」→「職場または学校にアクセスする」から切断すると戻る、という報告があります。
  - ドメインに参加している機械でも出ません。
- **画面だけでは直らない場合：** 外の頁は、レジストリの値を変える方法や、Microsoft の Sysinternals の「Autologon」を使う方法を勧めています。これは画面だけの直し方ではなく、手元を変えることになるので、この紙では手順を書きません。なお、値を変えても出なかったという声もあります（未確かめ）。
- 「チェックを入れてから外すと出るようになった」という話は、掲示板の一件だけです（**未確かめ**）。

**元の URL**
- https://www.winhelponline.com/blog/users-must-enter-user-name-and-password-missing/
- https://windowsreport.com/netplwiz-no-checkbox/
- https://www.thewindowsclub.com/users-must-enter-a-username-and-password-to-use-this-computer-missing
- https://news.mynavi.jp/article/20210310-1794533/
- https://learn.microsoft.com/en-us/answers/a/7173426
- https://learn.microsoft.com/en-us/answers/questions/285234/netplwiz-is-broken

---

## 2. チェックを外したのに、起動の後で PIN やパスワードを訊かれる時

**答え**
- **「Windows Hello サインインのみ」が入ったまま：** 他の所で外しても、これが PIN を求め続けることがあります。直し方は 1. の 3 と同じで、**左**クリックでオフにします。
- **netplwiz に入れた鍵が違う：** チェックを外して「OK」を**左**クリックすると、鍵を訊く窓が出ます。そこには PIN ではなく、勘定の本当のパスワードを入れます。打ち違えると、自動サインインは効きません。
- **眠りから覚めた時に訊かれる：** これは起動の時とは別の設定です。設定の「アカウント」→「サインイン オプション」に「しばらく操作しなかった場合に、もう一度サインインを求めるタイミング」があります。そこを**左**クリックで開き、「表示しない」を選びます。
- **手順の順番：** PIN を先に消してから自動サインインを入れると、パスワードを訊き戻される、という答えがあります。自動サインインを先に入れ、PIN は後で消す方がよいそうです（**未確かめ**：元は Microsoft Q&A の一件だけ）。
- **錠の画面が一瞬出る：** 再起動の後、錠の画面が 5〜10 秒ほど出てから中に入るのは普通だ、という話があります（**未確かめ**：元は Windows 11 の掲示板の一件だけ）。
- **公式の注意：** Microsoft の公式記事によると、自動サインインに要る鍵が消えると、自動サインインは自分で切れます。また、別の人がサインインすると、自動で入る勘定の名前が書き換わって失敗することがあります。

**元の URL**
- https://learn.microsoft.com/en-us/answers/a/8152360
- https://learn.microsoft.com/answers/a/8227959
- https://learn.microsoft.com/answers/a/12334901
- https://www.elevenforum.com/t/problem-removing-pin-requirement-when-rebooting.50797/post-809099
- https://learn.microsoft.com/en-us/troubleshoot/windows-server/user-profiles-and-logon/turn-on-automatic-logon

---

## 3. Microsoft の勘定と、その機械だけの勘定（ローカル）の違い

**答え**

| 項目 | Microsoft の勘定 | その機械だけの勘定 |
|---|---|---|
| netplwiz の名前欄 | 電子メールの宛先を丸ごと入れる、という答えがあります（**未確かめ**：元は一件だけ） | その機械での勘定の名前 |
| 鍵の欄 | Microsoft の勘定のパスワード（PIN ではない） | その勘定のパスワード |
| チェックが隠れる主な訳 | 「Windows Hello サインインのみ」の設定（Microsoft の勘定向けの項目） | この設定の影響は受けにくい |
| 名前の見え方 | netplwiz で「名前＋数字」のような形に見えても普通だ、という答えがあります（**未確かめ**：元は一件だけ） | そのまま |

- 職場または学校の勘定や、ドメインに入った機械では、チェック自体が出ません（1. と同じ）。
- 「その機械だけの勘定ならサインインの画面ごと飛ばせるが、Microsoft の勘定では本人確認が要る」という書き込みもあります。ただし、Microsoft の勘定でも netplwiz で自動サインインができたという答えが多く、この書き込みは他と食い違います（**未確かめ**）。

**元の URL**
- https://learn.microsoft.com/en-us/answers/a/8152360
- https://learn.microsoft.com/answers/a/7955107
- https://learn.microsoft.com/en-us/answers/a/6932099
- https://answers.microsoft.com/en-us/windows/forum/all/no-option-to-require-password-in-netplwizexe/c431e179-c42d-472c-9a77-19a6053793dd

---

## 4. 自動サインインの後、機械を離れる時の守りで、動いている仕事を止めない形

**答え**
- **画面にだけ錠を掛ける：** 次のどれでも、画面にだけ錠が掛かります。
  - Windows キーと L を一緒に押します。
  - スタートを**左**クリックし、人の絵を**左**クリックして「ロック」を**左**クリックします。
  - Ctrl＋Alt＋Del を押して「ロック」を**左**クリックします。
- **仕事は止まらない：** Microsoft の場の答えによると、錠の画面でもスクリーンセーバーでも、動いている仕事は続きます。仕事が止まるのは、スリープ、休止、電源を切った時だけです。
- **一定の時間で自分で錠を掛ける：**
  1. デスクトップの何もない所を**右**クリックし、「個人用設定」を**左**クリックします。
  2. 「ロック画面」→「スクリーン セーバー設定」を**左**クリックします。
  3. 種類（例えば「ブランク」）と待ち時間を選びます。
  4. 「再開時にログオン画面に戻る」に**左**クリックでチェックを入れます。
- **仕事を止めないための注意：** 「電源とスリープ」の「スリープ」を「なし」にしておきます。設定の「システム」→「電源とスリープ」から**左**クリックで選びます。画面だけを消す時間は別に決めてよいです。
- **動的ロック：** Bluetooth で繋いだ電話が離れると錠が掛かる仕組みがあります。設定は「サインイン オプション」にあります（**未確かめ**：今回の結果では手順まで確かめられていません）。
- **公式の注意：** Microsoft の公式記事は、自動サインインを「機械が物理的に守られた所にある時だけ」勧めています。保存された鍵は、管理者なら取り出せるとも書いています。

**元の URL**
- https://learn.microsoft.com/en-us/answers/a/5332934
- https://pureinfotech.com/lock-pc-automatically-after-inactivity-windows-10/
- https://windowsreport.com/lock-windows-10/
- https://learn.microsoft.com/en-us/troubleshoot/windows-server/user-profiles-and-logon/turn-on-automatic-logon
- https://support.microsoft.com/kb/310584
