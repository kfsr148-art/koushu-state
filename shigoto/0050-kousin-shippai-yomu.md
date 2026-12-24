<!-- yomu-dake -->
# 0050 更新の組み込みがしくじった訳を読む（読むだけ・10 分まで・枠 1038）

0044 と 0046 で、更新 KB5066791 が二度しくじり、組み込み待ちのまま残っていると分かった。なぜしくじったかを、この機械の記録から読むだけの調べ。何も書き替えない・何も止めない・何も入れない・更新を走らせない。

する事：
1. Get-WinEvent -LogName 'Microsoft-Windows-WindowsUpdateClient/Operational' -MaxEvents 300 のうち Id 20・25・31 の直近 14 日（刻・Id・Message の頭 120 字）。しくじりの番号（0x で始まる字）があれば抜き出す。
2. Get-WinEvent -LogName System -MaxEvents 2000 のうち ProviderName が Microsoft-Windows-Servicing か TrustedInstaller の行の直近 14 日（刻・Id・Message の頭 120 字）。
3. Get-Content C:\Windows\Logs\CBS\CBS.log -Tail 400 のうち「Error」「Failed」「KB5066791」を含む行（刻と頭 150 字・30 行まで）。読めなければ「読めない」。
4. 1〜3 で出たしくじりの番号ごとに、何回出たかの数。

書く形：1〜4 の節ごとに表。頭に「しくじりの訳」の見立てを三つまで、それぞれの元の行と一緒に。見立てと記録は分けて書く。

書かない物：人の名・家の道・窓の題・機械の名・番地。Message に人の名や道が入っていたら「（名）」「（道）」に替える。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は nidaime.md の通り。
