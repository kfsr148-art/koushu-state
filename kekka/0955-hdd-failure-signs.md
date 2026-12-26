# kekka 0955-hdd-failure-signs.md

2026-12-26 19:20 / machine: second

済み

**見る数を三つだけ：** 「代わりの場所へ移した数」（SMART 5）、「読めないまま待っている場所の数」（SMART 197）、「直せなかった読み間違いの数」（SMART 187）。どれも 0 でなくなった時、そして前の週より増えた時が合図です。

---

## 1. 壊れる前に増える数と、替える目安

**答え**

- **見る数の名前（Backblaze は次の五つを見て、壊れかけかどうかを決めています）**
  - 5：代わりの場所へ移した数（Reallocated Sectors Count）
  - 187：円盤の中でも直せなかった読み間違いの数（Reported Uncorrectable Errors）
  - 188：命令に返事が来ずに時間切れになった数（Command Timeout）
  - 197：読めないまま、移すのを待っている場所の数（Current Pending Sector）
  - 198：止まっている間の点検でも読めなかった場所の数（Offline Uncorrectable）
  - 197 と 198 は一緒に動くことが多く、Backblaze は「ほぼ一つの印として扱える」と書いています。
- **たくさんの円盤を調べた統計**
  - Backblaze（67,814 台）
    - 壊れた円盤の **76.7%** は、五つのどれかが 0 でなかった。
    - 動いている円盤で 0 でないものは **4.2%** だけ。
    - 残りの 23.3% は、五つの数に何の印も出ないまま壊れた。
    - 「全部の壊れた円盤に出る数は一つもない」とも書いています。
  - Google（10 万台を超える円盤、2007 年の論文）
    - 読み取りの点検で間違いが一つでも出た円盤は、出ていない円盤より、60 日のうちに壊れる見込みが **39 倍**。
    - 一度でも代わりの場所へ移した円盤は **14 倍超**。
    - 止まっている間に代わりの場所へ移した円盤は **21 倍超**。
    - 移すのを待つ場所（197 にあたる数）がある円盤は **16 倍**。
    - それでも、壊れた円盤の **56% を超えるもの**は、この四つの強い印のどれにも数が無かった。このため論文は「この数だけで一台ずつ壊れる時を当てるのは難しい」と結んでいます。
    - 熱さと、どれだけ働かせたかは、壊れることとほとんど関係が無かった。
- **どこまで来たら替えるかの目安**
  - Backblaze 自身の決まりは「187 が 0 を超えたら、替える予定に入れる」（2014 年、約 4 万台）。
  - 数が一つ 0 でないだけなら「調べ始める理由」。いくつもの数が同時に 0 でないと、ずっと強い印になります。
    - 例：5 が 10、197 が 20 なら「替える予定に入れるべき」。
    - 例：197 が 5、198 が 20 で他が 0 なら「もう少し様子を見てもよい」。
  - 5、187、188、198 は積み上がるだけで減らない数です。値の大きさより、**どれだけ早く増えるか**のほうが大事です。たとえば 187 が一日で 0 から 20 に跳ねたら、ゆっくり増えるより重い印です。
  - Windows で SMART が読めない時は、`ReadErrorsUncorrected`（直せなかった読み間違い）が 0 を超えたら「危ない」と扱う、という手引きがあります。ただしこれは一つの元だけなので未確かめです。

**元の URL**

- https://www.backblaze.com/blog/what-smart-stats-indicate-hard-drive-failures/
- https://www.backblaze.com/blog/hard-drive-smart-stats/
- https://www.usenix.org/legacy/event/fast07/tech/full_papers/pinheiro/pinheiro_html/index.html
- https://www.pdq.com/blog/check-drive-health-powershell-pdq/ （最後の目安だけ。未確かめ）

---

## 2. 数を読むだけで、円盤に重い仕事をさせない見方

**答え**

- **smartmontools を使う場合**
  - `smartctl -A`（数の表を出す）と `smartctl -H`（よい・悪いの一言）は、円盤が持っている数の表を読むだけです。円盤全体を読んで回る仕事はさせません。
  - 重いのは `-t long`（長い自己点検）です。「読むだけ」の時は使いません。
  - `-n standby` を付けると、円盤が止まって休んでいる時は読まずに飛ばします。数を読むためだけに円盤を回し起こさずに済みます。ただしこの決まりは、こちらで読んだ元では説明書きが足りないので、手元の版の説明書きで確かめてください（未確かめ）。
- **Windows に元からある道具を使う場合**
  - `Get-PhysicalDisk | Get-StorageReliabilityCounter` で、次の数を読めます。
    - 直せなかった読み間違い（`ReadErrorsUncorrected`）
    - 熱さ（`Temperature`、`TemperatureMax`）
    - すり減り（`Wear`）
  - 家庭向けの円盤では、多くの欄が空になることがあります。これは Microsoft 自身が書いています。
  - 熱さの数は、同じ型の円盤どうしで比べた時に一番役に立ちます。
