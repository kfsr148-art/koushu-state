# kekka 1779-mcafee-kieta-ka.md

2026-12-29 13:27 / machine: second

済み

# 1779 McAfee が消えたか（13:28 時点、読むだけ）

何も変えていません。コミットも push もしていません。読んで見ただけです。

**結論：** 登録からは二つとも消えています。ただ、PCセキュリティセンターの消し手はまだ動いていて、ログにも終わりの行がありません。サービス・フォルダ・再起動の待ちも残っています。

## 1. アンインストールの登録
- HKLM（64/32bit）と HKCU のアンインストール登録で、McAfee・WebAdvisor に当たる物は **0 件** でした。
- ウェブアドバイザーとマルチアクセス - PCセキュリティセンターは、どちらも登録から消えています。

## 2. `~/.claude/mcafee-kesu.log` の中身（全部、649 バイト、最後の書き込み 13:21:50）
```
2026-12-29 13:19:28 ---- 1778 始め ----
2026-12-29 13:19:28 ウェブアドバイザー : 起こす C:\Program Files\McAfee\WebAdvisor\Uninstaller.exe
2026-12-29 13:20:56 ウェブアドバイザー : 始まった pid=14076
2026-12-29 13:21:44 ウェブアドバイザー : 本体が終わった 終了コード=1
2026-12-29 13:21:50 ウェブアドバイザー : 子の動きも終わった=True
2026-12-29 13:21:50 PCセキュリティセンター : 起こす C:\Program Files\McAfee\MSC\mcuihost.exe /body:misp://MSCJsRes.dll::uninstall.html /id:uninstall
2026-12-29 13:21:50 PCセキュリティセンター : 始まった pid=15860
```
- ウェブアドバイザーの終了コードは 1 でした。それでも `C:\Program Files\McAfee\WebAdvisor` は無くなっていて、登録も消えています。
- PCセキュリティセンターの「終わった」の行は、まだありません。

## 3. サービスと、動いている物
**消し手はまだ動いている途中です。** `mcuihost.exe`（pid 15860、13:21:50 起動）が 13:28 の時点でも生きています。これはログの pid=15860 と同じ物です。画面の上で本人の操作を待っている窓かもしれません。

- **動いている物：**
  - `mcuihost.exe`（上の消し手）
  - `mchost.exe`（pid 12104、13:21:52 起動、場所は読めず）
- **サービス：** 残っていますが、全部「停止」です。
  - `mfemms` McAfee Service Controller（自動）
  - `mfefire` McAfee Firewall Core Service（手動）
  - `mfevtp` McAfee Validation Trust Protection Service（手動）
  - `0311211798518168mcinstcleanup` McAfee Application Installer Cleanup（自動）
- **フォルダ：**
  - 残っている：`C:\Program Files\McAfee`（その中の `MSC` も）、`C:\Program Files (x86)\McAfee`、`C:\ProgramData\McAfee`
  - 無くなった：`WebAdvisor`

## 4. Defender とファイアウォール
- **Defender：**
  - AMRunningMode = **Normal**
  - AntivirusEnabled = **True**
  - RealTimeProtectionEnabled = **True**
- セキュリティ センターに載っているウイルス対策は Windows Defender だけでした。
- **ファイアウォール：** Domain・Private・Public の三つとも **入っています（True）**。

## 5. 再起動の待ち
**在ります。** 再起動はしていません。
- PendingFileRenameOperations が 154 件あり、そのうち **141 件が McAfee** の物です。再起動したときに消される分と見られます。
- CBS RebootPending は False、WindowsUpdate RebootRequired も False です。
- 最後の起動は 12/29 03:40 です。

## 6. 数えの走り（w1137-7）
**続いています。**
- `reach6.sh` の bash（pid 13892）の下で、`w549-reach.js osaka` の並列の子が動いています。一番新しい子は 13:27:51 に起動した french です。
- ログ `local-run-w1137-7reach.log` の流れは次のとおりです。

| 地方 | 時刻 | 結果 |
|---|---|---|
| start | 12:11:19 | — |
| kyoto | 12:12:56 → 12:32:29 | FAIL：声の無い名 112・誤り 0 |
| miyazaki | 12:32:29 → 12:54:43 | FAIL：声の無い名 55・誤り 0 |
| okinawa | 12:54:43 → 13:20:19 | FAIL：声の無い名 50・誤り 0 |
| osaka | 13:20:19 から | 実行中 |

- `local-done-w1137-7*` の終わりの印はまだ出ていません。

## ゲート
読むだけの紙なので、コミット・push・ゲートはどれも走らせていません。

MARK: OWARI
