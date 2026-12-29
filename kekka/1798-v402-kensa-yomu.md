# kekka 1798-v402-kensa-yomu.md

2026-12-29 20:45 / machine: second

済み

**落ちた**（52508118617・v402・12a9fb1d7 は conclusion: failure、11:17:50Z＝20:17:50 に終わっています）

この紙は読むだけだったので、何も変えず、commit も押しもしていません。koushu-handan の作業の木にも触っていません。gh・git・grep・curl で読んだだけなので、門は一つも走らせていません。

## 1. 52508118617 の終わり方
- 全体：completed / failure（20:11:27 に始まり、20:17:50 に終わった）
- 通った仕事：scope、check（種類:panel）、声の漏れ九つ（osaka・std・miyazaki・aomori・kyoto・hakata・bushi・okinawa・yoji）
- 落ちた仕事：
  - パネルとウィジェット（A）：widget-check.js は通り、panel-check.js で落ちた（3m1s）
  - パネルとウィジェット（B）：panel-check.js で落ちた（2m52s）。widget-check.js は走っていない
- 飛ばされた仕事：印（check-pass）を進める、deploy。このため v402 は配信されていません。

## 2. 落ちた試し（--log-failed からそのまま）
```
(A)  ✗ 読み印の呼びが増えた／変わった（yomuSend() 2 箇所）
(A) FAIL 1件
(B)  ✗ ゲージの箱・釦・三行の並びか hidden が違う／字の箱が残っている（63406・67320・63621・-1）
(B)  ✗ 枠 862：異変の物差しの字面が無い
(B)  ✗ 枠 1094：しまうと箱から溜まった方へ移る（期待 箱 2・溜まった 2・送り ihenshimau ia・実際 箱 2・溜まった 2・送り ihengamen 見出しの帯の字|ihenshimau ia）
(B) FAIL 3件
```
- 原因の見立て：v402 の変え事（版の行と版の数だけ）が原因ではありません。一つ前の v401（2ebc44bfb）で見渡しを外し、ihengamen を足しましたが、2ebc44bfb には自分の走りがありません（`gh run list --commit 2ebc44bfb` は空）。そのため v401 の変え事は、この走りで初めて検査されました。四つの ✗ は、どれも v401 で消した物・足した物に当たります。
- 直す所の一つ：`panel-check.js:2069`（枠 862 の条件）。ここは `st = ihenView().box.map(function (r) { return r.t; })` を探しますが、これは v401 で外した見渡しの中にあった字面で、いまの panel.html では 0 件です。同じ条件の他の三つの字面は panel.html に 1 件ずつ残っています。この条件を外せば、枠 862 の ✗ は消える見込みです。
- 残りの三つも同じ型に見えます。
  - `panel-check.js:3035`：yomuSend の数え方は 3 箇所を待っているが、見渡しを外して 2 箇所になった
  - `panel-check.js:108`：画面の異変が先に ihengamen を送るので、`sent[0]` が `ihenshimau ia` にならない
  - ゲージの箱の試しは、どの行かまだ確かめていません。

## 3. 一つ前の 52507330665（29320aac7）
completed / success。仕事は全部通り、check-pass の印も進み、deploy（種類:panel）も 2m23s で通りました。公開の v400 はこの走りの物です。

## 4. 公開の panel-ver.txt
`https://kfsr148-art.github.io/koushu-handan/panel-ver.txt`（取り置きを避けて読んだ）の字は **`400`** でした。読んだ刻は 2026-12-29 20:46:09（+0900）です。v401 も v402 も、まだ公開に出ていません。

MARK: OWARI
