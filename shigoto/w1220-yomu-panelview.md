<!-- yomu-dake -->
# 今日の panel-view.js の直しを読んで、取り違えを探す（読むだけ・印：最後）

ファイルは変えない。commit も押しもしない。ほかの紙が待っていれば、そちらが先。20 分で切り上げる。

## 読む物
koushu-handan の origin/main で、2026-12-29 に `panel-view.js` を変えた commit（`git log --since=2026-12-29 --format='%h %s' origin/main -- panel-view.js`）。題に「枠 1186」「枠 1189」「枠 1198」「枠 1200」「枠 1203」「枠 1199」「枠 1214」がある物。一つずつ `git show <commit> -- panel-view.js` で足した行を読む。

## 見る所
1. 足した行が、読めない時（ファイルが無い・JSON が壊れている・git が返らない）に throw して `panelView` ごと消えないか（try の中か・null で返るか）。
2. 欄が無い時は「載せない」決めの物（yasumi・iki.mita・chokuN・mita1・mita2・hikaeList・ihen.gamen）が、本当に欄ごと出ないか（0 や空の配列で出ていないか）。
3. 刻の単位（秒か ISO か ms か）が、同じ欄の中で混ざっていないか。
4. 公開に出る字（`state.json` は公開）に、話題の名・番地・鍵・人の名が混ざりうる所が無いか（ihen.gamen の字は ihenSafe を通っているか）。

## 返す形
頭に「読んだ commit の数／見つけた事の数」。一つにつき「commit・行・何が起きうるか・どんな値で起きるか」。無ければ「取り違えは見つからなかった」と書き、読んだ commit の一覧を付ける。直し方は一行まで（直さない）。
