# 枠 1174 の続き：handle64 を入れて、取り込んで押す

- 見：nidaime:kekka/w1174-2-panel-botan.md を読んだ。`git-heavy.sh` が、handle64 が無いので終了 4 で返った。直しの commit `3d0c22467`（panel v393）は手元に残っている
- 本人の許し（12-29 13:39）：二代目に Microsoft の handle64 を入れてよい

## する事
1. `winget install --id Microsoft.Sysinternals.Handle --exact --source winget` で入れる。発行元が Microsoft なのを、入れる前に winget の表示で見る。違う物なら入れずに止まる。入った `handle64.exe` の署名が Microsoft で有効なのも見る。
2. `git-heavy.sh`（作法50）で origin を fetch し、`3d0c22467` を残したまま origin/main を merge する。ぶつかったら自分で選ばず、出た字を書いて止まる。`reset --hard`・`checkout -f`・`clean`・force は使わない。
3. `split-build.js check panel` を見て、`push-mine.ps1` だけで押す。秘密の見張りが「動かなかった」と出たら、押さずに止まる。
4. 走りの番号を書く。落ちたらその字を読んで、パネルの分なら版を上げて直す。検査は緩めない。
5. 公開の `panel-ver.txt` が 393（直したらその版）になったのを見た時だけ `MARK: OWARI`。

入れるのは handle64 だけ。許しの窓が出たら触らず、出たままにして、何の窓が何時何分に出たかを書いて止まる（本人には、出るなら 13:45〜14:00 と伝える）。断られたら別の道で通さず、出た字を書いて止まる。
