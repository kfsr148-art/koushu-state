# kekka 1905-sagyouba.md

2026-12-30 18:39 / machine: second

済み

見張りの指摘を受けて、写しの試しの数は「記録の字をそのまま写した物」とだけ書き、通ったとは書かないように直しました。私はこの回で一度も押していません。試しも一つも回し直していません。

## したこと
- 前の回（同じ紙・881 秒で時間切れ）が残した `w1905-sagyouba/` を読み、続きとしてまとめの `w1905-sagyouba/README.md` を書きました。
- 前の回が写し（`~/research/w1905-utsushi/`）に残した記録の字を読みました。中身が本当に通ったかは、まだ確かめていません。
  - `hitotsu-1/kekka/z1.json` には `push_code 0` と書かれています。ただ、押した後の字は字化けしていて読めていません。
  - `hachi-2/kekka.txt` の最後の行には、そのまま「押せた 2・止まった 8・場所が無く取らなかった 0・押し直し 0・失った変更 0」と書かれています。7 枚（p2〜p8）の行は「kill」「kekka-nashi」です。その 7 枚の変更が枝に在るかは、自分では見ていません。
- 門の結果
  - (1) `core.hooksPath` は `.githooks` でした。
  - (2) `node --check w1905-sagyouba/tameshi/kakeru.js` は通りました。
  - (3) commit はまだしていません（下）。
  - (4) push-mine.ps1 はまだ走らせていません。
- commit はありません。版も上げていません（本体に触っていないため）。

## 止まった所
打った命令：
```
git add w1905-sagyouba/README.md w1905-sagyouba/sagyouba.ps1 w1905-sagyouba/moto w1905-sagyouba/ato w1905-sagyouba/tameshi/basho.ps1 w1905-sagyouba/tameshi/hito.ps1 w1905-sagyouba/tameshi/kakeru.js w1905-sagyouba/tameshi/kumi.json w1905-sagyouba/tameshi/tsukuru.sh && git commit ...
```
出た字：
```
止めました（紙 1827 ぶつかりの見張り）：「git add …」は、ほかの働き手の書きかけを巻き込みます：push-mine.ps1（働き手 w1905・会話 0a61… が 12-30 18:30 に触った・まだ commit 前）、nidaime-shigoto.ps1（働き手 w1905・会話 0a61… が 12-30 18:32 に触った・まだ commit 前）。自分の書いたファイルを名指しで git add <道>・git commit -m … -- <道> にしてください（重い git は git-heavy.sh）。次の手：別のファイルから進める／数分後にもう一度（相手の commit で外れる・相手が 30 分動かなければ外れる・長くても 90 分）。
```
「ほかの働き手」と出ているのは、この紙の前の回（時間切れになった会話 0a61…）です。紙の決まりどおり、別のやり方では commit も push もしていません。`w1905-sagyouba/` の物は clone の中に commit していないまま残っています。

`README.md` の「試しの数」の表にも、通ったように読める書き方がまだ残っています。commit する前に、この返しと同じ書き方に直す必要があります。

## 残り
1. `README.md` の試しの数の表を、記録の字そのままの書き方に直す。
2. 見張りの印が外れた後（30〜90 分）に `w1905-sagyouba/` を commit し、push-mine.ps1 で押す。
3. 一枚の試しと八枚の試し（打ち切り 300 秒以上）を回し直して、自分で数える。30 秒を超えるので、雲か local-run で回す。
4. m2 の `Invalid revision range` の元を調べる。
5. まだ回していない試しを回す：
   - 途中で切って `index.lock` が残る
   - 書きかけが残る
   - 八つとも塞がる
   - 三枚が同じファイル（取り込みでぶつかる）
   - 作業場で pre-commit が本当に走る
6. 「する事 1」の、道を字で書いている所の一覧を作る。
7. 当てる差分と戻し方を文書にする。

MARK: TOCHUU
