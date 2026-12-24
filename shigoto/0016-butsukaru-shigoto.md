# 0016 一代目と二重に回っている仕事を、二代目だけ無効にする（元に戻せる）

本人の決め：二台がぶつからない形で回す。本体とパネルは一代目だけ、二代目は本体に触らない仕事。12-24 12:10「今のうちに進めた方がいい物があるはず」。
0015 で、二代目でも一代目用の仕事が回っているのを確かめた。この紙に名を書いた 6 本に限り、tsugi.md の「予定の仕事を変えない」は当てはめない。

1. 次の 6 本の今の様子（有効か、最後に回った刻、結果、次の刻）を控える。0015 の名と本物の名が少し違えば、本物の名を使う：
   ClaudeBoard・ClaudeYtList・ClaudeYtShinchaku-w958・ClaudeYtShinchakuNotify-w958（0015 の「ClaudeYtShinchaku(-Notify)-w958」の二本）・ClaudeYume・ClaudeShiyouGendo
2. それぞれ中を読んで、見張り・知らせ・控え・守りの役を持たない事を確かめる。持っていたら、その一本は触らず、そう書く。
3. 今まさに手が走っている物は、終わるのを待ってから。手を殺さない。
4. `Disable-ScheduledTask` で無効にする。消さない。無効になったのを見る。
5. 触らない物：ClaudeCodeAtLogon・ClaudeRevive（一代目が直している）、ClaudeJamWatch・ClaudeWatchNotify・ClaudeWindowUnstick・ClaudeHookHeartbeat・ClaudeMimawari・ClaudeHomeBackup・Check・ClaudeUpdate・ClaudeAfterReboot・ClaudeOskAtLogon。
6. 今日 00:00 から今までに、この 6 本が二代目から一代目の置き場（koushu-handan・koushu-state の main・記憶）へ本当に書いた跡があるかを、手元の記録で見る。無ければ「見当たらない」。
7. `kekka/0016-butsukaru-shigoto.md` に、前と後の様子と、戻す命令（`Enable-ScheduledTask -TaskName …`）を一本ずつ載せる。終わったら待ちに戻る。

管理者の許しを求められたら、そこで止めて書く。別の道で通さない。ほかの守る事は tsugi.md の通り。
