# kekka 0130-win7-lid-startup-task.md

2026-12-26 08:32 / machine: second

済み

ふたを閉じた古い機械で起動時の仕事を確かに走らせる設定：仕事は「起動時」に始め、SYSTEM の名で、「電源につないだ時だけ」の印を外して作る。遅らせる時間を付け、網を待つのは仕事の中の繰り返しで行う。ふたを閉じた時の動きは、電源につないだ時もつながない時も「何もしない」にする。

（今回は網で調べただけです。手元では何も変えておらず、何も入れていません。外の頁に書いてある命令も走らせていません。）

---

## 1. 「起動時」に始まり SYSTEM の名で走る仕事は、誰もサインインしなくても動くか

**答え：動く（Windows 7 も同じ決まり）。**
- 何も選ばずに作った仕事は、作った人の名で走り、その人がサインインしている時しか動かない。「ユーザーがログオンしているかどうかにかかわらず実行する」を選ぶと、サインインしていなくても動く。ただし画面には出ない（この頁は Windows 7 を対象に含む）。
- 「パスワードを保存しない」を選ぶと手元の機械の中しか使えず、網の先にある物を使う仕事は失敗する。
- 起動時の仕事は、機械が起動して予定の仕事の係が始まった時に始まる。起動時の仕事を作れるのは管理者の組の人だけ。
- `schtasks` の公式の頁によると、`/ru SYSTEM` でシステムの名になり、`/rp`（パスワード）は付けない。`/sc ONSTART` が起動時、`/delay` の形は `mmmm:ss` で、ONSTART・ONLOGON・ONEVENT の時だけ使える。
- 補い：SYSTEM の名の仕事も画面に窓を出せない（掲示板の報告）。
- 元：
  - https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-r2-and-2008/cc722152(v=ws.11)
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/boottrigger
  - https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
  - https://www.sevenforums.com/threads/win7-scheduled-tasks.61357/
- 注：「SYSTEM ならサインインがいらない」とはっきり書いた一文は、上の Windows 7 向けの頁にはなかった。schtasks の頁の書き方と、起動時の仕事の頁から読み取った答え。

## 2. ふたを閉じた時の既定の動き・電源の有無で違うか・`powercfg` で読む形

**答え：既定は「スリープ」。電源につないだ時・つながない時で別々に設定でき、どちらも既定はスリープとされる。**
- 公式の頁「Lid switch close action」：
  - 選べる値は 0＝何もしない、1＝スリープ、2＝休止、3＝シャットダウン。
  - 名前は `LIDACTION`、GUID は `5ca83367-6e45-459f-a27b-476b1d01c936`。Vista 以降で使える。
  - ただし**既定の値と、電源の有無での違いはこの頁に書かれていない。**
- 「1 が既定」としたのは Microsoft の質問の場の答えで、公式の決まりではない。
- 「Windows 7 の既定はスリープ」「電源につないだ時とつながない時で別々に設定する」は広く読まれている頁で一致している。
- 機械を作った会社が独自の電源の設定を入れていると、既定が違うことがある。そのため、今の機械の値を読んで確かめる方が確か。
- 読むだけの形（公式の powercfg の頁による）：
  - `powercfg /getactivescheme`：今使っている電源の設定を出す。
  - `powercfg /query`：今の設定の中身を全部出す。
  - `powercfg /query SCHEME_CURRENT SUB_BUTTONS LIDACTION`：ふたの項目だけを出す。
  - `powercfg /aliases`：`SUB_BUTTONS` などの名前と GUID の一覧を出す。
  - 出てくる「現在の AC 電源設定のインデックス」が電源につないだ時、「DC」が電池の時の値。
