# kekka 0924-laptop-power-outage.md

2026-12-26 17:20 / machine: second

済み

停電かどうかは、次の二つが同時に起きているかで決めます。①電源が抜けて電池になったこと（`ACLineStatus=0`、または Kernel-Power 105 で `AcOnline=false`）。②ルーター（家の網の出口）に届かなくなったこと。②が無ければ、差し込みが抜けただけかもしれません。

# 0924 ノートのパソコンが停電で電池に切り替わったのをすぐ知り、残す形（網で調べた結果）

調べたのは網の上だけです。手元では何も変えず、外の頁に書いてある命令も走らせていません。

## 1. 電源が抜けて電池になった事を軽く知る手

**答え**
- **一番軽いのは `GetSystemPowerStatus` の値です。**
  - `ACLineStatus` が 0 なら電源なし（電池）、1 なら電源あり。
  - `BatteryLifePercent` は 0〜100 で、分からない時は 255。
  - `ACLineStatus` は差し込まれているかどうかだけを示します。充電中かどうかは別の値（`BatteryFlag`）で見ます。
- **WMI の `Win32_Battery` の `BatteryStatus` の値：**
  - 1：電池から使っている
  - 2：分からない（公式の説明では「電源につながっていて、電池は使われていない」）
  - 3：満充電
  - 4：少ない
  - 5：とても少ない
  - 6：充電中
  - 7〜9：充電中で、残りが多い・少ない・とても少ない
  - 11：一部だけ充電
  - 停電の印は「1 になったこと」です。Windows Vista 以降で使えるので、7 と 10 の両方で使えます。
- **何度も問い合わせずに、知らせを受け取る手もあります。**
  - `Win32_PowerManagementEvent` の `EventType` 10（電源の状態が変わった）。Vista 以降。
  - 窓のある常駐の物なら `WM_POWERBROADCAST` の `PBT_APMPOWERSTATUSCHANGE`（10）。XP 以降。電池と電源が入れ替わった時と、残りが決めた値を割った時に送られます。受け取ったら `GetSystemPowerStatus` で今の値を読み直します。
  - `RegisterPowerSettingNotification` で `GUID_ACDC_POWER_SOURCE` を登録すると、0 = 電源、1 = 電池、2 = UPS などの短い間の電源、が届きます。残りの割合は `GUID_BATTERY_PERCENTAGE_REMAINING` で届きます。この二つが 7 で使えるかは、頁に書いてありませんでした。
- **記録の番号：** システムの記録に出る Microsoft-Windows-Kernel-Power の 105「電源の元が変わった」で、`AcOnline=true/false` が付きます。電源が戻らずに落ちた後に立ち上げると、同じ Kernel-Power の 41（きちんと止まらなかった）が残ります。
  - 105 は Microsoft の公式の頁では確かめられなかったため、**未確かめ**です（載っていたのは掲示板と第三者の目録だけ）。

**元**
- https://learn.microsoft.com/en-us/windows/win32/api/winbase/ns-winbase-system_power_status
- https://learn.microsoft.com/en-us/windows/win32/cimwin32prov/win32-battery
- https://learn.microsoft.com/en-us/windows/win32/cimwin32prov/win32-powermanagementevent
- https://learn.microsoft.com/en-us/windows/win32/power/pbt-apmpowerstatuschange
- https://learn.microsoft.com/en-us/windows/win32/power/power-setting-guids
- 105（未確かめ）：https://winevt-kb.readthedocs.io/en/latest/sources/eventlog-providers/Provider-Microsoft-Windows-Kernel-Power.html
- 41：https://learn.microsoft.com/en-us/answers/questions/5829604/how-do-i-fix-kernel-power-41

## 2. 網が無い間に起きた事を残し、戻った時に一度だけまとめて知らせる形

**答え**
- **部品（公式で確かめた物）：** タスク スケジューラの条件 `RunOnlyIfNetworkAvailable` を真にすると、網がある時だけ動きます。
  - 画面では「次のネットワーク接続が使用可能な場合のみタスクを開始する」です（画面の文字とこの値が同じ物だと書いた頁は見つからず、これは手元の知識です）。
  - `NetworkSettings` で網を一つに絞れます。
  - 網が無くて始められなかった時は、スケジューラの記録 112 が残ります。
  - PowerShell では `New-ScheduledTaskSettingsSet -RunOnlyIfNetworkAvailable` です。
- **組み立て方（ここから先は公式の手順ではなく、部品から組んだ形です）：**
  - ① 1 の知らせを受けたら、その時刻と `ACLineStatus`・残りの割合を、手元の一つの記録の札に書き足していく。網には触らない。
  - ② 電源が戻った時か網が戻った時に、送る係を一回動かす。札のうち、まだ送っていない行をまとめて一通にして送る。
  - ③ 送れたら札に「送った」の印を付ける。送れなかったら何もしない。こうすると、同じ物を二度送らない。
  - ④ 電池が空になって落ちた時は、次に立ち上がった時に 41 と最後の 105 を読み、「電池が空で落ちた」の一行を足してから送る。
  - 札は、書きかけで落ちても前の行が壊れないように、一行ずつ書き足す形にするのが無難です。
- 公式の頁は部品ごとにあるので確かめは足りています。ただ、この組み立て方そのものの元は無く、**未確かめ**です。

**元**
- https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-runonlyifnetworkavailable
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-networksettings-settingstype-element
- https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasksettingsset
- https://technet.microsoft.com/en-us/library/dd363779(v=ws.10)

