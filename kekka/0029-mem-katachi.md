# kekka 0029-mem-katachi.md

2026-12-25 01:42 / machine: second

済み

# 0029 二代目の空きメモリの形（読むだけ）

二代目の空きは 3 回とも 570 MB の線より上でした。一番少なかったのは 1 回目の 605 MB で、線との差は 35 MB です。30 MB の幅のすぐ外にあたります。何も閉じず、変えず、消していません。

## 1. 測った数（物理メモリは全部で 3970 MB）

| 回 | 時刻 | 空きメモリ | ページファイルの空き（FreeVirtualMemory） |
|---|---|---|---|
| 1 回目 | 01:43:34 | 605 MB | 2558 MB |
| 2 回目（約 5 分後） | 01:48:47 | 765 MB | 2716 MB |
| 3 回目（約 10 分後） | 01:53:49 | 739 MB | 2660 MB |

使っている量の多い順の 8 本（WorkingSet、MB）：

| 順 | 1 回目 | 2 回目 | 3 回目 |
|---|---|---|---|
| 1 | MsMpEng 430 | MsMpEng 433 | MsMpEng 430 |
| 2 | claude 215 | claude 216 | claude 212 |
| 3 | claude 149 | svchost 106 | svchost 106 |
| 4 | svchost 106 | explorer 100 | explorer 100 |
| 5 | powershell 105 | dwm 88 | dwm 96 |
| 6 | explorer 100 | SearchApp 84 | powershell 86 |
| 7 | powershell 92 | remoting_network 80 | SearchApp 84 |
| 8 | dwm 90 | OneDrive 68 | remoting_network 80 |

## 2. 空きの一番少ない・一番多い・差

- 空きメモリ：一番少ない 605 MB、一番多い 765 MB、差 160 MB。
- ページファイルの空き：一番少ない 2558 MB、一番多い 2716 MB、差 158 MB。

紙その 5 の数と比べると：
- 一番少なかった 605 MB も線の 570 MB より上です。ただ差は 35 MB で、30 MB の幅の外にわずかに出ているだけです。
- 1 回目が低かったのは、この紙の仕事が測り始めに使っていた分が乗っていた為と思われます。この仕事の claude が 149 MB、この仕事が開いた powershell が 2 本で 105 MB と 92 MB です。この仕事の claude は 3 回目には 68 MB に減っていました。
- 仕事が 1 本走っただけで空きが 100〜160 MB ほど揺れます。30 MB の幅だと、線のあたりで休む・休まないが何度も切り替わる事がありそうです。これは 3 回だけ測った上での見立てで、確かめてはいません。

## 3. 1 回目と 3 回目で上の 8 本の顔ぶれは変わったか

変わりました。
- 抜けた物：claude 1 本（この紙の仕事の物。149 MB から 68 MB に減って外れた）と powershell 1 本。
- 入った物：SearchApp（84 MB）と remoting_network（80 MB）。
- 残った物：MsMpEng（Defender、430 MB 前後で一番大きい）、もう 1 本の claude（約 212〜216 MB）、svchost、explorer、dwm、powershell。

## 4. この紙の仕事のほかに claude や Edge が走っていたか

- claude：この紙の仕事のほかに 1 本走っていました（約 212〜216 MB）。その下に小さい claude がもう 1 本ついていました（約 32 MB）。claude の数は 3 回とも 3 本で、この仕事の物を除くと 2 本です。
- Edge（msedge）：3 回とも 0 本でした。

## 守った事

読むだけでした。ファイルの書き込み、commit、push、PUT、他のファイルを載せる事はしていません。名は exe の名だけを書き、窓の題・道・鍵・人の名は書いていません。
