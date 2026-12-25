# kekka 0100-task-priority-meaning.md

2026-12-26 02:22 / machine: second

済み

# 0100 タスク スケジューラの「優先度」（0〜10）で実際に何が変わるか

**要点：** 7（既定）と 4〜6 では CPU の優先度クラスもメモリと入出力の優先度も違います。タスク スケジューラの頁は三つとも同じ表を載せています。メモリと入出力の値は Schema の頁にしか書いてありません。

調べ方：下請けに learn.microsoft.com の頁を読ませました。8 個のうち 7 個は開けましたが、入出力の優先度の頁（`…/fileio/i-o-prioritization`）は 404 で読めていません。

## 1. 優先度 0〜10 と CPU の優先度クラスの表
**答え：**

| タスクの優先度 | 優先度クラス | スレッドの優先度 |
|---|---|---|
| 0 | REALTIME_PRIORITY_CLASS | |
| 1 | HIGH_PRIORITY_CLASS | |
| 2・3 | ABOVE_NORMAL_PRIORITY_CLASS | |
| 4・5・6 | NORMAL_PRIORITY_CLASS | 4・5 は THREAD_PRIORITY_NORMAL |
| 7・8 | BELOW_NORMAL_PRIORITY_CLASS | 7 は THREAD_PRIORITY_BELOW_NORMAL |
| 9・10 | IDLE_PRIORITY_CLASS | |

- 既定は 7 で、BELOW_NORMAL です。頁には "The default is 7." とあり、Schema では `default="7"` です。
- 4 と 5 はどちらも NORMAL です。
- 頁には次の説明もあります。「0 が最も高く、10 が最も低い。7・8 は裏で動くタスク用、4・5・6 は人が操作するタスク用」。

**元の URL（三つとも同じ表）：**
- https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-priority
- https://learn.microsoft.com/en-us/windows/win32/api/taskschd/nf-taskschd-itasksettings-get_priority
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element

## 2. メモリの優先度と入出力の優先度も変えるか
**答え：** 変えます。Schema の頁の表に、優先度ごとの「I/O Priority」と「Memory Priority」の列があります。

| 優先度 | 入出力の優先度 | メモリの優先度 |
|---|---|---|
| 4 | IoPriorityNormal | MEMORY_PRIORITY_NORMAL |
| 5 | IoPriorityNormal | MEMORY_PRIORITY_BELOW_NORMAL |
| 7 | IoPriorityLow | MEMORY_PRIORITY_LOW |

- メモリの優先度の頁によると、MEMORY_PRIORITY_NORMAL（値は 5）がすべてのプロセスとスレッドの既定です。メモリの優先度は、作業セットからページを削るときにメモリの管理に渡す目安だと書いてあります。
- TaskSettings.Priority と ITaskSettings の頁には、メモリと入出力のことは書いてありません。

**元の URL：**
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element
- 名前の意味の裏づけ：https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/ns-processthreadsapi-memory_priority_information

**未確かめ：** 4・5・7 の入出力とメモリの値そのものを書いているのは Schema の頁だけです。入出力の優先度の頁は 404 で読めませんでした。

## 3. 「4〜6 と 7 は CPU が同じで、メモリと入出力だけ違う」と書いた公式の頁
**答え：** そう書いた頁は見つかりませんでした。それどころか、表では 4〜6 が NORMAL、7 が BELOW_NORMAL なので、CPU の優先度クラスも違います。

「CPU は同じでメモリだけ違う」と言えるのは 4 と 5 の間です。どちらも CPU は NORMAL で入出力も Normal ですが、メモリは 4 が NORMAL、5 が BELOW_NORMAL です。6 の値は確かめていません。

**元の URL：** 1 と 2 の三つの頁です（Schema の頁が主）。

## 4. 子のプロセスに受け継がれるか
**答え：** CPU の優先度クラスについては、IDLE と BELOW_NORMAL は受け継がれると書いてあります。既定の 7（BELOW_NORMAL）で起こされたプロセスが作る子も、ふつうは BELOW_NORMAL になるということです。
- Scheduling Priorities の頁："If the calling process is IDLE_PRIORITY_CLASS or BELOW_NORMAL_PRIORITY_CLASS, the new process will inherit this class."
- SetPriorityClass の頁は IDLE についてだけ "inherited by child processes" と書いていて、BELOW_NORMAL には触れていません。二つの頁の書き方が少し違います。
- Process Creation Flags の頁には、受け継ぎのことは書いてありません。

**元の URL：**
- https://learn.microsoft.com/en-us/windows/win32/procthread/scheduling-priorities
- https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/nf-processthreadsapi-setpriorityclass

**分からない（訳）：** メモリの優先度と入出力の優先度が子に受け継がれるかどうかは分かりません。メモリの優先度の頁には受け継ぎのことが書いてなく、入出力の優先度の頁は 404 で読めなかったためです。

---
この紙は読むだけなので、別の書類は作っていません。
