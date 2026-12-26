# kekka 0920-win10-auto-signin.md

2026-12-26 17:08 / machine: second

済み

**リモートの画面からでも最後までできるか：** 途中まではできる見込みですが、未確かめです。Windows 10 Home はリモートデスクトップの受け側になれないうえ、Pro でも同じ人で遠くからつなぐと、自動で入った手元の画面が鍵のかかった形になる、と言われています。どちらも Microsoft の頁で確かめていません。

---

## 1. チェック欄が出る条件と、出ない時の訳

**答え**
- 出る時：設定の「アカウント → サインイン オプション」で「Microsoft アカウント用に Windows Hello サインインのみを許可する」（パスワードなしのサインイン）が**オフ**の時。
- 出ない時の訳は、外の頁では次の三つです。
  - 上の Windows Hello だけの設定が**オン**になっている。Windows 10 の 2004 版から入った設定で、一番多い訳です。PIN を入れた機械ではこれがオンのことが多い。
  - 仕事用・学校用のアカウントがつながっている。
  - ドメインに入っている機械である（この時は欄そのものが使えない）。
- この機械だけのアカウントでも、上の設定がオンなら欄が隠れる、と外の頁には書かれています。ただし公式の頁では見つかりませんでした。
- 表の設定で戻らない時に、外の頁はレジストリの値を変える道も書いています。手元では何も変えていません。
- Microsoft の公式の頁（自動ログオンの説明）は netplwiz にもこの欄にも触れていません。**未確かめ（公式の元なし）**です。

**元の URL**
- https://www.winhelponline.com/blog/users-must-enter-user-name-and-password-missing/
- https://pureinfotech.com/fix-users-must-enter-name-password-option-missing-windows-10/
- https://www.thewindowsclub.com/users-must-enter-a-username-and-password-to-use-this-computer-missing
- https://learn.microsoft.com/en-us/answers/questions/285234/netplwiz-is-broken （Microsoft の質問の場。公式の説明書ではありません）

## 2. 外してからパスワードを二度打つまでの手順

**答え**（右クリックは一度も使いません。すべて左クリックです）
1. スタートを左クリックし、歯車（設定）を左クリック。
2. 「アカウント」を左クリック。
3. 左の列の「サインイン オプション」を左クリック。
4. 「Windows Hello サインインのみを許可する」のスイッチがオンなら、左クリックでオフにする。
5. 設定の窓を閉じる。
6. キーボードで Windows キーと R を一緒に押す。
7. 「netplwiz」と打って Enter を押す（管理者の確認が出たら「はい」を左クリック）。
8. ユーザーの一覧で自分の名を左クリック。
9. 「ユーザーがこのコンピューターを使うには、ユーザー名とパスワードの入力が必要」の四角を左クリックして、チェックを外す。
10. 「適用」を左クリック。
11. 「自動サインイン」の窓が出たら、ユーザー名が合っているか見る。
12. 「パスワード」の欄にパスワードを打つ（PIN ではなく、パスワードの方です）。
13. 「パスワードの確認入力」の欄に同じパスワードをもう一度打つ。
14. 「OK」を左クリック。
15. 元の窓の「OK」を左クリック。
16. 再起動して、人の手なしで画面まで入るか見る。

**リモートの画面から**
- netplwiz の操作そのものは、リモートの画面でも同じ手順の見込みです。
- ただし、つなぐ前提に次の二つがあります。
  - Windows 10 Home はリモートデスクトップの受け側になれない。
  - 再起動の後で同じ人としてつなぐと、手元の画面が鍵のかかった形になる。
- 上の手順も、リモートの画面での可否も、**未確かめ（公式の元なし、一つの元のみ）**です。

**元の URL**
- https://pureinfotech.com/fix-users-must-enter-name-password-option-missing-windows-10/
- https://windowsreport.com/netplwiz-no-checkbox/

## 3. 眠りから戻る時と画面の鍵、外す時の戻し方

