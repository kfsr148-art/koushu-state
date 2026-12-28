<!-- yomu-dake -->
# 1755 二代目のいまの重さを数える（読むだけ・枠 1034）

二代目のパソコン（role が second）だけで回す。10 分以内。

## 調べる事

1. `Get-CimInstance Win32_Processor` の LoadPercentage を 3 回（10 秒おき）取る。
2. `Get-Process` を CPU の多い順に 5 つ並べ、名と CPU 秒と使っているメモリ（MB）を取る。
3. 空きメモリ（MB）を一回取る。

## 書く形

`kekka/1755-cpu-omosa.md` に、1 の三つの数、2 の表、3 の数を書く。調べた刻も書く。

## 書かない物

窓の題・道・利用者の名は書かない（プロセスの名だけ）。何も止めない・変えない。押すのは枝 nidaime の kekka/ のこの一枚だけ。tsugi.md の「守る事」もそのまま守る。
