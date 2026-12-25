# kekka 0121-windows-sleep-wake-timers.md

2026-12-26 06:55 / machine: second

済み

# 0121 Windows の眠りと、予定で起こす決まり（調べた結果）

この紙は読むだけの仕事なので、ファイルの書き込み・PUT・命令の実行はしていません。下の内容はすべて Microsoft の公式の頁を開いて読んだものです。

## 1. 「タスクを実行するためにスリープを解除する」が効くために要る電源の決め

**答え：**
- 予定表の設定（WakeToRun）は「タスクを実行する時刻になったら、予定表がコンピューターを起こす」と定められています。起こされても画面は消えたままのことがあり、人が戻ると点きます。WakeToRun の頁そのものには、電源の決めが要るとは書かれていません。
- 電源の決めとのつながりは、自動保守の頁にあります。困った時に確かめる手順として、次の二つが挙げられています。
  - 電源オプションで「Allow Wake Timer（スリープ解除タイマーの許可）」が有効か。場所は「コントロールパネル → ハードウェアとサウンド → 電源オプション → プラン設定の変更 → 詳細な電源設定の変更 → スリープ → スリープ解除タイマーの許可」です。
  - タスクの側が、機械を起こしてよい設定（WakeToRun）になっているか。
- つまり起こしが効くには、タスク側の WakeToRun と、電源プラン側のスリープ解除タイマーの許可の両方が要ります。この点は自動保守の頁にしか書かれておらず、元が一つなので「未確かめ」です。
- 設定の取りうる値（無効／有効／重要なスリープ解除タイマーのみ）は、公式の解説の頁では確かめられませんでした。値がこの三つだという話は、learn.microsoft.com 内の Q&A 掲示板（利用者の投稿）にしか出てきません。

**元の URL：**
- https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-waketorun-settingstype-element
- https://learn.microsoft.com/en-us/windows/win32/taskschd/tasksettings-waketorun
- https://learn.microsoft.com/en-us/windows/win32/taskschd/task-maintenence
- 参考（公式の解説ではない Q&A）：https://learn.microsoft.com/en-us/answers/questions/3925565/computer-will-not-wake-from-sleep-via-scheduled-ta
- 注：設定ごとの頁と思われる https://learn.microsoft.com/en-us/windows-hardware/customize/power-settings/sleep-settings-allow-wake-timers は 404 でした。スリープの設定をまとめた頁（https://learn.microsoft.com/en-us/windows-hardware/customize/power-settings/sleep-settings ）にも、この設定は載っていません。

## 2. `powercfg /waketimers` と `powercfg /lastwake` で分かる事

**答え：**
- `/waketimers`：今有効なスリープ解除タイマーを並べます。頁には「有効なら、タイマーが期限を迎えるとスリープや休止状態から起こす」とあります。
- `/lastwake`：直前のスリープから何が機械を起こしたかを示します。
- どちらも、出てくる中身の形までは頁に書かれていません。
- 公式の頁は一つだけなので「未確かめ」です。

**元の URL：**
- https://learn.microsoft.com/en-us/windows-hardware/design/device-experiences/powercfg-command-line-options

## 3. Modern Standby（S0）の機械と S3 の機械の違い

**答え：**
- **Modern Standby の機械**
  - 待機中もずっと S0 にいて、その間も裏の仕事が動きます。
  - 急がない仕事や要らない起こしは後回しにされます。電池で動いている時は特にそうで、「いくつかのタイマーは、起きるか AC につながるまで無期限に後回しにされる」とあります。
  - 起こすのは、OS が決めた通りに SoC を起こす「常時オンのタイマー」です。ただしこのタイマーは画面を点けられない、と表にあります。
  - 24H2 では、電池の減りが大きすぎると分かると、ほとんどの起こし元が止められます。
- **S3 の機械**
  - 本当に眠るので、起こすにはスリープ解除タイマーと WakeToRun を使います（自動保守の頁で S3 と AC 電源の条件に触れています）。
  - 自動保守の頁には「Connected Standby の機械で予定の起こしを使うには AOAC に対応している必要がある」ともあります。
- 予定表のタスクが Modern Standby の機械で画面を点けるのか、どう扱われるのかは、名指しで書いた頁がありません。この点は「分からない（予定表のタスクを名指しした公式の記述が見つからない）」です。

**元の URL：**
- https://learn.microsoft.com/en-us/windows-hardware/design/device-experiences/modern-standby-vs-s3
- https://learn.microsoft.com/en-us/windows-hardware/design/device-experiences/modern-standby-wake-sources
- https://learn.microsoft.com/en-us/windows-hardware/design/device-experiences/modern-standby
- https://learn.microsoft.com/en-us/windows/win32/taskschd/task-maintenence

## 4. 電池で動いている時、起こしは既定で止められるか

**答え：**
- **Modern Standby の機械：止められやすい、が答えです。**
  - 電池の時は急がない起こしが外され、タイマーが AC につながるまで後回しにされることがあります。
  - 起こし元の働きは、AC か電池かで変わると書かれています。電池の時は、Windows Update による再起動ができず、対話でないダウンロードは止まり、進行中のインストールも止まります。
  - ただし更新の確認だけは、いつでも起こせます。
  - 自動保守のタスクは「機械が空いていて、AC 電源の時に動く」とされています。
- **スリープ解除タイマーの許可そのものの、電池の時の既定値：「分からない」です。**
  - 既定値を書いた公式の頁が見つかりません（設定ごとの頁は 404、スリープの設定をまとめた頁にも載っていない）。
  - Q&A 掲示板には「電池と電源接続は別々の設定なので両方確かめる」という投稿がありますが、公式の解説ではありません。

**元の URL：**
- https://learn.microsoft.com/en-us/windows-hardware/design/device-experiences/modern-standby-vs-s3
- https://learn.microsoft.com/en-us/windows-hardware/design/device-experiences/modern-standby-wake-sources
- https://learn.microsoft.com/en-us/windows/win32/taskschd/task-maintenence

## 補足
- 頁の更新日：Modern Standby の概要は 2021-03-03、S3 との比べは 2020-11-05、起こし元の頁は 2025-04-15 です。
- 開けなかった頁：自動保守の頁から張られている https://learn.microsoft.com/en-us/windows/design/device-experiences/modern-standby-vs-s3 は 404 でした。同じ内容は windows-hardware 側の URL（3 の一つ目）で読めました。
