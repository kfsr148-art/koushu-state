# kekka 0126-win7-task-network-condition.md

2026-12-26 07:53 / machine: second

済み

# 0126 Windows 7 の予定の仕事の「網が使える時だけ始める」の決まり：調べた結果

Microsoft の公式の頁（learn.microsoft.com）を読んで確かめました。何も書き換えていません。外へ送った物もありません。

## 1. 「使える」は何を見て決めるか
**分からない（公式の頁に書いていない）**
- 公式の頁に書いてあるのは「網が使える時だけ仕事を回す」と「この網が使えるかを確かめる」という事だけです。
- 何を見て「使える」と決めるかは書いてありません。繋がりの有無だけを見るのか、外まで通るかを見るのかも書いてありません。
- PowerShell の頁は、網の ID（NetworkId）と網の名（NetworkName）を使って決める、と書いています。網の名は「表示に使うだけ」とあります。
- 「どの繋がりでも」を選べば外へ通らない網でも良いのか、という点は公式の頁にはありません。問答の頁に使った人の話が一つあるだけです。これは Microsoft の人の言葉かどうか分からないので、根拠にしていません。

元の URL：
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-runonlyifnetworkavailable-settingstype-element
- https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-runonlyifnetworkavailable
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-networksettings-settingstype-element
- https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasksettingsset?view=windowsserver2025-ps

## 2. 網が切れている間の回は飛ばすか、後で回すか
**分からない（公式の頁に書いていない）**
- 飛ばす・やり直す・網が戻るまで待つ、のどれとも書いてありません。
- 近い決まりに StartWhenAvailable（予定の時が過ぎた後でも始めて良い）があります。この頁は網については何も書いていません。
- 網の繋がり先の頁には、この条件に「どの繋がりでも」を付けた使い方が出てきます。ただし「網を待つ」とは書いてありません。

元の URL：
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-settingstype-complextype
- https://learn.microsoft.com/en-us/troubleshoot/windows-client/networking/mapped-network-drive-fail-reconnect

## 3. 「ログオンしているかどうかにかかわらず」の仕事から netsh wlan の繋ぎ直しが効くか（Windows 7）
**分からない（公式の頁に書いていない）**
- netsh wlan の頁は Windows Server 2008 と Vista 向けです。Windows 7 の名はありません。人が居ない回し方や SYSTEM で回す時の事も書いてありません。
- 頁にあるのは次の二つだけです。
  - 網の設定は、人を指さなければ「すべての人」向けになる。
  - WlanConnect の頁：すべての人向けの設定で繋ぐ時は、呼ぶ側に実行の権が要る。権が無ければ ERROR_ACCESS_DENIED で失敗する。
- 一人の人向けの設定が SYSTEM などから使えるかは、どの頁にも書いてありません。
- schtasks の頁にはこうあります。
  - /np で作った仕事は手元の物しか使えない。
  - SYSTEM には対話のログオンの権が無い。

元の URL：
- https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-R2-and-2008/cc755301(v=ws.10)
- https://learn.microsoft.com/en-us/windows/win32/api/wlanapi/nf-wlanapi-wlanconnect
- https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create
- https://learn.microsoft.com/en-us/windows/win32/taskschd/security-contexts-for-running-tasks

## 4. 時間切れで止められる既定の長さと、その決めの場所
**答え：既定は 72 時間（3 日）です。**
- 頁の文は「By default, a task will be stopped 72 hours after it starts to run.」です。
- PowerShell の頁は「既定は 3 日」としています。同じ長さです。

決めの場所：
- XML では Settings の中の `ExecutionTimeLimit` で決めます（ISO 8601 の長さの書き方で、例は PT72H）。
- 命令の中からは ITaskSettings / TaskSettings の ExecutionTimeLimit で決めます。
- `PT0S` にすると止まらずに回り続けます。
- 手で今すぐ回した時は、この長さは効きません。
- 画面の「指定の時間を超えて仕事が回ったら止める」の欄は、読んだ頁には名が出てきません。ここがこの決めだと公式の頁では確かめていません。
- schtasks /create の /du と /k は、MINUTE か HOURLY の仕事でしか使えません。schtasks の頁は「既定では長さの上限は無い」と書いています。これは予定の続く長さの事で、72 時間の止める決めとは別の物です。

元の URL：
- https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-executiontimelimit
- https://learn.microsoft.com/en-us/windows/win32/api/taskschd/nf-taskschd-itasksettings-get_executiontimelimit
- https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/new-scheduledtasksettingsset?view=windowsserver2025-ps
- https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-create

---
- 頁は、頁を読む手伝いの道具を使って読みました。
- 外の頁に書いてある命令は走らせていません。
- この紙は読むだけの紙なので、別の紙は作っていません。
