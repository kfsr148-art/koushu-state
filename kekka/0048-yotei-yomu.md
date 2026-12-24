# kekka 0048-yotei-yomu.md

2026-12-25 08:22 / machine: second

済み

**窓が閉じた後に新しい窓が起きる形になっているか：なっている。**
ClaudeRevive は 1 分ごとに起きる形で、Ready のまま動いています。直近の 12-25 08:22 の走りも結果は 0（うまく終わった）で、次は 08:23 です。ClaudeCodeAtLogon はログオンの時に一度だけ走る予定で、窓が閉じた後に起こすのは ClaudeRevive の 1 分ごとの走りです。ただし、ClaudeRevive が「窓が無い時だけ起こす」かどうかは、中の命令を読まないと分からないので、ここでは確かめていません。予定の側から見て、起こす形が生きていることだけを確かめました。

## 1. 予定の様子

| 予定 | State | LastRunTime | LastTaskResult | NextRunTime |
|---|---|---|---|---|
| ClaudeCodeAtLogon | Ready | 2026-12-24 21:26:26 | 0x0（うまく終わった） | 空（次のログオンまで無し） |
| ClaudeRevive | Ready | 2026-12-25 08:22:22 | 0x0（うまく終わった） | 2026-12-25 08:23:23 |

二つとも、走りそびれた回（NumberOfMissedRuns）は 0 回です。読んだ刻は 12-25 08:23 です。

## 2. きっかけと Settings

| 予定 | きっかけの種類 | 繰り返しの間 | MultipleInstances | ExecutionTimeLimit | RestartCount |
|---|---|---|---|---|---|
| ClaudeCodeAtLogon | ログオン時 | 無し | IgnoreNew | PT0S（時間の切りなし） | 0 |
| ClaudeRevive | 決まった刻（2026-09-11 から） | PT1M（1 分ごと・終わりの刻なし） | IgnoreNew | PT2M（2 分で止める） | 3（1 分おき） |

- 二つとも、電池で動いている時に止まる設定にはなっていません。走りそびれを後から取り戻す設定（StartWhenAvailable）は切ってあります。
- 二つとも、ログオンしている人として、普通の権限で走ります。
- IgnoreNew なので、前の走りがまだ続いている時は新しい走りを始めません。ClaudeRevive は 2 分で切られるので、続けて走らなくなることはありません。

## 3. Task Scheduler の記録（直近 2 日）

| 刻 | Id | Message の頭 80 字 |
|---|---|---|
| 読めない | — | — |

訳：Microsoft-Windows-TaskScheduler/Operational の記録が、この機械では切ってあります（IsEnabled=False）。そのため中身は一行も無く、Get-WinEvent は「当てはまる行が無い」と返しました。記録を入れるのは設定を変えることになるので、触っていません。

予定の情報と記録を読んだだけで、何も書き替えていません。何も走らせず、止めず、予定も足していません。
