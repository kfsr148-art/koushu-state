# 紙 1903：外した行を耳打ちの表へ戻して公開する（紙 1892 の続き・印：普通）

- 見：nidaime:kekka/1900-matomete-osu.md で、止まっていた 13 個が main に載ったのと、kekka/1892-mimi-tateru-7.md で、読み違い 0、外した 110 片のうち 8 片は声のカナが正しく道具の読みがずれた物と分かったのを見た。写しの止まりは紙 1900 で直り、origin/main が 7b240e74b に進んだのを見た（17:41）。
- 本人の頼み：耳打ちを公開する。ニンニク。
- 動：ADV_MIMI_ON
- 検：動かす旗の名を字で見る検査は check.js・panel-check.js に 0 か所。声の段（check.js 318〜345 行）は今のまま通す。

## する事
1. 8 片を揺れとして `w1853-mimi/` の表に足す。
2. `w1842-mimi/hazusu.tsv` の 110 行を表へ戻し、`ADV_MIMI_ON` を入れる。
3. 版の番号を一つ上げて（origin の版の次） commit し、取り込みと `push-mine.ps1` を `local-run.ps1` で裏に回し、`kumo-set.ps1` で待つ。
4. 公開の `ver.txt` がその版になった刻と、公開の後の試しの結果を書く。

## 守る事
- git の命令の頭に `timeout` を付けない。鍵に当たったら 60 秒おきに待つ。鍵は消さない。
- 長い助言の字・声・表は消さない。検査は緩めない。自分の書いた物だけを名指しで commit する。
- `reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。門に断られたら出た字を書いて `MARK: TOCHUU`。
- 公開で全部の行が戻り、読み違い 0 を見た時だけ `MARK: OWARI`。
