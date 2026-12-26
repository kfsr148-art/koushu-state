# kekka 0984-startup-order-remote.md

2026-12-26 21:23 / machine: second

済み

**一番ありそうな訳：** Windows 10 は既定でサインインの時に網を待ちません（Fast Logon Optimization）。そのため、自動で入った直後に始まる仕事は、網の準備（線のつながり・DHCP・名前引き）が済む前に動き出し、最初の通信でつまずきます。鍵の画面のままだと、窓のあるプログラムは「隠れている」と扱われ、描画や動きを絞られることもあります。

（tsugi.md は手元の置き場で見つかりませんでした。守る事は、この紙の決まりに従いました。手元では何も変えず、外の頁の命令も走らせていません。）

---

## 1. 自動で入った直後（鍵の画面のまま）に、遅れて始まる物・止められる物

**答え**
- **「自動で入って鍵をかける」流れは Windows に元からあります。** Winlogon Automatic Restart Sign-On（ARSO）と呼ばれる仕組みで、更新などの再起動の後、最後に使っていた人を自動でサインインさせ、すぐ鍵をかけます。鍵の画面のままでも、鍵の画面用のアプリを動かすための物です。働くのは、最後の人がサインアウトせずに再起動した時だけです。
  - https://learn.microsoft.com/en-us/windows-server/security/windows-authentication/winlogon-automatic-restart-sign-on-arso
  - https://learn.microsoft.com/windows/client-management/mdm/policy-csp-windowslogon
- **網は待たれません。** 普通の機械は、起動の時もサインインの時も網を待たない（Fast Logon Optimization）のが既定です。網を待たせたい時は「Always wait for the network at computer startup and logon」という方針を入れますが、その分サインインが遅くなります。
  - https://support.microsoft.com/kb/305293
  - https://technet.microsoft.com/library/jj573586.aspx
- **スタートアップの物はわざと遅れて始まります。** スタートアップの入れ物や Run の物は、サインインから約10秒遅れてまとめて起こされます。この遅れは HKCU の Explorer\Serialize の下にある StartupDelayInMSec と WaitForIdleState で決まり、全部の物に一度に効きます。
  - https://www.thewindowsclub.com/disable-windows-10-startup-delay-startupdelayinmsec
  - https://winaero.com/speed-up-the-startup-of-desktop-apps-in-windows-10
- **鍵の画面の間に絞られる物：** Chromium 系（Chrome・Edge・Electron）は、鍵がかかっている間は全部の窓を「隠れている」と扱い、絞ります（詳しくは 4. に）。

**未確かめ：** 鍵の画面のまま Explorer がスタートアップの物を普段通り起こすかどうかは、はっきり書いた元が見つかりませんでした。

## 2. 網がつながるのを待ってから始める、軽くて確かな書き方

**答え（確かな順）**
1. **仕事の頭で、自分で待つのが一番確かです。** 目当ての相手の名前が引けるか・つながるかを、数秒おきに確かめ、上限の時間を決めて回します。予定の仕事のサインインの合図で、網の条件だけではうまく行かなかった人が、PowerShell で網を確かめる段を足して直した例があります（元は掲示板の一件だけなので「未確かめ」）。
   - https://techcommunity.microsoft.com/t5/windows-10/task-scheduler-service-is-not-available-network-condition-issue/m-p/57473
2. **「網につながった」出来事を合図にする方法もあります。** 予定の仕事の合図を「出来事の時」にし、Microsoft-Windows-NetworkProfile/Operational の 10000番（つながった時）にします。切れた時は 10001番です。ただし、Wi-Fi で動かなかったという話もあります。
   - https://www.groovypost.com/howto/automatically-run-script-on-internet-connect-network-connection-drop/
   - https://www.winhelponline.com/blog/trigger-launch-program-script-connecting-to-specific-network/
   - https://gist.github.com/XPlantefeve/065a35329de55792f529cf56c507347e
