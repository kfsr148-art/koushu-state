# kekka w1320-okuri-ire2.md

2027-01-02 16:33 / machine: second

済み

この紙は二つに分けて列に戻しました。直し・commit・push はまだしていません。

最初に `kakari.js mite 1320` を回すと「suru wakeru・hajime true」と出たので、決まりどおり二つの小さい紙に分けました。そこから先は手を付けていません。`core.hooksPath` が `.githooks` なのは確かめました。commit をしていないので、commit 前の検査（node --check など）と push-mine.ps1 は回していません。押した commit の番号も版もありません。

**分けた紙**（`wakeru 1320` の返り：`{"waketa":"1320","kami":["w1320-okuri-ire2-wake-1.md","w1320-okuri-ire2-wake-2.md"],...,"aki":2}`）
1. **w1320-okuri-ire2-wake-1.md**：元の紙のする事 1 と 2 です。
   - main の `w1314-okurinaosu/ireru/ireru1314.js` を `--dry` で回してから、`~/.claude/push-mine.ps1` に入れます。この台だけに在る行は残します。
   - 入れる前の字を `push-mine.ps1.w1314-mae` の名で控えます。
   - 入れた後に構文の検査を通し、通らなければ控えから戻します（この一歩は分けた時に足しました）。
   - 触るのは `~/.claude/push-mine.ps1` とその控えだけです。
2. **w1320-okuri-ire2-wake-2.md**：元の紙のする事 3 と、「後・同・無駄」の測りです。
   - 写しの置き場で、重なって断られる所から、送り直して済みの印が付く所まで通しで回します。
   - 刻を進めた早回しと、雲での12人同時二回も回します。
   - 直す前と後で、断られた押しの数と、済みの印が付くまでの分を比べます。
   - 結果は `w1314-okurinaosu/tameshi/kekka-w1320-wake2.md` に書く、としました。この名前は分けた時にこちらで決めたもので、元の紙には書かれていません。
   - push-mine.ps1 は触らないので、分け 1 とは触る物が重なりません。

どちらの紙にも、元の紙の本人の言葉・決め・守る事をそのまま写しました。二つの紙が手すきの働き手に取られ、両方済めばこの枠は済みになります。

確かめ：git ls-tree --name-only origin/main -- w1314-okurinaosu/ireru/ireru1314.js
出るはず：w1314-okurinaosu/ireru/ireru1314.js
MARK: TOCHUU
