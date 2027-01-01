# kekka w1271-hako-narashi-tsuzuki-1.md

2027-01-01 13:59 / machine: second

済み

残り4件のうち2件が片付き、1件は直しを作って押したところで止まっています。押した commit は **9573c4060**（main）です。

## 今回した事
1. **する事 3（箱に落ちた止まった枠を、抱えている台が手放して列から外す）**：kakari.js の直しを作り、試しまで済ませました。二代目にも一代目にも、まだ入れていません。
   - 前の回に `~/.claude/kakari.js` を書き替えていた 1270 は、もう終わっています（今のファイルは 1270 の後の字と同じ）。
   - 今回の決まりでは作業場の外を書けないので、直しは作業場の `w1271-hako-narashi/` に置きました。入れる台本 `ireru1271.js` と、試しの `tameshi1271.js` です。
   - **直しの中身**：`toru`・`toru-na`・`ima` を呼んだ時に、公開の `main:state.json` にある止まった枠の一覧を読みます。列の枠でその一覧に在る物は、列から w1270 の箱へ移します。
     - 印がこの台の物と、印の無い物を移します。もう一台の印の物は、その台が次に呼んだ時に同じ事をします。
     - 最優先の段は移しません。
     - 箱から `modosu` で戻した枠は、同じ止まりではもう落としません。
     - `state.json` が読めない時は何も落とさず、今まで通り取ります。
   - **押す前の関門**：前の字では、列に無い枠を見ないので、手放した台が箱の枠をそのまま押せました。箱の止まった枠は断る（終了 5）ように直しました。
   - **本物の kakari.js**：`--dry`（書かない）だけ回し、9 か所とも一度ずつ見つかって構文も通りました。本物の `state.json` が読める事も見ました（読むだけ・止まった枠は 1247 の一件で、列にはもう在りません）。
2. **「後」と「同」の写しの列の試し**：全部合格でした。
   - 後：30分・1時間・2時間たっても、箱の物はどの台も取らず箱に残りました。
   - 同：12人同時を二回回し、止まった枠は一度ずつ箱に入って取られず、ほかの枠は一度ずつ取られ、無くなった枠は0件でした。
   - 後の字は `RESULT: ALL OK`、前の字で同じ試しを回すと `RESULT: FAIL 21` です。
3. **雲の panel-check の 320px・390px**：v426（84492f6bf）の「自動検査と配信」は success でした。「紙 w1271 箱」の試しは 320px・390px とも合格で、ログ全体で ✓ 582件・✗ 0件です。

版：パネルは v426 のまま（今回は上げていません）。

## 門
- `core.hooksPath` は `.githooks`。
- 変えた .js 4本（ireru1271.js・tameshi1271.js・ato/kakari.js・moto/kakari.js）に `node --check`：4本とも通りました。
- parts と台詞は触っていないので、split-build check と serifu-extract は要りませんでした。
- pre-commit は走って通りました（部品と一枚とも一字も違わない）。
- `push-mine.ps1`：secret-gate 0個・oseru ok（1271）・pre-push NG 0件で、押せました。

## 残り2件
1. **直しを両方の台に入れる（人手待ち）**：二代目でも一代目でも、次の一行を PowerShell に貼ると入ります。
   ```
   git -C $HOME\Desktop\mahjong\koushu-handan fetch -q origin main; git -C $HOME\Desktop\mahjong\koushu-handan show origin/main:w1271-hako-narashi/ireru1271.js | Out-File -Encoding ascii $env:TEMP\ireru1271.js; node $env:TEMP\ireru1271.js
   ```
   - `PUT:` で入りました。`STOP:` なら何も変えていません（w1270 が入っていないと言われたら、先に w1270-hako の一行を貼ります）。
   - 戻す時は `kakari.js.w1271-mae` を `kakari.js` に写し戻します。
   - 紙の終わりの条件は「本人の手は0回」ですが、今回の決まりで作業場の外を書けないので、入れる所だけ手が要ります。
   - 決まりでは `~/.claude/oita-ichiran.md` にも一行書く所ですが、これも作業場の外なので書いていません。
2. **無駄の数**：箱に落ちた数・列に戻した数・消した数は、次の日に数えて返りに書きます（`node ~/.claude/kakari.js hako` の `kazu`）。
   - 「消した数」（パネルの「消す」）をどこで数えるかは、まだ決めていません。

確かめ：git grep -c tomariOtosu 9573c4060 -- w1271-hako-narashi/ato/kakari.js
出るはず：5
MARK: TOCHUU
