# 0015 結果（黒い窓・koushu-nidaime の会話が取った）

- 始めた刻：2026-12-24 12:11 ／ 終えた刻：2026-12-24 12:16（初めに 12:24 と書いたのは誤り。載せた刻で直した）
- 読むだけ。何も変えていない・止めていない・消していない。

## 1 勝手に再起動・停止が掛かる元

### Windows 更新（確かめた事）
- 再起動待ちの印：WindowsUpdate RebootRequired = 無い、CBS RebootPending = 無い。PendingFileRenameOperations は在る（中身は ProgramData の McAfee の入れ手の一時の置き場を消す物だけ）。
- 待っている更新 12 件。うち落としてある物 3 件：2025-10 累積更新（セキュリティ）、2025-10 .NET 3.5/4.8、悪意のあるソフトウェアの削除ツール。ほかはドライバー 7 件・2025-06 更新・Defender の定義。どれも「今すぐ再起動が要る」印（RebootRequired）は今は False。
- アクティブ時間：8 時〜17 時（自動の調整なし）。一時停止：無し。方針（Policies\WindowsUpdate・AU）：どの値も無い（既定のまま）。
- UpdateOrchestrator の予定の仕事（Reboot 系）：権限が無く読めない。
- 見込み：累積更新が入ると、アクティブ時間の外（17 時〜翌 8 時）に再起動される事がある。

### ~/.claude の台本を回す予定の仕事（有効な物の全部）
役を見る＝ role.ps1 / role.js を読んで second なら止まる作りか（字で探した結果。中の流れまでは追っていない）。

| 名 | 回り方 | する事 | 止める・閉じる力 | 一代目の置き場へ書く・読む | 役を見る |
|---|---|---|---|---|---|
| ClaudeCodeAtLogon | ログオン | claude-loop.cmd で koushu-handan の窓を起こす（受信箱を読めと言って起こす・remote-control koushu-handan） | 無し（起こす側） | 受信箱を読ませる | 見ない |
| ClaudeRevive | 1 分 | 対話の窓が落ちたら起こし直す | 止まった輪の cmd の窓を閉じる | koushu-handan の記憶の置き場を読む | 見ない |
| ClaudeJamWatch | 1 分 | 詰まった巡回を押さえる | 90 秒を越えた wn-run の手を Stop-Process | 受信箱の見張りを見る | 見ない |
| ClaudeWatchNotify | 2 分 | 外の見張り（鈴など） | 自分の子を止める | 鈴・受信箱 | **見る**（second なら止まる） |
| ClaudeWindowUnstick | 2 分 | 止まった窓を起こす | 無し | 受信箱・frames-in を読む | 見ない |
| ClaudeYtList | 5 分 | 再生リストの動画を一本ずつ起こす | 自分の子だけ | koushu-handan | 見ない |
| ClaudeBoard | 10 分 | board.json を書き出して koushu-handan へ押す | 無し | koushu-handan へ押す | 見ない |
| ClaudeHookHeartbeat | 10 分 | 生存の刻を打つ | 無し | 無し | 見ない |
| ClaudeMimawari-w953 | 10 分 | 待機中の見回り | 無し | **受信箱へ一行書く事がある** | 見ない |
| ClaudeShiyouGendo | 10 分 | 使用率を記憶と Docs へ写す | 無し | koushu-handan の usage.json・記憶 | 見ない |
| ClaudeUpdate | 毎日 2 回（次 14:40） | claude update | 自分の更新の手だけ | 無し | 見ない |
| ClaudeAfterReboot | 毎日 05:40 | 再起動の後の点検 | 無し | 公開ページを見る | 見ない（今朝の結果 0x1＝落ちた） |
| ClaudeHomeBackup／Check | 毎日 04:30／05:45 | ~/.claude を控えへ押す | 無し | 控えの置き場 | Backup は**見る** |
| ClaudeOskAtLogon-w963 | ログオン | スクリーンキーボードを出す | 無し | 無し | 見ない |
| ClaudeYtShinchaku(-Notify)-w958 | 毎日 07:00／09:30 | 新着動画の要点 | 自分の子だけ | koushu-handan | 見ない |
| ClaudeYume | 毎日 04:10 | claude -p で記憶の整理 | 自分の子を止める | koushu-handan の記憶 | 見ない |

