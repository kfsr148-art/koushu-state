# kekka 0970-table-on-phone.md

2026-12-26 19:52 / machine: second

済み

列は幾つまでか：**幅 390 では、行の見出し 1 列と中身 6 列（合わせて 7 列）までにするのが目安です。** ただしこの数は、下の元の数字から自分で割り出したもので、そのまま書いてある頁はありません（未確かめ）。

---

## 1. 横に送らずに見せる、列の数と字の大きさの目安

**答え**
- **割り出し方（自分の計算なので未確かめ）。**
  - 幅 390 から左右の余白 16 ずつを引くと、使える幅は約 358 です。
  - 行の見出しの列（漢字 3〜4 字）に約 60 を取ると、残りは約 298 です。
  - ますを押せるようにするなら、1 ますは 44 角あると押しやすいので、298 ÷ 44 で **中身は 6 列まで** です。
  - 押さずに見るだけなら 24〜28 角まで小さくでき、10 列前後まで入ります。ただ、列が 6 を超えると人は表を目で追いにくくなるので、**6 列前後で止めるのが安全** です。
- **押すますの大きさ。** ふつうの決まり（WCAG 2.2 の 2.5.8、AA）では 24×24 CSS ピクセルが最低です。iPhone の作り方の手引きでは 44×44pt が勧められています。
- **字の大きさ。** iPhone の手引きでは、本文は 17pt が基本、最小は 11pt です。表の見出しの字は 12〜14px あたり、本文は 16px 前後にしておけば、この範囲に入ります（この px の目安は自分の当てはめで、未確かめ）。
- **入らない時の逃げ道。**
  - 大事でない列を隠す。
  - 1 行を 1 枚の札に並べ替える。
  - 表だけを入れ物の中で横に送り、頁ごとは送らないようにする。
- **決まり上の扱い。** 「幅 320 で頁を横に送らずに読めること」という決まり（1.4.10 Reflow）では、表は二方向の並びが中身そのものなので、**表だけは除外** されています。ただ、ます一つ一つは幅に収める方がよいという考えもあります（こちらは非公式の話）。

**元の URL**
- https://www.w3.org/WAI/WCAG22/Understanding/target-size-minimum.html
- https://developer.apple.com/design/human-interface-guidelines/accessibility
- https://www.uxmatters.com/mt/archives/2020/07/designing-mobile-tables.php
- https://designsystem.morningstar.com/legacy/v/2.34.0/ux-patterns/responsive-data-tables.html
- https://www.w3.org/WAI/WCAG22/Understanding/reflow.html
- https://w3c.github.io/wai-mobile-intro/mobile/responsive-tables

## 2. 縦と横の見出しを取り違えない見せ方

**答え**
- 一番上の行（横の見出し）と左端の列（縦の見出し）を、**どちらも画面に貼り付けて動かないようにします**（CSS の `position: sticky`）。どの向きに送っても、見出しが目に入ったままになります。
- 二つが重なる左上のますは、横の見出しの方を上に重ねます（`z-index` を大きくする）。こうすると、左上のますが送った時に消えません。
- 見た目は、横の見出しと縦の見出しで背景の濃さや線の太さを変えて、**見た目だけでどちらの見出しか分かるようにします**。表の名（`caption`）を上に置くと、何の表かも分かります（この見た目の工夫は自分の当てはめ）。
- 送った時にますが止まる位置をそろえる仕組み（scroll snap）は、見出しが中身を隠したり、指で動かす時に不安定だったりするので、使わない方がよいです。

**元の URL**
- https://developer.chrome.com/docs/modern-web-guidance/guides/ui-atoms/responsive-table
- https://uit.stanford.edu/accessibility/concepts/tables/sticky-headers
- https://adrianroselli.com/2020/01/fixed-table-headers.html
- https://adrianroselli.com/2021/07/scroll-snap-challenges.html

## 3. 色の丸だけのますで、色の見分けにくい人にも分かる工夫（字を増やさずに）

