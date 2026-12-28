<!-- yomu-dake -->
# 1756 二代目の予定の仕事の優先度を並べる（読むだけ・枠 1034）

二代目のパソコン（role が second）だけで回す。10 分以内。

## 調べる事

1. `Get-ScheduledTask | Where-Object { $_.TaskName -like 'Claude*' }` の名ごとに、Settings.Priority と Settings.MultipleInstances と Settings.ExecutionTimeLimit を取る。
2. 優先度が 7 以上（BelowNormal より低い）の物に印「★」を付ける。

## 書く形

`kekka/1756-yotei-yuusendo.md` に、名・優先度・重なりの扱い・時間の上限を一行ずつの表で書き、★の数を一行で書く。調べた刻も書く。

## 書かない物

仕事の中身（Actions の引数）は書かない。予定の仕事は変えない・止めない・走らせない。押すのは枝 nidaime の kekka/ のこの一枚だけ。tsugi.md の「守る事」もそのまま守る。
