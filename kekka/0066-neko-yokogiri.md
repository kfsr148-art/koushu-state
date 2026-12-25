# kekka 0066-neko-yokogiri.md

2026-12-25 16:02 / machine: second

済み

**推しの組み合わせ**：`position: fixed` と `pointer-events: none` を付けた外の箱を `element.animate()`（または `@keyframes`）の `transform: translateX` だけで 3 秒動かし、中の箱で `background-position` を `steps()` で送ってこまを替え、左向きの時は中の箱だけに `scaleX(-1)` を付ける。`html` と `body` には `overflow-x: clip` を付け、動き全体は `@media (prefers-reduced-motion: no-preference)` の中に入れる（この組み合わせは下の言い分から私がまとめた物です）。

## 1. 動かす道の比べ（CSS／Web Animations API／requestAnimationFrame）
- 書ける時は CSS の transition か animation で動かし、こみ入った時だけ JavaScript を使うよう勧めている。transition と animation の速さに違いは無いと書いてある。https://developer.mozilla.org/en-US/docs/Web/Performance/Guides/CSS_JavaScript_animation_performance
- 配置や塗り直しを起こさない性質なら、こまの計算を主の流れの外に出せる。代表は `transform` で、層に上げれば GPU で動き、携帯で特に効率が良いと書いてある。https://developer.mozilla.org/en-US/docs/Web/Performance/Guides/CSS_JavaScript_animation_performance
- 動かすのは `transform` と `opacity` に絞り、`top`・`left` を動かすのは悪い例とされている（読めたのは要約だけ）。https://web.dev/articles/animations-guide
- 主の流れの上で比べると、CSS animation と requestAnimationFrame の重さは「ほぼ同じ」とある。https://developer.mozilla.org/en-US/docs/Web/Performance/Guides/CSS_JavaScript_animation_performance
- `element.animate(keyframes, options)` は Animation を作って付け、すぐ流す近道で、戻り値は Animation。https://developer.mozilla.org/en-US/docs/Web/API/Element/animate
- Animation には `cancel()`（効果を消して止める）、`finish()`（端まで飛ばす）、`finished`（終わりの Promise）、`finish` の出来事がある。終わった後に猫を消す時に使える。https://developer.mozilla.org/en-US/docs/Web/API/Animation
- requestAnimationFrame は画面の書き替えの速さに合わせて呼ばれる（60・120Hz など）。渡される時刻を使わないと、速い画面で走りが速くなる。https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame
- requestAnimationFrame は、裏に回ったタブや隠れた iframe では多くのブラウザで止まる。速さと電池のためである。https://developer.mozilla.org/en-US/docs/Web/API/Window/requestAnimationFrame ／ https://developer.mozilla.org/en-US/docs/Web/API/Page_Visibility_API
- 裏に回った事は `visibilitychange` と `document.hidden` で分かる。https://developer.mozilla.org/en-US/docs/Web/API/Page_Visibility_API
- iPhone の Safari で CSS／WAAPI の動きが裏に回った時にどう止まるかを書いた公式の頁は見つけられなかった。**未確かめ**

## 2. 絵のこまを替える道
- 絵を一枚にまとめて、要素ごとに `background-position` をずらし、絵の別の所を見せる（スプライト）。https://developer.mozilla.org/en-US/docs/Web/CSS/Guides/Images/Implementing_image_sprites
- `steps(n)` は動きの長さを n 等分し、間を埋めずに段で飛ぶ。既定は `end`。https://developer.mozilla.org/en-US/docs/Web/CSS/easing-function/steps
- 上の二つを合わせて「`background-position` を `steps()` で送る」形は、どの頁にも例として載っていなかった。私の組み立てである。**未確かめ**
- `src` を替える形では、`img.src = url; await img.decode();` としてから見せると、読み込み中の空の絵を出さずに済む。絵の差し替えに役立つとある（「ちらつき」という言葉自体は頁に無い）。**未確かめ** https://developer.mozilla.org/en-US/docs/Web/API/HTMLImageElement/decode
- `<link rel="preload" as="image">` で絵を早めに読み、手元に置いておける。https://developer.mozilla.org/en-US/docs/Web/HTML/Reference/Attributes/rel/preload
- スプライト一枚なら一度読めば全部のこまがそろい、`src` 替えはこまごとに読みと解読が要る。これは上の頁からの私の推しで、ちらつきを直接比べた公式の頁は無い。**未確かめ**

