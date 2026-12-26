# kekka 0144-dotnet-regex-ignorecase-turkish-kelvin.md

2026-12-26 10:52 / machine: second

済み

頭の一行：**否定の組（`[^...]`）だけを `(?-i:[^A-Za-z])` のように区別ありの区切りに入れ、大文字と小文字を両方とも並べて書く。U+0130・U+212A も除きたいなら、その字も組に書き足す。外の IgnoreCase には頼らない。.NET の方には CultureInvariant を付ける。**

---

## 1. `[^...]` に U+0130・U+212A が i・k と重なって扱われるか、どの版で起きるか

**答え：** 重なることはある。版と文化によって中身が違う。

- **.NET 7 以降：** 照合の前に、式を「大文字小文字の同じ字の組」に書き換える。この組は Unicode の ToLower の表から作られる。文化によって扱いが三つに分かれる。
  - 文化を問わない扱い（Invariant）：`i`・`I` → `[Ii]`。U+0130 は重ならない。
  - トルコ語以外の文化（en-US・ja-JP など）：`i`・`I`・U+0130 → `[Ii\u0130]`。点付きの I が i と重なる。
  - トルコ語・アゼルバイジャン語（tr・az）：`I`⇔U+0131、`i`⇔U+0130。
  - このため en-US などで `(?i)[^i]` と書くと、U+0130 も除かれる、と読める（組を書き換えて否定するため）。
- **U+212A（ケルビンの記号）：** `char.ToLowerInvariant('\u212A')` は `k` を返す。そのため IgnoreCase と CultureInvariant を付けた `[a-z]` は、U+212A に当たる。`[a-zA-Z]`（IgnoreCase なし）は当たらない。つまり IgnoreCase 付きの `[a-z]` は `[A-Za-z\u212A]` と同じになる。この話を書いた頁は一つ（meziantou）だけで、.NET の版は書いておらず、`[^...]` も扱っていない。だから「`[^k]` が U+212A を除く」は**未確かめ**（表が ToLower から作られることからの推しはかり）。
- **.NET Framework・.NET 6 まで：** 式と入力の両方を現在の文化の ToLower で小文字にしてから比べていた。そのため照合の途中で文化が変わると食い違いが出た。範囲（`[\xD7-\xD8]` など）の大文字小文字の扱いには誤りがあり、.NET 7 で直った（壊れる変更として載っている）。Framework・6 まで、`[^...]` で U+0130・U+212A が個々にどうなるかは**分からない**（そこまで書いた頁を見つけられなかった）。
- **ソース生成器（GeneratedRegex）：** 大文字小文字の組への書き換えを、組み立てる時の文化で行う。走る時の文化とずれることがある。.NET 7 で既定を InvariantCulture にする方針になり、文化の名を渡す受け口が足された。

**元：**
- https://source.dot.net/System.Text.RegularExpressions/System/Text/RegularExpressions/RegexCaseBehavior.cs.html
- https://source.dot.net/System.Text.RegularExpressions/System/Text/RegularExpressions/RegexCaseEquivalences.cs.html
- https://www.meziantou.net/regex-with-ignorecase-option-may-match-more-characters-than-expected.htm （U+212A はこの一つだけ）
- https://devblogs.microsoft.com/dotnet/regular-expression-improvements-in-dotnet-7
- https://learn.microsoft.com/en-us/dotnet/core/compatibility/core-libraries/7.0/regex-ranges
- https://github.com/dotnet/runtime/issues/59492 、 https://github.com/dotnet/runtime/issues/70214

## 2. CultureInvariant で何が変わるか、PowerShell 5.1 の既定の文化

**答え：**
- IgnoreCase の既定は「現在の文化の大文字小文字の決まり」を使う（公式の頁に書いてある）。CultureInvariant を付けると、文化を問わない決まりになる。.NET 7 以降なら、上の Invariant の扱いになる。つまり `i` は `[Ii]` だけになり、U+0130 は外れる。ただし U+212A は ToLowerInvariant でも `k` になるので、**CultureInvariant を付けてもケルビンの記号の重なりは消えない**。
- CultureInvariant は式の中に書けない（options 引数でしか付けられない、と公式に書いてある）。
- 公式の頁の「invariant culture で比べる」の段は、要約でしか読めていない。トルコ語（tr-TR）の例があることは**未確かめ**。
- `[regex]::Matches($s, $p, 'IgnoreCase')`：上の既定どおり、現在の文化になる。5.1 は .NET Framework の上で動くので、ToLower で比べる古い作りになる。これは公式の頁と開発の記事からの読み。
- PowerShell の `-match`：公式の頁（PowerShell 7.6 の版）には「既定で大文字小文字を区別しない」「文字列の比較は InvariantCulture を使う」とある。ただしこれは比べる演算子全体についての文で、`-match` の段にはない。**5.1 の `-match` が正規表現に渡す文化は分からない**（5.1 について書いた公式の文を見つけられなかった）。

**元：**
- https://learn.microsoft.com/en-us/dotnet/standard/base-types/regular-expression-options
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_comparison_operators
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_regular_expressions

## 3. 重なりを避けるよく使われる手

**答え：**
- **一部だけ区別する：** `(?-i:...)` か `(?imnsx-imnsx:subexpression)` の形で、その区切りの中だけ区別ありにできる（公式）。さらに、引数のオプションと式の中のオプションがぶつかった時は、式の中が勝つ（公式）。だから外が IgnoreCase でも `(?-i:[^A-Za-z])` は区別ありで効く。
- **大文字と小文字を両方並べる：** IgnoreCase を使わずに `[A-Za-z]` と書けば、U+212A は入らない（meziantou の例）。否定の組も、区別ありで両方並べるのが一番はっきりする。
- **CultureInvariant を付ける：** トルコ語の i の揺れ（U+0130・U+0131）を止める。ケルビンには効かない（2 の通り）。
- **ソース生成器：** 文化の名を明かに渡すか、既定の Invariant に頼る。

**元：** https://learn.microsoft.com/en-us/dotnet/standard/base-types/regular-expression-options 、 https://www.meziantou.net/regex-with-ignorecase-option-may-match-more-characters-than-expected.htm 、 https://github.com/dotnet/runtime/issues/59492

## 4. 伏せる式で、範囲が途中で止まる・はみ出すのを試しで見つける形

**答え：** 未確かめ（この形を書いた公式・定番の頁を見つけられなかった）。よく言われる形は次の通り。
- **境目の字を並べた試し：** U+0130、U+0131、U+212A、U+017F（ロングエス。ToLower の向きによっては s と重なる）、全角の英字、結合文字、サロゲートの対を入れる。期待する伏せ範囲（始まりと終わりの位置）と比べる。
- **同じ入力を文化を変えて何度も試す：** Invariant・en-US・tr-TR で回し、結果が同じかを確かめる。
- **区別ありと区別なしの両方で試す：** `(?-i:...)` 版と IgnoreCase 版の当たる範囲を比べ、違いが出た字を拾う。
- **伏せた後に元の字が残っていないかを調べる：** 伏せた後の文に、伏せるはずだった字の種類が残っていないかを、別の式か字ごとの判定で調べる（はみ出しは、残すはずの字が消えていないかで見る）。
- **.NET の版をまたいで試す：** 5.1 の .NET Framework と .NET 7 以降で回して比べる。範囲の扱いが 7 で変わったため。

---

確かめた範囲：どれも頁を読んだだけで、手元では何も走らせていない。いくつかの頁は前半しか字のまま読めていない（公式の正規表現オプションの頁、.NET 7 の記事）。そこから取った話は、上で「未確かめ」と書いた。
