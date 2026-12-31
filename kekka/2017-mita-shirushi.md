# kekka 2017-mita-shirushi.md

2026-12-31 17:59 / machine: second

済み

紙 2017 は終わりました。直した写しと差分を置いて main へ押しました。本物の `~/.claude\kensan.js` は替えていません（紙の決めどおり、六つがそろってから一回で入れます）。

**押した commit**：`4f44b598190ee6b81a625cb54bb38a656eaac041`（push-mine.ps1 が出した番号・main の先祖に在るのも見ました）
**版**：上げていません（本体・画面は変えていない）

## 変えた物（`w2017-shirushi/`）
- **`kensan.js`**：`~/.claude/kensan.js`（元 sha256 93f1d020…）を写して直した物です。
  - 記録の一行に三つの欄を足しました。`head`（走らせる前の HEAD）、`om`（手元の origin/main・fetch はしない）、`kaki`（書きかけの数。`git status --porcelain` の行の数）です。
  - 確かめの後に origin/main を読み直します。版が替わっていれば `mae` に訳を並べ、字の返りでは「前の版で確かめた（…）」を出します。
    - `om-susunda`：確かめている間に main が進んだ
    - `head-nashi`：走らせた HEAD が main に無い
    - `mei-nashi`：確かめの命令が名指した commit が main に無い（rebase の前の番号を書いた形）
  - 止めず、取り消さず、結果と終わりの番号も変えません。`judge`・`allowed`・`extract`・`split`・`kazoe` は一字も変えていません。
  - 今の Test-Kensan の log は決まった欄しか拾わないので、`mae` は log には出ません。出るのは `iki/kensan.jsonl` の行と `--json` の返りです。ps1 は触っていません。
- **`sabun/2017-kensan.diff`**：元との差分です。頭に紙の番号の印と、元と後の sha256 を付けました。+30 行・-3 行です。
- **`kazoe-ban.js`**：1日後に数える物です。その日の「合わない」を、欄無し・前の版・版は同じ・書きかけ在りに分けて数えます。
- **`tameshi/`**：12 人同時の試し（`tameshi.js`）、二回の結果、今日の本物の記録の写し（40 行）を置きました。
- **`kensan.moto.js`**：元の字そのままです。試しで元と比べるために置きました。

## 見た事
- **前からの読み手**
  - 日ごとの数：欄が増えても、元の `kazoe` と直した物で同じ数が出ました（試しの二回とも、数の違い 0・`kensan-hi.json` のずれ 0）。
  - `w2006-saikaku`：直した写しを渡して流すと、「作り値 17 枚・崩れ 4・当たり前 3・流せない 2・見逃し 0・間違った知らせ 0」で元と同じでした。違ったのはミリ秒だけです。一回目は 25 秒で切れましたが、打ち直すと通りました。
- **前の記録**：書き足していません。欄が無いまま読めます。12-31 の合わない 9 件は、9 件とも「欄無し」と数えられました。
- **12 人同時で二回**：二回とも、失われた行 0・混ざった行 0・違う番号 0・判定が元と違う 0 でした。
  - 一回目は記録が 40→52 行、二回目は 52→64 行です。
  - `head-nashi`・`mei-nashi`・書きかけは、12 人の試しの中で起こしてから記録と比べました。
  - `om-susunda` は 12 人の中では起こせないので、その見方の所（`maeOf`）にだけ別の値を渡して出るのを見ました。
- **無駄**：一枚に +0.3〜0.9 秒増えます（元 93〜121 ms、後 403〜1032 ms）。他の紙が同じ機械で走っていて揺れが大きいです。Test-Kensan の 45 秒の切りには遠いです。

## 門
1. core.hooksPath は `.githooks` でした。
2. 変えた .js は四つとも `node --check` が通りました（kensan.js・kensan.moto.js・kazoe-ban.js・tameshi/tameshi.js）。parts と台詞は触っていないので、split-build と serifu の検査は要りませんでした。
3. pre-commit の検査は通りました（部品を繋いだ物が koushu-handan.html・panel.html と一字も違わない）。
4. push-mine.ps1 は一度目で押せました。
   - 見張りに一度弾かれました。push-mine の道具の時間切れを 120 秒にしたのが「60 秒まで」に当たったためで、言われた通り 60 秒にして同じ命令を打ち直しました。
   - 中の検査は全部通りました（kakari の問い ok、secret-gate 秘密の字 0、pre-push の構文検査 NG 0）。押しは終わりの番号 0 でした。

本物の `~/.claude`・settings・hook・見張り・予定表・`w2008-ninzu`・`w2012-matome` は触っていません。入れる台本と貼る一行も作っていません。

確かめ：git ls-tree --name-only 4f44b598190ee6b81a625cb54bb38a656eaac041 -- w2017-shirushi/sabun/2017-kensan.diff
出るはず：w2017-shirushi/sabun/2017-kensan.diff
MARK: OWARI
