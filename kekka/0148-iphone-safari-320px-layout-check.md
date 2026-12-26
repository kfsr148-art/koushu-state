# kekka 0148-iphone-safari-320px-layout-check.md

2026-12-26 11:32 / machine: second

済み

**幅 320 で一行を三行までに確かに収める一番手堅い形**：viewport の meta に `width=device-width, initial-scale=1` を付け、箱に `display:-webkit-box; -webkit-box-orient:vertical; -webkit-line-clamp:3; overflow:hidden;` を当てます。その箱が flex の子なら `min-width:0` を足し、iPhone の文字の自動調整は `-webkit-text-size-adjust:100%` で止めます。最後のものは今回の頁では確かめておらず、未確かめです。

---

## 1. 幅 320 の画面での CSS の幅と、文字の大きさの既定

**答え**
- **meta が無い時**：iPhone の Safari は、頁を幅 980 の仮の画面に描きます。Apple の頁には「The default width is 980 pixels.」とあります。MDN でも 980 が例として出てきます。
- **meta を付けた時**：`width=device-width` は「機械の画面の大きさを CSS の px で表した物」です（MDN）。`initial-scale=1` を付けると、Safari は縦向きでは幅を `device-width`、横向きでは `device-height` とみなします（Apple）。Apple の手引きも、幅を `device-width` にするよう勧めています。
- **初代 SE などで device-width が 320 になるか**：未確かめです。Apple の頁では、iPhone で幅 320 は図の例として出てくるだけでした。機械ごとの数は書いていません。
- **文字の大きさの既定**：分からない（Apple にも MDN の今回の頁にも、既定の文字の大きさの数が書かれていなかったため）。16px が広く言われる数ですが、今回の元では確かめていません。

**元**
- https://developer.apple.com/library/archive/documentation/AppleApplications/Reference/SafariWebContent/UsingtheViewport/UsingtheViewport.html （2016 年の古い文書です）
- https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/meta/name/viewport

## 2. 長い字が入った時に、折り返す・「…」で切る・はみ出すのどれになるかを決める CSS

**答え**
- **white-space**：`normal` なら、行は必要なところで折り返されます。`nowrap` なら折り返しません（MDN）。
- **「…」にする三つ揃い**：`text-overflow` は、それだけでははみ出しを起こしません。MDN には「Both of the following are required for text-overflow」とあり、`white-space: nowrap` と `overflow: hidden` の両方が要ります。当てられるのは block container だけです。
- **三つの関係**：`nowrap` だけなら、字ははみ出します。`nowrap` に `overflow:hidden` を足すと、黙って切れます。さらに `text-overflow:ellipsis` を足すと、最後が「…」で切れます。
- **flex の子の min-width:0**：flex の子は `min-width` の既定が `auto` です。この時、最小の幅は中の字の min-content の幅になります（MDN）。そのため子が字より狭くならず、「…」が出ないまま枠からはみ出します。直し方は、flex の子に `min-width: 0` を付けることです（CSS-Tricks）。`overflow:hidden` でも同じ効き目があると、記事の書き込み欄に書かれていました。
- 確かめ：MDN と CSS-Tricks の二つで確かめました。

**元**
- https://developer.mozilla.org/en-US/docs/Web/CSS/text-overflow
- https://developer.mozilla.org/en-US/docs/Web/CSS/white-space
- https://developer.mozilla.org/en-US/docs/Web/CSS/min-width
- https://css-tricks.com/flexbox-truncated-text/ （2016 年）

## 3. 三行までに収める -webkit-line-clamp と、iPhone の Safari で効く条件

**答え**
- **よく使われる形**：
  `display:-webkit-box; -webkit-box-orient:vertical; -webkit-line-clamp:3; overflow:hidden;`
- **効く条件**：`display` が `-webkit-box` か `-webkit-inline-box` で、`-webkit-box-orient: vertical` が付いている時だけ効きます（MDN）。
  - `overflow:hidden` が無いと、中身は切れないのに「…」だけが出ます（MDN）。
- **iPhone の Safari**：caniuse では、iOS Safari 3.2〜4.3 は効きません。5 以降は効きます（接頭辞の付いた形）。
  - 接頭辞の無い `line-clamp` が iOS で効くかは、分からない（caniuse の頁に別の行が無かったため）。
  - MDN では、この機能は Baseline の外（limited availability）とされています。
- 確かめ：MDN、caniuse、CSS-Tricks の三つで確かめました。

**元**
- https://developer.mozilla.org/en-US/docs/Web/CSS/-webkit-line-clamp （中身は line-clamp の頁でした）
- https://caniuse.com/css-line-clamp
- https://css-tricks.com/almanac/properties/l/line-clamp/ （2018 年）

## 4. 机の上の browser で幅 320 を作る手と、それで見えない iPhone だけの違い

**答え**
- **Chrome**：開発の道具を開いて「Toggle device toolbar」を押します。幅に 320 と打つか、上の帯の「Mobile S（320px）」を押します。
  - Chrome の頁自身が、これを「first-order approximation」（大まかな近似）と呼んでいます。「実機では走らせていない」「決してまねできない面がある」とも書いています。
- **Firefox**：Ctrl+Shift+M で Responsive Design Mode を開きます。始めの大きさが 320×480 です。
- **iPhone だけの違い①　文字の大きさの自動調整**：iPhone では `-webkit-text-size-adjust` の既定が `auto` です（iPad は `none`）。
  - 止める時は `none` にするか、割合（例 `200%`）で決めます（Apple）。
  - Apple の頁は、調整の後に absolute で置いた字が画面からはみ出すことがあると注意しています。
  - 横向きにした時に字が大きくなるかは、今回の Apple の頁には書いておらず、未確かめです。
- **iPhone だけの違い②　安全な余白**：`viewport-fit` の既定は `auto` で、中身は自動で安全な領域の内側に寄せられます。
  - `cover` にすると画面いっぱいに描かれ、`env(safe-area-inset-left/right/top/bottom)` で余白を取る必要が出ます。
  - 縦向きでは left の余白が 0px で、横向きでは大きくなります。
  - 勧められている書き方は `padding-left: max(12px, env(safe-area-inset-left))` です（WebKit、2017 年）。
  - 今の機械ごとの値は分からない（元が 2017 年の頁だけのため）。
  - 初代 SE のような切り欠きの無い機械では、余白はほぼ 0 と考えられます。ただし今回は確かめていません。
- **まとめ**：机の上の道具は大まかな近似です。最後は実機で確かめるのが手堅い、というのが Chrome の頁の立場です。

**元**
- https://developer.chrome.com/docs/devtools/device-mode
- https://source.firefox.dev/docs/devtools-user/responsive_design_mode/index.html （firefox-source-docs から移されて着いた先です）
- https://developer.apple.com/library/archive/documentation/AppleApplications/Reference/SafariWebContent/AdjustingtheTextSize/AdjustingtheTextSize.html （2016 年）
- https://webkit.org/blog/7929/designing-websites-for-iphone-x/ （2017 年）

---

外の頁は読んだだけです。手元では何も変えず、何も走らせず、別の紙も置いていません。
