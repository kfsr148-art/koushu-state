# kekka w1220-yomu-panelview.md

2026-12-29 21:51 / machine: second

済み

読んだ commit の数：7／見つけた事の数：4

読むだけの紙なので、ファイルは変えていません。commit も押しもしていません（commit の hash・版は無し）。core.hooksPath は `.githooks` でした。ファイルを変えていないので、node --check などの commit 前の関門と push-mine.ps1 は打っていません。

注：紙に書かれた `git log --since=2026-12-29 ... -- panel-view.js` は、この台では何も返しませんでした。そこで `git log -15 --date=iso` で日付を見て、12-29 の 7 件を拾いました。

## 見つけた事

**1. commit 23c9103d6（枠 1214）・`shelfOnly()` の `hikaeV = ... .map(x => ({ no: x.no, ...`**
- **何が起きうるか：** hikaeList の中に一つでも null や数・字が混ざると、`x.no` などで TypeError になります。`shelfOnly` の catch が null を返すので、控えだけでなく `panelView.shelf`（棚）が丸ごと消えます。panelView 全体は消えません。
- **どんな値で：** `shelf.json` の `"hikaeList": [null, {...}]`。panel.html 側（4489 行）は `x && typeof x === 'object'` で除けているので、こういう値が来うる前提で書かれています。
- **直し方：** map の前に `.filter(x => x && typeof x === 'object')` を挟む。

**2. commit 492180fd0（枠 1203）・`ihenChou()` の return の `gamen: GM.slice().reverse()`**
- **何が起きうるか：** 画面の異変が一件も無い時も `ihen.gamen: []` が出ます。「無ければ載せない」決めと食い違います。
- **どんな値で：** `ihen-shimau.jsonl` に `op:'gamen'` の行が無く、帳面にも gamen が無い時（ふだんの回のほとんど）。
- **直し方：** `...(GM.length ? { gamen: GM.slice().reverse() } : {})` にする。

**3. commit 29320aac7（枠 1200）・`yasumi = { on: j.on, at: Math.floor(Number(j.at) || 0) }`**
- **何が起きうるか：** 刻の単位が混ざります。同じ commit の `iki.mita` は `ikiAt`（秒も ISO も読む）を通しますが、`yasumi.at` は数しか受けません。ISO の刻や刻の無い印は `at: 0` になり、0 のまま公開に出ます。
- **どんな値で：** `iki/yasumi-ni.json` が `{"on":true,"at":"2026-12-29T19:00:00+09:00"}` や `{"on":true}` の時。
- **直し方：** `at: ikiAt(j.at)` にし、0 なら at を載せない。
- 書く側（受け口の yasumi2）は、この台の ~/.claude と koushu-handan では見つかりませんでした。実際の形は確かめていません。

**4. commit 23c9103d6（枠 1214）・`hikaeV` の `no: x.no`、title・what・why**
- **何が起きうるか：** 控えの字は、長さを切るだけで `state.json`（公開）に出ます。ihenSafe のような番地・鍵・話題の名の消しを通っていません。`no` は形も確かめていないので、物や長い字もそのまま出ます。
- **どんな値で：** 控えの why に `https://...` や話題の名が書かれた時。`no` に物が入った時。
- 前からある ideaList・all も同じ作りで、この commit が新しく作った穴ではありません。
- **直し方：** 字の三つを ihenSafe に通し、`no` は数だけ通す。

## 問題が無かった所
- **枠 1186（4fce2bf29）：** 読めない時は try の中で `hatarakiAt: 0` になり、throw しません。刻は kakari.js の nowS（秒）と合っています。
- **枠 1189（93f94a66d）：** 錠を見る所はすべて try の中です。出る字は repo の名と .git の下の錠の道筋だけでした。
- **枠 1198（cc94421a0）：** kami が配列でない時なども catch で null になり、chokuN は欄ごと出ません。
- **枠 1199（e52d3f29a）：** mita1・mita2 は 0 なら欄ごと出ません。`sandaimeView` は呼ぶ所が try で包んでいます。
- **枠 1200 の iki.mita：** 両方 0 なら欄ごと出ません。ただし片方だけ 0 の時は `{ichi: 0, san: N}` と 0 が出ます（小さな事）。
- **ihen.gamen の字：** 足す時に ihenSafe を通っています。

## 読んだ commit
- 4fce2bf29（枠 1186）
- 93f94a66d（枠 1189）
- cc94421a0（枠 1198）
- 29320aac7（枠 1200）
- 492180fd0（枠 1203）
- e52d3f29a（枠 1199）
- 23c9103d6（枠 1214）

MARK: OWARI
