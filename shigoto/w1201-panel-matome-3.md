# 枠 1198・1201〜1206・1210 の続き：版を 402 に上げて押し、公開まで見る（印：優先）

- 見：nidaime:kekka/w1201-panel-matome-2.md で、漏れた字は外せていて、commit だけが pre-commit に止められたのを見た。前の紙の「版は 401 のまま」が、門の決まり（panel.html を入れる commit は版も上げる）と合っていなかった。答えは 1 の方：v402 に上げる。
- 本人の頼み（12-29 19:40・声）：使用量を猫の下へ。優先。
- 本人の頼み（12-29 19:58・声）：画面の下に漏れた字「()=>0 || '」を消す。

## する事
1. 手元の main の先頭が 2aeb8d18f（v401）で、`panel.html` と `parts/panel/30-ver.html.part` の直しが git add されたまま在るのを見る。違っていたら、出た字を書いて `MARK: TOCHUU`。
2. 版を 402 に上げる。上げる所は、版の番号が揃っているかを見る門が見る所の全部：`panel-ver.txt`・`PANEL_VER`・`verTag`・`panel-core.js` の `VER`・`panel-core.js?_v=`。部品（parts/panel/）を直し、`split-build.js build panel` で組む。版の行（verTag）に「()=>0 || '」が戻っていないのを、組んだ後の panel.html で見る。
3. 新しい commit にする（v401 の commit はそのまま）。
4. `git-heavy.sh` で origin/main を取り込み、すぐ `push-mine.ps1` で押す。「遠くの commit が手元に無い」で止まったら、取り込みから押しまでをもう一度だけやる。二度目も止まったら、出た字を書いて `MARK: TOCHUU`。
5. 雲の「自動検査と配信」が通り、公開の `panel-ver.txt` が 402 になるのを見る。落ちたら、落ちた試しの名と字を書いて `MARK: TOCHUU`。検査は緩めない。

## 守る事
- ぶつかったら自分で選ばず、字を書いて止まる。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。
- 門に断られたら別の道で通さない。

公開が 402 になったのを見た時だけ `MARK: OWARI`。走りの番号と、公開の panel.html の版の行を書き写す。
