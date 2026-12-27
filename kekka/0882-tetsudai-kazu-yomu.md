# kekka 0882-tetsudai-kazu-yomu.md

2026-12-27 14:20 / machine: second

済み

## 0882 手伝いの数がどこで決まるか（読むだけの結果）

台本も設定も書き換えていません。外へ置いた物もありません。

### 1. `nidaime-slot-` を含む台本と、数を決めている行

`nidaime-slot-` を含む台本は二つあります。

- `C:\Users\<使う人>\.claude\nidaime-shigoto.ps1`（1492 行）：手伝いを立てる本体です。
- `C:\Users\<使う人>\.claude\nidaime-reboot.ps1`：再起動の前に、60 分より新しい `nidaime-slot-*.lock` が無いかを見るだけです（35 行）。数は決めていません。
- 他に、古い写しの `nidaime-reboot.ps1.before-w1113g` と、記録の `nidaime-reboot.log` にも字が出てきます。

数は `nidaime-shigoto.ps1` の次の行で決まります。

- **上限（4）**：120 行
  `[int]$MaxSlots = 4,          # w1111: never more than this many workers at once`
- **`nidaime-heiretsu.txt` がまだ無い時の初めの数（2）**：121 行
  `[int]$StartSlots = 2,        # w1111: how many at once when nidaime-heiretsu.txt is not there yet`
- **その回の数を読む所**：897〜901 行の `Get-SlotN`
  - 898 行：`$n = $StartSlots`
  - 899 行：`if (Test-Path -LiteralPath $heiF) { try { if (([IO.File]::ReadAllText($heiF)) -match 'n\s*=\s*([0-9]+)') { $n = [int]$Matches[1] } } catch {} }`
  - 900 行：`return [int][Math]::Max(1, [Math]::Min($MaxSlots, $n))`
  - `nidaime-heiretsu.txt` の `n=` を読み、1 から `$MaxSlots` の間に収めます。
- **次の回の数を上げ下げして書く所**：1012〜1019 行
  - 1013 行：`$N = [Math]::Max(1, $N - 1)`
    → 悪い終わり方（timeout・run-cut・rest・died）があった時、または空きの覚えが閾を下回った時に一つ下げます。
  - 1017 行：`$N = [Math]::Min($MaxSlots, $N + 1); $why = 'up: ...'`
    → 全部の手伝いが働いていても紙が待っていて、空きの覚えが足り、かかった時間の中ほどの値が `UpMaxMin` 以下の時に一つ上げます。
  - 1019 行：`try { [IO.File]::WriteAllText($heiF, ('n=' + $N), $U8) } catch {}`
    → 決めた数を書きます。履歴は `nidaime-heiretsu.tsv` に足されます（1021 行）。
- 151 行：`if ($Slot -gt 0) { $lock = Join-Path $Root ('nidaime-slot-' + $Slot + '.lock') }`
  → 手伝い k の lock の名がここで決まります。

予定表の `ClaudeNidaime` は `-File ...\nidaime-shigoto.ps1` だけで呼んでいて、`-MaxSlots` や `-StartSlots` は渡していません。なので上の既定値がそのまま使われます。

### 2. 今の数

- `nidaime-heiretsu.txt` の中身は **`n=3`** です。次の回は一度に 3 つまで走ります。
- 上限は 4 で、初めの数は 2 です。
- `nidaime-heiretsu.tsv` の最後の行は `2026-12-27T14:20:15	2	3	...	up: papers waited with all 2 busy, ...` で、2 から 3 に上がっています。
- 記録でも 14:20 の回で worker 1・2・3 の三つが立っています。
- 今日の数は 4→3→2→3→2→3 と動いていて、timeout が出ると下がっています。

### 3. 紙を一つ取る（手伝いを一つ立てる）前に数を見ている所

場所は `nidaime-shigoto.ps1` の `Run-Pool` の繰り返しの中です。

- 929 行：`$N = Get-SlotN; $n0 = $N`
  → 回の初めに数を取ります。
- 974 行：`if ($ws.Count -ge $N -and $wait -gt $unclaimed) { $atFull = $true }`
  → 数いっぱいで紙が待っていることを覚えます（次の回に上げる時の条件になります）。
- 975 行：`if ($ws.Count -lt $N -and $wait -gt $unclaimed) {`
  → **走っている数が `$N` より少ない時だけ、次の手伝いを立てます。**
- 977 行：`if ($ws.Count -ge 1 -and $fm -ge 0 -and $fm -lt ($MEM_GATE_MB + $MEM_SLOT_MB * $ws.Count)) {`
  → 二つ目からは、空きの覚えが「閾＋手伝い一つ分 1000 MB（746 行・`nidaime-mem.txt` の `slot=`）×走っている数」に届かなければ待ちます。
- 981 行：`$k = 0; for ($i = 1; $i -le $MaxSlots; $i++) { if (-not $ws.ContainsKey($i) -and (Test-SlotFree $i)) { $k = $i; break } }`
  → 1 から `$MaxSlots` の中で空いている k を探します。`Test-SlotFree` は 902〜911 行で、`nidaime-slot-<k>.lock` が無い、60 分より古い、または中の pid が生きていなければ空きとみなします。
- 984 行以降で、その k を `-Slot $k` として同じ台本を手伝いとして立てます。

### まとめ

決め手は三つです。

- 上限は 120 行の `$MaxSlots = 4` です。
- その回の数は `nidaime-heiretsu.txt`（今は `n=3`）を 899 行で読みます。回の終わりに 1013 行・1017 行で上げ下げし、1019 行で書き直します。
- 手伝いを立てる前には、975 行（数）・977 行（空きの覚え）・981 行（空いた k）の三つを見ています。
