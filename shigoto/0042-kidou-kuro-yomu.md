<!-- yomu-dake -->
# 0042 立ち上げの後に画面が真っ黒のまま止まった時の手がかりを読む（読むだけ・10 分まで・枠 1038）

この機械が立ち上げの後に真っ黒のまま止まる事がある。その元の手がかりを、この機械の記録から読むだけの調べ。何も書き替えない・何も止めない・何も入れない。

する事：
1. `Get-WinEvent -LogName System -MaxEvents 400` のうち、直近 3 回の立ち上げ（Id 12 の Kernel-General）それぞれの前後 10 分の、Level が 1〜3（重大・誤り・警告）の行。行ごとに 刻・ProviderName・Id・Message の頭 80 字。
2. 同じ刻の幅で `Get-WinEvent -LogName Application -MaxEvents 400` の Level 1〜3 の行（形は 1 と同じ）。
3. `Get-CimInstance Win32_StartupCommand` の Name と Location の一覧（Command の中身は写さない）。
4. 直近 3 回の立ち上げで、ログオンからデスクトップが出るまでに掛かった刻が分かる行（Id 7001・7002 や Winlogon の行）があれば、その刻。

書く形：1〜4 の節ごとに表。頭に、三回に共通して出ている行を三つまで。

書かない物：人の名・家の道・鍵・窓の題・機械の名・番地。Message に人の名や道が入っていたら「（名）」「（道）」に替える。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
