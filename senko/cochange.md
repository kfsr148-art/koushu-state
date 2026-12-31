# 一緒に変わる組（センコ用・数えて知らせるだけ）

書いた刻：2026-12-31 15:38（日本時間）
見る範囲：直近90日の commit 623 件・ファイル 16 本
読み方：「A を直した commit の何割で B も直されたか」。5回以上直された A で7割以上の組だけ並べる。

## いつも一緒に変わる組（A→B・割合・A の直しの数）

- panel-ver.txt → panel.html｜100%（269／269）
- ver.txt → koushu-handan.html｜100%（211／211）
- panel-core.js → panel-ver.txt｜100%（204／204）
- panel-core.js → panel.html｜100%（204／204）
- serifu.txt → koushu-handan.html｜99%（185／186）
- serifu-adv.txt → serifu.txt｜98%（183／186）
- serifu.txt → serifu-adv.txt｜98%（183／186）
- serifu-adv.txt → koushu-handan.html｜98%（182／186）
- serifu.txt → ver.txt｜97%（181／186）
- koushu-handan.html → ver.txt｜97%（211／218）
- panel.html → panel-ver.txt｜96%（269／281）
- serifu-adv.txt → ver.txt｜96%（178／186）
- panel-core.js → panel-check.js｜88%（179／204）
- advice-tone-core.js → koushu-handan.html｜87%（47／54）
- panel-check.js → panel.html｜87%（218／251）
- ver.txt → serifu.txt｜86%（181／211）
- panel-check.js → panel-ver.txt｜85%（214／251）
- koushu-handan.html → serifu.txt｜85%（185／218）
- ver.txt → serifu-adv.txt｜84%（178／211）
- koushu-handan.html → serifu-adv.txt｜83%（182／218）
- advice-tone-core.js → serifu-adv.txt｜81%（44／54）
- advice-tone-core.js → serifu.txt｜81%（44／54）
- advice-tone-core.js → ver.txt｜80%（43／54）
- panel-ver.txt → panel-check.js｜80%（214／269）
- panel.html → panel-check.js｜78%（218／281）
- panel-ver.txt → panel-core.js｜76%（204／269）
- panel.html → panel-core.js｜73%（204／281）
- panel-check.js → panel-core.js｜71%（179／251）

## 直近3日の直しで、片方だけ変わった物（A→B が8割以上の組で、A だけ変わった commit）

- 12/30 20:46 5936e3ca8 panel 枠 1238・1234：鳴らし直すの一覧は鳴らしても残った物だけ（stallView・30分と45分の決め）／見張りの重さで数えを切り上げた時は「途中まで数えた」の行を｜panel-check.js は変わったが panel.html は変わっていない（いつもは 87% で一緒）
- 12/30 20:46 5936e3ca8 panel 枠 1238・1234：鳴らし直すの一覧は鳴らしても残った物だけ（stallView・30分と45分の決め）／見張りの重さで数えを切り上げた時は「途中まで数えた」の行を｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 85% で一緒）
- 12/29 22:16 47603d0bc w1219-kensa-2：panel-check の三つ並び（二段目）が v406 で外した空き #akiShots を測っていたのを「並べ直す」（#btnNarabe）に合わせ｜panel-check.js は変わったが panel.html は変わっていない（いつもは 87% で一緒）
- 12/29 22:16 47603d0bc w1219-kensa-2：panel-check の三つ並び（二段目）が v406 で外した空き #akiShots を測っていたのを「並べ直す」（#btnNarabe）に合わせ｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 85% で一緒）
- 12/29 22:12 f1d839e17 w1222 endat：全部の終わり（fullEndAt）を残っている枠が全部終わる刻にする（foot.allList の今でない行＋直に置いた紙を台ごとに一件ずつ・二代目の紙一枚｜panel-check.js は変わったが panel.html は変わっていない（いつもは 87% で一緒）
- 12/29 22:12 f1d839e17 w1222 endat：全部の終わり（fullEndAt）を残っている枠が全部終わる刻にする（foot.allList の今でない行＋直に置いた紙を台ごとに一件ずつ・二代目の紙一枚｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 85% で一緒）
- 12/29 20:10 12a9fb1d7 panel v402 画面の下に漏れた字を外し版の行を p だけに戻す（枠 1210・本人 12-29 19:58）｜panel-core.js は変わったが panel-check.js は変わっていない（いつもは 88% で一緒）
- 12/28 20:05 74b5b2397 v1655 serifu-adv.txt の版の行を v1655 に（v1655 の commit で書き忘れた分）｜serifu-adv.txt は変わったが serifu.txt は変わっていない（いつもは 98% で一緒）
- 12/28 20:05 74b5b2397 v1655 serifu-adv.txt の版の行を v1655 に（v1655 の commit で書き忘れた分）｜serifu-adv.txt は変わったが koushu-handan.html は変わっていない（いつもは 98% で一緒）
- 12/28 20:05 74b5b2397 v1655 serifu-adv.txt の版の行を v1655 に（v1655 の commit で書き忘れた分）｜serifu-adv.txt は変わったが ver.txt は変わっていない（いつもは 96% で一緒）
- 12/28 19:37 9d778c280 v1655 探偵の帳面：犯人が置いた偽の物証・帳面の端のネルソンと座礁の幕（枠 1133・足し8。v1654 の乗船の幕と幕切れを畳む分を含む）｜serifu.txt は変わったが serifu-adv.txt は変わっていない（いつもは 98% で一緒）
- 12/28 19:37 9d778c280 v1655 探偵の帳面：犯人が置いた偽の物証・帳面の端のネルソンと座礁の幕（枠 1133・足し8。v1654 の乗船の幕と幕切れを畳む分を含む）｜ver.txt は変わったが serifu-adv.txt は変わっていない（いつもは 84% で一緒）
- 12/28 19:37 9d778c280 v1655 探偵の帳面：犯人が置いた偽の物証・帳面の端のネルソンと座礁の幕（枠 1133・足し8。v1654 の乗船の幕と幕切れを畳む分を含む）｜koushu-handan.html は変わったが serifu-adv.txt は変わっていない（いつもは 83% で一緒）
