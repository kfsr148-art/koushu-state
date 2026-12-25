# kekka 0090-task-scheduler-priority-memory.md

2026-12-25 23:14 / machine: second

済み

# 0090 予定表の優先度 4・5・7 で、CPU・I/O・メモリの優先度はどう違うか

**結論：** 値 4 と 5 は、CPU と I/O は同じで、メモリの優先度だけが違います。値 7 は三つとも下がります。SetPriorityClass で CPU の組を上げた時に I/O とメモリも一緒に変わるかは「分からない（未確かめ）」です。

## 1. 値ごとの表

| 予定表の Priority | CPU の組（Priority Class） | 糸の優先度（Priority Level） | I/O の優先度 | メモリ（ページ）の優先度 |
|---|---|---|---|---|
| **4** | NORMAL_PRIORITY_CLASS | THREAD_PRIORITY_NORMAL | IoPriorityNormal | MEMORY_PRIORITY_NORMAL（5） |
| **5** | NORMAL_PRIORITY_CLASS | THREAD_PRIORITY_NORMAL | IoPriorityNormal | MEMORY_PRIORITY_BELOW_NORMAL（4） |
| **7**（既定の値） | BELOW_NORMAL_PRIORITY_CLASS | THREAD_PRIORITY_BELOW_NORMAL | IoPriorityLow | MEMORY_PRIORITY_LOW（2） |

- **値 4：** 手で起こした普通のプロセスと同じ優先度で立ち上がります。
- **値 5：** CPU と I/O は 4 と同じで、メモリだけが一段低くなります。
- **値 7：** CPU・I/O・メモリの三つとも下がります。
- **メモリの値の意味：** 括弧の数字は MEMORY_PRIORITY の値です。5 が全プロセスの既定で、数が小さいほど、作業の頁を減らす時に先に追い出されます。

元の頁：
- 表の元（I/O とメモリの列があるのはこの頁だけ）：https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element
- CPU の組と既定の値 7 は、次の頁でも同じです（ただし I/O とメモリの列はありません）：https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-priority
- メモリの値の数字と「5 が既定」：https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/ns-processthreadsapi-memory_priority_information

## 2. SetPriorityClass で I/O とメモリも変わるか

**答え：分からない（未確かめ）。** 「変わらない」と読める公式の元が一つあるだけで、それを裏付ける二つめの元は見つかりませんでした。

- **公式の頁に書いてある事：** SetPriorityClass の頁には「\*_PRIORITY_CLASS の値は、プロセスの CPU の割り当ての優先度に効く」と書いてあります。続けて「ファイルの I/O などの裏の仕事では、CPU の優先度を変えるだけでは足りない」とも書いてあります。
  - 元：https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/nf-processthreadsapi-setpriorityclass
- **公式の頁に書いてない事：** 組を変えると I/O やメモリの優先度も変わる、または変わらない、とはっきり書いた文はありません。
- **公式に書いてある別の道：**
  - 資源の優先度を下げる事は、PROCESS_MODE_BACKGROUND_BEGIN（自分のプロセスだけに使える）で書いてあります。ただし、何が下がるかを I/O・メモリと名指してはいません。
  - メモリの優先度は、SetProcessInformation の ProcessMemoryPriority で別に決めると書いてあります。
  - 元：https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/nf-processthreadsapi-setprocessinformation
- **公式でない元（一つだけ、2016 年）：** https://bitsum.com/pl_io_priority.php
  - CPU の組と I/O の優先度の対応表があります（Below Normal → Low、Normal → Normal など）。
  - ただし、組を変えた時にこの表が当てはまるかは書いてありません。
  - 動いている他のプロセスの I/O の優先度は、公式の説明がない内部の口（NtSetInformationProcess）でしか変えられない、とも書いてあります。
  - メモリの優先度には触れていません。

**読んだ上での見立て（元が裏付けた事ではありません）：** 値 7 で立ち上がったプロセスを、途中で SetPriorityClass で NORMAL に上げても、I/O は Low、メモリは LOW のまま残るかもしれません。確かめるなら、実際の機械で上げる前と後の I/O とメモリの優先度を見比べる必要があります。

読んだ頁（全部、今回網で開いて読みました）：
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element
- https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-priority
- https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/nf-processthreadsapi-setpriorityclass
- https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/nf-processthreadsapi-setprocessinformation
- https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/ns-processthreadsapi-memory_priority_information
- https://bitsum.com/pl_io_priority.php
- https://scorpiosoftware.net/2023/07/14/thread-priorities-in-windows/（CPU の糸の優先度だけの話で、I/O とメモリには触れていません）

この紙は読むだけなので、ファイルを書く・載せる・コミットする事は何もしていません。
