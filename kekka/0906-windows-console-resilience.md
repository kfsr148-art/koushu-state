# kekka 0906-windows-console-resilience.md

2026-12-26 14:52 / machine: second

済み

# 0906 Windows 10 で、コマンドの窓の仕事を落ちても自分で戻す作り（網で調べた結果）

**一番手堅い組み方（一行）:** 仕事はタスク スケジューラの「サインインした時」で起こし、「ユーザーがログオンしているときのみ実行」と「既に動いている時は新しく始めない（IgnoreNew）」にしておく。落ちた時は、スケジューラのやり直しに頼らず、自前の小さな見張り役が受ける（スケジューラは終わりの番号を見ないため）。固まりは、仕事が書く「生きている印」が古くなったかで見分け、落とす前に番号と始まった時刻が合うか確かめる。起き直しの間は少しずつ延ばし、回数に上限を付ける。再起動の後は、自動サインインとサインインの時の短い遅らせで戻す。

---

## 1. タスク スケジューラの三つの決まり

**答え**
- **失敗した時にやり直す（RestartOnFailure）**: 何かの訳で失敗した仕事を、もう一度始めようとする。回数（Count）と、どれだけの間やり直し続けるか（Interval）を両方決める。Interval を入れないと、この決まりは成り立たない。
- **既に動いている時の扱い（MultipleInstancesPolicy）**: 四つから選ぶ。
  - Parallel: 並べて動かす
  - Queue: 前のが終わるまで待つ
  - IgnoreNew: 新しいのを始めない（決まりの初めの値）
  - StopExisting: 動いているのを止めてから始める
- **見逃した時にすぐ動かす（StartWhenAvailable）**: 決まった時刻が過ぎていても、後から始めてよいとする。初めの値は「しない」。後から始める物は列に入り、初めの値では10分ほど遅れて始まる。効くのは時刻で起こす仕事のうち、終わりの時刻がある物か、限りなく繰り返す物だけ、という頁もある。
- **初めの値で効いている、気付きにくい物**:
  - 動き続けられるのは72時間まで（ExecutionTimeLimit）。過ぎると止められる。
  - 電池で動いている時は始めない（DisallowStartIfOnBatteries）、が初めの値。
  - 電池に切り替わった時に止める（StopIfGoingOnBatteries）の初めの値は、頁によって true と false が食い違っている。
- **落ちたのに失敗と見なされない場合**: スケジューラは「起こせたか」しか見ない。起こした後に仕事が 0 でない番号で終わっても、成功と扱われ、やり直されない。例として、PowerShell の仕事が番号 1 で終わっても成功になった、という話がある。やり直しが効くのは、権限の不足などで始められなかった時だけ。ただし、拒まれた（Access Denied）時でも成功と記されてやり直されなかった、という話も出ている。確かめるには、イベント ビューアーの TaskScheduler/Operational の記録を見る（番号 203 は起こすのに失敗した記録）。

**元**
- https://learn.microsoft.com/en-us/windows/win32/TaskSchd/taskschedulerschema-restartonfailure-settingstype-element
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-multipleinstancespolicy-settingstype-element
- https://learn.microsoft.com/en-us/windows/desktop/api/taskschd/ne-taskschd-task_instances_policy
- https://learn.microsoft.com/en-US/windows/win32/taskschd/tasksettings-startwhenavailable
- https://docs.microsoft.com/windows/desktop/TaskSchd/taskschedulerschema-startwhenavailable-settingstype-element
- https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasksettingsset （72時間）
- https://msdn.microsoft.com/en-us/library/aa382678.aspx （72時間）
- https://docs.microsoft.com/en-US/windows/win32/taskschd/taskschedulerschema-stopifgoingonbatteries-settingstype-element
- 落ちても失敗にならない話（公式ではなく、使う人の話）:
  - https://kiwix.lema.org/serverfault.com_en_all_2023-11/questions/1127281/scheduled-task-with-powershell-won-t-restart-when-the-script-fails
  - https://kiwix.lema.org/serverfault.com_en_all_2023-11/questions/936459/powershell-script-won-t-restart-on-failure
  - https://learn.microsoft.com/en-us/answers/questions/2197094/task-scheduler-completed-with-with-return-code-214
