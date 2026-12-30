# kekka 1940-haru-kazu-yomu.md

2026-12-30 23:53 / machine: second

済み

# 紙 1940 の返し：w1922-haru で人数を直に書いている所

**結論：** 実際の動きは `nidaime-shigoto.ps1` の `MaxSlots` 一つで決まります。ただし直に書いた人数が、動く字の中にまだ 1 か所あります（`sagyouba.ps1` 114 行の既定 `N = 12`）。人数を増やす時は、ほかに印 `v=1922` の 2 行も直す必要があります。

紙の見立てと一つ違う所があります。**`ireru21.ps1` は `MaxSlots` を決めても読んでもいません**。`MaxSlots` を決めているのは、入れる側の `ato/nidaime-shigoto.ps1` です。

読んだのは今の origin/main（`0f8af2335`）です。fetch・commit・push はしていません。台本も走らせていません。

## 1. ファイルの一覧（25 本）
- 一番上：`.gitattributes`・`README.md`・`ireru21.ps1`・`kekka-tameshi21.txt`・`kekka-too21.txt`・`tameshi21-too.ps1`・`tameshi21-too.sh`・`tameshi21.sh`
- `ato/`：`block-wait.js`・`byou-tasu.js`・`nidaime-shigoto.ps1`・`omosa-kazoe.js`・`sagyouba.ps1`
- `sabun/`：上の四つの `.diff`
- `tameshi/`：`.gitignore`・`basho.ps1`・`hito.ps1`・`junban.sh`・`kakeru.js`・`kekka.md`・`kumi.json`・`tsukuru.sh`

## 2. 人数・作業場の数を直に書いている行
「読む」の欄は、`MaxSlots` から読んでいるかです。

| 道 | 行 | 書いてある字 | 読む |
|---|---|---|---|
| ato/nidaime-shigoto.ps1 | 76 | `-Slot k, k = 1..4`（書き置き・古い） | いいえ |
| 同 | 81 | `"n=2" (start 2, 1..4)`（書き置き・古い） | いいえ |
| 同 | 136 | `1..4 = a worker started by the pool`（書き置き・古い） | いいえ |
| 同 | 137 | `[int]$MaxSlots = 12,` ← 一つの数 | はい（ここが元） |
| 同 | 138 | `(wt\1..MaxSlots)`（書き置き） | はい |
| 同 | 140 | `[int]$StartSlots = 0,`（0＝MaxSlots と同じ） | はい |
| 同 | 141–142 | `w1814: 2 -> 8`・`"n=7 v=1814" of the 8 form`（書き置き） | いいえ |
| 同 | 1151 | `worker 8 needed 7.6 GB`（前の出来事の書き置き） | いいえ |
| 同 | 174 | `wt\1..MaxSlots (w1922: 12)`（書き置き） | はい（12 は字） |
| 同 | 176 | `all MaxSlots taken`（書き置き） | はい |
| 同 | 1309 | `$n = ...else { $MaxSlots }` | はい |
| 同 | 1313 | `$ht -match 'v\s*=\s*1922'`（数の印） | いいえ（印） |
| 同 | 1314 | `[Math]::Min($MaxSlots, $n)` | はい |
| 同 | 1523 | `for ($i = 1; $i -le $MaxSlots; ...)`（錠） | はい |
| 同 | 1532 | `'-MaxSlots', $MaxSlots`（働き手へ渡す） | はい |
| 同 | 1566/1568 | `$N -lt $MaxSlots`・`Min($MaxSlots, $N + 1)` | はい |
| 同 | 1571 | `('n=' + $N + "`r`nv=1922")`（数の印） | いいえ（印） |
| 同 | 1705 | `Get-Sagyouba ... -N $MaxSlots` | はい |
| ato/sagyouba.ps1 | 5 | `<Base>\<N> (w1922: N = MaxSlots ... = 12` | はい（12 は字） |
| 同 | 99–101 | `12 at once`・`8 papers ...`（書き置き） | いいえ |
| 同 | 114 | `[int]$N = 12,`（既定・呼び手は MaxSlots を渡す） | いいえ |
| ireru21.ps1 | 1 | `二代目を 12 人まで同時に働けるように`（書き置き） | いいえ |
| 同 | 3 | `上限と始めの人数 12・作業場 wt\1..12`（書き置き） | いいえ |
| 同 | 4 | `sagyouba.ps1（作業場の数の既定 12）`（書き置き） | いいえ |
| 同 | 21 | `次の回りは 12 から始まる`（書き置き） | いいえ |
| 同 | 51–52 | shigoto・sagyouba の SHA256（12 の字の指紋） | いいえ（間接） |
| tameshi/basho.ps1 | 1, 3 | `wt\1..12`・`the 8 places`（書き置き） | いいえ |
| 同 | 9 | `for ($i = 1; $i -le 12; $i++)` | いいえ |
| tameshi/hito.ps1 | 48 | `Get-Sagyouba ... -N 12 -WaitSec 60` | いいえ |
| tameshi/tsukuru.sh | 6 | `作業場 wt/1〜12 の元`（書き置き） | いいえ |
| 同 | 21 | `grep -q 'int\]\$N = 12'` | いいえ |
| 同 | 37 | `for i in $(seq 1 12)` | いいえ |
| tameshi/junban.sh | 2, 6 | `12 papers at once`（書き置き） | いいえ |
| tameshi/kumi.json | 全体 | `p1`〜`p12`＋m1・m2・s1（試しの中身） | いいえ |
| tameshi21-too.ps1 | 2–3 | `既定 12 のまま`・`up to 12 at once`（書き置き） | いいえ |
| 同 | 44 | `"n=7`r`nv=1814"`（古い数を置く） | いいえ |
| 同 | 85 | `-match 'up to 12 at once \(max 12'` | いいえ |