**答え**
- 決まり（1.4.1 Use of Color、A）では、**色のほかにもう一つ、目で見て分かる違いが必要** です。色の違いを読み上げの仕組みにだけ渡しても、目で見る人には足りないので通りません。
- 字を増やさずにできること：
  - **形を変える**。たとえば ●（塗り）、○（輪だけ）、◐（半分）、◆。
  - 塗りの濃さを変える、斜めの線などの模様を入れる。
  - **色の明るさにも差を付ける**。明暗の比が 3:1 以上あれば、見分ける手がかりになります。ただし「この色だから」という区別に頼る使い方（赤と緑の対など）では、比が足りていても形などをもう一つ足す必要があります。
- 使う色は、色の見分けにくい人の多い三つの型でも区別できるように選んだ 8 色の組（CUD の色の組）から、2〜4 色だけ取ると安全です。たとえば橙 #E69F00 と空色 #56B4E9。
- 形の違いは画面の上では一つ一つの丸の中に入れるので、字は増えません。何の形が何を表すかの説明は、表の上か下に一度だけ置きます。

**元の URL**
- https://www.w3.org/WAI/WCAG22/Understanding/use-of-color.html
- https://www.w3.org/WAI/WCAG21/Understanding/use-of-color
- https://docs.oracle.com/cd/G10809_01/pt861pbr4/eng/pt/tacs/ProvidingAlternativestoColorCodingtoConveyMeaning-ba7fc3.html
- https://jfly.uni-koeln.de/color/

## 4. 表を読み上げで聞く人への書き方

**答え**
- **本物の表の作りにします。** 見出しは `th`、中身は `td` で書き、見た目だけ太字にした `td` を見出しの代わりにしません。
- 横の見出しには `scope="col"`、縦の見出しには `scope="row"` を付けます。縦の見出しが付いていれば、読み上げは「部の名＋値」のように聞こえます。付いていないと「92%」とだけ聞こえて、何の値か分かりません。
- 表の名は `caption` で付けます。たいていの場面で役に立ちます。
- 見出しが入り組んだ表では、`id` と `headers` で見出しとますを結び付けます。
- **色の丸の書き方。**
  - 丸の形そのものは `aria-hidden="true"` にして、読み上げから外します。
  - 同じますに、画面には見えない字（`visually-hidden` の `span`）で「済み」のような言葉を入れます。画面の字は増えません。
  - 丸を SVG で描くなら、`role="img"` と `aria-label` でも構いません。ただし、ただの `span` に `aria-label` を付けるのは名前を付けてはいけない場合に当たるので避けます。
- 空のますにも、見えない字で「なし」などを入れます。
- 読み上げの仕組みによって、表の扱い方は違います。出す前に実際に読み上げで聞いて確かめます。
- 狭い画面で表を札の形に並べ替える時、表の作りを崩す CSS は表としての意味を失わせるおそれがあります。この点は今回の元では確かめておらず、未確かめです。

**元の URL**
- https://www.w3.org/WAI/tutorials/tables/two-headers/
- https://www.w3.org/WAI/tutorials/tables/
- https://www.w3.org/WAI/WCAG20/Techniques/html/H63
- https://www.w3.org/TR/WCAG20-TECHS/F91.html
- https://webaim.org/techniques/tables/data
- https://dequeuniversity.com/checklists/web/tables
- https://www.mass.gov/info-details/creating-html-tables-for-websites-and-applications
- https://lists.w3.org/Archives/Public/w3c-wai-ig/2021JulSep/0041.html

---

- 今回は、網で調べた結果の要約だけを使いました。上の頁を一つ一つ開いて本文を読み切ってはいません。
- 「守る事は tsugi.md の通り」とありましたが、tsugi.md はこの仕事の置き場にも `.claude` の下にも見つかりませんでした。そのため、この頼みに書かれた決まりだけを守りました。
- 手元の物は何も変えていません。外の頁の命令も走らせていません。足しの紙は置いていません。