- 記録の番号 203: https://technet.microsoft.com/en-us/library/cc774943(v=ws.10)

※ 「終わりの番号を見ない」ことを公式の頁がはっきり書いているのは、見付けられなかった。使う人の話が二つ以上で合っている所までは言える。

---

## 2. サインインの時に起こす形と、機械が立ち上がった時に起こす形

**答え**
- **サインインの時（LogonTrigger）**: その人がサインインしてから起こす。遅らせ（Delay、例 PT30S）を付けられる。
- **立ち上がった時（BootTrigger）**: 機械が立ち上がった時に起こす。作れるのは管理者だけ。誰もサインインしていない時に動く形になる。
- **窓が見えるかどうか**は、起こす形ではなく、どの権限で動かすかで決まる。
  - 「ユーザーがログオンしているときのみ実行」なら、その人の画面（その人のセッション）で動き、窓が見える。
  - 「ログオンしているかどうかにかかわらず実行」なら、セッション 0 という画面の無い所で動く。同じ人がサインインしていても窓は見えない。
- **窓が要る仕事は、「サインインの時」と「ログオンしているときのみ実行」を組む形になる。** 立ち上がった時に起こす形は、窓が要らない裏の仕事に向く。

**元**
- https://learn.microsoft.com/en-US/windows/win32/taskschd/taskschedulerschema-delay-logontriggertype-element
- https://learn.microsoft.com/en-US/windows/win32/taskschd/boottrigger-delay
- https://learn.microsoft.com/en-us/Windows/Win32/taskschd/boottrigger
- https://techcommunity.microsoft.com/blog/askperf/help-my-scheduled-task-does-not-run8230/375528 （セッション 0 と、窓が見えない事）
- https://technet.microsoft.com/pt-BR/library/cc722152.aspx （仕事を動かす権限の決まり）

---

## 3. 固まりの見分け方と、生きている物を間違って落とさない守り

**答え**
- **よく使われる見分け方は「生きている印」（ハートビート）。**
  - 仕事が自分で、決まった間ごとに印を出す（時刻を書いた小さなファイルなど）。
  - 見張り役は、印が決めた時間より古くなったら「固まった」と見なして止め、起こし直す。
  - Linux の systemd の WatchdogSec が同じ形。仕事が決まった間ごとに WATCHDOG=1 を送り、途切れたら止めて起こし直す。
  - Kubernetes の「生きているかの問い」（liveness probe）も同じ考え方。
- **間違って落とさないための守り**
  - **番号の使い回しへの守り**: 仕事の番号（PID）は、終わった後に別の物へ使い回される。番号と一緒に始まった時刻も控えておき、落とす前に両方が合うか確かめる。合わなければ、もう終わった物と見なして落とさない。libvirt や CFEngine がこの形を取っている。
  - **確かめと落とす間の隙**: 確かめてから落とすまでの間に、わずかな隙が残る。完全には防げない、と書かれている。
  - **一度の遅れで落とさない**: 時間の余裕を取り、何回か続けて印が途切れた時だけ落とす。「何回続けて失敗したら」と決める形（Kubernetes の failureThreshold など）が使われる。ただし、ここは調べた元が薄い。

**元**
- https://www.redhat.com/sysadmin/systemd-automate-recovery
- https://listman.redhat.com/archives/libvir-list/2022-October/234812.html
- https://sources.debian.org/src/cfengine3/3.24.2-1/libpromises/process_unix.c
- https://access.redhat.com/node/30695 （番号の使い回しで、違う物を落とした例）
- https://github.com/htop-dev/htop/issues/1441 （隙が残る事）
- 「続けて何回」の数の決め方は「分からない」。Windows のコマンドの窓に合う、公式の決まった値が見付からなかった。

---

## 4. 起き直しを何度も繰り返すのを防ぐ決め方の例

**答え**
- **systemd**: StartLimitIntervalSec と StartLimitBurst で、「この間にこの回数を超えたら、もう起こさない」と決める。
  - 例: 30秒に2回、60秒に5回、300秒に5回。
  - 上限に届いたら止まったままになり、人が手を入れるまで戻らない。
  - RestartSec で、起こし直す前の待ちを決める。新しい版では RestartSteps と RestartMaxDelaySec で、待ちを少しずつ延ばせる。
