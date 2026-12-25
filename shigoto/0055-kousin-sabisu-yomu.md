<!-- yomu-dake -->
# 0055 更新に使うサービスと、落とし手（BITS）の記録を読む（読むだけ・10 分まで・枠 1034）

0050 と 0052 で、更新 KB5066791 がしくじり、途中のまま残っていると分かった。更新を運ぶサービスの様子と、落とし手の記録を読むだけの調べ。何も書き替えない・何も止めない・何も起こさない・何も入れない・更新を走らせない・再起動しない。

する事：
1. Get-Service wuauserv・BITS・CryptSvc・TrustedInstaller・UsoSvc・msiserver・DoSvc の Name・Status・StartType。
2. 1 のそれぞれの DependentServices と ServicesDependedOn の名だけ。
3. Get-WinEvent -LogName 'Microsoft-Windows-Bits-Client/Operational' -MaxEvents 300 のうち直近 7 日で Level が 2〜3（誤り・警告）の行（刻・Id・Message の頭 100 字）。読めなければ「読めない」。無ければ「無し」。
4. 3 の行を Id ごとに数え、0x で始まる番号があれば番号ごとに数える。

書く形：1〜4 の節ごとに表。頭に「更新を運ぶ道に止まっている物が有るか」の一行と訳。見立ては三つまで、元の行と一緒に。

書かない物：人の名・家の道・窓の題・機械の名・番地。Message に人の名や道や URL が入っていたら「（名）」「（道）」「（元）」に替える。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は nidaime.md の通り。
