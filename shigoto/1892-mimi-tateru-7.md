# 紙 1892：入った声 127 本を照らし、外した行を耳打ちの表へ戻して公開する（枠 1126・紙 1875 の続き・印：普通）

- 見：nidaime:kekka/1875-mimi-tateru-6.md で、声の走りを待って閉じたのを見た。15:07 に声の bot の commit 81a714bab（127 本・台帳の欠け 0）が origin/main に入ったのを見た。
- 本人の頼み：耳打ちを公開する。ニンニク。
- 動：ADV_MIMI_ON
- 検：動かす旗の名を字で見る検査は check.js・panel-check.js に 0 か所。声の段（check.js 318〜345 行）は今のまま通す。

## する事
1. `git-heavy.sh` で取り込み、`tsukiawase.js --sudachi <置き場> --daihon voice-plan/w1825-add.txt --daihon w1853-mimi/naoshi.txt --kana reports/voice-kana.tsv` で読み違いを数える。
2. 0 の片から、`w1842-mimi/hazusu.tsv` の行を表へ戻し、french・kyoto・エの 3 番も同じに直す。0 でない片は、行を外したまま並べる。
3. origin の版の次の番号に上げて、`push-mine.ps1` で押す。
4. 公開の `ver.txt` がその版になった刻と、公開の後の試しの結果を書く。

## 守る事
- 雲の走りは窓の中で待たない。待って手番を閉じる時は、続きに要る事を書いて `MARK: TOCHUU`。
- 長い助言の字・声・表は消さない。検査は緩めない。自分の書いた物だけを名指しで add し、commit も道を名指しする。
- `reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。門に断られたら別の道で通さず、出た字を書いて `MARK: TOCHUU`。
- 公開で全部の行が戻り、読み違い 0 を見た時だけ `MARK: OWARI`。
