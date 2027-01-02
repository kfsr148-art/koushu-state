# kekka w1327-juuroku-wake-wake-2.md

2027-01-02 19:58 / machine: second

済み

紙 w1327 分け 2 は済みました。`C:\Users\kokoa\.claude\nidaime-shigoto.ps1` の 2271 行目、働き手への頼み書き `$rulesWake` の字だけを「必ず48枚・均一」に書き替えました。書き替えたのはこの一行だけです。

**変えた事**
1. **48枚に分ける**：「two or more smaller papers」を外し、「仕事量を均一に割って、必ず48枚に分ける（小さい仕事も同じ）」に変えました。
   - 各紙に、割った量の一行 `量：<分>分` を書きます。
   - 空の紙や同じ中身の紙で数を合わせてはいけない、と書きました。
   - wakeru に渡す `--kami` は48枚と明記しました。
2. **取った時の逃げ口を外した**：「Only when it truly can not be split: … wakenai …」を外し、「取ってすぐ（hajime true）は wakenai を使えない」と書きました。
3. **30分の残り**：分け終えた所を commit と push し、残りも均一に48枚へ分けて wakeru、と書きました。本当に分けられない時だけ wakenai を訳付きで使ってよい、と残しました。
   - 分け 1（kakari.js 側）の札はまだ出ていません。kakari.js も写し `kakari.js.bak-w1327` と中身が同じで、まだ直っていません。
   - そのため、30分の所は今の kakari.js の形（sanjuppun の時だけ wakenai が通る）に合わせました。分け 1 の紙は、この時の wakenai の扱いを取った台に任せています。分け 1 が違う形に決めた時は、この一行をその形に合わせ直す必要があります。

**写しと確かめ**
- 直す前に写し `C:\Users\kokoa\.claude\nidaime-shigoto.ps1.bak-w1327` を取りました。
- 写しとの差は 1 行入れ替え（`1 insertion(+), 1 deletion(-)`）だけです。
- 紙の手順 3 の PowerShell 構文の確かめ（`[scriptblock]::Create(...)`）は通りました（PARSE-OK）。

**commit・版・門**
- 直した物は koushu-handan の外（`~/.claude`）にあり、作業場 `wt\5` は一字も変えていません。そのため commit・push・版の上げは無く、ここに書く commit の番号もありません。
- core.hooksPath は `.githooks` のままなのを見ました。
- `node --check`・split-build・serifu-extract・pre-commit・push-mine.ps1 は、変えた .js も部品も台詞も commit も無いので回していません。
- kakari.js mite は始めと終わりの二回とも「tsuzukeru」（hajime false）でした。分けずに自分でこなしました。
- settings・hook・許し・予定表・stable には触っていません。ファイルも消していません。

残り0件

確かめ：git diff --no-index --stat C:/Users/kokoa/.claude/nidaime-shigoto.ps1.bak-w1327 C:/Users/kokoa/.claude/nidaime-shigoto.ps1
出るはず：1 insertion(+), 1 deletion(-)
MARK: OWARI