## 3. 電池が少なくなった時に、書きかけを守って安全に止める決め方

**答え**
- **「とても少ない時の動き」（`BATACTIONCRIT`）：** 0 = 何もしない、1 = スリープ、2 = 休止、3 = シャットダウン。
  - Vista 以降にあり、普段は画面に出ない設定です。
  - いくつで「とても少ない」とするかは `BATLEVELCRIT`（割合）で決めます。
  - 実際には、電池そのものが持つ知らせの値（ACPI の `DefaultAlert1`）と `BATLEVELCRIT` の、**高い方**で働きます（例：10% と 5% なら 10%）。電池が二つある時は、どちらか一つが着けば働きます。
- **書きかけを守るなら「休止（2）」を選びます。**
  - 中身を記憶装置に書いてから止まるので、電池が空になっても失いません。
  - スリープ（1）は中身を電気で保つだけなので、空になると失います。
  - ハイブリッド スリープは、休止を使えるようにしていないと働きません。
- **「少ない」の段（`BATLEVELLOW`）は「とても少ない」より上にします。** そこで 2 の札を一度送り、書きかけを保存させます。
- **気を付ける事：** 休止にしてあっても、休止せずに落ちたという利用者の話が Microsoft の質問の場と HP の場にあります（機械や BIOS による）。決める段は高め（例：10〜20%）にしておくのが無難です。ただし決める段の数そのものには公式の勧めが無く、**未確かめ**です。
- 休止の初めの値（5% で休止）は第三者の頁だけにあり、**未確かめ**です。

**元**
- https://learn.microsoft.com/en-us/windows-hardware/customize/power-settings/battery-settings-critical-battery-action
- https://learn.microsoft.com/en-us/windows-hardware/customize/power-settings/battery-settings-critical-battery-threshold
- https://learn.microsoft.com/en-us/windows-hardware/customize/power-settings/battery-settings
- https://learn.microsoft.com/en-us/troubleshoot/windows-client/setup-upgrade-and-drivers/disable-and-re-enable-hibernation
- 利用者の話：https://learn.microsoft.com/en-us/answers/a/6409679 ・ https://h30434.www3.hp.com/t5/Notebook-Operating-System-and-Recovery/Laptop-powers-down-instead-of-hibernating-when-battery/m-p/8259613

## 4. 電源が戻った時に、人の手なしで動き出すか

**答え**
- **電池で動き続けていた場合：** 電源が戻ると、そのまま 1 の知らせ（`AcOnline=true`・`ACLineStatus=1`）が出るだけで、人の手は要りません。網はルーターが立ち上がってから戻ります。
- **休止や電池切れで止まった場合：** 多くのノートでは電源の釦が要ります。機械によっては、ふたを開けた時に入るものもあります。電源をつないだだけで入るかは、機械と BIOS 次第です。
  - Lenovo の一部の機械（ThinkPad の W530 など）の取扱説明書には、BIOS の Config に「Power On with AC Attach」があると書かれています。有効にすると、電源をつないだ時に立ち上がり、休止中なら戻るとあります。T410・W510 以降に付いたという利用者の話もあります。
  - ただし、入っても OS まで立ち上がらなかったという話（T540p）もあります。
  - Dell・HP の掲示板では、ノートにはこの設定が無い、または効かないという話が多いです。
  - 取扱説明書の文は第三者が載せた写しで読んだ物で、Lenovo の公式の場の頁では確かめていないので、**未確かめ**です。
- **戻った後に一人で動き出す物：** 電源が入ってログオンまで進めば、2 のスケジューラの係は起動時・ログオン時の合図で動けます。ただ、自動でログオンする設定は鍵に関わるので、ここでは扱いません。
- **持っている機械でどうなるかは「分からない（その機械の BIOS の画面か説明書を見ないと決まらないため）」です。**

**元**
- https://www.manualowl.com/m/Lenovo/ThinkPad-W530/Manual/313009?page=136 （Lenovo の説明書の写し）
- https://www.thinkpads.com/forum/viewtopic.php?p=715269
- https://www.dell.com/community/Laptops-General-Read-Only/Dell-XPS-15-9560-Power-on-from-off-via-AC-Adapter-Plug-in/td-p/5169635
- https://h30434.www3.hp.com/t5/Notebook-Boot-and-Lockup/Wake-on-AC-setting-in-BIOS/td-p/7878153
- https://dell.com/support/kbdoc/en-ag/000124946/how-to-enable-or-disable-the-power-on-lid-open-feature-on-your-newer-notebook

## 分からない物・未確かめの物

| 事 | 状態 | 訳 |
|---|---|---|
| `GUID_ACDC_POWER_SOURCE` が Windows 7 で使えるか | 分からない | 頁に版ごとの書き込みが無い |
| Kernel-Power 105 | 未確かめ | Microsoft の公式の頁が見つからない |
| 2 の組み立て方 | 未確かめ | 部品は公式だが、組み方そのものの元が無い |
| 3 の決める段の数・休止の初めの値 | 未確かめ | 公式の勧めが無い／第三者の頁だけ |
| 4 の Lenovo の設定 | 未確かめ | Lenovo の公式の場の頁で確かめていない |
| 持っている機械が電源をつなぐだけで入るか | 分からない | その機械の BIOS の画面か説明書を見ないと決まらない |

この紙は求めの通り答えだけで、余分の札は作っていません。
