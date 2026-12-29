# kekka 1782-machi-kazoekata.md

2026-12-29 17:44 / machine: second

済み

# 1782 二代目に取れない紙を「待ち」に数えないようにした：済み

再起動をする台本 `~/.claude/nidaime-jibun-saiki.ps1` で、「待ち」の数え方だけを直しました。二代目が今取れる紙が 1 枚以上ある時だけ「仕事が残っている」と数えます。空打ちは四つとも狙い通りで、本物の再起動はさせていません。ただし予定で回った一回りの行そのものは写せていません（下の 3 に書きます）。

## 1. 17:24 ごろの再起動の訳（ログの 17:15〜17:40 の行）
```
2026-12-29 17:25:01	saiki	matsu 6, still 30 min
2026-12-29 17:26:01	sumi	restarted once for this stop, still 31 min
2026-12-29 17:32:55	shigoto-nashi	no work, still 38 min
2026-12-29 17:35:02	sumi	restarted once for this stop, still 40 min
2026-12-29 17:36:01	ugoite-iru	moved 0 min ago, matsu 6
```
17:15〜17:24 の行はありません（数えた答えが変わった時だけ書く作りのためです）。再起動は 17:25:01 の `saiki matsu 6, still 30 min` です。「待ち 6」だけで仕事が残っていると数え、30 分止まったとして再起動しています。

待っていた 6 枚と列の様子を見ました：
- w1114・w1138・w1156：一代目だけ
- w1177：最後の段で一代目の分
- w1178：最後の段で、ほかの仕事（1052 ほか）が残っている
- w1179：済み

6 枚とも二代目には取れません。訳は待ちの数え方なので、直しに進みました。

## 2. 写し
`~/.claude/nidaime-jibun-saiki.ps1.backup-w1782` を作り、元と同じ中身なのを確かめました。

## 3. 変えた行の前と後
- **前：**
  `if ($null -ne $ij.matsu -and [int]$ij.matsu -gt 0) { $work += ('matsu ' + [int]$ij.matsu) }`
- **後：**
  - 上の行は matsu の数を `$matsuN` に取るだけにしました（前に `$matsuN = 0` を足しました）。
  - その下に一塊を足しました。待ちの紙の名は `nidaime-list-shigoto.txt` の `*.md` のうち `nidaime-list-kekka.txt` に無い物で、matsu を数えたのと同じ一覧です。この名を node に渡し、node が `kakari.js` の置き場から `narabi/narabi.json` を読むだけで調べます（書きません）。
  - 取れない紙は、その枠が次のどれかの物です：
    - 済み
    - 手待ち
    - 一代目だけ
    - 一代目が取りかけ
    - 最後の段で、ほかの仕事が残っている、またはもう一方の台の分
  - これは `kakari.js` の toru・toru-na と同じ決まりです。列に無い枠の紙と、頭が w でない紙は取れる紙に数えます。
  - 取れる紙が 1 枚以上なら `matsu N (toreru k of n)` を仕事に数え、0 枚なら数えません。
  - 一覧か列が読めない時は `matsu N (narabi yomenai)` として、今まで通り仕事に数えます。
- **「仕事なし」の行：** 前は `'no work, still ' + $still + ' min'` でした。後は列を見た時だけ `no work (matsu 6, toreru 0 of 6), still …` のように数を足します。
- 頭の注釈に一行足しました。
- 手に取った紙の数え方・30 分・`/g`・待ちの 60 秒は変えていません。ほかの台本・予定・設定・hooks・narabi.json も変えていません。

## 4. 確かめ
- 構文の誤り：0（PowerShell の Parser で読みました）
- BOM 無し・改行 LF のままで、前と同じです。ASCII だけです。
- 仮の Root で空打ち（-Karauchi・31 分止まり）：
  1. 取れない紙だけ 6 枚 → `shigoto-nashi no work (matsu 6, toreru 0 of 6), still 31 min`（出ない）
  2. 取れる紙 1 枚 → `karauchi-saiki matsu 1 (toreru 1 of 1), … would run shutdown.exe /g /t 60`（出る）
  3. 紙の途中 → `karauchi-saiki paper in hand 1, … would run shutdown.exe /g /t 60`（出る）
  4. 列が読めずに待ち 1 → `karauchi-saiki matsu 1 (narabi yomenai), … would run shutdown.exe /g /t 60`（出る）
- 本物の台本を本物の Root と今の列で -Karauchi で一度回した行です（再起動はしません）：
  `2026-12-29 17:48:04	ugoite-iru	moved 0 min ago, matsu 7 (toreru 1 of 7), paper in hand 1`
  取れる 1 枚はこの紙 1782 です（頭が w でないため）。
- **写せていない物：** 予定（ClaudeNidaimeJibunSaiki）の一回りは 17:48 台に結果 0 で回りました。ただ、種類が `ugoite-iru` のまま変わらないのでログには行を書かない作りで、その行は写せませんでした。代わりに上の -Karauchi の行を写しています。

## 門
- 直したのは koushu-handan の外の `~/.claude` の台本だけなので、commit・push・版の上げはありません。commit の hash と版もありません。
- そのため hooksPath・split-build・serifu-extract・push-mine.ps1 は回していません。
- 中身を変えた .js はありません。node のコードは台本の中の一行の文字です。

MARK: OWARI
