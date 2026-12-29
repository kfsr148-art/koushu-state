# 枠 1216：索引の大きい倉で commit を速くする git の設定を公式の頁で確かめる（読むだけ・20 分以内）

変えるのは kekka/w1216-commit-hayaku.md を書く所だけ。設定・台本は変えない。

- 一代目の控え（約 7600 綴り・175MB の倉を非公開の倉へ押す台本）は、12-29 に 6302 綴りの commit が上限 180 秒を超えた（commit 自体は入った）。Windows の上。

## 確かめる事（git の公式の git-config・git-update-index・git-commit の頁を読む）

1. `feature.manyFiles`・`index.version 4`・`core.untrackedCache`・`core.fsmonitor`・`index.skipHash` が何をするか、それぞれ一行。commit（索引から木を作る所）に効くのはどれか。
2. 別の索引（環境の GIT_INDEX_FILE）を使っている時も、それらの設定が効くか（頁に書いてあれば）。
3. Windows で `core.fscache`（Git for Windows の設定）が在るか・何に効くか（頁に無ければ「頁に無い」）。

## 返す形（kekka/w1216-commit-hayaku.md）

- それぞれ：頁の題、頁の字の短い引き（一行）、commit に効く／効かない／頁に無い。
- 鍵・トークン・人の名・リンクは書かない。
