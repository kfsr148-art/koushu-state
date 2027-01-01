# kekka w1271-hako-narashi-tsuzuki-2.md

2027-01-01 14:09 / machine: second

済み

まだ仕上がっていません。本物の `kakari.js` への入れ込みが本人の手待ちで、無駄の数は明日にならないと数えられないためです。今回は入れる台本を今の `kakari.js` に合わせて直し、押しました。押した commit は **ddf8f6899**（main）です。

## 今回した事
1. **入れる台本が今の字に合わなくなっていたので直した**
   - 前の回の後に、枠 1272 が本物の `~/.claude/kakari.js` に `dan` を足しました（13:39 と 14:07 に書き替え）。
   - そのため書き出しの行が `module.exports = { dan, ageru, …` に変わっていました。
   - 前の回の `ireru1271.js` を書かずに回すと、`STOP: anchor 9 found 0 times` で止まる所でした。前の回の一行を貼っても、何も入らなかったという事です。
   - 9 か所目の目印を `module.exports = { ` だけにしました。`dan` が在っても無くても合います。
   - 1272 の変更は `dan` を足しただけで、ほかの 8 か所の目印には触れていません。
2. **写しを作り直して試しを回し直した**
   - `moto/kakari.js` を今の本物（1272 の後の字）の写しに替えました。
   - `ato/kakari.js` を `ireru1271.js --out-dir` で作り直しました。`dan` の書き出しも残っています。
   - 写しの列の試し `tameshi1271.js` の結果：
     - 後の字：`RESULT: ALL OK`（OK 26件）
     - 前の字：`RESULT: FAIL 21`
3. **本物へは書かずに回しただけ**：`ireru1271.js --dry` で 9 か所とも一度ずつ見つかり、`node --check` も通りました。書いてはいません。
4. **README**：写しの SHA256 を新しい値に直し、続き2の一段を足しました。

版：パネルは v426 のままです（上げていません）。

## 門
- `core.hooksPath` は `.githooks` でした。
- `node --check`：変えた .js 3本（`ireru1271.js`・`ato/kakari.js`・`moto/kakari.js`）とも通りました。
- parts と台詞は触っていないので、split-build check と serifu-extract は回していません。
- pre-commit：走って通りました（部品と一枚とも一字も違わない）。
- `push-mine.ps1`：
  - secret-gate：秘密の字 0個
  - oseru：ok（1271）
  - pre-push：NG 0件
  - 押せて、終了コード 0、押した commit は ddf8f6899 です。

## 残り2件
1. **直しを両方の台に入れる（人手待ち）**：二代目でも一代目でも、PowerShell に次の一行を貼ると入ります。前の回と同じ一行で、今は直した台本が main に在るので入ります。
   ```
   git -C $HOME\Desktop\mahjong\koushu-handan fetch -q origin main; git -C $HOME\Desktop\mahjong\koushu-handan show origin/main:w1271-hako-narashi/ireru1271.js | Out-File -Encoding ascii $env:TEMP\ireru1271.js; node $env:TEMP\ireru1271.js
   ```
   - `PUT:` と出れば入りました。`STOP:` なら何も変えていません。
   - 戻す時は、`kakari.js.w1271-mae` を `kakari.js` に写し戻します。
   - 作業場の外を書けない決まりなので、`~/.claude/oita-ichiran.md` にも一行書いていません。
2. **無駄の数**：箱に落ちた数・列に戻した数・消した数は、明日（1-2）に `node ~/.claude/kakari.js hako` の `kazu` で数えて返りに書きます。
   - 「消した数」（パネルの「消す」）をどこで数えるかは、まだ決まっていません。

止まり：
- 何：本物の `~/.claude/kakari.js` に直しを入れる所（作業場の外を書けない決まりなので、窓からは入れられない）
- 出た字：直す前の台本を `--dry` で回した時の字「STOP: anchor 9 found 0 times (must be 1): module.exports = { ageru,」。直した後は「kakari.js sha256 after: cf87928d… (9 anchors, node --check ok)」「DRY: nothing written」
- 試した道：`ireru1271.js --dry` を本物へ ×2（直す前に 1回 STOP、直した後に 1回通った）／写しの列の試し `tameshi1271.js` ×2（後の字 ALL OK・前の字 FAIL 21）
- 次：本人が上の一行を貼った後、`grep -c tomariOtosu ~/.claude/kakari.js` で入ったかを見る。無駄の数は 1-2 に数える
- 足りない：本人の手（二代目と一代目の両方で、上の一行を PowerShell に貼る）

確かめ：git grep -c "w1272 put dan" ddf8f6899 -- w1271-hako-narashi/ireru1271.js
出るはず：1
MARK: TOCHUU
