<!-- yomu-dake -->
# 0053 安定度の記録（落ちた・止まった）を読む（読むだけ・10 分まで・枠 1038）

この機械の安定度の記録から、直近 14 日の「落ちた・止まった・入れた」を読むだけの調べ。何も書き替えない・何も止めない・何も入れない。

する事：
1. Get-CimInstance -ClassName Win32_ReliabilityRecords のうち直近 14 日の行（TimeGenerated・SourceName・EventIdentifier・Message の頭 100 字）。読めなければ「読めない」。
2. 1 の行を SourceName ごとに数える。
3. Get-CimInstance -ClassName Win32_ReliabilityStabilityMetrics のうち直近 14 日の TimeGenerated と SystemStabilityIndex（日ごと一つ）。
4. 安定度がいちばん下がった日と、その日の 1 の行。

書く形：1〜4 の節ごとに表。見立ては一行だけ、元の行と一緒に。

書かない物：人の名・家の道・窓の題・機械の名・番地。Message に人の名や道が入っていたら「（名）」「（道）」に替える。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は nidaime.md の通り。
