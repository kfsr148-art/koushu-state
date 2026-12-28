# 1750 写しの印を壊して、両方向で直るかを見る（枠 1144 足し3・二代目の側）

二代目のパソコン（role が second）だけで回す。本物の koushu-state の写し（~\Desktop\mahjong\koushu-state）には触らない。印を壊すのは、この紙で新しく作る小さな置き場（~\shirushi-tameshi-w1144）の中だけ。予定の仕事 ClaudeShirushiNaoshi は変えない・止めない。台本 ~\.claude\shirushi-naoshi.ps1 は書き換えない（ireru10 で置いた物をそのまま呼ぶ）。

呼び方はどれも PowerShell 5.1：`powershell -NoProfile -ExecutionPolicy Bypass -File "$env:USERPROFILE\.claude\shirushi-naoshi.ps1" …`

## 段 A：二代目が壊れた形（一代目が直しを送り、二代目が直す）

1. `$T = "$env:USERPROFILE\shirushi-tameshi-w1144"` として、`$T\a\.git\refs\heads\main` と `$T\a\.git\refs\remotes\origin\main` の二つのファイルを作り、どちらも「0 を40字＋改行」だけにする（ASCII）。`$T\rootA` も作る（空のフォルダ）。
2. 壊した刻（`Get-Date -Format 'yyyy-MM-dd HH:mm:ss'`）を控え、すぐに結果の紙 `kekka/1750a-kowashita.md` を一枚載せる（中身は「壊した刻：〈刻〉」の一行だけ）。一代目はこれを見てから直しを送る。
3. 30 秒おきに `-Me ni -Repo "$T\a" -Root "$T\rootA"` で台本を一回ずつ呼ぶ（-NowEpoch は付けない）。毎回、出た行と、`$T\a\.git\refs\heads\main` の中身の頭 9 字を控える。
4. 二つのファイルが 0 でない40字（GitHub の main と同じ）になったら止める。その刻を「戻った刻」とする。20 分たっても戻らなければ止めて「戻らなかった」と書く。`$T\rootA\shirushi-naoshi.log` の行と、`$T\a\.git\refs\heads\` の中のファイルの名（.bak-shirushi- の写しが出来たか）も控える。

## 段 B：一代目が壊れた形（二代目が直しを送る）

5. 段 A が終わってから。`$T\b` を空のフォルダで作り、`$T\rootB` も作る。
6. 今の刻を秒（1970 年からの UTC）で取り、それに 3700 を足した数を `$N` にする（main の新しい commit が 60 分より古く見える作り値。本当には待たない）。
7. `-Me ni -Repo "$T\b" -Root "$T\rootB" -NowEpoch $N` で台本を一回だけ呼ぶ。呼んだ刻（本当の時計）を「送った刻」として控え、出た行を控える。`okutta` の行が出れば送れている。`$T\b` は空なので、自分宛ての直しを読んでも何も書き換わらない（naoshita 0 の行は出てよい）。
8. 一回だけ。二度呼ばない。

## 結果の紙

`kekka/1750-shirushi-futatsu.md` に、段 A（壊した刻・各回の出た行と頭 9 字・戻った刻・log の行・.bak の有無）と段 B（送った刻・出た行）を書く。始めた刻と終えた刻も。落ちた・できなかった時はその訳を書く。`$T` のフォルダは消さずに残す（一代目が後で見比べる）。

## 守る事

tsugi.md の「守る事」をそのまま。押すのは枝 nidaime の kekka/ の二枚だけ。本物の置き場の印・予定の仕事・許しには触らない。
