# kekka 0140-html-details-summary-accessibility.md

2026-12-26 10:12 / machine: second

済み

**iPhone で押しやすく、読み上げでも分かる一番手堅い形：** `<details>` の最初の子を `<summary>` にし、summary の中は短い文字だけにします（釦や見出しは入れません）。summary には `display:block`、`min-block-size:44px`、`padding` を付けて 44×44 以上にし、三角の代わりに自分で印を描きます。開いた状態は `toggle` で拾って `open` を付け直します。

（MDN、W3C の WAI、HTML の決まりの頁を読んで確かめました。手元では何も変えておらず、何も走らせていません。）

## 1. 既定の動き と iPhone の Safari での違い
**答え：**
- summary を押すか、summary に的を当てて空白の鍵を押すと開閉します。Enter の鍵については MDN に書いてありませんでした。
- `open` は「付いていれば開く、無ければ閉じる」属性です。`open="false"` と書いても開いてしまうので、閉じるには属性そのものを外します。
- 人が開閉した時も、ブラウザが `open` を付けたり外したりします。そのため、今の状態は `details.open` で読めます。
- 開閉の後に `toggle` の知らせが届きます。届くのは少し後で、中身は `ToggleEvent` です。`oldState` と `newState` に `open` か `closed` が入ります。続けて何度も開閉すると、知らせは一つにまとまります。
- 同じ `name` を付けた details の組は、一度に一つしか開きません（アコーディオン）。
- summary は初めから `display:list-item` なので、三角は `::marker` として出ます。`display:block` にすると三角は消えます。
- WebKit（Safari）では、決まりの外の `::-webkit-details-marker` も三角を左右します。消す書き方は `summary::-webkit-details-marker{display:none}` です。
- 「三角が出ない」といった iPhone の Safari だけの違いは、分かりません。MDN は「全てのブラウザがまだ全部の働きに対応しているわけではない」と書いていますが、ブラウザごとの表が取れませんでした。

**元：**
- https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/details
- https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/summary
- https://developer.mozilla.org/en-US/docs/Web/API/HTMLElement/toggle_event
- https://html.spec.whatwg.org/multipage/interactive-elements.html#the-details-element

## 2. 指で押しやすい大きさ（44 の目安）と CSS
**答え：**
- WCAG 2.2 の 2.5.5（一番高い段の AAA）は「44×44 CSS ピクセル以上」を求めています。
- 2.5.8（求められることが多い AA の段）は 24×24 以上です。ただし、24 ピクセルの円が隣の的と重ならないだけの隙間があれば、小さくても構いません。
- どちらにも例外があります。同じ頁に代わりの的がある時、文の中の的、ブラウザ任せの大きさ、その見た目が欠かせない時です。2.5.8 は、大事な操作では 44 を目指すよう勧めています。
- 「44 の点（pt）」は W3C の頁には書いてありません。Apple の案内への行き先が載っているだけなので、未確かめです。
- CSS の書き方は W3C の C44 という手にあります。

```css
summary{
  display:flex; align-items:center;
  min-block-size:44px; min-inline-size:44px;
  padding:0.5em;
}
```

元の例は送りの行き先に付けた物ですが、同じ考えを summary に当てました。並んだ物の隙間は `gap` で取ります（C42 という手）。

**元：**
- https://www.w3.org/WAI/WCAG22/Understanding/target-size-enhanced.html
- https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html
- https://www.w3.org/WAI/WCAG22/Techniques/css/C44

## 3. 読み上げでの開閉の伝わり方 と summary の中身
**答え：**
- details の役は「group」です。summary には、決まった役がありません。どちらにも `role` は付けられません。details の中身は、summary の説明として使われます。
- 自分で作った開閉の部品の決まり（WAI の開閉の型）は、次の通りです。
  - 押す物の役を「button」にします。
  - 開いていれば `aria-expanded="true"`、閉じていれば `"false"` にします。
  - Enter の鍵でも空白の鍵でも開閉します。

  ただし、この頁は details や summary に触れていません。
- VoiceOver が開閉を実際にどう読み上げるかは、分かりません。MDN、WAI、決まりの頁のどれにも書いてありませんでした。
- summary の中に入れてよい物は、文の中に置ける物と、見出しです。
- 見出しを入れた時：ブラウザによっては summary を「button」として扱い、その中の役を全部消してしまいます。そうなると、見出しが見出しとして伝わりません。MDN は「いろいろな機械で試すこと」と書いています。
- 釦を入れた時：入れてよい物に入っていません。中の釦を押した時にどう動くかは、決まりの頁に書いてないので分かりません。

**元：**
- https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/summary
- https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/details
- https://www.w3.org/WAI/ARIA/apg/patterns/disclosure/
- https://html.spec.whatwg.org/multipage/interactive-elements.html#the-summary-element

## 4. 開いた状態を次も覚えておく手
**答え：**
- 頁に書いてあったのは仕組みだけです。
  - script で `open` を付けたり外したりすると、開閉を変えられます。
  - 人が開閉すると `open` も変わり、その後に `toggle` が届きます。
- 覚えておくやり方は、次の形が考えられます。
  1. `toggle` を受けた時に `details.open` を書き留めます（たとえば localStorage）。
  2. 次に頁を開いた時、書き留めた値で `open` を付け直します。

  ただし、この覚え方そのものと「場所を覚える」手は、読んだ頁のどれにも書いてありませんでした。未確かめです。

**元：**
- https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Elements/details
- https://html.spec.whatwg.org/multipage/interactive-elements.html#the-details-element
