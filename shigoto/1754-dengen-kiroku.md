<!-- yomu-dake -->
# 1754 二代目のこの三日の起動と電源の出来事を並べる（読むだけ・枠 1034）

二代目のパソコン（role が second）だけで回す。10 分以内。

## 調べる事

1. `Get-WinEvent -FilterHashtable @{LogName='System'; Id=41,1074,6005,6006,6008; StartTime=(Get-Date).AddDays(-3)}` を出す。
2. 一件ずつ、刻・Id・出した元（ProviderName）を取る。1074 だけは、再起動か停止かの別も取る（Message の中の「再起動」「シャットダウン」の語で分ける）。

## 書く形

`kekka/1754-dengen-kiroku.md` に、刻の古い順で表を一つ書く。41 と 6008（思いがけない落ち）の数を一行で書く。調べた刻も書く。

## 書かない物

Message の全文・利用者の名・パソコンの名は書かない。何も止めない・変えない・再起動しない。押すのは枝 nidaime の kekka/ のこの一枚だけ。tsugi.md の「守る事」もそのまま守る。
