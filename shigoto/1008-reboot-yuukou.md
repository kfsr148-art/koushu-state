# 1008 二代目の朝の再起動の仕事を有効にする（本人の許し：2026-12-26 22:5x 声で「早く入れて」）

これは調べではなく、手を動かす紙。やる事は一つだけ。

1. 仕事 ClaudeNidaimeReboot の今の様子を読む（State・引き金・NextRunTime）。台本 nidaime-reboot.ps1 の SHA256 の頭 16 字を出す。1FA98F69F3615BDC で始まらなければ、何も変えずに止め、訳を一行書く。
2. 合っていれば、この仕事だけを有効にする（schtasks /Change /TN ClaudeNidaimeReboot /ENABLE）。引き金・台本・ほかの仕事・ほかの設定は触らない。台本は走らせない。試しの再起動もしない。
3. 有効にした後の State と NextRunTime を読む（Ready・2026-12-27 03:30 が見込み）。
4. 結果を kekka/1008-reboot-yuukou.md に書く：段ごとに「済み」か「止めた」と、見た値。管理者が要ると出た・断られた時は、そこで止めてそのまま書く。

人の名・鍵は書かない。守る事は tsugi.md の通り。
