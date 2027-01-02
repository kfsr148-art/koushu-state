# kekka w1327-juuroku-wake-wake-4.md

2027-01-02 20:14 / machine: second

済み

分け 4 を済ませ、main へ押しました。押した commit は **a4b406d5412a68d45d59693a609452bddc07878b** です。置いた差分は、元の写し（`*.bak-w1327`）に当てて通る事を二回確かめました。

**した事**（置き場は koushu-handan main の `w1327-juuroku-wake/` の直下。`shiken/` には触っていません）
1. **差分を二つ置いた**：`kakari.js.patch`（`kakari.js.bak-w1327` から今の `kakari.js` への違い）と `nidaime-shigoto.ps1.patch`（`.bak-w1327` から今の物への違い）。`git diff --no-index` で作った git の形で、`git apply`（`-p1`）でそのまま当たります。
   - 伏せた所：`kakari.js` の差分の中で、枠 1327 の頭の書き置き（501 行目）に本人の言葉がそのまま在ったので、中身の言い換えに替えました。そのため、当てた後の `kakari.js` はこちらの今の物とこの書き置きの一行だけが違います。動きは同じです。秘密と会話の番号は差分の中にありませんでした。
2. **当て方の一枚 `README.md` を置いた**：何をどこへ当てるか、当てる前の写し、当てた後の `node --check` と ps1 の構文の見方、落ちた時の戻し方を書きました。
   - この機の git は `core.autocrlf=true` です。そのまま当てると、当てた二つのファイルの改行が CRLF に変わるのを試しで見ました。なので当て方には `git -c core.autocrlf=false apply` を使う事と、差分を `git show origin/main:…` で LF のまま取り出す事を書いてあります。
3. **元の写しに当てて確かめた**（`~/.claude/nidaime-jobs/w1327-juuroku-wake-wake-4/mk/t`・`t2`。t2 は commit に入った差分そのものを取り出して当て直した所）：
   - `apply` は二つとも `Applied patch … cleanly.` と出ました。
   - 当てた後の `kakari.js` は `node --check` を通りました。
   - 当てた後の `nidaime-shigoto.ps1` は今の物と一字も違わず（`cmp`）、PowerShell の構文の誤りは 0 でした。
   - 当てた後の `kakari.js` と今の物の違いは、伏せた一行だけでした。

**版**：上げていません（本体には触っていません）。

**門**
- (1) `core.hooksPath` は `.githooks` でした。
- (2) 変えた .js と部品は無いので、その検査は要りませんでした。台詞にも触れていません。
- (3) pre-commit の検査は走って通りました（部品 koushu-handan と panel が本体と一字も違わない）。
- (4) `push-mine.ps1` は、secret-gate が秘密の字 0個、`kakari.js oseru` が通る、pre-push の構文検査が NG 0件、と出て、`422692cd3..a4b406d54 HEAD -> main` と押しました。終わりの番号は 0 です。
- この紙は台帳で済みになりました。枠 1327 で残っている紙は分け 3 だけです。
- `kakari.js mite` は三回ともそのまま続けると出たので、分けていません。

確かめ：git show a4b406d54 --stat
出るはず：w1327-juuroku-wake/kakari.js.patch

MARK: OWARI
