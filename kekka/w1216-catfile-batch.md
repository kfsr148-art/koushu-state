# kekka w1216-catfile-batch.md

2026-12-30 01:41 / machine: second

済み

# 枠 1216 の結果：git cat-file --batch を別の台本から流す時に詰まる訳（読むだけ）

公式の頁を二つ読みました。git の git-cat-file の頁と、.NET（Microsoft Learn）の Process.StandardOutput・Process.StandardInput・ProcessStartInfo.RedirectStandardOutput の三つの頁です。設定・台本・どの置き場も変えていません。

## 1. 頁の題：Git - git-cat-file Documentation

- **出力の形**
  - 引き：「`<oid> SP <type> SP <size> LF` / `<contents> LF`」
  - 窓の台本に効く事：`--batch` は見出しの一行を出し、続けて `size` バイトの中身と改行一つを出します。中身は行で読まず、`size` バイトちょうどを読み、その後の改行一つを捨てます。
- **`--batch-check` の形**
  - 引き：「%(objectname) %(objecttype) %(objectsize)」
  - 窓の台本に効く事：出るのは見出しの一行だけで、中身は出ません。
- **`--buffer` が何をするか**
  - 引き：「Normally batch output is flushed after each object is output … With this option, the output uses normal stdio buffering.」
  - 窓の台本に効く事：`--buffer` を付けると、一つ書くごとに答えが出るとは限りません。書いてから読む、を一つずつ繰り返す形と組むと、答えが届かないまま待ち続けます。
- **`--batch-command` の `flush`**
  - 引き：「Used with `--buffer` to execute all preceding commands that were issued since the beginning or since the last flush was issued.」
  - 窓の台本に効く事：`--buffer` を使うなら `flush` を送るまで出力が出ない、と見ておきます。`--buffer` を使わなければ、一つごとに出力が出ます。
- **名の流し込みの終わり（入力を閉じた時）に出力が出るか**：頁に無い。
- **「読み手が読まないと書き手が止まる」旨の注意**：頁に無い。CAVEATS の節にあるのは、ディスク上の大きさとデルタの基の事だけです。

## 2. 頁の題：Process.StandardOutput Property / ProcessStartInfo.RedirectStandardOutput Property

- **止まる事（デッドロック）の注意**
  - 引き：「Synchronous read operations introduce a dependency between the caller reading from the StandardOutput stream and the child process writing to that stream. These dependencies can result in deadlock conditions.」
  - 窓の台本に効く事：子が出力を書く筋が詰まると、子は止まります。
- **入力と出力を両方つなぎ、同じ筋で書いて読む時についての注意**：頁に無い。StandardInput の頁にも、止まる事の話はありません。
- **勧めている形**
  - 非同期で読む。引き：「You can use asynchronous read operations to avoid these dependencies and their deadlock potential.」
  - 別の筋で読む。引き：「…creating two threads and reading the output of each stream on a separate thread.」
  - 先に出力を読み切ってから待つ。引き：「To avoid deadlocks, always read the output stream first and then wait.」
  - 二つの出力を読む時。引き：「use an asynchronous read operation on at least one of the streams.」
  - 非同期と同期を混ぜない。引き：「You cannot mix asynchronous and synchronous read operations on a redirected stream.」
- 窓の台本に効く事：4359 個の名を同じ筋で全部書き込み、その後で読む形は、勧めの外です。出力の管が満ちると git が止まり、git が入力を読まなくなるので、こちらの書き込みも止まります。読み手を別の筋か非同期にするのが、頁に沿った形です。

## 3. 頁の題：Process.StandardOutput Property（文字で読む時と生のバイトで読む時）

- 引き：「Gets a stream used to read the textual output of the application.」（型は StreamReader）
- `BaseStream` で生のバイトを読む事・中身にバイナリが混ざる時の事・`StandardOutputEncoding`：三つの頁のどれにも無い。
- 窓の台本に効く事：頁が示しているのは、文字で読む事だけです。ここから先は私の推論で、頁の字ではありません。文字で読むと、`size` はバイトの数なのに文字の数で数える事になり、境がずれます。生のバイトで読む方が、`--batch` の形に合います。

## 窓なしの時だけ 180 秒で切れた訳

頁が言っているのは、詰まりが起こり得る事までです。手で回すと通り、予定表から窓なしで回すと止まる、その違いの訳は、どちらの頁にもありません。上の「同じ筋で書き切ってから読む」形がこの時に詰まった、というのは私の見立てで、確かめていません。

## 変えた所・版・関所

- 変えた物：無し。この紙は読むだけなので、clone にも置き場にも手を入れていません。
- commit の番号：無し（commit していません）。
- 版：無し（上げていません）。
- 関所：commit も push もしていないので、どれも回していません。core.hooksPath の確かめ、node --check、split-build check、serifu-extract --check、pre-commit、push-mine.ps1 は、いずれも当たる場面がありませんでした。
- 鍵・トークン・人の名・リンクは書いていません。

MARK: OWARI
