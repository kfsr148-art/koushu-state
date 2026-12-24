<!-- yomu-dake -->
# 0052 更新の履歴の並びを読む（読むだけ・10 分まで・枠 1038）

0050 で更新のしくじりの記録を読んだ。この機械が覚えている更新の履歴を、古い順に並べて読むだけの調べ。何も書き替えない・何も止めない・何も入れない・更新を走らせない・探しに行かない。

する事：
1. $s = New-Object -ComObject Microsoft.Update.Session; $h = $s.CreateUpdateSearcher(); $n = $h.GetTotalHistoryCount(); $h.QueryHistory(0, [Math]::Min($n, 60)) の各行の Date・Title（頭 90 字）・ResultCode・HResult（16 進）。読めなければ「読めない」。
2. 1 のうち Title に KB5066791 を含む行だけの表。
3. ResultCode ごとの数（1＝途中・2＝済み・3＝一部・4＝しくじり・5＝取りやめ）。
4. しくじった行の HResult ごとの数。

書く形：1〜4 の節ごとに表。見立ては三つまで、元の行と一緒に。見立てと記録は分けて書く。

書かない物：人の名・家の道・窓の題・機械の名・番地。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は nidaime.md の通り。
