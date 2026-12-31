# 紙 2023：自動サインインの道具が、今どこに在るかを見る（読むだけ・印：最優先）

- 本人が待っている。5分くらいで返す。何も変えない・入れない・起こさない・消さない。commit も push もしない。
- 前の返り：1780-dengen-signin.md（12-29）は、winget で入れて、デスクトップに「自動サインイン.lnk」を置いたと書いている。
- 20:12 に本人が、`%LOCALAPPDATA%` と `%ProgramFiles%` の `WinGet\Packages\Microsoft.Sysinternals.Autologon*` を探す一行を貼り、「見つからない」と出た。

## 見る事
1. デスクトップ（`[Environment]::GetFolderPath('Desktop')`・皆のデスクトップ・OneDrive のデスクトップ）に「自動サインイン.lnk」が在るか。在れば行き先の道と、行き先のファイルが在るか。
2. `Autologon64.exe` が今どの道に在るか。`winget list --id Microsoft.Sysinternals.Autologon`、`Get-Command Autologon*`、入れた所の記録で見る。盤の全部は舐めない。
3. 無ければ、消えた訳の記録（Defender の隔離・片付けの記録）を見る。
4. 今入っている利用者の家の道と、1780 を走らせた時の家の道が同じか。
5. 見つけた道から道具を開く一行を書く。走らせない。

## 守る事
- パスワード・PIN・Winlogon の DefaultPassword は読まない・書かない。利用者の名は `~` に替える。
- 見張りに断られたら、別の書き方でやり直さず、出た字を書く。
- 終わりに `MARK: OWARI`。
