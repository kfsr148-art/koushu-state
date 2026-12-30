# 紙 1898：書き終えて押せずに残った物を commit して押す（紙 1877・1878・1888 の続き・印：普通）

- 見：nidaime:kekka/1877-mimi3-std.md と kekka/1888-katazuke-tsukini2.md で、書いた物は済み、15:10 にできた 0 バイトの `.git/index.lock` に当たって commit できず止まったのを見た。kekka/1878-mimi3-osaka.md（15:47）では、同じ鍵に二度当たった後、三度目の commit 01183c227 が通ったのを見た。鍵はその時には無かった見込み。
- 本人の頼み（12-30 15:10・声・ニンニク）：片付けを月2回。よく出る手の耳打ちを増やす。
- 動：無し（画面と本体は変えないので、版の番号を上げる物は無い）

## する事
1. `.git/index.lock` が在るかを見る。在れば、消さずに 60 秒おきに 20 分まで待つ。無くならなければ、大きさ・できた刻・走っている git の数を書いて閉じる。
2. 紙 1877 の書いた物（std の七人 399 行）が作業木に在り、`tehon.js` の外れが 0 なのを見て、名指しで commit する。
3. 紙 1888 の書いた物（`w1888-katazuke/` と `w1862-subtract/hataraki.js`）を、`tameshi.js` を一回通してから名指しで commit する。
4. 01183c227（紙 1878）がまだ origin/main に無ければ一緒に、`git-heavy.sh` で取り込み、`push-mine.ps1` で押す。押しは後ろで走らせ、終わりの番号が出るまで待つ。`timeout` で途中で切らない。

## 守る事
- 鍵のファイルは消さない。ほかの紙の書きかけは戻さない・捨てない・一緒に commit しない。
- `reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。門に断られたら別の道で通さず、出た字を書いて `MARK: TOCHUU`。
- `~/.claude`・settings.json・hook は触らない。片付けの本物は回さない。
- 三つとも origin/main に在るのを取り直して見た時だけ `MARK: OWARI`。