- 無効の物：ClaudeDailyReboot（毎日の再起動）・ClaudeEdgeSweep・ClaudeShadowRun・ClaudeSweepChecks。
- 再起動（Restart-Computer・shutdown /r）を掛ける作りの有効な物は、字で探した限り無い。claude 本体を落とす物も無い（閉じるのは止まった輪の窓・詰まった手だけ）。
- 見込み：ClaudeBoard は 10 分おきに回って結果は 0 だが、board-emit.log は 02:30 から書かれていない（どこかで先に抜けているか、別の記録へ書いているか。確かめていない）。

### ハング・熱
- 今日の System の警告とエラーは 27 件。ディスク・メモリ・熱の物は無い：DCOM 10016 ×9・10010 ×5、McAfee のサービス（mccspsvc）の応答待ちのタイムアウト 7011 ×3（08:24）、Google Update が起きない 7000/7009 ×各 2、WLAN の制限された接続 4003 ×2（02:23）、HID のドライバー 219 ×2、Bluetooth 34 ×2。
- 3 日内に disk・Ntfs・WHEA・リソース枯渇（2004）の記録は無い。
- 12-23 21:16 の Kernel-Power 41 と 6008 は、「前の予期しない落ち＝ 2024-02-05」の知らせ（長く止めていた機械を点けた時の物）。昨夜落ちたのではない。
- 応答なし（Application 1002）：12-24 08:32 explorer.exe、12-23 21:31 GameBar.exe。
- 温度：読めない。電源：スリープ・休止とも 0（しない）。

### ディスク
- HDD 1 台（TOSHIBA 1TB・回る板の物）：HealthStatus = Healthy、OperationalStatus = OK。C の空き 839 GB。
- SMART の先触れ・信頼度の数（温度・読み誤り）：権限が無く読めない。

## 2 メモリ（全部で 3970 MB）

- 空き 576 MB（12:20 頃）。確約の使用 4285 MB ／ 上限 5407 MB（79%）。
- 仮想メモリ：C のページファイル、自動で管理。今の大きさ 1436 MB、使用 241 MB、ピーク 611 MB。

多い順 15（名・本数・作業セット MB・専用 MB）：

| 名 | 本数 | 作業 MB | 専用 MB | 分け |
|---|---|---|---|---|
| svchost | 82 | 1069 | 467 | Windows |
| claude | 4（窓 2・検索の手 2） | 462 | 472 | Claude と窓 |
| MsMpEng | 1 | 455 | 456 | Windows（Defender・止める候補にしない） |
| msedge | 9 | 395 | 303 | **要らないかもしれない**（08:32 にログオンと共に裏で起きた形：--no-startup-window） |
| powershell | 3 | 176 | 205 | Claude と窓（窓の殻・台本） |
| RuntimeBroker | 6 | 120 | 43 | Windows |
| Memory Compression | 1 | 96 | 1 | Windows |
| explorer | 1 | 95 | 79 | Windows |
| remoting_network | 1 | 71 | 64 | リモート画面（止める候補にしない） |
| ModuleCoreService | 3 | 61 | 47 | ウイルス対策（McAfee・止める候補にしない） |
| dwm | 1 | 58 | 70 | Windows |
| LogonUI | 1 | 58 | 20 | Windows（サインインの画面が裏で開いている） |
| conhost | 8 | 56 | 46 | Claude と窓 |
| SearchApp | 1 | 47 | 106 | 要らないかもしれない（Windows の検索） |
| Registry | 1 | 42 | 5 | Windows |

