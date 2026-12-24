<!-- yomu-dake -->
# 0045 予期しない電源断の前に何が起きていたかを読む（読むだけ・10 分まで・枠 1038）

0042 で、12-24 13:06 に予期しない電源断（Kernel-Power 41 と EventLog 6008）が出た。その前に何が起きていたかを、この機械の記録から読むだけの調べ。何も書き替えない・何も止めない・何も入れない。

する事：
1. Get-WinEvent -FilterHashtable @{LogName='System'; Id=41,6008,1074,6006,6005} -MaxEvents 30 の行（刻・Id・Message の頭 100 字）。電源断が何回あったかを数える。
2. 電源断それぞれの直前 15 分の System の Level 1〜3 の行（刻・ProviderName・Id・Message の頭 80 字）。
3. powercfg /getactivescheme の一行と、powercfg /a の出力（どの眠りが使えるか）。
4. Get-CimInstance Win32_Battery があれば EstimatedChargeRemaining と BatteryStatus。無ければ「無し」。

書く形：1〜4 の節ごとに表。頭に、電源断の回数と、直前に共通して出ている行を三つまで。

書かない物：人の名・家の道・鍵・窓の題・機械の名・番地。Message に人の名や道が入っていたら「（名）」「（道）」に替える。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