**答え**
- 自動のサインインが効くのは、機械が立ち上がる時（再起動を含む）だけです。眠りから戻る時は、別の設定で決まります。設定の「サインイン オプション」にある「サインインを求める」（「スリープから復帰した時」か「表示しない」）がそれです。外の頁の説明で、**未確かめ**です。
- Windows キーと L で鍵をかけた時や、鍵の画面になった時は、今まで通りパスワードか PIN が要ります。自動のサインインは鍵の画面を外しません。**分からない（公式の頁に書いていない）**。
- 戻し方は次の通りです。
  - netplwiz を開いて、チェックを左クリックで入れ直し、「適用」と「OK」を左クリックする。
  - 必要なら、Windows Hello だけの設定もオンに戻す。
- 戻した時に、残したパスワードが消えるかは**分からない（公式の頁に書いていない）**。Sysinternals の Autologon という道具では「止めても残った」という人の報告があります。
- 一回だけ自動に入らずに済ませたい時は、再起動の後に Shift キーを押し続けます。これは公式の頁に書いてあります。

**元の URL**
- https://learn.microsoft.com/en-us/troubleshoot/windows-server/user-profiles-and-logon/turn-on-automatic-logon （Shift キーの件）
- https://learn.microsoft.com/en-us/answers/questions/1662810/is-it-known-that-autologon-exe-does-not-remove-the （止めても残った、という報告）
- 眠りと鍵の件：https://www.windowscentral.com/how-prevent-windows-10-requiring-password-when-resuming-sleep （**未確かめ**）

## 4. パスワードの残る所と、家に置く機械で困る所

**答え**
- 公式の頁にある残り方は次の二通りです。
  - レジストリ（Winlogon の所）に**そのままの字**で残る形。ここは「ログオンした人なら遠くから読める」と公式の頁にあります。
  - **LSA シークレット**として暗号にして残す形（Sysinternals の Autologon がこれ）。
- netplwiz がどちらの形で残すかは**分からない（公式の頁に書いておらず、外の頁でも言い分が分かれる）**。
- 公式の頁では、暗号にした形でも管理者の権限があれば簡単に取り出せる、とされています。

**家に置く機械で困る所**
- 電源を入れれば、誰でも中身と、つながっている網の全部に触れる（公式の頁）。
- 管理者の権限を持つ物（悪い仕組みを含む）にパスワードを取られる見込みがある。
- 同じパスワードを他でも使っていると、そちらにも害が広がる。Microsoft アカウントなら、メールや支払いの情報まで広がる。これは**未確かめ**です。
- パスワードを変えたら、自動のサインインが失敗する。これは推し量りで、**未確かめ**です。

**元の URL**
- https://learn.microsoft.com/en-us/troubleshoot/windows-server/user-profiles-and-logon/turn-on-automatic-logon
- https://learn.microsoft.com/en-us/sysinternals/downloads/autologon
- https://learn.microsoft.com/en-us/windows/win32/secauthn/protecting-the-automatic-logon-password

## 5. shutdown /r での再起動と、「ログオンの時」の仕事が走るまで

**答え**
- 再起動について
  - 公式の頁は「次に機械が立ち上がる時に、入れた資格で入ろうとする」とだけ書いています。再起動の仕方で分けてはいません。
  - なので shutdown /r でも効く見込みですが、shutdown /r の名で書いた公式の元はありません。**未確かめ**です。
  - 効かなくなる条件として、公式の頁に次の物が挙がっています。
    - 立ち上がりに出る「お知らせの画面」（ログオンの前に出す文の決まり）がある。
    - 別の人が手で入って、既定のユーザー名が変わった。
    - 再起動の後に Shift キーを押していた。
- 「ログオンの時」の仕事について
  - 仕事の決まりに「遅らせる時間」（Delay）があり、入ってから仕事が始まるまでの間を足せます。書き方は PT5M（5 分）のような形です。
  - 遅らせない時は、入った時点で走るはずです。
  - 立ち上がりから画面まで、また画面から仕事が走るまでの実際の秒数は、**分からない（公式の頁に数がなく、機械によって違う）**。

**元の URL**
- https://learn.microsoft.com/en-us/sysinternals/downloads/autologon
- https://learn.microsoft.com/en-us/troubleshoot/windows-server/user-profiles-and-logon/turn-on-automatic-logon
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-delay-logontriggertype-element
- https://learn.microsoft.com/en-us/windows/win32/taskschd/logontrigger

---

網で調べて読んだだけです。手元では何も変えておらず、命令も走らせていません。足す紙は求められていないので、別の紙は載せていません。
