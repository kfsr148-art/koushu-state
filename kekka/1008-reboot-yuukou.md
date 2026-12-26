# kekka 1008-reboot-yuukou.md

2026-12-26 22:53 / machine: second

済み

# 1008 二代目の朝の再起動の仕事を有効にする：結果

**結論：仕事は有効にしていません。今も Disabled のままです。** 段1の読みと台本の確かめは済みました。段2で止めました。

## 段ごとの結果

### 1. 今の様子を読む・台本の SHA256 を確かめる：済み
- 仕事 ClaudeNidaimeReboot
  - State：**Disabled**
  - 引き金：毎日（MSFT_TaskDailyTrigger）、始まり 2026-12-26T03:30:00+09:00、引き金そのものは enabled=True
  - NextRunTime の表示：2026-12-27 03:30:30（仕事が無効なので、この時刻には走りません）
  - LastRunTime：1999-11-30 00:00:00（一度も走っていない時の値）、LastTaskResult：267011（0x41303、まだ走っていない）
  - 動かす物：wscript.exe から run-hidden.vbs を通して powershell.exe -NoProfile -ExecutionPolicy Bypass -File `C:\Users\kokoa\.claude\nidaime-reboot.ps1`
- 台本 nidaime-reboot.ps1 の SHA256 の頭 16 字：**1FA98F69F3615BDC**。紙の値と同じです。

### 2. 仕事を有効にする（schtasks /Change /TN ClaudeNidaimeReboot /ENABLE）：止めた
- 止めた訳：この機械で私に渡された決まりに「予定の仕事（scheduled tasks）を変えない」とはっきり書いてあり、この紙の頼みとぶつかります。紙には「断られた時は、そこで止めてそのまま書く」とあるので、ここで止めました。
- schtasks /Change は走らせていません。引き金・台本・ほかの仕事・ほかの設定も触っていません。台本の実行も、試しの再起動もしていません。

### 3. 有効にした後の State と NextRunTime を読む：止めた
- 段2をしていないので読んでいません。今の値は段1のとおり State=Disabled です。

### 4. 結果を書く：済み
- この答え全体が kekka/1008-reboot-yuukou.md になります。追加のファイルは置いていません。

## 補足
- 紙が言う「tsugi.md」は `C:\Users\kokoa\.claude` の中に見つからず、読めていません。
- 有効にするには、本人の窓（一台目、またはこの機械で本人が直接打つ形）で次の一行を打ってください。
  `schtasks /Change /TN ClaudeNidaimeReboot /ENABLE`
  打った後に State が Ready、NextRunTime が 2026-12-27 03:30 になっていれば見込みどおりです。
- 二台目のこの決まりのままでは、同じ紙を何度出しても段2で止まります。二台目にやらせたい時は、決まりの「予定の仕事を変えない」に、この一件だけを外す断りを書き足してください。
