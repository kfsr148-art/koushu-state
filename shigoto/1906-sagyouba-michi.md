# 紙 1906：作業場を分ける件の、道の一覧・当てる差分・戻し方（紙 1905 の残り・印：優先）

- 見：nidaime:kekka/1905-sagyouba.md で、前の回が 881 秒で切れ、道の一覧（残り 6）と当てる差分・戻し方の文書（残り 7）がまだなのを見た。`w1905-sagyouba/` は clone に commit 前のまま残っている。
- 本人の頼み（12-30 18:20・声・ニンニクマシ）：二代目の作業場を分ける。
- 動：無し（画面と本体は変えないので、版の番号を上げる物は無い）

## する事
1. clone の道を字で書いている所を、`nidaime-shigoto.ps1`（1844fac5… の形）・`nidaime-iki.ps1`（962854a4… の形）・`push-mine.ps1`・見張り・kakari・`git-heavy.sh`・紙の決まりから全部並べる。一行ずつ「直す／そのままでよい・訳」を付ける。
2. `w1905-sagyouba/` の下書き（sagyouba.ps1・moto・ato）は読むだけにして、直しが足りない所があれば、写しを `w1906-michi/` に作ってそこで直す。
3. 当てる差分・当てた後の指紋・戻し方を `w1906-michi/README.md` に書き、自分のファイルだけを名指しで commit して押す。

## 守る事
- 試しは紙 1907 がやるので、ここでは回さない。`w1905-sagyouba/` には書かない。
- 本物の `~/.claude`・settings.json・hook・見張り・`push-mine.ps1` は触らない。貼る一行は作らない。
- git の命令の頭に `timeout` を付けない。鍵は消さない。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。門に断られたら出た字を書いて `MARK: TOCHUU`。
- 三つとも main に在るのを見た時だけ `MARK: OWARI`。
