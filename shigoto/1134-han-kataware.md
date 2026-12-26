# 1134 版の番号の片割れを数える（読むだけ・20分まで）

公開の置き場 koushu-handan の main の枝では、返事パネルの版の番号を五か所（panel.html の PANEL_VER と画面に出す版の字、panel-ver.txt、panel-core.js の VER、読み込みの ?_v=）で同じ値に揃える決まりがある。本体は三か所（koushu-handan.html の data-ver と verTag、ver.txt）。片方だけ変わった commit が無いかを数で見たい。

読む物：koushu-handan の main の commit の記録と、その commit の中のその数か所の字だけ（git log・git show）。書き換えない・押さない（結果の紙を kekka/ に置く一回だけ）。

作る物（kekka/1134-han-kataware.md に書く）：

1. 12-20 00:00 〜 12-26 23:59（日本の時刻）で、panel-ver.txt か ver.txt を変えた commit を並べる（短い番号・刻・題の頭 20 字）。
2. その commit の後の木で、パネルの五か所・本体の三か所の値が揃っているか。揃っていない所は、どの所が何の値か。
3. 五か所（三か所）のどれかが変わったのに、版の番号のファイルが変わっていない commit。
4. 片割れが出た時、次に揃ったのは何本後の commit か。

やらない事：本体やパネルの字を写さない（版の値と所の名だけ）。人の名・鍵・番地を書かない。koushu-handan に書かない・押さない。20分を越えたら、そこまでの分を書いて止める。
