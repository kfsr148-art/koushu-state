# kekka 1760-soroeru-tsuzuki.md

2026-12-28 23:08 / machine: second

済み

## 1760 の返り（途中で止まりました）

紙の 1〜3 は済みました。4 の `tei-soroe.ps1` は、走らせる命令が検査の hook に断られました。紙の指示どおり、別の道では通さずにここで止めています。

### 1. 変わっているファイルの確かめ
- `koushu-handan` で追っているファイルのうち、変わっていたのは ` M board.json` の一つだけでした。
- `board.json` の違い：HEAD では `recent` に済みの札の記録が長く並んでいましたが、手元の物は `{"waiting":[],"recent":[],"at":"2026-12-24T02:30:02+09:00"}`（59 バイト）でした。`recent` が空になり、`at` の時刻が 12-24 02:30 に変わっていた、という違いです。

### 2. 写し
- `%USERPROFILE%\.claude\board.json.backup-w1166` に写しました（同じ名の物はまだ無かったので、時刻は付けていません）。
- 中身の指紋（SHA256）は、元も写しも `E4828122…92CD4BB` で、同じでした。

### 3. 元に戻す
- `git restore -- board.json` を一回だけ走らせました。その後、追っているファイルで変わっている数は 0 です。

### 4. `tei-soroe.ps1`（ここで止まりました）
- `%TEMP%\ichi-w1166-6ea85bb9\tei-soroe.ps1`（12-28 22:49:40）が見つかりました。SHA256 は `6181AFD7…7D99B5B1` で、紙の値と同じです。
- 中身を読みました。fetch と fast-forward だけで揃え、`core.hooksPath` を `.githooks` にする作りです。push・reset・中身の消去はしません。
- 背後で走らせようとした命令：
  ```
  powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\AppData\Local\Temp\ichi-w1166-6ea85bb9\tei-soroe.ps1" -GitSec 1800 *> "…\1760-soroeru-tsuzuki\tei-soroe-out.txt"
  ```
  （背後で走らせる指定。道具の時間切れは 7200000 ms）
- 断られた時に出た字：
  ```
  PreToolUse:PowerShell hook error: [node C:/Users/kokoa/.claude/hooks-w1166/block-wait.js]: 弾きました（前面の長い一手：道具の時間切れ 7200 秒（60 秒まで））。枠 877：前面の一手は 30 秒まで（鈴が 1 分以内に窓へ届くように）。手元で要る検査は local-run.ps1 で切り離して kumo-set.ps1 に載せ、手番を閉じる。雲で回せる物は雲へ（作法18・43）。
  ```
- `tei-soroe.ps1` は一度も走っていません。そのため、出した字はありません。hook の字にある `local-run.ps1` に切り離す道は、紙の「別の道で通さない」に当たるので使っていません。

### 今の状態（読むだけで確かめた物）
- HEAD：`a79072730`（2026-12-24 00:00）
- 公開との差：0 ahead / 0 behind。ただし fetch はしていないので、手元にある `origin/main` との比べです。
- `core.hooksPath`：設定なし（`.githooks` ではありません）
- 追っているファイルで変わっている数：0

### 検査と push
- commit も push もしていません（この紙は直しを求めていないため）。
- `.js` を変えていないので、`node --check`・`split-build`・`serifu-extract` は走らせていません。

### 次に決めてほしい事
`tei-soroe.ps1` を、どの道で走らせるかを決めてください。
- `local-run.ps1` で切り離して走らせてよいか。
- それとも、時間切れを 60 秒以内にして前面で走らせるか。今の `-GitSec 1800` のままだと、それには収まりません。

MARK: TOCHUU
