# kekka w1274-tebanasu-ireru.md

2027-01-01 14:22 / machine: second

済み

**押せていません。** 本物の `kakari.js` への入れ替えは済みましたが、その記録の commit が main に届いておらず、紙は途中で止まっています。

## 1. 本物の kakari.js に入れた（済み）
- koushu-handan の main から `w1271-hako-narashi/ireru1271.js` を取り出して一時置き場に写し、二代目の `~/.claude/kakari.js` に対して走らせました。
  - 先に見るだけ（14:23:11）：9 か所とも見つかり、node --check も通りました。
  - 本番（14:23:19）：`PUT:` が出て、終わりの番号は 0。写しは `kakari.js.w1271-mae` に残っています。
- 入れる前の SHA256 は `ba0e69a3…` で、main の `moto/` と同じです。入れた後は `cf87928d…` で `ato/` と同じです。つまり、写しで 26 件とも合格した字がそのまま本物に入っています。
- 入れた後の本物も `node --check` を通りました。
- 枠 1272 が足した `dan` は残っています（`function dan(` が在り、`module.exports = { tomariNo, tomariOtosu, dan, ageru, …`）。
- 無駄：入れ替えそのものは約 8 秒です。見る・入れる・確かめるを合わせても約 1 分でした。

## 2. 本物の列を読んだ（済み）
- `kakari.js toru-na 1274 --kami w1274-tebanasu-ireru` → `{"kamiNai":["w1274-tebanasu-ireru"],"kakanai":false,"akiMB":7937}`
- `kakari.js hako` → `{"hako":[],"kazu":{}}`
- main の `state.json` の止まった枠は 1247 の一件だけです。1247 は列にもう無いので、箱に落ちた物は 0 件でした。
- 列（`narabi` で読んだ・済みを除く）：1268 最優先／1265・1271・1273・1274 優先（1274 は二代目が抱えている）／1262・1272 ふつう／1177・1178・1269・9194 最後。

## 3. 記録の commit と押し（止まった）
- clone に `w1271-hako-narashi` を sparse-checkout で足し、README に「二代目に入れた・前後の SHA・hako 0 件・一代目の分は枠 1273」の一段を書きました。版は上げていません。
- 門の結果：
  - (1) hooksPath は `.githooks` でした。
  - (2) 変えた .js は無く、部品・台詞にも触れていないので、この門で回す物はありませんでした。
  - (3) pre-commit は通りました（「部品 12 を繋いだ物は koushu-handan.html と一字も違わない」「部品 10 を繋いだ物は panel.html と一字も違わない」）。
  - (4) push-mine.ps1 で止まりました。
- 打った命令：`timeout 50 powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\wt\2"`
  - 一度目は `timeout 58` で打ち、見張りに「timeout の和が 60 秒を越える」と弾かれました。同じ命令の N を下げて 50 で打ち直したのがこの一手です。
- 出た字：
```
作業場（C:\Users\kokoa\Desktop\mahjong\wt\2）から押す：fetch してから origin/main を取り込み、HEAD:main へ押す
押す前の読み（紙 2018）：origin/main とのぶつかり無し（0.14 秒）
origin/main を取り込んだ（rebase）
secret-gate: 2 … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
{"ok":true,"mita":["1274"],"tooru":[{"waku":"1274"}]}
押します（pre-push の検査は今までどおり走ります）
exit=124
```
- pre-push の検査の途中で、わたしの付けた 50 秒の時間切れが来ました。
- その後も origin の main は `6246ee14f…` のままで、この commit は入っていません。pre-push の sh だけが親を無くして残っており、押しの本体は切れています。
- 決まりどおり、別の道では押していません。commit は clone の手元の枝にあり、書きかけの物はありません。
- 次にすること：push-mine.ps1 を、前面の 60 秒の枠より長く走らせられる形で回し直せば、この commit が入ります。

残り1件
1. README の記録の commit を main へ押す（push-mine.ps1 が pre-push の途中で 50 秒の時間切れ）

確かめ：git grep 入れた（枠 1274 HEAD -- w1271-hako-narashi/README.md
出るはず：cf87928d
MARK: TOCHUU