3. **予定の仕事の「網があれば始める」という条件は、待ってはくれません。** 始める時に網が無ければ、その回は始めずに 112番を残すだけです。また、決まった網を指定すると「サービスが使えない」という誤りが出る不具合が知られています。使うなら「どの接続でも」を選ぶのが無難です。
   - https://technet.microsoft.com/en-us/library/dd363779(v=ws.10)
   - https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-runonlyifnetworkavailable
   - https://www.winhelponline.com/blog/task-scheduler-service-is-not-available-will-attempt-to-reconnect/
4. **サインインの合図に遅れを足す（/delay）のは手軽ですが、決め打ちの時間なので確かではありません。**
   - https://techdows.com/use-task-scheduler-to-launch-apps-scripts-or-backups-at-logon-in-windows-1011.html

**勧め：** 1 を中心にし、必要なら 2 か 4 を足すのがよいと思います。3 は待つ代わりにはなりません。

## 3. 予定の仕事とスタートアップと、どちらで始めると早いか

**答え**
- **起こる順は、Windows の文書には決まっていません。** スタートアップの入れ物の中の順も「決まっていない」とされています。順番が要る時は、一つの起こし役から順に起こすのが勧められています。
  - https://devblogs.microsoft.com/oldnewthing/20031225-00/?p=41353
  - https://askleo.com/change-the-startup-order/
  - https://www.elevenforum.com/t/when-and-in-what-order-do-user-startup-items-execute.12577/
- **差が出るところ：**
  - スタートアップの入れ物と Run の物には、約10秒のわざとの遅れがあります（1. の元）。
  - 予定の仕事のサインインの合図には、この遅れがかかりません。遅れを自分で決められ、高い権限でも動かせます（techdows の元）。

**未確かめ：** 遅れを付けなければ予定の仕事の方が早く始まりそうです。ただ、これは上の二つの話から考えた推し量りで、時間を測って比べた元はありません。どちらで始めても、網より先に動くことは変わらないので、2. の待ちは要ります。

## 4. 鍵の画面の間だけ、窓のあるプログラムが遅くなる・止まる条件

**答え**
- **Chromium 系（Chrome・Edge・Electron など）：** 鍵がかかっている時や画面が消えている時は、全部の窓を「隠れている」とします。見え方を計った結果は無視されます。隠れた窓は動きを絞られ、間違って隠れたと判断されると中身が白くなることもあります。
  - https://chromium.googlesource.com/chromium/src/+/main/docs/windows_native_window_occlusion_tracking.md
  - https://chromium.googlesource.com/chromium/src/+/main/ui/aura/native_window_occlusion_tracker_win.cc
  - https://blog.chromium.org/2021/12/chrome-windows-performance-improvements-native-window-occlusion.html
- **普通の窓（DWM）：** 画面の合成が働いている時、隠れた窓には WM_PAINT が届かず、描き直しを求められません。
  - https://learn.microsoft.com/en-us/windows/win32/dwm/bestpractices-ovw
- **DirectX（DXGI）の窓：** 画面が全部消えている時や、窓の会話（セッション）が切れている時は、描かずに待つことが勧められています。こう作られたプログラムは、その間ほとんど止まります。
  - https://learn.microsoft.com/en-us/windows/win32/direct3ddxgi/waiting-when-occluded
- **未確かめ：**
  - 鍵の画面で画面が休むと DWM が重くなった、という報告は Firefox の不具合記録一件だけです。https://bugzilla.mozilla.org/show_bug.cgi?id=1924932
  - WPF の窓が鍵の間どう動くかは、問いだけで答えがありませんでした。https://learn.microsoft.com/en-nz/answers/questions/329172/wpf-behavior-when-windows-os-is-locked
  - 鍵の間に、アプリの時計（タイマー）そのものを Windows が絞るという元は見つかりませんでした。

**まとめると、** つまずく仕事が Chromium 系の窓を使っているなら、鍵の画面の間は絞られると考えてください。網に関わる部分は、窓の無い形（予定の仕事の中の書き付け）で、網を自分で待ってから動かすのが一番確かです。
