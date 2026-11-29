# 一緒に変わる組（センコ用・数えて知らせるだけ）

書いた刻：2026-11-29 16:37（日本時間）
見る範囲：直近90日の commit 391 件・ファイル 16 本
読み方：「A を直した commit の何割で B も直されたか」。5回以上直された A で7割以上の組だけ並べる。

## いつも一緒に変わる組（A→B・割合・A の直しの数）

- panel-ver.txt → panel.html｜100%（180／180）
- serifu-adv.txt → serifu.txt｜100%（108／108）
- serifu.txt → serifu-adv.txt｜100%（108／108）
- panel-core.js → panel-ver.txt｜100%（77／77）
- panel-core.js → panel.html｜100%（77／77）
- ver.txt → koushu-handan.html｜99%（133／135）
- serifu-adv.txt → koushu-handan.html｜98%（106／108）
- serifu.txt → koushu-handan.html｜98%（106／108）
- serifu-adv.txt → ver.txt｜97%（105／108）
- serifu.txt → ver.txt｜97%（105／108）
- koushu-handan.html → ver.txt｜96%（133／138）
- panel.html → panel-ver.txt｜96%（180／188）
- panel-view.js → panel-check.js｜94%（33／35）
- panel-view.js → panel-ver.txt｜94%（33／35）
- panel-view.js → panel.html｜94%（33／35）
- advice-tone-core.js → koushu-handan.html｜87%（40／46）
- panel-check.js → panel.html｜86%（120／140）
- panel-check.js → panel-ver.txt｜84%（118／140）
- panel-core.js → panel-check.js｜82%（63／77）
- voice-used.txt → voice-advice-dial.json｜82%（18／22）
- advice-tone-core.js → serifu-adv.txt｜80%（37／46）
- advice-tone-core.js → serifu.txt｜80%（37／46）
- advice-tone-core.js → ver.txt｜78%（36／46）
- ver.txt → serifu-adv.txt｜78%（105／135）
- ver.txt → serifu.txt｜78%（105／135）
- koushu-handan.html → serifu-adv.txt｜77%（106／138）
- koushu-handan.html → serifu.txt｜77%（106／138）
- panel-view.js → panel-core.js｜74%（26／35）

## 直近3日の直しで、片方だけ変わった物（A→B が8割以上の組で、A だけ変わった commit）

- 11/29 11:51 b8921fb13 panel-check：様子を写すの「順番待ち」は字を変えていないので検査を元へ（枠 四百三十）｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 11/29 11:51 b8921fb13 panel-check：様子を写すの「順番待ち」は字を変えていないので検査を元へ（枠 四百三十）｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 11/27 17:41 37e7bc74c v1552：核と本体の写しを一致させる（commit していなかった lastConn の4行を v1552 に混ぜていたので、公開の本体と同じ形へ戻す・枠 四百四）｜advice-tone-core.js は変わったが koushu-handan.html は変わっていない（いつもは 87% で一緒）
- 11/27 17:41 37e7bc74c v1552：核と本体の写しを一致させる（commit していなかった lastConn の4行を v1552 に混ぜていたので、公開の本体と同じ形へ戻す・枠 四百四）｜advice-tone-core.js は変わったが serifu-adv.txt は変わっていない（いつもは 80% で一緒）
- 11/27 17:41 37e7bc74c v1552：核と本体の写しを一致させる（commit していなかった lastConn の4行を v1552 に混ぜていたので、公開の本体と同じ形へ戻す・枠 四百四）｜advice-tone-core.js は変わったが serifu.txt は変わっていない（いつもは 80% で一緒）
- 11/27 05:59 3800ff2e5 panel v278：題の行の高さを150pxに固定して下の釦が動かないようにした（雲の ⑤の二十六の二）｜panel.html は変わったが panel-ver.txt は変わっていない（いつもは 96% で一緒）
- 11/27 05:59 3800ff2e5 panel v278：題の行の高さを150pxに固定して下の釦が動かないようにした（雲の ⑤の二十六の二）｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 11/26 23:08 d0c1c5bad panel-check：v277 の置き場の検査を改行が LF でも合う形に（雲の取り出しは LF・枠 三百七十五）｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 11/26 23:08 d0c1c5bad panel-check：v277 の置き場の検査を改行が LF でも合う形に（雲の取り出しは LF・枠 三百七十五）｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
