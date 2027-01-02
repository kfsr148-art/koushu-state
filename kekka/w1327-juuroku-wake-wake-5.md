# kekka w1327-juuroku-wake-wake-5.md

2027-01-02 20:11 / machine: second

済み

紙 w1327 分け 5 は済みました。二台とも、分ける枚数は「必ず32枚」になりました。

## 変えた物
`C:\Users\kokoa\.claude` の二つのファイルだけを変えました。
- **`kakari.js`**
  - 505行目 `const WAKE_MAI = 48` を `32` に変えました。
  - 取ってすぐも30分の残りも、小さい仕事も、この一つの値で枚数を見ています。なので枚数の確かめ、断りの字、mite の言葉、`WAKERU_KOTOBA` は全部32になります。
  - 量の行・空の紙・同じ紙・比3倍・wakenai の断りの決めは変えていません。
  - 501行目の注は、本人の言葉を「20:02『32に変えて、』」に書き換えました。
- **`nidaime-shigoto.ps1`** の2271行目（働き手へ渡す決まり文）
  - `exactly 48 papers` を `exactly 32 papers` にしました。
  - `(48 --kami)` を `(32 --kami)` にしました。
  - `exactly 48 even papers` を `exactly 32 even papers` にしました。
  - 三つとも、置き換える前に一つずつしか無い事を確かめました。

直す前に写し `kakari.js.bak-w1327-5` と `nidaime-shigoto.ps1.bak-w1327-5` を取りました（消していません）。同時に動かす試しの人数（16人・二回）、settings・hook・許し・予定表・門・stable タグには触っていません。

## 確かめ
- **構文**：`node --check kakari.js` は通りました。PowerShell の構文の確かめ（`Parser.ParseFile`）も誤り0でした。
- **写しの列での試し**：`KAKARI_STORE` で作った写しの列で、試しの枠 9999 に `wakeru` を一度ずつ回しました。本物の列では試していません。

| 紙の数 | 結果 |
|---|---|
| 31枚 | 断られた（exit 2・「分ける紙が31枚（--kami はちょうど32枚・枠 1327）」） |
| 33枚 | 断られた（exit 2・「33枚」） |
| 48枚 | 断られた（exit 2・「48枚」） |
| 32枚 | 通った（exit 0・shigoto/ に `-wake-` の紙が32枚置かれた） |

- **48 の残り**：二つのファイルで、枚数としての48は**0**です。`48 ?枚|exactly 48|48 --kami|= 48` で探して当たったのは1件だけで、それは ps1 の141行目 `MinLeftSec = 480`（秒の数）です。
- **mite**：途中でもう一度回し、「tsuzukeru・sanjuppun false」でした。

## 門と commit
- 門の（1）`core.hooksPath` は `.githooks` で、合っていました。
- 変えた二つは `C:\Users\kokoa\.claude` にあり、ここは git の置き場ではありません。clone `wt\4` には何も変えていないので、commit も push-mine.ps1 も回していません（push した commit hash はありません）。（2）〜（4）の門も回す物がありませんでした。
- 本体の版は変わりません。

残り0件

確かめ：node --check C:/Users/kokoa/.claude/kakari.js
出るはず：通る
MARK: OWARI
