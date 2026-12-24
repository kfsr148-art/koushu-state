# copilot-tomeru 結果（二代目）

書いた刻：2026-12-25 01:16。役：second。

## 前と後

| | 刻 | 空きメモリ | copilotapp |
|---|---|---|---|
| 前 | 01:11:21 | 591 MB | 9 本・336 MB |
| 2 分後 | 01:15:24 | 725 MB | 0 本（01:14:21 も 0 本） |

## 1 本物か

- 置き場所：`C:\Program Files (x86)\Microsoft\Copilot\Application\copilotapp.exe`
- 署名：Valid、主は Microsoft Corporation
- Microsoft の Copilot の物と見て、2 へ進んだ。

## 2 閉じた

- 9 本とも窓の無い形だったので、CloseMainWindow を送れる物は 0 本だった。
- 9 本を名指しで止めた。止まらなかった時の字は出なかった。
- 3 秒後に 2 本残っていたが、1 本は名を引くより前に消え、もう 1 本（20:48 に起きた utility の形・親はもう居ない）は止めようとした時にはもう居なかった。そのまま 0 本になった。
- 閉じた本数：9 本。止めたのは copilotapp の名の物だけ。

## 3 勝手に立ち上がる元

見た所と結果：

| 所 | Copilot の分 |
|---|---|
| 使う人の Run（HKCU …\Run） | 無い（在るのは OneDrive・Edge だけ） |
| RunOnce・Policies の Run | 無い |
| 使う人のスタートアップの置き場・皆のスタートアップの置き場 | 空 |
| スタートアップの入り切り（StartupApproved） | Copilot の項目は無い（Edge の分だけ） |
| 包みのアプリのスタートアップ（SystemAppData） | 無い。Get-AppxPackage にも Copilot は出ない |
| 裏で動く許し（BackgroundAccessApplications） | 無い |
| Copilot の名・道の予定の仕事 | 無い |
| サービス | MicrosoftCopilotElevationService（Stopped・Manual）。勝手に起きる形ではないので、触っていない |
| HKLM の Run（読むだけ） | 無い |

**切った所：無い。** 前の値・戻し方も無い（何も変えていない）。

## できなかった物とその訳

- 勝手に立ち上がる元は、上の所には見つからなかった。
- Copilot の中の設定ファイル（~\AppData\Local\Microsoft\Copilot\User Data\Local State）に `copilot_background_restart`（裏での立ち上げ直しの間合いの値）がある。それを切る入り切りの値は見当たらなかった。ファイルを手で書き替えるのは「値を切る」の外と見て、触っていない。
- 残っていた 1 本は 20:48:39 に起きていた。20:39 に explorer が止まって立ち上げ直されているので、その時か、Copilot のキー・タスクバーから起きた見込みがある（確かめていない）。
- なので、また立ち上がるかもしれない。Copilot の窓の設定（「Windows の起動時に開く」の類）は、本人が Copilot を開いて見るのが早い。
