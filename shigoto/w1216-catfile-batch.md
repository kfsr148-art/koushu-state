# 枠 1216：git cat-file --batch を別の台本から流す時に詰まる訳を公式の頁で確かめる（読むだけ・20 分以内）

変えるのは kekka/w1216-catfile-batch.md を書く所だけ。設定・台本は変えない。

- 一代目の控え（Windows・PowerShell 5.1 の台本）は、索引に入った綴りの中身を `git cat-file --batch` 一本に名を流し込んで読み、鍵の字が混ざっていないかを見ている。手で回すと 4359 個が 22 秒で済むが、予定表から窓なしで回した時は 180 秒の上限で切れた。

## 確かめる事（git の公式の git-cat-file の頁と、.NET の公式の System.Diagnostics.Process の頁を読む）

1. git-cat-file の頁：`--batch` と `--batch-check` の出力の形（見出しの行と中身の後の改行）。`--buffer` が何をするか、使った時に出力がいつ出るか（`--batch-command` の `flush` を含む）。頁に「読み手が読まないと書き手が止まる」旨の注意があるか。
2. Process の頁：`RedirectStandardInput` と `RedirectStandardOutput` を両方使い、同じ筋で書いて読む時に止まる事についての注意（デッドロック）。勧めている形（非同期で読む・別の筋で読む・どちらかを先に全部）を一行ずつ。
3. Process の頁：`StandardOutput` を文字で読む時と `BaseStream` で生のバイトを読む時の違い（中身にバイナリが混ざる時）。頁に無ければ「頁に無い」。

## 返す形（kekka/w1216-catfile-batch.md）

- それぞれ：頁の題、頁の字の短い引き（一行）、窓の台本に効く事を一行。
- 鍵・トークン・人の名・リンクは書かない。
