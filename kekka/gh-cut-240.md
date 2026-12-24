# gh-cut-240 結果（二代目）

書いた刻：2026-12-25 05:08

## した事

- `~/.claude/nidaime-shigoto.ps1` の gh の一つずつの切りを 120 秒から 240 秒にした。
  - 84 行目：`[int]$GhSec = 120` → `240`
  - 43 行目：頭の注釈の `-GhSec 120 s` → `240 s`
  - ほかは変えていない（差は 2 行だけ）。回全体の切り（23 分）は変えていない。
- 写し：`~/.claude/nidaime-shigoto.ps1.before-gh240`
- 構文：通った（`[scriptblock]::Create`）。中身は ASCII だけ・BOM 無しのまま。
- 置く前に ClaudeNidaime が Ready で、`nidaime-shigoto.lock` が無いのを見た。
- 置いた刻：2026-12-25 05:06:19
- 同じ台本を枝 nidaime の根の `nidaime-shigoto.ps1` に上げた。

## SHA256

| 物 | SHA256 |
|---|---|
| 前（写し） | `208A4CC6D3D2BBAD192D3C7306502961A83A7B349E2BF7B79BEE27AF1C830121` |
| 置いた物（手元） | `4F432A62B8A58C15C42D2508B0E0117189C749E8B356DB89FB2EF3091DE340F1` |
| 枝 nidaime の根（上げた後に下ろして測った） | `4F432A62B8A58C15C42D2508B0E0117189C749E8B356DB89FB2EF3091DE340F1` |

## 戻し方

Ready で錠が無いのを見てから：

```
Copy-Item -Force "$env:USERPROFILE\.claude\nidaime-shigoto.ps1.before-gh240" "$env:USERPROFILE\.claude\nidaime-shigoto.ps1"
```

## 気づいた事（直していない）

- `$TailSec = 240` は「kekka の sha と put が、それぞれ 120 秒で切られる」前提の数（93 行目の注釈）。gh の切りが 240 秒になったので、二つとも一番長く掛かると 480 秒になり、残しの 240 秒を越える。その時は載せの途中で 23 分の切りに当たる事がある（台本の作りでは、名は `nidaime-done.txt` に残り、次の回が取り直して載せる）。
- `$MinLeftSec = 480`（残りがこれ未満なら紙を取らない）も、同じ 120 秒の前提で決めた数と見る。
- どちらも頼まれた事の外なので、変えていない。