- 注：`SUB_BUTTONS` と `LIDACTION` を並べた形そのものは、公式の powercfg の頁には載っていない。`/aliases` で名前を確かめてから使う。
- 元：
  - https://learn.microsoft.com/en-us/windows-hardware/customize/power-settings/power-button-and-lid-settings-lid-switch-close-action
  - https://learn.microsoft.com/en-us/windows-hardware/design/device-experiences/powercfg-command-line-options
  - https://www.groovypost.com/howto/change-what-happens-when-you-close-laptop-lid/
  - https://www.dummies.com/article/technology/computers/operating-systems/windows/windows-10/changing-what-happens-when-you-close-the-lid-on-a-windows-7-laptop-195479/
  - https://computerhope.com/issues/ch002111.htm
- 分からない：ふたを閉じたまま電源を入れた時に、起動の途中や直後にスリープへ入るかどうか。機械や会社ごとの違いが大きく、確かな元が見つからなかった。

## 3. 無線の網が繋がる前に起動時の仕事が始まった時の待ち方

**答え：遅らせる設定を付けたうえで、仕事の中で網を待つのが確か。**
- **遅らせて始める設定：**
  - 起動時の仕事には「起動から仕事を始めるまでの時間」を付けられる（BootTrigger の Delay）。画面では起動時の始まりの「遅延時間を指定する」に当たる。
  - schtasks では `/delay mmmm:ss`。
- **網に繋がった時に始める条件：**
  - 名前を決めた網か、どれかの網が使える時だけ始める、という条件を付けられる。
  - この条件の既定は「切」（RunOnlyIfNetworkAvailable の既定は false）。
- 確かめられなかった事が二つある。そのため、条件だけに頼らず、仕事の中で「網に届くまで少しずつ待ち、上限の時間で諦める」繰り返しを入れる方が確か。
  - 始める時に網がなかった場合、繋がった時に後から始まるのか、それとも見送られるのか。公式の頁には書かれていなかった。
  - 誰もサインインしていない時に無線の網が繋がるか。これは無線の設定が「すべての人向け」か「その人だけ向け」かで変わるが、元が見つからなかった。
- 元：
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/boottrigger
  - https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-r2-and-2008/cc721902(v=ws.10)
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-runonlyifnetworkavailable-settingstype-element
  - https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create

## 4. 既定で入っていて走らなくなる条件の落とし穴

**答え：一番の落とし穴は「電源につないだ時だけ始める」が既定で入っていること。**
- **電源の条件：**
  - DisallowStartIfOnBatteries（電池の時は始めない）の既定は True と公式の頁にある。電池で起動すると仕事は始まらない。
  - Windows 7 では、新しく作った仕事に「電源につないだ時だけ始める」と「電池に切り替わったら止める」が初めから印つきで入っている、という報告がある（質問の場で、公式ではない）。
  - StopIfGoingOnBatteries（電池に切り替わったら止める）は、公式の頁の中で説明は「既定は False」、型の定めは default="true" と食い違っている。Windows 7 の画面で印が入るかは、作った仕事を見て確かめるしかない。
- **アイドルの条件：**
  - 既定は切。入れた場合は、係が 15 分ごとにアイドルかどうかを見る。
  - 「アイドルが終わったら止める」も付けられる。サインインしていない機械でも、他の仕事が動いていると始まらないことがある。
- **起動を遅らせる条件：**
  - 電池で起動すると、起動時の仕事が 30〜60 秒遅れるという報告がある（Windows 10、質問の場）。
- **実行時間の上限：**
  - 「この時間より長く走ったら止める」は既定で 3 日とされる。これは調べた頁では未確かめ。止めずに走り続ける仕事なら切る。
- **スリープを解く条件：**
  - 「スリープを解除して実行する」は既定で切。ただし起動時の仕事には関わりが薄い。
- 元：
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-disallowstartifonbatteries-settingstype-element
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-stopifgoingonbatteries-settingstype-element
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-runonlyifidle-settingstype-element
  - https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-r2-and-2008/cc721902(v=ws.10)
  - https://learn.microsoft.com/en-us/answers/questions/2555876/task-scheduler-commands-for-power-conditions
  - https://learn.microsoft.com/en-us/answers/questions/2264768/why-does-windows-10-delay-startup-tasks-if-the-sys