- **Kubernetes**: 待ちは10秒から始まり、毎回倍になり、300秒で止まる。10分ほど落ちずに動けたら、元に戻る。
- **Windows のサービスの戻り方（sc failure）**: 1回目・2回目・3回目の後にする事と、その待ち（ミリ秒）を決める。決めた秒数の間落ちなければ、数え直しになる（reset=）。
- **まとめると、三つを組む**: 待ちを延ばす、上限を付ける、しばらく落ちなければ数え直す。上限に届いたら起こし直しを止め、目に見える知らせを出す。

**元**
- https://www.redhat.com/sysadmin/systemd-automate-recovery
- https://kubernetes.io/docs/concepts/workloads/pods/pod-lifecycle
- https://www.kubernetes.dev/resources/keps/4603/
- https://technet.microsoft.com/en-us/cc742019
- https://learn.microsoft.com/en-us/windows/desktop/api/Winsvc/ns-winsvc-service_failure_actionsa

---

## 5. 毎日の再起動の後、仕事が戻るまでに時間が掛かる主な訳と、縮める手

**答え**
- **主な訳**
  1. **サインインするまで動かない**: 窓が要る仕事は「サインインの時」でしか起こせない。人がサインインしない限り、仕事は戻らない。
  2. **見逃した仕事の遅れ**: StartWhenAvailable で後から始める物は、初めの値で10分ほど遅れる。
  3. **自分で付けた遅らせ**: サインインの時の遅らせ（Delay）を付けていれば、その分遅れる。
  4. **始まりのアプリの遅れ**: サインインの後、スタートアップのアプリは10秒ほどわざと遅れて始まる（Explorer の決まり）。タスク スケジューラの仕事にもこの遅れが掛かるかは「分からない（確かめた元が無い）」。
- **縮める手**
  - **自動サインイン（ARSO）を使う**: 設定の「サインイン オプション」で「更新または再起動の後、サインイン情報を使ってデバイスのセットアップを自動的に完了し、アプリを再度開く」を入れる。グループ ポリシー「再起動後に最後の対話ユーザーで自動的にサインインしてロックする」でも決められる。ただし、守りの決まり（CIS）では「切る」ことが勧められている。安全との兼ね合いになる。
  - **時刻で起こす形と重ねる**: サインインの時に加えて、時刻で起こす形と StartWhenAvailable を入れ、取りこぼしを拾う。IgnoreNew にしておけば、二重には動かない。
  - **遅らせを短くする**: サインインの時の遅らせは、要る分だけにする。
  - **ネットの準備を待つ**: ネットを待つ必要がある仕事は、遅らせを伸ばすより、仕事の中で準備ができるまで待つ方が速く戻る。
  - スタートアップのアプリの遅れは、レジストリ（StartupDelayInMSec）で消せると書く頁がある。ただし、手元の決まりを変える事になる。また、公式でない元だけなので「未確かめ」。

**元**
- https://support.microsoft.com/en-us/windows/automatically-finish-setting-up-a-pc-after-an-update-or-restart-a0dadce5-dca1-1c4d-ce14-a0f480f3265e
- https://learn.microsoft.com/en-us/windows-server/security/windows-authentication/winlogon-automatic-restart-sign-on-arso
- https://tenable.com/audits/items/CIS_MS_Windows_10_Enterprise_Level_1_Next_Generation_Windows_Security_v1.8.1.audit:18952bcb3ffcd264be8f479e2c9df76c
- https://learn.microsoft.com/en-US/windows/win32/taskschd/tasksettings-startwhenavailable （10分の遅れ）
- https://winaero.com/speed-up-the-startup-of-desktop-apps-in-windows-10 （Explorer の遅れ。公式でない）

---

## 確かめの程度
- 調べたのは網の検索の結果だけ。頁を一つずつ開いて全部読んだのではない。
- 外の頁に書いてある命令は、一つも走らせていない。手元の設定は何も変えていない。足しの紙は作っていない。
