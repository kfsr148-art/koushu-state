# 紙 1911：作業場の試しの六組の数を集め、取り合いの一枚を直す（紙 1908 の続き・印：優先）

- 見：nidaime:kekka/1908-sagyouba-tameshi-2.md で、18:58 には hachi-a が押せた 9・止まった 1・失った変更 0 で、止まった一枚は八枚が同時に `fetch` して `cannot lock ref` で落ちた物、残りの組は裏で回っている途中なのを見た。w1907-tameshi は 19:21 に main に載った。
- 本人の頼み（12-30 18:20・声・ニンニクマシ）：二代目の作業場を分ける。
- 動：無し（画面と本体は変えないので、版の番号を上げる物は無い）

## する事
1. 裏の試し（名 w1907-tameshi・終わりの印 `local-done-w1907-tameshi.txt`・見込み 19:51）の数を読む。まだ走っていれば待ちの印を見て、二つ目は回さない。死んでいたら `junban.sh` で続きから回す。
2. 写しの push-mine の「押す直前の fetch」を、押しの錠の中に入れる。それでも `cannot lock ref` が出たら 5 秒おいて 3 回まで取り直す。直しは `w1911-tameshi/` に置く。
3. 直した形で八枚同時を二回回し、押せた・止まった・失った変更を、写しの倉の枝の中身から数える。
4. 六組と二回の数を `w1911-tameshi/README.md` に表で書いて、`push-mine.ps1` で押す。数が悪くても、そのまま書く。

## 守る事
- 試しは一つずつ `local-run.ps1` で裏に回し、`kumo-set.ps1` で待つ。
- 本物の `~/.claude`・settings.json・hook・見張り・`push-mine.ps1` は触らない。
- git の命令の頭に `timeout` を付けない。鍵は消さない。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。門に断られたら出た字を書いて `MARK: TOCHUU`。
- 八枚の二回とも止まった 0・失った変更 0 で、六組の数も在り、main に在るのを見た時だけ `MARK: OWARI`。
