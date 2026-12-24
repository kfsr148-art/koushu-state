<!-- yomu-dake -->
# 0032 二代目の置き場の空きと、ページファイルの大きさを読む（読むだけ・10 分まで・枠 1042）

二代目は 4GB で、空きが少ない時はページファイルに頼る。置き場の空きが少ないとページファイルも伸びられない。読むだけで確かめる。何も消さない・変えない・片付けない。

する事：
1. `Get-PSDrive -PSProvider FileSystem` で各ドライブの使っている量と空き（GB・小数一桁）。
2. `Get-CimInstance Win32_PageFileUsage` の AllocatedBaseSize・CurrentUsage・PeakUsage（MB）。`Get-CimInstance Win32_ComputerSystem` の AutomaticManagedPagefile（真か偽か）。
3. 一時の置き場（`$env:TEMP`）の中のファイルの数と合計の大きさ（GB）。`Measure-Command` で数えるのに掛かった秒。中のファイルの名は書かない。
4. claude の置き場（ホームの下の .claude）の合計の大きさ（GB）と、その中で大きい順に 5 つのフォルダの名（.claude の下の一段目の名だけ）と大きさ。

書かない物：人の名・家の道・鍵・ファイルの名（上の 4 の一段目のフォルダの名は書いてよい）。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
