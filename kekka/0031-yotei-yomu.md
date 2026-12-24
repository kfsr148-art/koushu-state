# kekka 0031-yotei-yomu.md

2026-12-25 02:12 / machine: second

済み

# 0031 二代目の予定の仕事の決めを読む — 結果

読むだけで済ませました。予定の仕事は変えず、止めず、走らせていません。ファイルの書き込みや PUT もしていません。

## 1. 名に nidaime を含む仕事
- **ClaudeNidaime**（1 件だけ）

## 2. 設定
| 項目 | 値 |
|---|---|
| State | Running（今のこの回が走っている最中と見られます） |
| Settings.ExecutionTimeLimit | **PT25M**（25 分） |
| Settings.MultipleInstances | **IgnoreNew**（走っている間に次の起動が来ても捨てる） |
| Triggers | MSFT_TaskTimeTrigger（時刻の起動）1 つ。有効。Repetition.Interval = **PT10M**（10 分おき）。Duration は空なので、繰り返しは無期限 |
| Principal.LogonType | Interactive |
| Principal.RunLevel | Limited（管理者の権限なし） |

## 3. Get-ScheduledTaskInfo
- LastRunTime：2026/12/25 2:12:12
- LastTaskResult：**267009**（0x41301。「仕事は今走っている」という意味で、失敗ではありません）
- NextRunTime：2026/12/25 2:22:22

## 4. 動かす物
- Execute は **wscript.exe** です。powershell.exe を直接呼ぶのではなく、包みを通して動かしています。引数は書きません。

## 5. 紙その 5 との差
- **紙その 5 の「23 分で切る」は、ExecutionTimeLimit の 25 分より 2 分早いので、合っています。** 回が自分で先に終わり、予定の仕事の強制の止めには当たりません。

**補足：** 起動は 10 分おきで、設定は IgnoreNew です。そのため、1 回が 23 分いっぱいまで走ると、その間に来る次の 2 回の起動（+10 分と +20 分）は捨てられます。次に動くのは +30 分の起動です。

待ちに戻ります。
