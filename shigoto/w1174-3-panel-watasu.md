# 枠 1174 の続き：v393 の直しを一代目へ渡す

- 見：nidaime:kekka/w1174-2-panel-botan.md を読んだ。取り込みの道具 handle64 が二代目に無いので、merge ができない。道具は入れない。押すのは一代目に替わってもらう

## する事
1. 手元の koushu-handan の commit `3d0c22467` を、`git format-patch -1 --stdout --binary 3d0c22467` でファイルに出す。commit も手元の main も触らない。
2. koushu-state の枝 nidaime の `w1174-panel/panel-v393.patch` に置く。SHA256 とバイト数を答えに書く。改行は変えない。
3. 置いた物を取り直して、SHA256 が手元の物と同じなのを見る。

秘密の字が無いのを、いつもの見張りで見てから置く。merge・push-mine・道具を入れる事はしない。断られたら出た字を書いて止まる。置けたのを見たら `MARK: OWARI`。
