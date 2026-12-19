# 一緒に変わる組（センコ用・数えて知らせるだけ）

書いた刻：2026-12-19 14:26（日本時間）
見る範囲：直近90日の commit 528 件・ファイル 16 本
読み方：「A を直した commit の何割で B も直されたか」。5回以上直された A で7割以上の組だけ並べる。

## いつも一緒に変わる組（A→B・割合・A の直しの数）

- panel-ver.txt → panel.html｜100%（219／219）
- ver.txt → koushu-handan.html｜100%（190／190）
- panel-core.js → panel-ver.txt｜100%（148／148）
- panel-core.js → panel.html｜100%（148／148）
- serifu-adv.txt → serifu.txt｜99%（164／165）
- serifu.txt → koushu-handan.html｜99%（164／165）
- serifu.txt → serifu-adv.txt｜99%（164／165）
- serifu-adv.txt → koushu-handan.html｜99%（163／165）
- serifu.txt → ver.txt｜97%（160／165）
- koushu-handan.html → ver.txt｜96%（190／197）
- serifu-adv.txt → ver.txt｜96%（159／165）
- panel.html → panel-ver.txt｜95%（219／231）
- panel-core.js → panel-check.js｜86%（128／148）
- advice-tone-core.js → koushu-handan.html｜86%（42／49）
- panel-check.js → panel.html｜86%（167／195）
- ver.txt → serifu.txt｜84%（160／190）
- ver.txt → serifu-adv.txt｜84%（159／190）
- panel-check.js → panel-ver.txt｜84%（163／195）
- koushu-handan.html → serifu.txt｜83%（164／197）
- koushu-handan.html → serifu-adv.txt｜83%（163／197）
- panel-view.js → panel-check.js｜82%（50／61）
- panel-view.js → panel-ver.txt｜80%（49／61）
- panel-view.js → panel.html｜80%（49／61）
- advice-tone-core.js → serifu-adv.txt｜80%（39／49）
- advice-tone-core.js → serifu.txt｜80%（39／49）
- advice-tone-core.js → ver.txt｜78%（38／49）
- panel-ver.txt → panel-check.js｜74%（163／219）
- panel.html → panel-check.js｜72%（167／231）

## 直近3日の直しで、片方だけ変わった物（A→B が8割以上の組で、A だけ変わった commit）

