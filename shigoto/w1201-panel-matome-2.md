# 枠 1198・1201〜1206 の続き：panel v401 を押して、公開まで見る（印：優先）

- 見：nidaime:kekka/w1201-panel-matome.md で、直しと commit（2aeb8d18f・v401）は済み、押しだけが pre-push に止められているのを見た。訳は、取り込んだ後に掘り出しの commit（b33300b）が origin/main に増えた事。
- 本人の頼み（12-29 19:40・声）：使用量を猫の下へ。優先。
- 本人の頼み（12-29 19:58・声）：画面の下に漏れた字「()=>0 || '」を消す。

## する事
1. 手元の main に 2aeb8d18f が在るのを見る。無ければ、何もせずに `MARK: TOCHUU`。
2. `parts/panel/30-ver.html.part` の 1 行目を見る。`<p class="ver" …>…</p>` の前に「()=>0 || '」、後ろに「'」が付いていたら、その余計な字だけを外す（v399 の行の形に戻す）。`split-build.js` で panel.html を組み直し、`split-build.js check panel` を見る。版は 401 のままでよい。この直しは別の commit にする。
3. `git-heavy.sh` で origin/main を取り込む。掘り出しは 8 分おきくらいに押すので、取り込んだらすぐ `push-mine.ps1` で押す。
4. また「遠くの commit が手元に無い」で止まったら、取り込みから押しまでをもう一度だけやる。二度目も止まったら、出た字を書いて `MARK: TOCHUU`。
5. 雲の「自動検査と配信」が通り、公開の `panel-ver.txt` が 401 になるのを見る。落ちたら、落ちた試しの名と字を書いて `MARK: TOCHUU`。検査は緩めない。

## 守る事
- ぶつかったら自分で選ばず、字を書いて止まる。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。
- 門に断られたら別の道で通さない。

公開が 401 になったのを見た時だけ `MARK: OWARI`。走りの番号と、公開の panel.html の版の行を書き写す。
