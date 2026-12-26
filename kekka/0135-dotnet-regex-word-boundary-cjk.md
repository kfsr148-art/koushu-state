# kekka 0135-dotnet-regex-word-boundary-cjk.md

2026-12-26 09:22 / machine: second

済み

和字の直後でも英字の頭を必ず拾う一番手堅い書き方は、`\b` を使わずに後読みで書くことです：`'(?<![A-Za-z0-9_])[A-Za-z]'`（単引用符で書く。大文字小文字を分けたい時は `-creplace` を使う）

Microsoft の公式の頁を網で読んだだけで、手元では何も走らせていません。

---

## 1. .NET で `\w`・`\b` が「語の字」とみなす物

- **答え**
  - .NET の `\w` は、Unicode の分類 Ll・Lu・Lt・Lo・Lm・Mn・Nd・Pc のどれかに入る字に当たります。
  - ひらがな・かたかな・漢字は Lo（その他の文字）に入るので、**語の字に入ります**。ただし頁に「ひらがな」などの名は出てきません。分類の表から導いた答えです。
  - `_` は Pc に入ると頁にはっきり書いてあり、**語の字に入ります**（「最もよく使われるのは LOWLINE (_) U+005F」）。
  - `\b` は「`\w` の字と `\W` の字の境目、または文字列の頭か終わり」と定められています。
  - **ECMAScript の旗を付けると** `\w` は `[a-zA-Z_0-9]` と同じになり、和字は語の字から外れます。同じく `\d` は `[0-9]` に、`\s` は `[ \f\n\r\t\v]` になります。
  - ECMAScript の旗には三つの縛りがあります。
    - 式の中に書く旗としては使えません（`(?…)` の形が無い）。
    - 一緒に使える旗は IgnoreCase・Multiline・Compiled だけです。
    - `\p{…}` は使えなくなります。
  - 頁どうしの小さな食い違いが一つあります。文字クラスの頁の表には Mn が入っていますが、旗の頁の ECMAScript の節に書かれた `\w` の並びには Mn がありません。
- **元の URL**
  - https://learn.microsoft.com/en-us/dotnet/standard/base-types/character-classes-in-regular-expressions
  - https://learn.microsoft.com/en-us/dotnet/standard/base-types/anchors-in-regular-expressions
  - https://learn.microsoft.com/en-us/dotnet/standard/base-types/regular-expression-options

## 2. 和字の直後の英字で `\b` が切れ目にならない訳と、代わりの形

- **答え**
  - 訳：和字（Lo）も英字（Lu・Ll）も同じ `\w` なので、「あA」の間は `\w` と `\w` の並びになり、境目にはなりません。1 の定めから導いた答えで、和字を例にした文は頁にありません。
  - 代わりの形は、打ち消しの後読み `(?<!部分式)` です。頁の説明は「今の位置の左に部分式が現れてはならない。幅は持たない」で、「ふつう式の頭で使う」とも書いてあります。
    - 例えば `(?<![A-Za-z0-9_])[A-Za-z]+` なら、左が ASCII の英数字か `_` でない所の英字の頭だけを拾います。
  - 別の手もあります。`[regex]::new('\b[A-Za-z]', 'ECMAScript')` のように ECMAScript の旗で `\w` を ASCII に絞れば、「あA」の間も `\b` で切れます。
    - ただし `-replace`・`-match` には旗を渡す所がなく、式の中にも書けません。なので PowerShell の演算子だけで済ませるなら後読みの方が手堅いです。
  - `_` の扱いは、後読みの字の組に `_` を入れるかどうかで自分で決めます。.NET の `\w` には `_` が入るので、入れておくと `\b` と同じ考え方になります。
- **元の URL**
  - https://learn.microsoft.com/en-us/dotnet/standard/base-types/grouping-constructs-in-regular-expressions
  - https://learn.microsoft.com/en-us/dotnet/standard/base-types/regular-expression-options（ECMAScript の縛り）
  - 「和字の後で `\b` が効かない」ことを和字の例で示した頁は、公式の頁の中には見つかりませんでした。

## 3. `(?i)`・`-imatch`・`[regex]::Replace(..., 'IgnoreCase')` の違い

- **答え**
  - **PowerShell 5.1 の `-replace` は、既定で大文字小文字を区別しません。** 頁の文は「By default, the -replace operator is case-insensitive」です。
    - 区別したい時は `-creplace`、はっきり区別しないと書きたい時は `-ireplace` を使います（`c`＝区別する、`i`＝区別しない）。
    - `-match`・`-imatch`・`-cmatch` も同じ並びで、`-match` と `-imatch` は同じ働きです。
  - **`(?i)`** は、置いた所から式の終わりまで（または `(?-i)` で外す所まで）に効きます。式の頭に置けば式全体に効きます。旗の頁には `IgnoreCase` と同じ働きだと書いてあり、既定では今の文化の大文字小文字の決まりを使います。
    - PowerShell の `-match`・`-replace` はもともと区別しないので、`(?i)` を足しても変わりません。
    - 逆に `-replace` の中で式の一部だけを区別させたい時は `(?-i)` が使えます。
  - **`[regex]::Replace($s, $pat, $rep, 'IgnoreCase')`** は「その旗で Regex を作ってから Replace を呼ぶのと同じ」と頁に書いてあります。
    - 旗を付けない `[regex]::Replace($s, $pat, $rep)` は .NET の既定どおり**大文字小文字を区別します**。つまり `-replace` とは既定が逆です。
    - ただしこの既定について、今回読んだ部分の Regex.Replace の頁には書いてありませんでした。**未確かめ**です（RegexOptions の頁はまだ読んでいません）。
- **元の URL**
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_comparison_operators?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_regular_expressions?view=powershell-5.1（「PowerShell の正規表現は既定で区別しない」）
  - https://learn.microsoft.com/en-us/dotnet/standard/base-types/regular-expression-options
  - https://learn.microsoft.com/en-us/dotnet/api/system.text.regularexpressions.regex.replace

## 4. 置き換えの字の `$1` が二重引用符で消える落とし穴

- **答え**
  - 二重引用符 `"$1 Universe"` の中では、PowerShell が先に `$1` を**変数として展開します**。その結果、正規表現の側に `$1` が届きません。
    - 頁の例では `$1 = 'Goodbye'` を入れておくと、`"$1 Universe"` は `Goodbye Universe` になります。
    - 単引用符 `'$1 Universe'` なら `Hello Universe` になります。
  - 決まりは三つです。
    - 式も置き換えの字も**単引用符で書く**。
    - 二重引用符を使うなら `` "`$1" `` のようにバッククォートで `$` を逃がす。
    - 式の中の `$`（終わりの印）も単引用符で書く。
  - 置き換えの字の中の書き方も二つあります。
    - 字そのものの `$` は `$$` と書きます（例：`'5.72' -replace '(.+)', '$$$1'` は `$5.72`）。
    - `$1` のすぐ後に数字が続く時は `${1}1` と書きます（`$11` と書くと 11 番目の組と読まれます）。
- **元の URL**
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_comparison_operators?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_regular_expressions?view=powershell-5.1
  - https://learn.microsoft.com/en-us/dotnet/standard/base-types/substitutions-in-regular-expressions

---

**分からない（訳つき）**
- 和字を例にした公式の文は見つかりませんでした。ひらがな・かたかな・漢字が `\w` に入るというのは、分類 Lo の表から導いた答えです。
- 静的な `Regex.Replace` が既定で区別することを、今回読んだ部分の頁の文では確かめられていません（RegexOptions の頁はまだ読んでいません）。
- 広く読まれている外の頁（Qiita など）は今回読んでいません。
