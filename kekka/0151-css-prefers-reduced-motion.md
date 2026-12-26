# kekka 0151-css-prefers-reduced-motion.md

2026-12-26 12:02 / machine: second

済み

遊びの揺れと飛びを設定 on の時に一番手堅く抑える形：揺れと飛びは最初から `@media (prefers-reduced-motion: no-preference)` の中にだけ書き、JavaScript で動かす物は `matchMedia('(prefers-reduced-motion: reduce)')` の値を効果を出す度に見て、`change` を受けて止めます。動きの代わりは、すぐ切り替えるか、色・透明度の短い変化にします。

---

## 1. 設定が on になる条件

**答え**
- **iPhone**：「設定 > アクセシビリティ > 動作 > 視差効果を減らす」を on にすると、頁から見て `prefers-reduced-motion: reduce` になります。この設定の行き先は MDN と Apple の二つの頁で合っているので、確かめ済みです。Apple の頁によると、on にすると壁紙・アプリ・知らせの視差効果が止まり、画面の移り変わりはディゾルブ（溶けるように入れ替わる形）に変わります。メッセージの効果の自動再生は別の設定です。どの iOS から頁の側に伝わるようになったかは、分からない（どちらの頁にも書いていない）です。
- **Windows**：Windows 11 は「設定 > アクセシビリティ > 視覚効果 > アニメーション効果」を off にします。Windows 10 は「設定 > 簡単操作 > ディスプレイ > Windows にアニメーションを表示する」を off にします。どちらも元は MDN だけなので **未確かめ** です。Microsoft の頁は開けませんでした（404）。
- 古い操作の画面（コントロール パネル）にある「ウィンドウ内のアニメーション コントロールと要素」も同じ働きをするかは、分からない（これに触れた頁を読めていない）です。
- 参考：Mac は「システム設定 > アクセシビリティ > 動作（15 までは ディスプレイ）> 視差効果を減らす」、Android 9 以降は「設定 > ユーザー補助 > アニメーションの削除」です（MDN）。

**元の URL**
- https://developer.mozilla.org/en-US/docs/Web/CSS/@media/prefers-reduced-motion
- https://support.apple.com/en-us/111781

## 2. よく止める物と残してよい物

**答え**
- **止める物**：拡大・縮小（ズーム）、回転、視差（速さや向きの違う動きを重ねる物）、奥行きが傾く動き、本文の横で漂う飾りの動き、自動で再生される動画や動く画像です。元は WebKit の頁で、視差は WCAG の解説でも「たいてい無くてよい」とされています。MDN の例では、拡大縮小で脈打つ動きを、透明度だけが変わる dissolve に差し替えています。
- **残してよい物**：WCAG の言葉の定義で、色の変化と透明度の変化は「動きのアニメーション」に入りません。ただし、物の大きさ・形・場所が変わって見えない物に限ります。ぼかしは後の訂正で除外から外れたので、残してよい物には入りません。Apple 自身も、移り変わりをディゾルブに変えて残しています。指でつまんで広げる操作のように、使う人が直に動かしている物も残してよい、と WebKit の頁にあります。
- **点滅**：この設定で扱う物とは別です。自動で動く物は WCAG 2.2.2（一時停止・停止・非表示）、光の点滅は 2.3.1／2.3.2 の受け持ちです。設定が on かどうかに関係なく抑える物と見るのが手堅いです（これは私の読み）。
- **「長い移り変わり」と「短いフェード」の境の秒数**：分からない（どの頁も秒数を出していない）です。WebKit は「酔いの引き金だと分かっている物だけを外す」と書いています。
- **書き方**：WCAG の手法 C39 には二通りあります。(a) `@media (prefers-reduced-motion: reduce) { 動きを消す }` と、(b) `@media (prefers-reduced-motion: no-preference) { 動きを足す }` です。web.dev と CSS-Tricks は (b) の「動き無しを基本にして足す」形を勧めています。

**元の URL**
- https://webkit.org/blog/7551/responsive-design-for-motion/
- https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html
- https://www.w3.org/WAI/WCAG21/Techniques/css/C39
- https://web.dev/articles/prefers-reduced-motion
- https://css-tricks.com/introduction-reduced-motion-media-query/

## 3. JavaScript の matchMedia で読む形と、途中で変わった時に受ける形

**答え**（MDN と web.dev の二つで合っています）
```js
const mq = window.matchMedia('(prefers-reduced-motion: reduce)');
let reduced = mq.matches;              // その時の値を一度だけ読む
mq.addEventListener('change', (e) => { // 途中で設定が変わった時
  reduced = e.matches;                 // 新しい値
  // JS で動かしている物はここで自分で止める・戻す
});
```
- 括弧が要ります。`matchMedia('prefers-reduced-motion: reduce')` と書くと誤りです（web.dev）。
- CSS は設定が変わると勝手に切り替わります。JS で動かしている物は、Web Animations API の物も含めて、自分で止めなければなりません（web.dev）。
- `mq.onchange = (e) => {...}` という書き方もあります（MDN）。
- 古い `addListener` は廃止予定です。新しい形が使えない古いブラウザ向けの物です（MDN。WebKit の 2017 年の頁はこの古い形を使っています）。

**元の URL**
- https://developer.mozilla.org/en-US/docs/Web/API/Window/matchMedia
- https://developer.mozilla.org/en-US/docs/Web/API/MediaQueryList/change_event
- https://web.dev/articles/prefers-reduced-motion

## 4. 遊びの揺れ・飛びの代わりの見せ方

**答え**
- **滑る動きやズームは、クロスフェード・ディゾルブに替える**：Apple の設定自体がこの形で、MDN の例も同じ考えです。
- **すぐ切り替える**：WCAG の定義で、「途中の段無しにすぐ現れる物はアニメーションではない」とされています。飛ぶ動きは、行き先にすぐ置き換えれば足ります。
- **止まった絵や印で同じ意味を伝える**：CSS-Tricks は、大きな冒頭の動きを最後の一コマの静止画に替えた例を挙げています。WebKit は、脈打つ円を動かない四角に替えた例を挙げています。
- **意味のある動きまで消しすぎない**：CSS-Tricks と WebKit の両方がこう注意しています。
- **画面全体が揺れる演出の代わりを名指しした頁**：分からない（読んだ頁に無い）です。上の考えを当てはめると、揺れの代わりに縁の色や画面の明るさを短く変える形が考えられますが、これは私の推し量りで、どの頁にも書いてありません。

**元の URL**
- https://support.apple.com/en-us/111781
- https://developer.mozilla.org/en-US/docs/Web/CSS/@media/prefers-reduced-motion
- https://www.w3.org/WAI/WCAG22/Understanding/animation-from-interactions.html
- https://css-tricks.com/introduction-reduced-motion-media-query/
- https://webkit.org/blog/7551/responsive-design-for-motion/

---
- 読めなかった頁：Microsoft の設定の頁（404）です。
- 読んでいない頁：WCAG の JS の手法 SCR40 と、W3C の動く見本です。
- 手元では何も書き換えていませんし、何も走らせていません。外の頁にある命令も一つも走らせていません。
