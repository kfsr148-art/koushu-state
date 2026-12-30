# kekka 1911-hori-kazu-zure.md

2026-12-30 19:07 / machine: second

済み

掘り出しの台本3つを読み、置き場の行を数え終わりました。224＝219＋5 は偶然ではなく、台本の数え方どおりの一致です。ファイルは何も変えておらず、commit・push・fetch・掘り出しの走らせもしていません（読んだのは origin/main `68d2dad18`）。

## 1. `newThisRun`・`droppedThisRun` を足す所・書く所

| ファイル:行 | 何をするか |
|---|---|
| `tools/horidashi-tsukusu.js:200` | 新しい掘りの回を始める時（前の回が `done`）に、`runId` を今の刻にし、`newThisRun: 0`・`droppedThisRun: 0`・`total: 0` で始める。 |
| `tools/horidashi-tsukusu.js:214` | `st.total = have.length`。置き場に前から在る件数で、`total` だけを上書きする。 |
| `tools/horidashi-tsukusu.js:286-287` | `nd = rows.filter(r => r.ichi.drop).length` を数え、`st.newThisRun += rows.length - nd`・`st.droppedThisRun += nd`・`st.total += rows.length` と足す。掘り先ごとの `K.neu`・`K.dropped` も同じように足す。 |
| `tools/horidashi-tsukusu.js:207` | `save()` が `writeAtomic` で state.json に書く。 |
| `tools/horidashi-tsukusu.js:303・308` | 知らせの字に使う（「置き場に全部で total 件（この掘りで新しい newThisRun 件・一段目で外した droppedThisRun 件）」）。 |
| `tools/horidashi.js`・`tools/horidashi-okiba.js` | この2つの名は一度も出ない。`horidashi.js:151・162` の `rec.dropped` は別の回の記録の json・md 用で、置き場にも state にも関わらない。 |

数える条件：
- **行（rows）に入る**（`:273-282`）：題と URL が在り、前に見た URL ではなく、棚の写しにも無く、`must` と一言の語（`W.terms`）に当たる物。
- **「落とす」**：一段目の `ichiOf(...)`（`:279`、`makeIchi`）が `drop` を返した行。
- **「新しい」**：rows のうち drop でない行。

## 2. 置き場に行を書く所
- 書くのは `tools/horidashi-tsukusu.js:284` の `appendItems(OKI, rows)` だけです。中身は `:81-89` で、500件ごとに次の `items-NNNN.jsonl` へ移ります。`horidashi-okiba.js` は置き場の jsonl を書きません（`:3` の注にも「tsukusu だけが書き足す」とあります）。
- 書く `rows` は落とした行も含む全部で、数える `:286` より前に書かれます。つまり**落とした件も行として置き場に残ります**。
- 見分けの印：落とした行は `ichi: { drop: … }`、新しい行は `ichi: { ok: true }`（`:282`）。どちらの行にも `runId: st.runId` が付きます。

## 3. 数え直し
- 字を含む行：`git grep -c -F "2026-12-30T07:54:56.833Z" origin/main -- reports/horidashi/okiba/items-*.jsonl` で 224行。全部 `items-0097.jsonl` に在ります。
- 項目で数え直した結果（この224行を JSON に読み、node で数えた）：
  - `runId` が上の値と同じ行：224（違う行は0、読めない行は0）。字を含むだけの行は無く、224行すべてが `runId` の項目で一致しています。
  - そのうち `ichi.drop` の行：5。`ichi.ok` の行：219。
  - `id` も `url` も224種で、重なりはありません。
- state.json（`git show origin/main:reports/horidashi/hori/state.json`）：`runId 2026-12-30T07:54:56.833Z`・`word 聞き返 clarify`・`newThisRun 219`・`droppedThisRun 5`・`total 48477`・`done true`。

## 4. 決め
- 数え方どおりの一致です。`:284` で drop も ok も一緒に置き場へ書き、`:286-287` で同じ rows を drop の有無だけで 219 と 5 に分けて数えているからです。
- 置き場の 224行は、ok 219 と drop 5 にそのまま分かれます。state と置き場は同じ一回の rows から数えているので、必ず揃います。
- **読む紙の「全 N 件」には 219 を使うべきです**（`runId` が一致し、かつ `ichi.ok` の行）。224 は落とした5件を含む「書いた行の数」です。また、知らせの字の「置き場に全部で」は `total`（48477）を指していて、この回の数ではありません。

## 5. 確かめに使った数の元
- 224・219・5（置き場）：origin/main の `reports/horidashi/okiba/items-*.jsonl` から、runId の字を含む行を `git grep -h -F` で抜き出し、node で JSON に読んで、`runId` の一致・`ichi.drop` の有無・`ichi.ok` の有無を数えました。
- 219・5・48477（state）：origin/main の `reports/horidashi/hori/state.json` を `git show` で取り出し、node で `newThisRun`・`droppedThisRun`・`total` を読みました。
- 行の番号：`git show origin/main:tools/<名>.js` を grep と sed で開いて確かめました。

門：直しの無い紙なので、commit・push の門は走らせていません。`core.hooksPath` も、読むだけの紙なので見ていません。途中で一度、`git ls-tree` に `timeout` の前置きが無いとして見張りに弾かれ、前置きを付けて打ち直しました。

MARK: OWARI
