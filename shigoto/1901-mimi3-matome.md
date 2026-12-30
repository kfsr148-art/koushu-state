# 紙 1901：書き終えた耳打ちの表を入れ、残り二つの方言を書き終える（紙 1879・1881・1883・1884・1885 の続き・印：普通）

- 見：nidaime:kekka/1900-matomete-osu.md で、止まっていた 13 個が main に載ったのと、koushu-handan の origin/main に、`w1868-mimi3/kaeri/` の std・osaka・hakata・miyazaki・aomori・okinawa が在り、bushi・kyoto・yoji が無いのを見た（17:41）。kekka/1881・1883・1884 で、直しの済んだ表が仕事の置き場に在るまま、鍵で commit できず閉じたのを見た。鍵は紙 1899・1900 で片付いた。
- 本人の頼み（12-30 10:37・声・ニンニク）：よく出る手だけ言い方を増やす。
- 動：無し（言葉の表だけ。画面と本体は変えないので、版の番号を上げる物は無い）

## する事
1. `~/.claude/nidaime-jobs/` の 1881 の `miyazaki-naoshi.tsv`、1883 の `work/okinawa-final.tsv`、1884 の bushi の表を、`w1868-mimi3/kaeri/` の同じ方言の名で置く。一つずつ `tehon.js` の外れ 0 を見て、名指しで commit する。
2. 京都（kyoto）と幼児（yoji）は、1879 と 1885 の仕事の置き場に残る書けた人物を数え、残りの人物を `mimi3-kaku.md` の手順で書く。書けた行は書き直さない。
3. 五つの表がそろったら、取り込みと `push-mine.ps1` を `local-run.ps1` で裏に回し、`kumo-set.ps1` で待つ。一回で全部押す。

## 守る事
- git の命令の頭に `timeout` を付けない（切ると鍵が残り、ほかの紙が全部止まる）。鍵に当たったら 60 秒おきに待つ。鍵は消さない。
- `reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。門に断られたら別の道で通さず、出た字を書いて `MARK: TOCHUU`。
- 時間が足りなければ、書けた分を押して、残りの人物の名を書いて `MARK: TOCHUU`。
- 九つの方言が全部 origin/main に在り、`kaki-kazu.tsv` と欠け 0 なのを見た時だけ `MARK: OWARI`。
