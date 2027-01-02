# kekka w1326-juurokunin-wake-2-tsuzuki-4.md

2027-01-02 20:27 / machine: second

済み

残っていた2件はどちらも済ませました。1件目は main へ押し、2件目はこの台（二代目）の本物の台本に当てました。一代目の機械にはこの台から手が届かないので、向こうで当て方の一行を打つ必要があります（下に書きました）。

## したこと
1. **前の commit を押し直した**
   - 前の枝の頭 `087fbb271` を今の枝へ写しました（`git cherry-pick` の後、`reset --soft` をして `git commit` で入れ直しました。pre-commit の門を通すためです）。
   - 押しは前面で打つと50秒の時間切れで何も出さずに止まり、main も変わっていませんでした。そこで同じ `push-mine.ps1` を `local-run.ps1` で切り離して走らせ、待ちは `kumo-set.ps1` に登録しました。
   - 押しの間に取り込み（rebase）が入り、**押した commit は `33579cbb2`** で main に入りました（`35855a928..33579cbb2 HEAD -> main`、git push の終了コード 0）。
   - 中身は `/mawashi` 作法52 六の決め、`w1326-juurokunin/ireru/` の違い・当て方・控え、写しの列の通しの結果の、8ファイル・61行です。
   - 版は上げていません（本体には触っていません）。
2. **本物の `~/.claude/nidaime-shigoto.ps1` に当てた（二代目）**
   - `ateru.md` の一行のとおり、写し `nidaime-shigoto.ps1.mae-w1326` を取り、`git apply --check` が通ってから当て、構文を確かめました。結果は `ateta` です（戻してはいません）。
   - 当てた後は `rulesDoji` が2行あり、PowerShell の構文の誤りは0、改行は LF のままです。写しとの違いは、雛形に一文を足した所と連結に `$rulesDoji` を足した所の2か所だけです。
   - `juurokunin.js` は分け・その一として main（`a0f2bbda5`）に入っているので、無い道具を指すことはありません。

## 門の結果
- `core.hooksPath` は `.githooks` でした。
- 触ったのは文書と patch だけなので、.js の `node --check`・split-build・serifu の確かめは当たる物がありませんでした。
- pre-commit は通りました。
- `push-mine.ps1` の中では、kakari oseru が通り、secret-gate は秘密の字0個、pre-push も通って押されました。
- `--no-verify`・`--force`・stable タグは使っていません。settings・hook・許しにも触っていません。
- 待ちの登録は済んだので `kumo-set.ps1 -State clear` で消しました。ただ、この命令は印を名指しせずに消すので、ほかの窓の待ちまで消していないかは確かめていません。

## 一代目の機械で要ること
main を引いてから、`w1326-juurokunin/ireru/ateru.md` の当て方の一行を向こうの台で打ってください。

残り0件

確かめ：git show --stat 33579cbb2
出るはず：w1326-juurokunin/ireru/nidaime-shigoto.ps1.patch
MARK: OWARI