- claude の窓は 2 つ：一つは 08:41 に powershell から起きた物（--rc）、一つはこの黒い窓（11:55・remote-control koushu-nidaime）。

ログオンの時に立ち上がる物：
- Run：OneDrive（有効）、MicrosoftEdgeAutoLaunch（有効）、Realtek の音の二つ RtHDVCpl・RtHDVBg_Dolby（有効）、SecurityHealth（無効）。
- スタートアップの置き場：無し。
- ログオンの予定の仕事：ClaudeCodeAtLogon（有効）、ClaudeOskAtLogon-w963（有効）、McAfeeLogon（有効・動いている）、OneDrive Startup Task（有効）、もう一つ（無効）。

## 3 見立て

### 確かめた事
- 再起動を掛ける有効な予定の仕事は無い。今の再起動待ちの印も無い。
- メモリの確約は上限の 79%、空きは 600 MB 前後。
- 一代目の為の予定の仕事の多くが、役を見ないままこの機械で回っている（役を見るのは WatchNotify と HomeBackup だけ）。

### 今夜までに直さないと止まる物（大きい順・見込み）
1. **メモリ不足で窓が重くなる・落ちる**：claude の窓 2 つと Edge の裏の 9 本で空きが 600 MB を切っている。窓がもう一つ起きる（Revive・Yume・YtList が claude を起こす時）と上限に届く見込み。
   - 直し：Edge の「スタートアップ ブースト」と「閉じた後も裏で動かす」を切る、Run の MicrosoftEdgeAutoLaunch を無効にする（タスク マネージャーのスタートアップ）。使わない方の claude の窓を閉じる。
   - 戻し：同じ所を有効へ戻す。
   - 手：本人の手（設定画面）。管理者の許しは要らない。窓の設定・ログオンの物なので、この窓ではしていない。
2. **一代目の為の予定の仕事が二代目で回る**：ClaudeCodeAtLogon・ClaudeRevive が koushu-handan の窓（受信箱を読む形）を起こす事がある、Mimawari が受信箱へ書く事がある、Board・YtList・Yume が koushu-handan を触る。窓が増えて 1 のメモリを食い、一代目の置き場とぶつかる見込み。
   - 直し：それぞれの台本の頭に role.ps1／role.js の「second なら止まる」行を足す（WatchNotify と同じ形）か、二代目だけ予定の仕事を無効にする。
   - 戻し：足した行を外す／有効へ戻す。
   - 手：予定の仕事・台本を変えるので、一代目の枠か本人が決める事（tsugi.md の守りで、この窓ではしない）。管理者の許しは要らない見込み（本人の予定の仕事）。
3. **Windows 更新の夜の再起動**：落としてある 2025-10 の累積更新が入ると、アクティブ時間（8〜17 時）の外、つまり今夜に再起動される事がある。今は再起動待ちの印は無いので、確かではない。再起動の後は自動ログインが無い（0014）ので、人が入るまで窓が戻らない。
   - 直し：設定 → 更新とセキュリティ で「更新の一時停止（7 日）」。または アクティブ時間を広げる（最大 18 時間）。
   - 戻し：「更新の再開」、アクティブ時間を元の 8〜17 に戻す。
   - 手：本人の手（設定画面）。管理者の許しが要る事がある。

### 止めれば空くメモリの見込み
- Edge の裏の 9 本：約 300〜400 MB。
- SearchApp：約 50〜100 MB。
- 使わない方の claude の窓を閉じれば、さらに約 200 MB。
- 合わせて **約 350〜500 MB**（claude の窓を入れると約 550〜700 MB）。見張り・Defender・McAfee・リモート画面は入れていない。

## 出来なかった事
- UpdateOrchestrator の予定の仕事・Security の記録・SMART・温度は権限が無く読めなかった。
- 台本が役を見るかは字で探しただけで、中の流れまでは追っていない。
