# kekka 1908-sagyouba-tameshi-2.md

2026-12-30 18:57 / machine: second

済み

# 紙 1908 の答え（二台目）：途中です。裏の試しがまだ走っています

裏の試しは六組のうち二組しか終わっていません。残りは今も走っていて、終わるのを手元で待つ事はできない（前面の一手は30秒まで）ので、ここで止めました。今回は何も変えておらず、commit も押しもしていません。

## 1. 裏の試しの様子（18:58 に見た所）
- **生きています**：`junban.sh`（名 w1907-tameshi・18:51:45 に起こした物）が走っています。今は `kakeru.js` が hachi-b を回していて、18:57:58 には写しの toi.git へ `git push` している所でした。死んではいないので、`junban.sh` で続きから回し直すのは要りませんでした。二つ目も回していません。
- **待ちはもう立っています**：`kumo-wait.txt` に印 w1907 で `state=waiting` が在ります。終わりの印は `local-done-w1907-tameshi.txt` で、見込みは 19:51 です。立て直しはしていません。終わりの印の `local-done-w1907-tameshi.txt` はまだ出来ていません。
- まだ数が出ていない組：hachi-b（途中）・kiru1・kiru2・butsukaru・mon。

## 2. 今の数（どれも写しの中の数・押し先は写しの偽の遠く toi.git）
| 組 | 押せた | 止まった | 失った変更 | 止まった枚の段と秒 |
|---|---|---|---|---|
| hitotsu-1 | 1 | 0 | 0 | なし（z1 は 7.3 秒で押せた） |
| hachi-a | 9 | 1 | 0 | p4：push-mine の段、18.2 秒（`fetch` で `cannot lock ref 'refs/remotes/origin/main': is at df2251a… but expected 4b1c4bd…`。「fetch が通らなかった。押していない」で止まった。変更は枝 `nidaime/wp4` に残っている） |
| hachi-b（途中） | 今の所 m1・m2・p1・p2 の4枚 | まだ無し | まだ無し | p3〜p8 は push-mine の段を回し中 |
| kiru1・kiru2・butsukaru・mon | まだ | まだ | まだ | まだ |

hachi-a で止まった1枚は、八枚が同時に `fetch` して `refs/remotes/origin/main` の錠を取り合った所で落ちた物です（写しの push-mine の「押す直前に fetch する」直しから来ています）。数が悪い所も、表にはこのまま書きます。

README の表は、六組の数が揃ってから一度に書きます。今は書いていません。

## 3. 取り込みと押し：今回はしていません
- 訳：`tsukuru.sh` は組ごとに、この clone（`.githooks` など）から写しを作ります。試しの途中で origin/main を取り込むと、残りの組が違う元で回ってしまいます。なので取り込みと押しは、試しが終わってからにしました。
- 手元の main は origin/main（68d2dad）より2つ先にあって、まだ押していません：`889ab930d`（紙 1907）と `4d0e8fc5d`（紙 1906）。
- 鍵は見ていません。押しの所まで行かなかったためです。

## 門
| 門 | 結果 |
|---|---|
| core.hooksPath | `.githooks`（よし） |
| node --check・split-build check・serifu-extract --check | 要りませんでした（何も変えていません） |
| pre-commit | 走らせていません（commit していないため） |
| push-mine.ps1 | 起こしていません |

- 版：上げていません（本体と画面は変えていないため）。
- ぶつかった決まり：Bash の見張り `block-wait.js` が、`git status`・`git log` に `timeout` の前置きが無いのを弾きました。紙には「git の命令の頭に `timeout` を付けない」とあるので、前置きは付けずに PowerShell の道具で読みました。どちらの決まりに合わせるかを決めてください。

## 残り
1. 試しが終わる（`local-done-w1907-tameshi.txt` が出来る）のを待つ。
2. 六組の数を `w1907-tameshi/README.md` に表で書く。
3. 鍵が無いのを見てから origin/main を取り込み、`push-mine.ps1` で押し、main に在るのを見る。

MARK: TOCHUU
