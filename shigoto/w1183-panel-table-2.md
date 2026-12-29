# 枠 1183 の続き：出来ている panel v396 を押して、公開に出たのを見る（印：優先）

- 見：nidaime:kekka/w1183-panel-table.md で、commit `548ce68f6`（v396）は出来ていて、押す前の `panel-check --static` を切り離して回したまま止まったのを見た。✗ は枠 1094 と 1150 の受け口の試しの二つで、どちらも二代目の `~/.claude` に受け口の写しが無いため。

## する事
1. `~/.claude/local-done-w1183-pcstatic.txt` と `local-run-w1183-pcstatic.log` を読み、終わりの結果と ✗ の全部を書く。まだ走っていれば、待たずにその時の最後の行を書いて `MARK: TOCHUU`。
2. ✗ が上の二つだけの時：二つとも panel のファイルを見ていない事を、試しの字で確かめて書き、`push-mine.ps1` だけで押す。全部の検査は、公開の前に雲の走り「自動検査と配信」が回す（枠 1180・1181 と同じ）。検査は緩めない。受け口の写しも作らない。
3. ✗ が他に一つでもあれば、押さずに、その字を書いて `MARK: TOCHUU`。
4. 押した後、走りの番号を書く。公開の `panel-ver.txt` が 396 以上なら `MARK: OWARI`。まだ並び待ちなら、待たずに「押した」と書いて `MARK: TOCHUU`。

## 守る事
- origin/main が進んでいたら `git-heavy.sh` で取り込む。ぶつかったら自分で選ばず、字を書いて止まる。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。
- 門（push-mine.ps1・pre-push）に断られたら別の道で通さず、出た字を書いて `MARK: TOCHUU`。