## 3. 押せなくする事と、頁が横にずれない事
- `pointer-events: none` を付けた要素は押す先にならず、押した事は下の要素に通る。ただし Tab で選ぶ事はできる。**未確かめ** https://developer.mozilla.org/en-US/docs/Web/CSS/pointer-events
- `position: fixed` は、画面では表示域を基にして置かれる。https://developer.mozilla.org/en-US/docs/Web/CSS/position
- 親に `transform` があると、その親が fixed の子の基になる。猫の親（`body` など）に `transform` を付けない事。**未確かめ** https://developer.mozilla.org/en-US/docs/Web/CSS/transform
- `overflow: hidden` は巻ける箱のままで、`scrollLeft` や `scrollTo()` で中を動かせる。`clip` は巻ける箱にならず、プログラムからの巻きもできない。https://developer.mozilla.org/en-US/docs/Web/CSS/overflow ／ https://developer.mozilla.org/en-US/docs/Web/CSS/overflow-x
- `clip` は新しい書式の文脈を作らない。片側を `clip` にして、もう片側が `visible` か `clip` でない時は、`clip` が `hidden` と同じに振る舞う。そのため `overflow-x: clip` に `overflow-y: visible` を合わせるのが良い。https://developer.mozilla.org/en-US/docs/Web/CSS/overflow
- `overflow: clip` が使えるのは Safari と iOS の Safari の 16.0 から。**未確かめ** https://caniuse.com/mdn-css_properties_overflow_clip
- 古い iOS の Safari では `body` の `overflow-x: hidden` が効かずに横にずれる、という話がある。また `html`・`body` に付けた `overflow` は表示域に移る。どちらも公式の頁では見つけられなかった。**未確かめ**

## 4. 左向きの反転と順の注意
- `transform` の関数は左から順に効き、それぞれが次の関数の座標を作る。順を替えると結果が変わる。https://developer.mozilla.org/en-US/docs/Web/CSS/transform
- 上から推すと、`translateX(x) scaleX(-1)` はずらしてから裏返すので向きは期待通りになる。逆の `scaleX(-1) translateX(x)` は、裏返った座標でずらすので逆へ進む。これは私の推しである。**未確かめ** https://developer.mozilla.org/en-US/docs/Web/CSS/transform
- 個別の性質は `translate`、`rotate`、`scale`、`transform` の順で効く。反転を外の箱の動きとぶつけない一番易しい手は、反転を中の箱に分ける事（分けるのは私の勧め）。**未確かめ** https://developer.mozilla.org/en-US/docs/Web/CSS/transform

## 5. 「動きを減らす」設定（prefers-reduced-motion）
- 動きは `@media (prefers-reduced-motion: no-preference)` の中だけで流す例が示され、`reduce` で止める書き方も載っている。https://web.dev/articles/prefers-reduced-motion ／ https://developer.mozilla.org/en-US/docs/Web/CSS/@media/prefers-reduced-motion
- JavaScript では `matchMedia('(prefers-reduced-motion: reduce)')` と `change` の出来事で見張る。CSS は自然に追いつくが、JS の動きは自分で止める。括弧は要る。https://web.dev/articles/prefers-reduced-motion ／ https://webkit.org/blog/7551/responsive-design-for-motion/
- 全部消すのではなく、目まいを起こす動きだけを除き、易しい動きか止まった絵に替える事も考えるよう勧めている。**未確かめ** https://webkit.org/blog/7551/responsive-design-for-motion/
- 大きな物を拡大したり横に流したりする動きは、目まいの元になりうる。https://developer.mozilla.org/en-US/docs/Web/CSS/@media/prefers-reduced-motion ／ https://webkit.org/blog/7551/responsive-design-for-motion/
- 勝手に始まって 5 秒より長く続く動きには、止める・隠す手段が要る（WCAG 2.2.2）。3 秒で一度横切るだけなら当たらない、というのは私の読み。**未確かめ** https://www.w3.org/WAI/WCAG22/Understanding/pause-stop-hide.html
- 押した事で始まる動きは、要の物でない限り切れるようにする（WCAG 2.3.3、AAA）。**未確かめ** https://www.w3.org/WAI/WCAG21/Understanding/animation-from-interactions.html

---
手元の物は何も書き替えず、何も入れず、push も PUT もしていません。web.dev の頁は終わりの方が要約でしか読めませんでした。MDN の overflow の頁は一部を読んでいません。
