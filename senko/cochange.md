# 一緒に変わる組（センコ用・数えて知らせるだけ）

書いた刻：2026-12-17 06:10（日本時間）
見る範囲：直近90日の commit 507 件・ファイル 16 本
読み方：「A を直した commit の何割で B も直されたか」。5回以上直された A で7割以上の組だけ並べる。

## いつも一緒に変わる組（A→B・割合・A の直しの数）

- panel-ver.txt → panel.html｜100%（197／197）
- ver.txt → koushu-handan.html｜100%（196／196）
- panel-core.js → panel-ver.txt｜100%（125／125）
- panel-core.js → panel.html｜100%（125／125）
- serifu-adv.txt → serifu.txt｜99%（170／171）
- serifu.txt → koushu-handan.html｜99%（170／171）
- serifu.txt → serifu-adv.txt｜99%（170／171）
- serifu-adv.txt → koushu-handan.html｜99%（169／171）
- serifu.txt → ver.txt｜97%（166／171）
- koushu-handan.html → ver.txt｜97%（196／203）
- serifu-adv.txt → ver.txt｜96%（165／171）
- panel.html → panel-ver.txt｜95%（197／208）
- panel-check.js → panel.html｜86%（145／168）
- advice-tone-core.js → koushu-handan.html｜86%（42／49）
- panel-core.js → panel-check.js｜85%（106／125）
- ver.txt → serifu.txt｜85%（166／196）
- ver.txt → serifu-adv.txt｜84%（165／196）
- panel-check.js → panel-ver.txt｜84%（141／168）
- koushu-handan.html → serifu.txt｜84%（170／203）
- koushu-handan.html → serifu-adv.txt｜83%（169／203）
- panel-view.js → panel-check.js｜81%（47／58）
- panel-view.js → panel-ver.txt｜81%（47／58）
- panel-view.js → panel.html｜81%（47／58）
- advice-tone-core.js → serifu-adv.txt｜80%（39／49）
- advice-tone-core.js → serifu.txt｜80%（39／49）
- advice-tone-core.js → ver.txt｜78%（38／49）
- panel-ver.txt → panel-check.js｜72%（141／197）

## 直近3日の直しで、片方だけ変わった物（A→B が8割以上の組で、A だけ変わった commit）

