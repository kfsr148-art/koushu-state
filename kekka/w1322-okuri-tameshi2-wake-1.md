# kekka w1322-okuri-tameshi2-wake-1.md

2027-01-02 17:05 / machine: second

済み

# 紙 w1322-okuri-tameshi2-wake-1：二代目の控え push-mine.ps1.w1314-mae を写しで測った結果

測り終え、結果の紙を main に送りました。この台は二代目です（`nidaime-jibun-saiki.ps1` が在るのを確かめた）。`kakari.js mite` は最初から最後まで「そのまま続ける」で、分けはしていません。

## 結果
どちらも雲の run 53270358273（success）で、台は作業場（worktree から HEAD:main へ押す・二代目と同じ形）です。

| 数 | 3回り | 早回し30分 | 1時間 | 2時間 | 12人同時二回 |
|---|---|---|---|---|---|
| 断られた押し | 0/3 | 0/3 | 0/6 | 0/12 | 2/24 |
| 断られたまま残った押し | 0 | 0 | 0 | 0 | 1 |
| 済みの印の無い済んだ紙 | 0 | 0 | 0 | 0 | 2 |
| 手元で済んでから印までの分 | 0 | 0 | 0 | 0 | 0（付いた22枚） |
| 消えた変更・二重に押した物 | 0・0 | 0・0 | 0・0 | 0・0 | 0・0 |

- **一台で順に押す形では断りが0でした。** ただし、ほとんど重なっていません。控えは錠の中で先に fetch→rebase してから押し、一回りが1.2〜3.5秒で終わるので、押しの最中に先に押す子とはほぼ当たりませんでした（押し直しも0）。
- **12人同時では2回断られ、押し直さずに番号1で止まりました。**
  - 出た字は `remote rejected … cannot lock ref 'refs/heads/main' … (incorrect old value provided)` です。
  - 控えはこの字を「先を越された」ではなく「ほかの訳」と見るので、押し直しに行きません。
  - その結果、押されずに残った commit が1つ、済みの印の無い紙が2枚残りました。
- **済みの印は、控えの push-mine は一度も付けませんでした。** 付いた印は全部、0で返った回に窓の手が付けた物です。
- 今の `~/.claude/push-mine.ps1` も `remote rejected` を「ほかの訳」の字に持っています。読んだだけで触っていません（直すのは同じ枠の別の分け）。

## 変えた物（koushu-handan の main）
- `.github/workflows/w1322-kumo-mae.yml` を足しました（測る workflow）。
- `w1314-okurinaosu/tameshi/kumo1322.js` を足しました。kumo1318.js を元に、押す置き場を worktree にした台です。
- 控えを字のまま `w1314-okurinaosu/tameshi/w1322-mae/push-mine.ps1` に写しました（cmp で同じと確かめた）。
- 結果の紙 `w1314-okurinaosu/tameshi/w1322-mae.md` を書きました（数の表・回した命令・出た字の要）。
- 雲は別に `reports/w1322-kumo-mae-r53270358273.md` を一本押しています。ato は測っていないので、その表の ato の列は undefined になっています。
- 版は上げていません（本体には触っていない）。

## 送り
- 押した commit（push-mine.ps1 が出した字）：`6c6101033444c3747c7bd12eb78e27707d5bac84`。origin/main に入ったのを fetch して確かめました。
- 前の段の台と workflow は、その前に同じ道で送ってあります。
- 列の済みの印は、今の push-mine が押した後に自分で付けました。出た字は `sumi 1322 w1322-okuri-tameshi2-wake-1.md {"kamiSumi":…,"nokori":["…wake-2.md","…wake-3.md"],"sumi":false}` です。この紙は済みになり、枠は残りの分け2つ待ちです。

## 門
- core.hooksPath は `.githooks` でした。
- 変えた .js（kumo1322.js）に `node --check` を通しました。parts と台詞には触っていないので、split-build と serifu-extract は要りませんでした。
- commit は2回とも pre-commit の hook を通りました（部品の揃え ok）。
- 公開の置き場に載せる前に、`secret-gate.js --unpushed` で「秘密の字 0個」を見ました。
- push は push-mine.ps1 だけで2回通し、どちらも終了コード0でした。kakari oseru・secret-gate・pre-push（NG 0件）も通っています。

## 止められた所
- 手元の写しの偽 origin への `git push`（worktree が作業場の形に見えるかの下見）は、見張り（錠オ）に弾かれました。やり直さず、別の道も使わず、全部を雲で回しました。
- 出た字は「弾きました（錠オ：push-mine.ps1 を通らない git push）」です。

確かめ：git ls-tree --name-only 6c6101033 -- w1314-okurinaosu/tameshi/w1322-mae.md
出るはず：w1314-okurinaosu/tameshi/w1322-mae.md
MARK: OWARI
