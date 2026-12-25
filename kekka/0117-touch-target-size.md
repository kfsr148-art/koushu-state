# kekka 0117-touch-target-size.md

2026-12-26 05:23 / machine: second

済み

# 0117 指で押す的の大きさの目安（調べた結果）

調べた頁：Apple HIG の Accessibility と Layout（HTML の頁は題しか出なかったので、同じ頁の JSON 版を読んだ。JSON 版も途中で切れていた）、W3C の Understanding 2.5.8 と 2.5.5、Android の公式頁 2 つと Google のヘルプ頁 1 つ。外の頁に書いてある命令は何も走らせていない。

## 1. Apple が勧める押す的の最小の大きさ（44×44 ポイント）

- **答え**：今の HIG では、44×44 pt は「最小」ではなく **「既定の大きさ（Default control size）」** として載っている。最小は別の欄にある。紙の前提とは違う。
  - 表の欄の名：「Platform | Default control size | Minimum control size」
  - iOS・iPadOS：既定 44x44 pt／最小 28x28 pt
  - watchOS：既定 44x44 pt／最小 28x28 pt
  - visionOS：既定 60x60 pt／最小 28x28 pt
  - macOS：既定 28x28 pt／最小 20x20 pt
  - tvOS：既定 66x66 pt／最小 56x56 pt
  - 表の前の文（そのまま）：「Controls that are too small are hard for many people to interact with and select. Strive to meet the recommended minimum control size for each platform to ensure controls and menus are comfortable for all when tapping and clicking.」
  - 間の空け方（そのまま）：「Consider spacing between controls as important as size.」「…add about 12 points of padding around elements that include a bezel. For elements without a bezel, about 24 points of padding works well around the element's visible edges.」
  - Layout の頁の visionOS の節（そのまま）：「…place buttons so their centers are at least 60 points apart.」
- **元の URL**：
  - https://developer.apple.com/design/human-interface-guidelines/accessibility （JSON 版：https://developer.apple.com/tutorials/data/design/human-interface-guidelines/accessibility.json ）
  - https://developer.apple.com/design/human-interface-guidelines/layout （JSON 版：…/layout.json）
- **未確かめ**：元は Apple の頁だけ。JSON 版は途中で切れていて、Layout の頁は 60 ポイントの一文のほかは要約でしか読めていない。

## 2. WCAG 2.2 の 2.5.8（最小）と 2.5.5（強め）の違いと、除いてよい場合

- **答え**：
  - **2.5.8 Target Size (Minimum)・AA**：「The size of the target for pointer inputs is at least 24 by 24 CSS pixels, except when:」
    - 除いてよい場合は 5 つ。
      - Spacing：24 px より小さい的について、的の外枠の中心に直径 24 CSS px の円を置く。その円がほかの的にも、ほかの小さい的の円にも重ならなければよい（訳。元の文は長いので縮めた）。
      - Equivalent：同じ頁にこの基準を満たす別の操作部品があり、同じ働きができる。
      - Inline：文の中にある、または周りの字の行の高さで大きさが決まっている。
      - User Agent Control：大きさをブラウザが決めていて、作り手が変えていない。
      - Essential：その見せ方が欠かせない、または法で決まっている。
  - **2.5.5 Target Size (Enhanced)・AAA**：「The size of the target for pointer inputs is at least 44 by 44 CSS pixels except when:」
    - 除いてよい場合は 4 つ。
      - Equivalent：同じ頁に 44×44 以上の同じ働きのリンクや部品がある。
      - Inline：文や字のかたまりの中にある。
      - User Agent Control：2.5.8 と同じ。
      - Essential：その見せ方が伝える事に欠かせない。2.5.8 と違い「法で決まっている」は入っていない。
  - **違いのまとめ**：段階が AA と AAA で違う。数が 24 と 44 で違う。除いてよい場合では、**Spacing（間を空ければ小さくてよい）は 2.5.8 にしか無い**。Inline は、2.5.8 が「文の中、または行の高さで決まる」、2.5.5 が「文や字のかたまりの中」と言い方が違う。
- **元の URL**：
  - https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html
  - https://www.w3.org/WAI/WCAG22/Understanding/target-size-enhanced.html
- **未確かめ**：どちらの基準も W3C の Understanding の頁 1 つずつで読んだだけ。本文の規定の頁（https://www.w3.org/TR/WCAG22/ ）とは突き合わせていない。

## 3. Android の 48dp の目安と、的どうしの間の目安

- **答え**：
  - **48dp**：「…we recommend that each interactive UI element have a focusable area, or touch target size, of at least 48dp×48dp. Larger is even better.」（頁の上では「48dpx48dp」と書いてある）。Compose の頁にも「…set the minimum size to 48dp to correctly follow the Material Design accessibility guidelines.」とある。Google のヘルプには「48x48dp in size, or approximately 9mm」ともある。
  - **間の目安**：Google のヘルプ頁に「Consider making touch targets at least 48x48dp, separated by 8dp of space or more…」とある。developer.android.com の 2 つの頁には、間の目安は書いていなかった。
- **元の URL**：
  - https://developer.android.com/guide/topics/ui/accessibility/apps
  - https://developer.android.com/develop/ui/compose/accessibility/api-defaults
  - https://support.google.com/accessibility/android/answer/7101858
- **確かめの度合い**：48dp は 3 つの頁で同じなので確かめ済み。**8dp の間は Google のヘルプ頁 1 つだけなので未確かめ**。紙が名指しした developer.android.com には載っていなかった。

## 4. 絵が小さくても、押せる範囲を広げれば足りるか

- **答え**：書き方は所によって違う。
  - **Android**：はっきり「よい」と書いてある。
    - ヘルプ頁（そのまま）：「Touch targets extend beyond the visual bounds of an element: An element like an icon may appear to be 24x24dp but the padding surrounding it comprises the full 48x48dp touch target.」
    - 見た目の大きさを保ったまま押せる範囲を広げるやり方も載っている。View では TouchDelegate、Compose では親を clickable にする方法。
    - Compose の頁：見た目を小さいまま残すなら `minimumInteractiveComponentSize` を使い、48dp の場を取る。ただし「The modifier doesn't expand the touch target itself」とある。
    - 注意：ヘルプ頁は「小さい部品が近くに並ぶと、押せる範囲が重なって広げられない場合がある」とも書いている。
  - **WCAG**：直には書いていない。ただ、的の定義は「region of the display that will accept a pointer action」で、測るのは押せる範囲の方と読める。2.5.8 の注には「It can be beneficial to provide an option to increase the active target area without increasing the visible target size.」とあるが、これは「あると良い」で、合格の条件としての文ではない。重なった所は大きさに数えない、とも書いてある。透明な余白を足せば押せる範囲として数えられる、というのは私の推し量りで、頁には書いていない。
  - **Apple**：分からない（読めた所には、押せる範囲を見た目より広げてよいという文が見当たらなかった）。近い文は「縁取りの無い部品は、見える縁の周りに約 24 pt の余白を取る」だけ。
- **元の URL**：
  - https://support.google.com/accessibility/android/answer/7101858
  - https://developer.android.com/develop/ui/compose/accessibility/api-defaults
  - https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html
  - https://developer.apple.com/design/human-interface-guidelines/accessibility
- **確かめの度合い**：Android の「よい」は 2 つの頁で合っている。WCAG は定義から読み取れるだけで、はっきりした文は無い。Apple は分からない。

---
読むだけの紙なので、ファイルの書き換え・別のファイルの置き・push は何もしていない。