- 12/17 01:40 230e2e100 panel v332 枠 822：くわしくの枠の名も漢数字を数字に（lab が wakuNum を通す）・閉じた枠の台帳は数えない（job-sync count）｜panel-core.js は変わったが panel-check.js は変わっていない（いつもは 85% で一緒）
- 12/17 00:57 11e512e7b 枠 815・817・818：本人の一言が要る止まり（tomari の本人へ上げる・断られた命令）をパネルの異変に出し、tomari.js done で消す｜panel-view.js は変わったが panel-check.js は変わっていない（いつもは 81% で一緒）
- 12/17 00:57 11e512e7b 枠 815・817・818：本人の一言が要る止まり（tomari の本人へ上げる・断られた命令）をパネルの異変に出し、tomari.js done で消す｜panel-view.js は変わったが panel-ver.txt は変わっていない（いつもは 81% で一緒）
- 12/17 00:57 11e512e7b 枠 815・817・818：本人の一言が要る止まり（tomari の本人へ上げる・断られた命令）をパネルの異変に出し、tomari.js done で消す｜panel-view.js は変わったが panel.html は変わっていない（いつもは 81% で一緒）
- 12/16 23:53 c04765ea4 panel v331 枠 809 の直し：くわしくの今の段の頭は「▶」（v176 でやめた「いま：」を使わない・雲の検査が落ちた元）｜panel.html は変わったが panel-ver.txt は変わっていない（いつもは 95% で一緒）
- 12/16 23:53 c04765ea4 panel v331 枠 809 の直し：くわしくの今の段の頭は「▶」（v176 でやめた「いま：」を使わない・雲の検査が落ちた元）｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/16 23:14 fbce549ba panel v327 枠 803：要点は X の動画も受ける（雲 x-honyaku に mode=yoyaku・3〜4 行と声）｜panel-core.js は変わったが panel-check.js は変わっていない（いつもは 85% で一緒）
- 12/16 23:09 cb3628a1f 枠 804・805：異変の嘘の知らせを直す（窓が frame-in で取った枠は手伝いが拾える件に数えない・受領が無いは窓が手番の最中なら急ぎ 10 分・ふつう 20 分まで出さな｜panel-view.js は変わったが panel-check.js は変わっていない（いつもは 81% で一緒）
- 12/16 23:09 cb3628a1f 枠 804・805：異変の嘘の知らせを直す（窓が frame-in で取った枠は手伝いが拾える件に数えない・受領が無いは窓が手番の最中なら急ぎ 10 分・ふつう 20 分まで出さな｜panel-view.js は変わったが panel-ver.txt は変わっていない（いつもは 81% で一緒）
- 12/16 23:09 cb3628a1f 枠 804・805：異変の嘘の知らせを直す（窓が frame-in で取った枠は手伝いが拾える件に数えない・受領が無いは窓が手番の最中なら急ぎ 10 分・ふつう 20 分まで出さな｜panel-view.js は変わったが panel.html は変わっていない（いつもは 81% で一緒）
- 12/16 22:47 273221109 枠 783 の残り：くわしくの段の中に窓の手の出来事（働き手の始めと済み・commit）も出す（panel-view.js の stepLogOf・段の始まりは今より前の記録だけ）｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/16 22:47 273221109 枠 783 の残り：くわしくの段の中に窓の手の出来事（働き手の始めと済み・commit）も出す（panel-view.js の stepLogOf・段の始まりは今より前の記録だけ）｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/16 22:47 273221109 枠 783 の残り：くわしくの段の中に窓の手の出来事（働き手の始めと済み・commit）も出す（panel-view.js の stepLogOf・段の始まりは今より前の記録だけ）｜panel-view.js は変わったが panel-ver.txt は変わっていない（いつもは 81% で一緒）
- 12/16 22:47 273221109 枠 783 の残り：くわしくの段の中に窓の手の出来事（働き手の始めと済み・commit）も出す（panel-view.js の stepLogOf・段の始まりは今より前の記録だけ）｜panel-view.js は変わったが panel.html は変わっていない（いつもは 81% で一緒）
- 12/16 22:22 f4fe344ad panel v324 枠 792：panel-check の下の行の数を三本から二本（取得の刻・最後の合図）へ合わせた｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/16 22:22 f4fe344ad panel v324 枠 792：panel-check の下の行の数を三本から二本（取得の刻・最後の合図）へ合わせた｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/16 18:04 00748609c 枠 773・781：panel-check の並びの試しで、隠れたヨシ待ちの箱が「訳す」に場所を譲った時は訳すを二つ目として測る（雲の検査 A・B の落ち）｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/16 18:04 00748609c 枠 773・781：panel-check の並びの試しで、隠れたヨシ待ちの箱が「訳す」に場所を譲った時は訳すを二つ目として測る（雲の検査 A・B の落ち）｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/16 17:38 4a3d95b5b 枠 782：返事パネルの終わりの見込みを、段が済むたびに計り直し・割り込みの間は時計を止める形（endat.js の liveEnd）に。後から当てた外れ 中央 22→10分・p9｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/16 17:38 4a3d95b5b 枠 782：返事パネルの終わりの見込みを、段が済むたびに計り直し・割り込みの間は時計を止める形（endat.js の liveEnd）に。後から当てた外れ 中央 22→10分・p9｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/16 14:36 6bcc3e7fa v1643 枠 773：advice-tone-core.js の人格表・方言の層を本体と同じ字に写した（雲の速い版の一件を前へ直す）｜advice-tone-core.js は変わったが koushu-handan.html は変わっていない（いつもは 86% で一緒）
- 12/16 10:31 7ae115b86 v1642 枠 772：check.js ②④ が読む VOICE_DIRS の字面を元に戻し、声の倉を先にする並びは VOICE_DIRS_RUN に分けた（雲の速い版の2件を前｜serifu.txt は変わったが ver.txt は変わっていない（いつもは 97% で一緒）
- 12/16 10:31 7ae115b86 v1642 枠 772：check.js ②④ が読む VOICE_DIRS の字面を元に戻し、声の倉を先にする並びは VOICE_DIRS_RUN に分けた（雲の速い版の2件を前｜koushu-handan.html は変わったが ver.txt は変わっていない（いつもは 97% で一緒）
- 12/16 10:31 7ae115b86 v1642 枠 772：check.js ②④ が読む VOICE_DIRS の字面を元に戻し、声の倉を先にする並びは VOICE_DIRS_RUN に分けた（雲の速い版の2件を前｜serifu-adv.txt は変わったが ver.txt は変わっていない（いつもは 96% で一緒）
- 12/15 20:14 223f03417 panel v316 枠 765：panel-check ⑤の五 は下の三行をくわしくを開いた形（kw-open）で測り、閉じた時は出ない事を足す（雲の A で 3 件落ちた分を前｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/15 20:14 223f03417 panel v316 枠 765：panel-check ⑤の五 は下の三行をくわしくを開いた形（kw-open）で測り、閉じた時は出ない事を足す（雲の A で 3 件落ちた分を前｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/15 18:14 ebb434e87 枠 757：パネルの検査を A／B に割って並べ（PC_PART・matrix）、本体の検査と声の漏れ 9 本は声の中身を取らず名だけ空のファイルで置き、印（check-pass）｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/15 18:14 ebb434e87 枠 757：パネルの検査を A／B に割って並べ（PC_PART・matrix）、本体の検査と声の漏れ 9 本は声の中身を取らず名だけ空のファイルで置き、印（check-pass）｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/15 13:47 840d51a0a panel v310 枠 748：雲の検査（箱が使用量の直後）に合わせ、仕事が無い時の箱を表の仕事の箱のすぐ下へ移した｜panel.html は変わったが panel-ver.txt は変わっていない（いつもは 95% で一緒）
- 12/15 13:47 840d51a0a panel v310 枠 748：雲の検査（箱が使用量の直後）に合わせ、仕事が無い時の箱を表の仕事の箱のすぐ下へ移した｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
