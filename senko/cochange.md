# 一緒に変わる組（センコ用・数えて知らせるだけ）

書いた刻：2026-12-04 17:00（日本時間）
見る範囲：直近90日の commit 388 件・ファイル 16 本
読み方：「A を直した commit の何割で B も直されたか」。5回以上直された A で7割以上の組だけ並べる。

## いつも一緒に変わる組（A→B・割合・A の直しの数）

- panel-ver.txt → panel.html｜100%（177／177）
- serifu-adv.txt → serifu.txt｜100%（114／114）
- serifu.txt → serifu-adv.txt｜100%（114／114）
- panel-core.js → panel-ver.txt｜100%（85／85）
- panel-core.js → panel.html｜100%（85／85）
- ver.txt → koushu-handan.html｜99%（135／137）
- serifu-adv.txt → koushu-handan.html｜98%（112／114）
- serifu.txt → koushu-handan.html｜98%（112／114）
- serifu-adv.txt → ver.txt｜97%（111／114）
- serifu.txt → ver.txt｜97%（111／114）
- koushu-handan.html → ver.txt｜96%（135／140）
- panel.html → panel-ver.txt｜95%（177／186）
- panel-view.js → panel-ver.txt｜90%（36／40）
- panel-view.js → panel.html｜90%（36／40）
- panel-check.js → panel.html｜88%（115／131）
- advice-tone-core.js → koushu-handan.html｜87%（41／47）
- panel-check.js → panel-ver.txt｜86%（113／131）
- panel-view.js → panel-check.js｜85%（34／40）
- voice-used.txt → voice-advice-dial.json｜83%（24／29）
- ver.txt → serifu-adv.txt｜81%（111／137）
- ver.txt → serifu.txt｜81%（111／137）
- advice-tone-core.js → serifu-adv.txt｜81%（38／47）
- advice-tone-core.js → serifu.txt｜81%（38／47）
- koushu-handan.html → serifu-adv.txt｜80%（112／140）
- koushu-handan.html → serifu.txt｜80%（112／140）
- panel-core.js → panel-check.js｜80%（68／85）
- advice-tone-core.js → ver.txt｜79%（37／47）
- panel-view.js → panel-core.js｜73%（29／40）
- voice-advice-dial.json → voice-used.txt｜71%（24／34）

## 直近3日の直しで、片方だけ変わった物（A→B が8割以上の組で、A だけ変わった commit）

- 12/4 14:21 a860d97dc 枠 507：本体が一度も呼ばない方言の声 23811本（421.7MB）を公開から外し枝 voice-archive に残した（公開 928→508MB・台帳の欠け 0）｜voice-used.txt は変わったが voice-advice-dial.json は変わっていない（いつもは 83% で一緒）
- 12/1 19:12 c6fa40128 panel v293：直しの輪の一行を見出しから外し、くわしくの中に「助言の文で、まだ直っていない所」の件数・型ごとの内訳（分かる言葉）・見本を出す（元は雲の見本の篩）（枠 四百五｜panel-view.js は変わったが panel-check.js は変わっていない（いつもは 85% で一緒）
- 12/1 19:12 c6fa40128 panel v293：直しの輪の一行を見出しから外し、くわしくの中に「助言の文で、まだ直っていない所」の件数・型ごとの内訳（分かる言葉）・見本を出す（元は雲の見本の篩）（枠 四百五｜panel-core.js は変わったが panel-check.js は変わっていない（いつもは 80% で一緒）
- 12/1 18:41 46f817412 panel v292：雲に渡した棚の件が0件の時は棚の釦の「雲 0件・0%」を出さない（枠 四百五十二の決め足し）｜panel-core.js は変わったが panel-check.js は変わっていない（いつもは 80% で一緒）
- 12/1 18:38 167182021 panel v291：棚の各件に組（モデル・エフォート・窓か雲か下請けか）・見積もり（週％・Fable％）・元（実測N件か目安）を出し、未見積もりは合計に入れずに数を出す（枠 四百｜panel-view.js は変わったが panel-check.js は変わっていない（いつもは 85% で一緒）
- 12/1 18:38 167182021 panel v291：棚の各件に組（モデル・エフォート・窓か雲か下請けか）・見積もり（週％・Fable％）・元（実測N件か目安）を出し、未見積もりは合計に入れずに数を出す（枠 四百｜panel-core.js は変わったが panel-check.js は変わっていない（いつもは 80% で一緒）
