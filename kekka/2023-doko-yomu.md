# kekka 2023-doko-yomu.md

2026-12-31 20:23 / machine: second

済み

結論から言うと、自動サインインの道具は消えていません。今もこの機械に入っていて、デスクトップの近道もそこを指しています。調べただけで、何も変えていません（入れる・起こす・消す・commit・push はどれもしていません）。

## 1. デスクトップの「自動サインイン.lnk」
- **在る**：`~\Desktop\自動サインイン.lnk`（`[Environment]::GetFolderPath('Desktop')` で出る所）。
- 行き先は `~\AppData\Local\Microsoft\WinGet\Packages\Microsoft.Sysinternals.Autologon_Microsoft.Winget.Source_8wekyb3d8bbwe\Autologon64.exe` で、`Test-Path` は `True`（行き先のファイルも在る）。
- 皆のデスクトップ（`C:\Users\Public\Desktop`）には在りませんでした。OneDrive のデスクトップのフォルダーは、この機械にはありません。

## 2. Autologon64.exe が今在る所
- 在る所：`~\AppData\Local\Microsoft\WinGet\Packages\Microsoft.Sysinternals.Autologon_Microsoft.Winget.Source_8wekyb3d8bbwe\`
  - 中身は Autologon.exe（176432）・Autologon64.exe（209208）・Autologon64a.exe（207176）・Eula.txt
- `winget list --id Microsoft.Sysinternals.Autologon` には `Autologon  Microsoft.Sysinternals.Autologon  3.11  winget` と出ました。入ったままです。
- `Get-Command Autologon*` でも上の三つが同じ所に見つかりました。
- `%ProgramFiles%\WinGet\Packages` は在りません。winget は利用者ごとの入れ方をしたので、`%LOCALAPPDATA%` の側にだけ在ります。

## 3. 消えた訳の記録
- 道具は消えていないので、Defender の隔離や片付けの記録は見ていません。Defender にも触っていません。
- 20:12 に「見つからない」と出た訳は、貼った一行の中身がこちらに無いので確かめられていません。考えられるのは次の三つです。
  - PowerShell では `%LOCALAPPDATA%` の書き方が広がらない（PowerShell では `$env:LOCALAPPDATA` と書く）。
  - 管理者として別の利用者の窓で走らせた。
  - フォルダーの名前の型が `Autologon*` で、一つ下の段を探していなかった。

## 4. 家の道
- 今の家の道と `%LOCALAPPDATA%` は同じ利用者の下にあります（`C:\Users\~`）。
- 1780 の働き場所も同じ `~\.claude\nidaime-jobs\1780-dengen-signin` です。1780 の返り（out.txt）には家の道が書かれていませんが、近道の行き先が今の家の下を指していて、そのファイルも在るので、同じ家で入れたと見ています。

## 5. 道具を開く一行（走らせていません）
```powershell
Start-Process "$env:LOCALAPPDATA\Microsoft\WinGet\Packages\Microsoft.Sysinternals.Autologon_Microsoft.Winget.Source_8wekyb3d8bbwe\Autologon64.exe"
```
デスクトップの「自動サインイン」を二度押ししても、同じ物が開きます。

## 通した門
- 直していないので、commit・push・`push-mine.ps1` は走らせていません。commit の hash はありません。
- パスワード・PIN・DefaultPassword は読んでいません。見張りに断られた操作もありません。
- 一つ、片付けた物があります。手元の `~\.claude` を中まで全部探す一手が120秒で時間切れになって後ろへ回ったので、自分で止めました（TaskStop）。その探し物は Grep で済ませました。
- 下の確かめは、作業場（wt/2）に私の commit が一つも無い事を見るだけです。道具の在り処は作業場の外なので、ここでは確かめられません。在り処は `Test-Path`・`winget list`・`Get-Command` の三つで見ました。

確かめ：git rev-list --count origin/main..HEAD
出るはず：0
MARK: OWARI