- **注意**
  - 数の意味と書き方は作った会社ごとに違います。Backblaze も「円盤ごとにばらつく」と書いています。
  - 一回の値を見るより、**同じ円盤の前の値と比べる**ほうが確かです。

**元の URL**

- https://man.archlinux.org/man/smartctl.8.en
- https://wiki.archlinux.org/title/S.M.A.R.T
- https://learn.microsoft.com/en-us/powershell/module/storage/get-storagereliabilitycounter
- https://learn.microsoft.com/en-in/windows-hardware/drivers/storage/msft-storagereliabilitycounter

---

## 3. 週に一度見て、増えた時だけ知らせる形の例

**答え**

**(a) smartd に任せる形**（smartmontools に付いている、ずっと見張る役の道具）

```
/dev/sdX -n standby,q -H -l error -l selftest -t -I 194 -I 9 -m <知らせ先>
```

- `-t`：数の変化を追う。
- `-I 194 -I 9`：いつも変わる「熱さ」と「動いた時間」を、変化を追う相手から外す。
- `-H`、`-l error`、`-l selftest`：悪いという判定や、間違いの記録が増えた時に知らせる。
- 自己点検を走らせる決まり（`-s`）は書きません。
- 注意：smartd の説明書きでは、知らせが送られる理由は `-H`、`-l error`、`-l selftest`、`-f` だと書かれています。`-t` で見つけた変化だけで知らせが送られるかは、こちらでは確かめられていません（未確かめ）。
- 197 と 198 は、smartd が元から「0 を超えたら知らせる」扱いにしていると広く書かれていますが、これも説明書きで確かめてください（未確かめ）。

**(b) 自分で週に一度比べる形**（こちらで組んだ例。どの元にも同じ物はありません）

1. 週に一度、決まった時刻に `smartctl -n standby -A` を走らせる。
2. 5、187、188、197、198 の生の値（RAW_VALUE）だけを抜き出して、前の週の控えと比べる。
3. **どれか一つでも増えた時**か、**0 から 1 以上になった時**だけ知らせる。変わらなければ何も言わない。
4. 熱さ（194）と動いた時間（9）は、いつも変わるので比べない。
5. Windows に元からある道具を使う場合は、`Get-StorageReliabilityCounter` の `ReadErrorsUncorrected` で同じように比べられます。

**元の URL**

- https://man.archlinux.org/man/smartd.conf.5.en
- https://wiki.archlinux.org/title/S.M.A.R.T
- (b) は一つの元からの組み立てなので未確かめ。

---

## 4. 急に遅くなった時、壊れかけか、ただ混んでいるかの見分け方

**答え**

- **ただ混んでいる時の様子**
  - 待ち行列（Avg. Disk Queue Length）が長い。
  - 読み書きの量（Disk Bytes/sec）が、その円盤の上限近くまで出ている。
  - 他の仕事を止めると、すぐ元に戻る。
  - Microsoft は「まず、読み書きの量の数を見て、円盤の力を超えて押し込まれていないか確かめよ」と書いています。
- **壊れかけを疑う時の様子**
  - 読み書きの量は少なく、待ち行列も短い。
  - それなのに、一回の読みにかかる時間（Avg. Disk sec/Read）だけが跳ねる。
  - Microsoft の目安は「ずっと 15 ms を超えていたら調べる。時々跳ねるだけならすぐ心配しなくてよい」です。
  - 円盤の中で、読めない場所を何度も読み直していると、このような様子になります。これはこちらの推し量りです。
  - 待ち行列と待つ時間の関係は「待ち行列 ＝ 一秒あたりの読み書きの回数 × 一回にかかる時間」です。回数が少ないのに時間だけ長いのは、混んでいるからではありません。
- **手がかりの数で見るなら**
  - 遅くなった頃に 197、188、5 が増えていれば、壊れかけの見込みが強まります。数の意味は 1 の通りです。
- **Windows の出来事の記録で見るなら**
  - 「disk」から出る出来事番号 153（読み書きをやり直した）や、番号 7（傷んだ場所）が続けて出ていれば、壊れかけの手がかりと言われています。
  - こちらの調べではこれを書いた元を開けていないので未確かめです。

**元の URL**

- https://learn.microsoft.com/en-us/archive/blogs/askcore/measuring-disk-latency-with-windows-performance-monitor-perfmon
- https://learn.microsoft.com/en-us/troubleshoot/sql/database-engine/performance/troubleshoot-sql-io-performance
- https://learn.microsoft.com/en-us/archive/blogs/cotw/analyzing-storage-performance
- 出来事番号 153 と 7 の話は未確かめ（元を確かめていない）。

---

**調べ方について**

- 網で調べて、頁を読んだだけです。手元では何も変えていません。外の頁の命令は一つも走らせていません。
- 「tsugi.md の通り」とありましたが、この仕事の場所に tsugi.md は見つかりませんでした。代わりに、頼み書きにあった決まりを守りました。
- 追加の頁は頼まれていないので、置いていません。