- 12/18 13:26 0b347e4ba panel v357 枠 895：上下の行の「消す」の間を 8px に（作法10）・390 幅の写し三枚（開いた所／消した後／数字が変わった後も出ない）｜panel-core.js は変わったが panel-check.js は変わっていない（いつもは 86% で一緒）
- 12/17 20:20 ce2fa391b 枠 889（875 の続き）：panel-check の「鈴だけで枠なし」を 875 の物差しに揃えた（番が鳴らす前は様子・赤に出ない）｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/17 20:20 ce2fa391b 枠 889（875 の続き）：panel-check の「鈴だけで枠なし」を 875 の物差しに揃えた（番が鳴らす前は様子・赤に出ない）｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/17 13:55 2ef936fc0 panel-check 枠 873：段の場所の数えで、ヨシ待ちと場所を分け合う訳すを数えない｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/17 13:55 2ef936fc0 panel-check 枠 873：段の場所の数えで、ヨシ待ちと場所を分け合う訳すを数えない｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/17 12:33 d24ae8347 panel-check 枠 863：四段目（確かめる・返しを書く・分かりやすく）を足したので btn4row の段の数を 4 に｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/17 12:33 d24ae8347 panel-check 枠 863：四段目（確かめる・返しを書く・分かりやすく）を足したので btn4row の段の数を 4 に｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/17 10:16 30f86bf1a panel v342 枠 856・860：送りの付け替えを戻す（ntfy は Sec-Fetch-Site: cross-site の送りを全部 403・付け替えても通らない）・使｜panel.html は変わったが panel-ver.txt は変わっていない（いつもは 95% で一緒）
- 12/17 09:36 73b4a50a0 枠 854：異変「手伝い0本なのに拾える件」は窓が作業中なら出さず、一番古い件が10分待った時だけ／枠 848 の試しは ubuntu-24.04 で（26.04 では WebKi｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/17 09:36 73b4a50a0 枠 854：異変「手伝い0本なのに拾える件」は窓が作業中なら出さず、一番古い件が10分待った時だけ／枠 848 の試しは ubuntu-24.04 で（26.04 では WebKi｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/17 09:36 73b4a50a0 枠 854：異変「手伝い0本なのに拾える件」は窓が作業中なら出さず、一番古い件が10分待った時だけ／枠 848 の試しは ubuntu-24.04 で（26.04 では WebKi｜panel-view.js は変わったが panel-ver.txt は変わっていない（いつもは 80% で一緒）
- 12/17 09:36 73b4a50a0 枠 854：異変「手伝い0本なのに拾える件」は窓が作業中なら出さず、一番古い件が10分待った時だけ／枠 848 の試しは ubuntu-24.04 で（26.04 では WebKi｜panel-view.js は変わったが panel.html は変わっていない（いつもは 80% で一緒）
- 12/17 09:33 230a9e7bd panel-check 枠 846 の続き：ゲージの箱の直前は見出しの帯（使用量の三つを中へ移したため）｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/17 09:33 230a9e7bd panel-check 枠 846 の続き：ゲージの箱の直前は見出しの帯（使用量の三つを中へ移したため）｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/17 01:40 230e2e100 panel v332 枠 822：くわしくの枠の名も漢数字を数字に（lab が wakuNum を通す）・閉じた枠の台帳は数えない（job-sync count）｜panel-core.js は変わったが panel-check.js は変わっていない（いつもは 86% で一緒）
- 12/17 00:57 11e512e7b 枠 815・817・818：本人の一言が要る止まり（tomari の本人へ上げる・断られた命令）をパネルの異変に出し、tomari.js done で消す｜panel-view.js は変わったが panel-check.js は変わっていない（いつもは 82% で一緒）
- 12/17 00:57 11e512e7b 枠 815・817・818：本人の一言が要る止まり（tomari の本人へ上げる・断られた命令）をパネルの異変に出し、tomari.js done で消す｜panel-view.js は変わったが panel-ver.txt は変わっていない（いつもは 80% で一緒）
- 12/17 00:57 11e512e7b 枠 815・817・818：本人の一言が要る止まり（tomari の本人へ上げる・断られた命令）をパネルの異変に出し、tomari.js done で消す｜panel-view.js は変わったが panel.html は変わっていない（いつもは 80% で一緒）
- 12/16 23:53 c04765ea4 panel v331 枠 809 の直し：くわしくの今の段の頭は「▶」（v176 でやめた「いま：」を使わない・雲の検査が落ちた元）｜panel.html は変わったが panel-ver.txt は変わっていない（いつもは 95% で一緒）
- 12/16 23:53 c04765ea4 panel v331 枠 809 の直し：くわしくの今の段の頭は「▶」（v176 でやめた「いま：」を使わない・雲の検査が落ちた元）｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/16 23:14 fbce549ba panel v327 枠 803：要点は X の動画も受ける（雲 x-honyaku に mode=yoyaku・3〜4 行と声）｜panel-core.js は変わったが panel-check.js は変わっていない（いつもは 86% で一緒）
- 12/16 23:09 cb3628a1f 枠 804・805：異変の嘘の知らせを直す（窓が frame-in で取った枠は手伝いが拾える件に数えない・受領が無いは窓が手番の最中なら急ぎ 10 分・ふつう 20 分まで出さな｜panel-view.js は変わったが panel-check.js は変わっていない（いつもは 82% で一緒）
- 12/16 23:09 cb3628a1f 枠 804・805：異変の嘘の知らせを直す（窓が frame-in で取った枠は手伝いが拾える件に数えない・受領が無いは窓が手番の最中なら急ぎ 10 分・ふつう 20 分まで出さな｜panel-view.js は変わったが panel-ver.txt は変わっていない（いつもは 80% で一緒）
- 12/16 23:09 cb3628a1f 枠 804・805：異変の嘘の知らせを直す（窓が frame-in で取った枠は手伝いが拾える件に数えない・受領が無いは窓が手番の最中なら急ぎ 10 分・ふつう 20 分まで出さな｜panel-view.js は変わったが panel.html は変わっていない（いつもは 80% で一緒）
- 12/16 22:47 273221109 枠 783 の残り：くわしくの段の中に窓の手の出来事（働き手の始めと済み・commit）も出す（panel-view.js の stepLogOf・段の始まりは今より前の記録だけ）｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/16 22:47 273221109 枠 783 の残り：くわしくの段の中に窓の手の出来事（働き手の始めと済み・commit）も出す（panel-view.js の stepLogOf・段の始まりは今より前の記録だけ）｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
- 12/16 22:47 273221109 枠 783 の残り：くわしくの段の中に窓の手の出来事（働き手の始めと済み・commit）も出す（panel-view.js の stepLogOf・段の始まりは今より前の記録だけ）｜panel-view.js は変わったが panel-ver.txt は変わっていない（いつもは 80% で一緒）
- 12/16 22:47 273221109 枠 783 の残り：くわしくの段の中に窓の手の出来事（働き手の始めと済み・commit）も出す（panel-view.js の stepLogOf・段の始まりは今より前の記録だけ）｜panel-view.js は変わったが panel.html は変わっていない（いつもは 80% で一緒）
- 12/16 22:22 f4fe344ad panel v324 枠 792：panel-check の下の行の数を三本から二本（取得の刻・最後の合図）へ合わせた｜panel-check.js は変わったが panel.html は変わっていない（いつもは 86% で一緒）
- 12/16 22:22 f4fe344ad panel v324 枠 792：panel-check の下の行の数を三本から二本（取得の刻・最後の合図）へ合わせた｜panel-check.js は変わったが panel-ver.txt は変わっていない（いつもは 84% で一緒）
