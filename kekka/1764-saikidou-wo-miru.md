# kekka 1764-saikidou-wo-miru.md

2026-12-29 00:02 / machine: second

済み

# 1764 二代目の、決まった時刻の再起動を全部見る：結果

**読むだけで終えました。** 予定・台本・設定・hooks には何も手を入れていません。コミットも push もしていません（この紙は直しを求めていないためです）。調べた刻は 2026-12-29 00:0x です。

## 1. 機械を再起動・電源断する予定

この機械で、再起動か電源断を打つ台本を呼んでいる予定は次の三つだけでした。`.claude` 直下の台本を `shutdown`・`Restart-Computer`・`Stop-Computer` で探し、予定表の全部と突き合わせて確かめました。

| 予定の名 | State | 引き金 | 次に走る刻 | 台本 | 再起動を打つ行と条件 |
|---|---|---|---|---|---|
| **ClaudeNidaimeReboot** | **Ready（有効）** | 毎日 03:30。そこから 30 分ごとに 1 時間 30 分くり返す（03:30・04:00・04:30・05:00）。StartWhenAvailable=True | 2026-12-29 03:30 | `nidaime-reboot.ps1` | **40 行** `shutdown.exe /g /t 60`。打つのは、03:25〜05:15 の間で、その日の `reboot-done-nidaime-<日付>.txt` が無く、ClaudeNidaime が Running でなく、`nidaime-shigoto.lock`・`nidaime-slot-*.lock` に 60 分より新しい物が無い時だけです。打つ前に done の印を書くので、一日一回までです |
| ClaudeDailyReboot | **Disabled** | 毎日 05:30。30 分ごとにくり返す | 表示は 12-29 05:30（無効なので走りません） | `daily-reboot.ps1`（一台目の形の台本） | **302 行** `shutdown.exe /r /t 60`。台帳の未了・走っている道具・押し残しを見て、見送るのは三度までです。四回目は打ち止めとして落とします。12-24 08:20 を最後に走っていません |
| ClaudeNidaimeJibunSaiki | Ready | 1 分ごと | 毎分 | `nidaime-jibun-saiki.ps1` | **90 行** `shutdown.exe /r /t 60`。条件は2で書きます |

- `ClaudeAfterReboot` などは名に reboot が入っていますが、再起動を打つ行はありません（after-reboot.ps1 は 25 行目の注書きだけです）。
- Microsoft 側の `RunOnReboot` などは、起動の時に走るだけの予定で、再起動を打つ物ではありません。

## 2. 30 分止まった時の再起動・遅い時の再起動

**30 分止まった時の再起動は、二代目に入って動いています。**
- 予定の名は ClaudeNidaimeJibunSaiki です。State は Ready、最後に走った刻は 2026-12-29 00:02:02、結果は 0 です。
- 条件（`nidaime-jibun-saiki.ps1` 8・85・90 行）は次の全部がそろった時です。
  - 仕事が残っている（`iki.json` の matsu が 1 以上で 60 分以内の物、または生きている pid の lock がある）
  - どの .jsonl も 30 分以上動いていない
  - Windows が起きてから 30 分以上たっている
  - 一つの止まりにつき再起動は一回まで
- 記録（12-28 10:34 から）に再起動した行は 0 件です。今の判じは `ugoite-iru`（動いている）です。

**遅い時の再起動は、この機械では見つかりませんでした。** 予定表の全部、`.claude` 直下の台本、koushu-state・koushu-handan を探しましたが、それにあたる予定も台本もありません。二代目には入っていない、と読みます。

**1 との重なりはありません。**
- JibunSaiki は自分の予定と自分の台本で走っています。ClaudeNidaimeReboot とも daily-reboot.ps1 とも、予定・台本を分け合っていません。
- 印のファイルも別です（`nidaime-jibun-saiki-done.txt` と `reboot-done-nidaime-*.txt`）。
- ただし、両方とも同じ `nidaime-shigoto.lock`・`nidaime-slot-*.lock` を**読んでは**います（書いてはいません）。
- このため、**ClaudeNidaimeReboot を無効にしても、30 分止まった時の再起動は止まりません。** あちらも止めたいなら、ClaudeNidaimeJibunSaiki を別に無効にする必要があります。

## 3. ClaudeNidaimeReboot を無効にするのに要る許し

**OS の上では、管理者の許しは要らない見込みです（試してはいません）。**
- 今この紙を走らせている者は管理者ではありません（IsAdmin=False）。
- それでも、この予定の守りの設定は、今の利用者に完全な権限（FA）を与えています。予定の持ち主も、今の利用者（Limited）です。
- ですから、`schtasks /Change /TN ClaudeNidaimeReboot /DISABLE` は、昇格しなくても通るはずです。

**ただし、紙の走りの決まりの上では足りません。** 二代目の紙の決まりには「予定の仕事を変えない」とあります。この紙でも同じ決まりが付いています。無効にするには、次のどちらかが要ります。
- 本人が自分の手で打つ
- 紙の決まりに、この一件だけを外す断りを書き足す

**紙 1008 の時は、断られた命令も出た字もありませんでした。**
- 1008 の走りは、決まりの「予定の仕事を変えない」とぶつかるとして、段2の手前で自分から止まりました。`schtasks /Change … /ENABLE` は打っていません。
- `err.txt` は 0 バイトで、OS から断られた字は出ていません。
- その後、誰かの手で有効になり、今は Ready です。12-27 05:00 と 12-28 03:30 に実際に再起動を打っています。

## 4. 12-28 の起動・電源断の記録（システムのログ）

| 刻 | id | 中身 |
|---|---|---|
| 12-28 03:30:04 | 1074 | shutdown.exe による再起動の申し出。nidaime-reboot.log の `03:30:04 shutdown /g /t 60` と同じ刻です |
| 03:31:17 | 6006 | イベントログのサービスが止まった |
| 03:31:37 | 13 | OS が止まった |
| 03:31:50 | 12 | OS が起動した |
| 03:32:29 | 6005 / 6009 | イベントログのサービスが始まった（起動） |

- 予期しない停止（41・6008）は、12-28 の分には 0 件です。
- ログオンは 03:33 でした（ClaudeCodeAtLogon の最後に走った刻）。
- 04:00・04:30・05:00 の回は「already rebooted today」で何もしていません。

## まとめ
- 再起動を打つ予定のうち、**今有効なのは二つ**です。ClaudeNidaimeReboot（定時・`/g`）と ClaudeNidaimeJibunSaiki（30 分止まった時・`/r`）です。ClaudeDailyReboot は既に無効です。
- 三台とも定時の再起動を止めるなら、二代目で無効にするのは ClaudeNidaimeReboot だけで足ります。ただ、これは JibunSaiki とは別物です。
- 変えた物はありません。コミット・バージョン・push もありません。この紙ではコミットしていないので、hooksPath の確かめ・node --check・split-build・serifu-extract・pre-commit・push-mine はどれも走らせていません。

MARK: OWARI
