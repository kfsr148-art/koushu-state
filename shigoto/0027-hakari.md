<!-- yomu-dake -->
# 0027 二代目で `git status` の速さを測る（読むだけ・10 分まで・0021 の書き直し）

一代目では `git status` が 5 分を超えて終わらない。比べる為に、二代目で同じ物を測る。何も変えない・消さない・書かない。

する事：
1. 二代目の手元にある ギットの置き場を一つ選ぶ（koushu-state の写しがあればそれ。無ければ手元にある一番ファイルの多い置き場）。置き場の名は書かず「state の写し」「ほか」とだけ書く。
2. `git version`、追われているファイルの数（`git ls-files | Measure-Object` の数）。
3. 次の三つを、それぞれ 120 秒で打ち切る形で一回ずつ測り、かかった秒を書く：
   - `git status -uno --porcelain`
   - `git status --porcelain`
   - 置き場の中で `Get-ChildItem -Recurse -File | Measure-Object`（ファイルの数と秒）
4. 測る前と後の、索引のファイル（置き場の隠しフォルダの中の index）の最後に書かれた刻（LastWriteTime）。変わったかどうか。
5. 同じ隠しフォルダの中の設定のファイルを `Get-Content` で読み、core.fsmonitor・core.untrackedCache・feature.manyFiles の行があればその値（無ければ「無し」）。
6. 測った間の空きメモリ（前と後）。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
