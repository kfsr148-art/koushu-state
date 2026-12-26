# kekka 0976-usage-window-pacing.md

2026-12-26 20:02 / machine: second

済み

調べ終えたので、答えをまとめて出します。

**何割で本数を減らすか：五時間の枠が7割に達したら本数を半分にし、8.5割からは急ぎの仕事だけにします。週の枠も7割で同じように減らします。**（この数は公式の頁にはありません。私が決めた案で、未確かめです。）

## 1. 同じ勘定を二台で使う時の、五時間の枠と週の枠の数え方

**答え**
- 有料の勘定には二つの枠があります。五時間ごとに戻る枠と、週に一度戻る枠です。claude.ai・Claude Code・Claude Desktop など、どの入口から使っても同じ枠から引かれます。
- 五時間の枠は、最初の一通を送った時に始まり、五時間後に全部戻ります。
- 週の枠は、勘定ごとに決まった曜日と時刻に戻ります。いつ使い始めても、この曜日と時刻は変わりません。
- Max と Ultra には、Fable だけの週の枠も別にあります。確かめ済みの Ultra の勘定には、五時間の枠がありません。
- Team の勘定には、組全体で数える日の枠と週の枠が別に掛かることがあります。
- 「二台で使う」「同時に何本も開く」ことについては、どの頁にも書いてありません。上の「どの入口でも同じ枠」という一文から考えると、勘定が同じなら二台の分は一つの枠に合算されるはずです。ただしこれは推測なので、ここは未確かめです。
- 運営側は、都合で枠を変えることがあると書いています。

**元の URL**
- https://support.claude.com/en/articles/11647753-how-do-usage-and-length-limits-work
- https://support.claude.com/en/articles/11145838-use-claude-code-with-your-pro-max-or-ultra-plan
- https://support.claude.com/en/articles/14552983-models-usage-and-limits-in-claude-code

## 2. 急ぎの分を残して、急がない仕事を回す配分の決め方

**答え**
- 残りの量は数で読めます。Claude Code の状態行には次の値が渡されます。
  - 五時間の枠：`rate_limits.five_hour.used_percentage`（0〜100）と、戻る時刻の `resets_at`（Unix 秒）
  - 週の枠：`rate_limits.seven_day.used_percentage` と、その `resets_at`
  - これらは Pro・Max・Ultra の勘定だけに出ます。会話の中で最初の返事が来た後から出ます。
  - 状態行を動かすこと自体は、使う量を減らしません。
- 配分は、急ぎ用の取り置きを先に引き、残りを急がない仕事に回す形にします。
  - 例：五時間の枠の3割と週の枠の2割を急ぎ用に残します。残りが取り置き分まで減ったら、急がない仕事を止めます。
  - 二台は同じ枠を見ているはずなので、取り置きの判断は二台で同じ値を使い、どちらか一台が決めます。
- 量を節約する手は、公式の頁に書いてあります。
  - いつもの仕事は Opus ではなく Sonnet で行う。
  - 関係のない仕事の間で `/clear` する。
  - 考える強さを下げる。
  - 使わない繋ぎ先や網の検索を切る。
- 取り置きの割合と「一台が決める」形は私の案で、公式の頁には書いてありません（未確かめ）。

**元の URL**
- https://code.claude.com/docs/en/statusline
- https://support.claude.com/en/articles/14552983-models-usage-and-limits-in-claude-code
- https://support.claude.com/en/articles/11647753-how-do-usage-and-length-limits-work

## 3. 枠の終わり近くで、緩やかに本数を減らす形の例

**答え**
- 一般の作りでは、上限より手前に「柔らかい上限」を置きます。そこを越えたら送る量を絞り、本当の上限に当たらないようにします。送る量を一定の速さに保つ「token bucket」という作りもあります。上限を越えると、429 や Retry-After という返事が返るのが普通です。
- 終わり近くで段々に減らす曲線の具体的な数は、どの元にもありませんでした。
- 段々に減らす形の例（私の案）：

| 五時間の枠の使った割合 | 本数 |
|---|---|
| 7割未満 | そのまま |
| 7〜8.5割 | 半分 |
| 8.5割以上 | 急ぎだけ |

- 戻る時刻 `resets_at` が近い時は、無理に回さず、戻ってから回し直すことにします。

**元の URL**
- https://learn.microsoft.com/azure/architecture/patterns/throttling
- https://learn.microsoft.com/azure/architecture/patterns/rate-limiting-pattern
- 割合と段の数は未確かめです。

## 4. 調べ物一件が使う量を、少ない回数で見積もる数え方

**答え**
- Claude Code の `/usage`（別名 `/cost`）の Session の欄に、その会話で使った言葉の数が型ごとに出ます。`/clear` するとこの数は戻ります。
- 定額の勘定では、ここに出るお金の額は請求額ではありません。
- 一件の量を見積もるには、調べ物の前と後で `five_hour.used_percentage` を読み、その差を一件分とします。似た調べ物を2〜3件だけ測って平均を取れば、その平均で「残りの割合 ÷ 一件分」の件数を見積もれます。
- 使う量が増える元：
  - 会話が長くなること（ここが一番早く増えます）
  - 道具や繋ぎ先を使うこと
  - Opus を使うこと（Sonnet より一回あたり数倍使います）
  - 考える強さを上げること
- 下請けを使った時の量の数え方は、どの頁にも書いてありません。
- 前後の差で測るやり方は、私が二つの頁を組み合わせた案です（未確かめ）。

**元の URL**
- https://code.claude.com/docs/en/costs
- https://code.claude.com/docs/en/statusline
- https://support.claude.com/en/articles/14552983-models-usage-and-limits-in-claude-code

---
手元では何も変えていません。別の file も置いていません。指示にあった tsugi.md は手元で探しましたが、見つかりませんでした。
