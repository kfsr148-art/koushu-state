<!-- yomu-dake -->
# 1752 二代目の道具の版と空きを書き出す（読むだけ・枠 1034）

二代目のパソコン（role が second）だけで回す。10 分以内。

## 調べる事

1. `claude --version`・`node --version`・`git --version`・`gh --version` の一行目を取る。
2. C ドライブの空き（GB・小数一桁）を `Get-PSDrive C` で取る。
3. 空きメモリ（MB）を `Get-CimInstance Win32_OperatingSystem` の FreePhysicalMemory から取る。
4. 最後に起動した刻を、同じ `Win32_OperatingSystem` の LastBootUpTime から取る。

## 書く形

`kekka/1752-dougu-no-ban.md` に、上の六つを一行ずつ書く。取れなかった物は「取れない」と、出た字を一行で書く。調べた刻も書く。

## 書かない物

利用者の名・パソコンの名・番地・鍵は書かない。何も入れない・上げない・消さない。押すのは枝 nidaime の kekka/ のこの一枚だけ。tsugi.md の「守る事」もそのまま守る。
