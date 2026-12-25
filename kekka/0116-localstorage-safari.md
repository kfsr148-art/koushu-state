# kekka 0116-localstorage-safari.md

2026-12-26 05:13 / machine: second

済み

# 0116 iPhone の Safari で頁が覚えた物が消える決まり（調べた結果）

確かめた日: 2026-12-26。読んだのは WebKit の公式ブログ、bugs.webkit.org、MDN です。外の頁に書いてある命令は走らせていません。

## 1. 頁を開かない日が続くと消える決まり（7 日の決まり）

**答え**
- 追跡防止（ITP）が入っていると、Safari を使った日で数えて 7 日、その頁で人の操作がなければ、頁の中の仕組みが書いた物がすべて消されます。消される物は IndexedDB、localStorage、sessionStorage、Media keys、Service Worker の登録とキャッシュです。WebKit の記事は iOS・iPadOS 13.4、macOS の Safari 13.1 の時のものです。
- 消える日の数え方は「Safari を使った日」です。暦の日ではありません。
- MDN の言い方では、クリックやタップなどの操作が直近 7 日の間にない時に消えます。サーバーが置いたクッキーは消える物に入りません。
- 消える時は、その頁の物がまとめて全部消えます。一部だけ残ることはありません（MDN）。
- 2023 年の WebKit の記事（Safari 17）には「7 日」という言葉はありません。代わりに、しばらく操作がないと追跡防止で消える、とだけ書いてあります。
- **ホーム画面に置いた頁**: Safari の一部とは扱われず、日の数え方が別になります。その頁を実際に使うと数えがやり直しになり、自分の頁の物が消えることは「想定していない」とあります。消えたら重い不具合だ、とも書いてあります。**この点は元が WebKit の記事一つだけなので未確かめです。** MDN の消える決まりの段には、ホーム画面の頁の話はありません。

**元の URL**
- https://webkit.org/blog/10218/full-third-party-cookie-blocking-and-more/
- https://developer.mozilla.org/en-US/docs/Web/API/Storage_API/Storage_quotas_and_eviction_criteria
- https://webkit.org/blog/14403/updates-to-storage-policy/

## 2. 一つの頁が置ける大きさの上限と、超えた時の誤り

**答え**
- iOS 17・Safari 17 から、上限は一つの頁（オリジン）ごとに決まります。
  - ブラウザーの中では、ディスク全体の約 60% までです。
  - 他のアプリに埋め込まれた表示では、約 15% までです。
  - ホーム画面の頁は、ブラウザーと同じ約 60% です。
  - 別のオリジンの iframe は、親の約 1/10 です。
  - すべての頁を合わせた上限は、ブラウザーで約 80%、他のアプリで約 20% です。
  - Safari 17 より前は、まず 1 GiB まで使え、それを超えると人に許しを求める形でした（MDN）。
- 上限を超えると書き込みが失敗し、`QuotaExceededError` が出ます。WebKit の記事と MDN の両方に書いてあります。数字はあくまで最大なので、この誤りを受け止める作りにすること、ともあります。
- localStorage と sessionStorage は、それぞれ一つの頁につき 5 MiB までと MDN にあります。超えると `QuotaExceededError` が出るので、`try...catch` で受けるように書いてあります。**この 5 MiB の数字は元が MDN だけなので未確かめです。** MDN の中には「最大 10 MiB」と書いた所もあり、どちらが正しいかは分かりません（頁の中で説明がないため）。
- 2026-12-14 の Safari 27.3 の記事に、`QuotaExceededError` が `DOMException` の下の専用の種類になり、`quota` と `requested` を持つようになった、とあります。**元が一つだけなので未確かめです。**
- 置き場が足りなくなった時は、一番長く使っていない頁から消されます。`persist()` が通った頁は消されません。

**元の URL**
- https://webkit.org/blog/14403/updates-to-storage-policy/
- https://developer.mozilla.org/en-US/docs/Web/API/Storage_API/Storage_quotas_and_eviction_criteria
- https://webkit.org/blog/18661/webkit-features-for-safari-27-3/

## 3. プライベートブラウズでの localStorage

**答え**
- 昔の Safari では、プライベートブラウズで `localStorage.setItem` を呼ぶと `QuotaExceededError` が出ていました。これでプライベートかどうかを頁が見分けられてしまう、という不具合として報告されていました。
- 2017-04-12 に直りました。直し方は、プライベートの間は localStorage をメモリの中だけで持つ、というものです。読み書きはできますが、中身は残りません。2017-05-03 の Safari Technology Preview 29 の記事に「直した」と載っています。
- MDN は、プライベートでは上限が違うことがあり、プライベートを閉じると中身はふつう消える、と書いています。Safari だけの話ではありません。
- **今の iPhone の Safari で同じ動きかは分かりません**（2017 年より後に、このことを書いた公式の頁が見つからなかったため）。

**元の URL**
- https://bugs.webkit.org/show_bug.cgi?id=157010
- https://webkit.org/blog/7532/release-notes-for-safari-technology-preview-29/
- https://developer.mozilla.org/en-US/docs/Web/API/Storage_API/Storage_quotas_and_eviction_criteria

## 4. Safari は `navigator.storage.persist()` を受けるか

**答え**
- 受けます。Safari 17（iOS 17）から Storage API が使え、`persist()`、`persisted()`、`estimate()` があります。
- 通すかどうかは Safari が自分で決め、人に聞く画面は出ません。WebKit の記事では、ホーム画面の頁として開かれているか、などの決め方で通すとあります。MDN では、その頁をどれだけ使ってきたかで決めるとあります。細かい決め方はどちらにも書いてないので、`persist()` の返す値を見て確かめる必要があります。
- 通った頁の物は、人が設定から消した時にしか消えません（MDN）。
- `estimate()` で使った量と上限が分かります。ただし、目安の数です。指紋取りを防ぐため、使い方によって上限の値が変わることがある、とあります。

**元の URL**
- https://webkit.org/blog/14403/updates-to-storage-policy/
- https://developer.mozilla.org/en-US/docs/Web/API/Storage_API/Storage_quotas_and_eviction_criteria

## 残る事
- 7 日の決まりの WebKit の記事は 2020 年、上限の記事は 2023 年のものです。そのあと数字や決まりが変わったかは、公式の頁では確かめられませんでした。2026-12-14 の Safari 27.3 の記事にも、7 日の決まり・`persist()`・プライベートの話は見つかりませんでした。ただし、この記事の後ろの方は要約で読んだだけです。

この紙は読むだけの紙なので、書き込み・PUT・別のファイルを置くことは何もしていません。
