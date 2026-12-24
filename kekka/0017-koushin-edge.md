# 0017 結果（黒い窓・koushu-nidaime の会話が取った）

- 始めた刻：2026-12-24 12:25 ／ 終えた刻：2026-12-24 12:33
- 再起動していない。管理者の許しの画面は出ていない（出る道は通っていない）。

## まとめ

| 件 | 様子 |
|---|---|
| 1 Edge：ログオンの時の立ち上がり（Run の MicrosoftEdgeAutoLaunch） | **済み**（無効にした・消していない） |
| 1 Edge：スタートアップ ブースト・閉じた後も裏で動かす | **本人の手が要る**（使う人の方針の鍵は書けなかった。Edge の設定の置き場は Edge が開いているので触っていない） |
| 1 Edge：窓の無い裏の msedge を閉じる | **まだ**（目に見える Edge の窓が開いているので、紙の 2 の通り後回し） |
| 2 Windows の更新を 7 日止める | **値は書けて読めた**。ただし更新の働きが受け取ったか・設定の画面に出るかは確かめていない（下を見よ） |

## 空きメモリの前と後

| 刻 | 空き | msedge |
|---|---|---|
| 12:25（前） | 638 MB | 9 本・作業 396 MB |
| 12:31（後） | 453 MB | 10 本・作業 659 MB |

- 減った。開いている Edge の窓が使われて大きくなった形（裏の手は閉じていないので、増えるのは見込みどおり）。
- 12:26〜12:31 の間に、メモリが足りなくなって Claude Code が裏の手（5 分待ってから見る手）を止めた。メモリの不足はもう起きている。

## 1 Edge

### 前の値
- 今の使う人の Run：`MicrosoftEdgeAutoLaunch_2321986E245D5019F14D5EFED88F6D36` = `"C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" --win-session-start`
- StartupApproved\Run の同じ名の値：**無い**（＝有効の扱い）。
- Edge の方針の鍵（HKCU・HKLM の Software\Policies\Microsoft\Edge）：どちらも**無い**。
- Edge の窓：目に見える窓が 1 つ開いている（08:32 から・最小化ではない）。中身は読んでいない。

### した事
- 3：`HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run` に同じ名で `03 00 00 00 …`（タスク マネージャーの「無効」と同じ形・後ろは無効にした刻）を置いた。Run の値は消さずにそのまま在る。読み直して確かめた。次のログオンから Edge が裏で立ち上がらない見込み（ログオンし直していないので、確かめてはいない）。
- 4：HKCU の方針の鍵（`HKCU\Software\Policies\Microsoft\Edge`）に StartupBoostEnabled=0・BackgroundModeEnabled=0 を書こうとしたが、**書く許しが無い（UnauthorizedAccess）**。鍵は作られていない（読み直して無いのを確かめた）。Edge の設定の置き場（Local State）は、紙の通り Edge が全部閉じた後でないと触れないので、触っていない。
- 5：後回し（目に見える窓が開いている）。
- 6：上の表の通り。

### 本人の手でする時
- Edge の 設定 → システムとパフォーマンス で「スタートアップ ブースト」と「Microsoft Edge が閉じている時もバックグラウンドの拡張機能とアプリの実行を続行する」を切る（管理者は要らない）。
- または、Edge を全部閉じた後に、この窓へ紙で頼めば Local State の写しを取ってその二つだけ直せる。

### 戻し方
- 立ち上がりを有効に戻す：タスク マネージャー → スタートアップ → Microsoft Edge →「有効にする」。または
  `Remove-ItemProperty -Path 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\Run' -Name 'MicrosoftEdgeAutoLaunch_2321986E245D5019F14D5EFED88F6D36'`（前は値が無かったので、消せば元の形）。

## 2 Windows の更新を 7 日止める

### 前の値
- `HKLM\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings` の一時停止の値（PauseUpdatesStartTime・PauseUpdatesExpiryTime・PauseFeatureUpdatesStartTime/EndTime・PauseQualityUpdatesStartTime/EndTime）：**どれも無い**。
- 更新の働き（wuauserv）：止まっている・手動で起きる形（触っていない）。

### した事
- 設定の「更新を 7 日間一時停止」が書くのと同じ六つの値を、同じ鍵に書いた（この鍵は使う人に値を書く許しがあり、管理者の許しは求められなかった）。
  - 始め：2026-12-24T03:26:41Z（日本 12:26）
  - 期限：**2026-12-31T03:26:41Z（日本 2026-12-31 12:26）**＝今から 7 日。それより長くしていない。
- 更新の働きを止める・無効にする・方針で切る、はしていない。Defender の定義の更新には触っていない。

### 確かめた事・確かめていない事
- 4：書いた後に読み直し、PauseUpdatesExpiryTime ＝ 2026-12-31T03:26:41Z（設定の画面に出る「一時停止の期限」の元の値）を確かめた。
- ただし、更新の働きの側の印（`UpdatePolicy\Settings` の PausedQualityStatus・PausedFeatureStatus）は 12:31 の時点でまだ 0。働きが止まっていて、まだ読み込んでいない形。次に働きが起きた時に 1 になる見込みだが、**確かめていない**。設定の画面での見え方も見ていない。
- 本人が設定 → 更新とセキュリティ を開いて「更新は 12/31 まで一時停止されています」と出ているかを見るのが確か。出ていなければ、そこで「更新を 7 日間一時停止」を押す（本人の手）。

### 戻し方
- 設定 → 更新とセキュリティ →「更新の再開」。または、書いた六つの値を消す：
  `'PauseUpdatesStartTime','PauseUpdatesExpiryTime','PauseFeatureUpdatesStartTime','PauseFeatureUpdatesEndTime','PauseQualityUpdatesStartTime','PauseQualityUpdatesEndTime' | ForEach-Object { Remove-ItemProperty -Path 'HKLM:\SOFTWARE\Microsoft\WindowsUpdate\UX\Settings' -Name $_ }`（前は六つとも無かった）。
