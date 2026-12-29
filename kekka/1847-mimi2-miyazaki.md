# kekka 1847-mimi2-miyazaki.md

2026-12-30 07:38 / machine: second

済み

# 紙 1847：耳打ちの続き・宮崎 の返り

宮崎の七人ぶん 511 行を `w1840-mimi2/kaeri/miyazaki.tsv` に置き、main へ push しました。書く本数の表と比べて欠けも余りもありません。

## 何があったか
- 前の実行は 511 行を書き、読み手二本の直しを入れて commit（a5ef93040）まで済ませていました。そこで時間切れになり、push はされていませんでした。
- 今回はその中身を確かめ直しました。その間に origin/main に新しい commit（57fca0a82・掘り出し）が一つ入っていたので、自分の commit をその上に載せ直して（rebase）から push しました。

## 変えた物
- 足したのは `w1840-mimi2/kaeri/miyazaki.tsv` の一つだけです（511 行と頭の行）。
- 本体（`parts/`・`koushu-handan.html`）、声、版の番号、`tooru.tsv` には触っていません。版は変わっていません。
- commit：**622169cfe**（main に在るのを fetch して確かめました）。

## 確かめた事
- **七人**：butler・strategist・blunt・lady・french・ichihime・sensei の全員に行があります。
- **本数**：`kaki-kazu.tsv` の miyazaki の `kaku` と人物×場面ごとに突き合わせました。要る数 511 に対して在るのも 511 で、欠け 0・余り 0 です。
- **tehon.js**：`tehon 511行 外れ 0 組 128種 一番 4.9%（今 36.2%）`
- **読み手二本の直し**：読み手 A は 34 行、B は 10 行、合わせて 44 行の直しを出しました。
  - 40 行は案のとおり最終の表に入っています。
  - 残りの 4 行（butler キ7・french ケ3・sensei E1-6・butler ク3）は、二度目・三度目の直し（2 行＋3 行）で書き替えてあり、それが表に入っています。

## 検査（gate）と結果
1. `core.hooksPath`：`.githooks` でした。
2. `node --check` と `split-build.js check`：変えた .js も触った parts も無いので、要りませんでした。
   - `node serifu-extract.js --check`：念のため回し、serifu.txt・serifu-adv.txt とも本体と一致しました（exit 0）。
3. pre-commit：前の実行の commit の時に走ったはずです。ただ、前の実行は打った命令が残らない形なので、今回はその結果を見ていません。今回は新しい commit を作っていません。
4. push は push-mine.ps1 で行い、終了コード 0 でした。
   - secret-gate：秘密の字 0 個
   - kakari oseru：ok
   - pre-push：構文検査 NG 0 件。koushu-handan と panel は、部品を繋いだ物が本体と一字も違いませんでした。
   - `57fca0a82..622169cfe  main -> main`

MARK: OWARI
