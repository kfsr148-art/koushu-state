# 一緒に変わる組（センコ用・数えて知らせるだけ）

書いた刻：2026-12-02 11:50（日本時間）
見る範囲：直近90日の commit 383 件・ファイル 16 本
読み方：「A を直した commit の何割で B も直されたか」。5回以上直された A で7割以上の組だけ並べる。

## いつも一緒に変わる組（A→B・割合・A の直しの数）

- panel-ver.txt → panel.html｜100%（181／181）
- serifu-adv.txt → serifu.txt｜100%（108／108）
- serifu.txt → serifu-adv.txt｜100%（108／108）
- panel-core.js → panel-ver.txt｜100%（84／84）
- panel-core.js → panel.html｜100%（84／84）
- ver.txt → koushu-handan.html｜98%（129／131）
- serifu-adv.txt → koushu-handan.html｜98%（106／108）
- serifu.txt → koushu-handan.html｜98%（106／108）
- serifu-adv.txt → ver.txt｜97%（105／108）
- serifu.txt → ver.txt｜97%（105／108）
- koushu-handan.html → ver.txt｜96%（129／134）
- panel.html → panel-ver.txt｜95%（181／190）
- panel-view.js → panel-ver.txt｜90%（36／40）
- panel-view.js → panel.html｜90%（36／40）
- panel-check.js → panel.html｜88%（119／136）
- advice-tone-core.js → koushu-handan.html｜87%（40／46）
- panel-check.js → panel-ver.txt｜86%（117／136）
- panel-view.js → panel-check.js｜85%（34／40）
- voice-used.txt → voice-advice-dial.json｜83%（19／23）
- advice-tone-core.js → serifu-adv.txt｜80%（37／46）
- advice-tone-core.js → serifu.txt｜80%（37／46）
- ver.txt → serifu-adv.txt｜80%（105／131）
- ver.txt → serifu.txt｜80%（105／131）
- panel-core.js → panel-check.js｜80%（67／84）
- koushu-handan.html → serifu-adv.txt｜79%（106／134）
- koushu-handan.html → serifu.txt｜79%（106／134）
- advice-tone-core.js → ver.txt｜78%（36／46）
- panel-view.js → panel-core.js｜73%（29／40）

## 直近3日の直しで、片方だけ変わった物（A→B が8割以上の組で、A だけ変わった commit）

- 12/1 19:12 c6fa40128 panel v293：直しの輪の一行を見出しから外し、くわしくの中に「助言の文で、まだ直っていない所」の件数・型ごとの内訳（分かる言葉）・見本を出す（元は雲の見本の篩）（枠 四百五｜panel-view.js は変わったが panel-check.js は変わっていない（いつもは 85% で一緒）
- 12/1 18:38 167182021 panel v291：棚の各件に組（モデル・エフォート・窓か雲か下請けか）・見積もり（週％・Fable％）・元（実測N件か目安）を出し、未見積もりは合計に入れずに数を出す（枠 四百｜panel-view.js は変わったが panel-check.js は変わっていない（いつもは 85% で一緒）
- 12/1 16:14 a7adeb946 panel-view：1セッション≒棚と予定%を今の組（モデル・エフォート）の実測から（3件に満たなければ全部の組で出し basis に目安）・画面の字は変えない（枠 四百四十六）｜panel-view.js は変わったが panel-ver.txt は変わっていない（いつもは 90% で一緒）
- 12/1 16:14 a7adeb946 panel-view：1セッション≒棚と予定%を今の組（モデル・エフォート）の実測から（3件に満たなければ全部の組で出し basis に目安）・画面の字は変えない（枠 四百四十六）｜panel-view.js は変わったが panel.html は変わっていない（いつもは 90% で一緒）
- 12/1 16:14 a7adeb946 panel-view：1セッション≒棚と予定%を今の組（モデル・エフォート）の実測から（3件に満たなければ全部の組で出し basis に目安）・画面の字は変えない（枠 四百四十六）｜panel-view.js は変わったが panel-check.js は変わっていない（いつもは 85% で一緒）
- 12/1 02:13 4c6feca81 panel v287：見出しの帯の余白を詰める（猫を行の高さの勘定から外す・雲の検査の落ちの直し・枠 四百三十九）｜panel.html は変わったが panel-ver.txt は変わっていない（いつもは 95% で一緒）
- 11/30 21:30 67256169d panel-view：パネルに出すヨシ待ちは、問いの札が一覧に入った印だけ（枠 四百三十八・棚54）と報告｜panel-view.js は変わったが panel-ver.txt は変わっていない（いつもは 90% で一緒）
- 11/30 21:30 67256169d panel-view：パネルに出すヨシ待ちは、問いの札が一覧に入った印だけ（枠 四百三十八・棚54）と報告｜panel-view.js は変わったが panel.html は変わっていない（いつもは 90% で一緒）
- 11/30 21:30 67256169d panel-view：パネルに出すヨシ待ちは、問いの札が一覧に入った印だけ（枠 四百三十八・棚54）と報告｜panel-view.js は変わったが panel-check.js は変わっていない（いつもは 85% で一緒）
- 11/29 11:51 b8921fb13 panel-check：様子を写すの「順番待ち」は字を変えていないので検査を元へ（枠 四百三十）｜panel-check.js は変わったが panel.html は変わっていない（いつもは 88% で一緒）
- 11/29 11:51 b8921fb13 panel-check：様子を写すの「順番待ち」は字を変えていないので検査を元へ（枠 四百三十）｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 86% で一緒）