人数の数が無いファイル：
- `ato/block-wait.js`・`ato/byou-tasu.js`・`ato/omosa-kazoe.js`（12 は日付や `slice(0, 12)` だけ）
- `tameshi/kakeru.js`・`tameshi21.sh`・`tameshi21-too.sh`・`.gitattributes`・`tameshi/.gitignore`

表に入れなかった物：
- `sabun/*.diff` は ato と同じ行の前と後です（前の 8 の行が残っているだけ）。
- `kekka*.txt`・`tameshi/kekka.md`・`README.md` は出た結果と説明の字なので、表から外しました。

## 3. README の「8 の決め打ちの一覧」と 2 の表の突き合わせ
README は「行は前の字のあたり」と書いており、今の行は 3〜5 行ずれています。

**一覧に在り、今も見つかる所（すべて後の形になっている）：**
- shigoto 137 `MaxSlots = 12`
- shigoto 138→今 140 `StartSlots = 0`
- shigoto 1308→今 1313 印 `v=1922`
- shigoto 1566→今 1571 書く印 `v=1922`
- shigoto 1700→今 1705 `-N $MaxSlots`
- shigoto 1532 `-MaxSlots`
- shigoto 171・173→今 174・176 の書き置き
- sagyouba 111→今 114 `N = 12`
- sagyouba 5 の書き置き
- 替えなかった `UpMaxMin = 8`（今 143）

sagyouba 98 の 30 秒→0 秒の直しは人数の数ではありません。

**一覧に在るのに、今この中に見つからない所：**
- `nidaime-iki.ps1` 406 行の `$c2.Count -lt 8`
- `push-mine.ps1` の `exit 8`

どちらも w1922-haru の中にファイルが無いので、ここでは確かめられません。

**一覧に無いのに 2 で見つかった所：**
- shigoto 76・81・136 の古い書き置き `1..4`・`n=2`（今の 12 と食い違っている）
- shigoto 141–142・1151 の 8 の書き置き
- sagyouba 99–101 の書き置き
- ireru21.ps1 の 1・3・4・21 行（書き置き）と 51–52 行（12 の字の SHA256）
- 試しの台：basho.ps1 9、hito.ps1 48、tsukuru.sh 21・37、kumi.json、tameshi21-too.ps1 44・85、ほか書き置き

## 4. ireru21.ps1 の MaxSlots
- ireru21.ps1 には `MaxSlots` を決める行も、読む変数もありません。出てくるのは 3 行目の書き置きの 1 回だけです。人数として効くのは、51–52 行の、12 の字の指紋（SHA256）を比べる所だけです。
- 実際に決めているのは `ato/nidaime-shigoto.ps1` 137 行の `[int]$MaxSlots = 12` です。読んでいる所は次のとおりです。
  - `Get-SlotN` の `$n`（1309）と戻り値（1314）。そこから回りの `$N`・`$n0`（1448）
  - 記録の行（1452）
  - 錠の番号 `$i`/`$k`（1523）
  - 働き手への引数 `-MaxSlots`（1532）
  - 上げの決め `$N`（1566・1568）
  - 作業場の数で、`Get-Sagyouba -N $MaxSlots`（1705）から sagyouba.ps1 の `$N` に渡る

## 5. MaxSlots 一つで済むか
済みません。直に書いた所が、動く字の中に 3 行残ります。
- `sagyouba.ps1` 114 の既定 `N = 12`。呼び手が MaxSlots を渡すので今は効きませんが、字として残っています。
- 増やす時は、印 `v=1922` の 2 行（shigoto 1313・1571）も替えないと、古い数から一人ずつ上がるので遅くなります。

ほかに、入れ直す時に要る所があります。
- ireru21.ps1 の指紋 2 行
- 試しの台の 7 か所（basho.ps1 9、hito.ps1 48、tsukuru.sh 21・37、kumi.json、tameshi21-too.ps1 44・85）
- 書き置きの多数の行

## 変えた物と門
- 変えた物：無し。ファイル・commit・push・版の番号は、どれも無しです（読むだけの紙なので、名指しする commit の印もありません）。
- 門：commit も push もしないので、(1)〜(4) は一つも走らせていません。

MARK: OWARI
