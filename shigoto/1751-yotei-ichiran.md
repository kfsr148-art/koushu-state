<!-- yomu-dake -->
# 1751 二代目の予定の仕事を一覧に書き出す（読むだけ・枠 1034）

二代目のパソコン（role が second）だけで回す。20 分以内。

## 調べる事

1. PowerShell 5.1 で `Get-ScheduledTask | Where-Object { $_.TaskName -like 'Claude*' }` を出し、名ごとに `Get-ScheduledTaskInfo` の LastRunTime・LastTaskResult・NextRunTime と State を取る。
2. 名・状態・最後に走った刻・最後の結果（数）・次の刻を一行ずつ並べる。
3. LastTaskResult が 0 でも 267009（走っている）でもない物には、印「★」を付ける。

## 書く形

`kekka/1751-yotei-ichiran.md` に表を一つと、★の数を一行で書く。始めた刻と終えた刻も書く。

## 書かない物

仕事の中身（Actions の引数）は書かない（番地や名前が混ざるかもしれないため）。予定の仕事を止めない・変えない・走らせない。押すのは枝 nidaime の kekka/ のこの一枚だけ。tsugi.md の「守る事」もそのまま守る。
