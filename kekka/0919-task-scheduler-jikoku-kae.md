# kekka 0919-task-scheduler-jikoku-kae.md

2026-12-26 17:02 / machine: second

済み

刻を変えた後に必ず見る物を三つ:「次に走る刻」が新しい刻になったか（Get-ScheduledTaskInfo の NextRunTime）、引き金が一つだけか（古い刻の引き金が残っていないか）、その日の走った記録（履歴）で同じ日に二度走っていないか。

調べたのは learn.microsoft.com の頁です。手元の予定表は何も変えておらず、走らせてもいません。同じ事を言う元が二つ揃った所は一つもないので、下の答えはどれも「未確かめ」です。

---

## 1. 毎日の引き金の開始の刻（StartBoundary）を変えた時

**答え：分からない（公式の頁に書いていない）。**

公式の頁に書いてあるのは次の二つだけです。
- 毎日の引き金では、その日に走る刻を StartBoundary で決める（"The time of day that the task is started is set by the StartBoundary property."）。
- StartBoundary は「引き金が効き始める日と刻」で、`YYYY-MM-DDTHH:MM:SS(+-)HH:MM` の形で書く。

次の三つはどの公式の頁にも書いてありません。
- 刻を変えた時に「次に走る刻」を数え直す決まり。
- その日のうちに古い刻と新しい刻の両方で走るかどうか。
- 古い刻をもう過ぎていて「できるだけ早く走らせる」を入れている時、その過ぎた回を「走れなかった回」として扱うかどうか。

関わりのある話として、Microsoft の問答の場には「時計の切り替え（夏時間）の後に次の刻を数え違えるのは知られた問題」という答えがあります。毎日の刻を変えた時の話とは別の話です。

- 元：
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/dailytrigger
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/trigger-startboundary
  - （関わりのある話）https://learn.microsoft.com/en-us/answers/a/1978310
- **未確かめ**（両方で走るかどうかは、どの元にも書いていない）

## 2. 「予定の刻に走れなかったら、できるだけ早く走らせる」（StartWhenAvailable）

**答え：遅れて走る事と、その遅れの長さは書いてある。落ちていた間に何回分溜まるか（一回だけか、溜まった分か）は分からない。**

書いてある事：
- 予定の刻を過ぎた後なら、いつでも始めてよいという設定。初めは「切」になっている。
- 遅れて始まる回は、予定表の仕組みの待ち行列に入り、少し待ってから走る。待つのは初めは **10 分**。2008 R2 の頃の古い頁にも「すぐには始めず、初めは十分待つ」とある。
- 効く範囲について、二つの頁の書き方が合っていない。
  - 片方：「刻で決まる予定にだけ効く」。
  - もう片方：「終わりの刻がある予定か、限りなく繰り返す予定にだけ効く」。

関わる設定（すでに走っている時の扱い、MultipleInstancesPolicy）：
- 並べて走らせる（Parallel）
- 待たせる（Queue）
- 新しい方を走らせない（IgnoreNew）
- 古い方を止める（StopExisting）

溜まった回の数え方は、どの頁にも書いてありません。「一回だけ」という文はどこにもありませんでした。

- 元：
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-startwhenavailable
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-startwhenavailable-settingstype-element
  - https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-R2-and-2008/cc722178(v=ws.11)
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-multipleinstances
- 遅れの 10 分は公式の頁二つ（今の物と古い物）に書いてある。
- 回の数は**分からない（訳：公式に書いていない。手元で試すのは今回の決まりで禁じられている）**。

## 3. 再起動を走らせる予定で「次に走る刻」を確かめる手と、その確かさ

**答え：**

- **NextRunTime（予定表の仕組みの値）**
  - 「次に走る予定の刻」を返す。
  - 注意：一つずつ止めた引き金も、次の刻の数えに入る。止めた引き金が残っていると、出てくる刻がずれる事がある。
  - 予定そのものを止めた時、引き金が一つもない時に何が返るかは書いていない。
- **Get-ScheduledTaskInfo**
  - 公式の頁には「前に走った時の情報を取る」と書いてあるだけ。返す値の一覧がなく、NextRunTime も頁には載っていない。
- **schtasks /query**
  - `/tn` で名を指定する（ワイルドカードは使えない）。
  - `/fo TABLE|LIST|CSV` で形を選ぶ。
  - `/v` で詳しい値を足す（LIST か CSV の時だけ）。
  - `/nh` で見出しを消す（TABLE か CSV の時だけ）。
- **言語の注意**
  - 見出しが言語で変わるかどうかは、公式の頁に書いていない。
  - 日本語の Windows では見出しが日本語になると知られていますが、元は見つかっていません。
  - 見出しの文字で探す仕組みは、言語が変わると壊れるおそれがあります。PowerShell の値の名（NextRunTime など）で読む方が、言語に引きずられにくいと考えます（これは推し量りです）。
- **確かさ**
  - 再起動の予定では、走った後に機械が落ちます。そのため「次に走る刻」は、走る前に見ておく必要があります。
  - 古い引き金・止めた引き金が残っていると、「次に走る刻」はずれます。
  - このあたりは公式の頁から推し量った事で、書いてある事ではありません。
- 元：
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/registeredtask-nextruntime
  - https://learn.microsoft.com/en-us/powershell/module/scheduledtasks/get-scheduledtaskinfo
  - https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-query
- 各手は元が一つずつなので**未確かめ**。
- 言語の所は**分からない（訳：公式に書いていない）**。

## 4. 管理者の許しが要らずに、自分の予定の刻を変えられる条件

**答え：**

- 初めの決まりでは、予定を作った人は自分の予定を読む・変える・消す・走らせる事ができる。
- 普通の利用者の組の人が触れるのは、自分で作った予定だけ。管理者の組と SYSTEM は全ての予定に触れる。
- 変えるには、予定の元になる書き物に書き込む許しが要る。変える中で許しの一覧（DACL）まで変わる時は、WriteDAC の許しも要る。
- RunLevel について：
  - 「RunLevel の値は、走らせる・消すのに要る許しに関わらない」と書いてある。
  - 「変える」のに関わるかどうかは書いていない。
  - 権限の低い所からは、Highest の予定を新しく作れない（LUA なら作れる）。
  - 「すでにある Highest の予定の刻を、普通の権限で変えられるか」は書いていない。
- LUA（schtasks では LIMITED、初めの値）は「いちばん低い権限で走る」。Highest は「いちばん高い権限で走る」。
- 食い違い：schtasks /change の頁には「この機械の全ての予定を作る・見る・変えるには管理者の組に入っている事が要る」とあり、上の決まりと食い違って見えます。「全ての予定」の話なので、自分の予定の話としては、作った人についての決まりの方が細かい元だと考えます。
- `/ru` と `/rp` は予定を走らせる人を決める物です。予定を変える人は `/u` と `/p` で決まります。走らせる人を SYSTEM 以外に変える時は、合言葉が要ります。
- 元：
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/security-contexts-for-running-tasks
  - https://learn.microsoft.com/en-us/windows/win32/taskschd/principal-runlevel
  - https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/schtasks-change
- 作った人が変えられる事は元が一つだけなので**未確かめ**。
- Highest の予定を普通の権限で変えられるかは**分からない（訳：公式に書いていない）**。

---

足した書き物はありません（kekka への PUT はしていません）。外の頁に書いてある命令は走らせていません。
