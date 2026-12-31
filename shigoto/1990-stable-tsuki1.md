# 紙 1990：安定版の印 stable を、月に一回、検査を通った一番新しい版へ自分で進める（印：普通）

- 見：nidaime:kekka/w1945-ireru23.md で、二代目の今の形を見た。GitHub で、印 `check-pass` が 918b50dce（v1667）、`stable` が c53acc71e（v1516）を指すのを見た。`check.yml` 287〜318 行が、検査を全部通った commit へ `check-pass` を進めている。
- 本人の頼み（12-31 09:17・声・ニンニク）：月に一回、機械の検査を全部通った一番新しい版へ、自動で進める。今回 v1667 へ進める分は、一代目の枠 1247。
- 動：無し（画面と本体は変えないので、版の番号を上げる物は無い）

## 決まった形
- 日：毎月 28 日の朝（日本）。初めは 2027-01-28。
- 進める先：その時の `check-pass`。`stable` と同じか、`stable` より古ければ何もしない。
- 進めた時は、前の commit と版・後の commit と版を `reports/stable.md` に一行足す（戻す時に使う）。

## する事
1. `.github/workflows/stable-tsuki1.yml` を作る：cron と、手で起こす口（`dry=1` で、動かさずに先だけを書く）。印の動かし方は `check.yml` の `check-pass` と同じ `gh api` の形にする。
2. `check-pass` が途中の版を指す時・検査が赤の時・印が読めない時は、動かさずに赤で終わる。
3. 決め書きを直す：CLAUDE.md・`.claude/skills`・`docs/sahou-keii.md` の「本人が版を名指しした時だけ上げる」に、「月に一回の自動（12-31 本人）は別」を足す。窓が自分で上げない決めは残す。
4. `push-mine.ps1` で押し、`dry=1` で一回起こして、出た先が 918b50dce かそれより新しい通った版なのを見る。

## 守る事
- この紙では `stable` を動かさない（枠 1247 が動かす）。`check-pass` と検査は変えない。
- 決め書きを書き換える所で許しに断られたら、別の道で書かず、差の形で置いて `MARK: TOCHUU`。
- 書き込みの git に `timeout` を付けない。鍵は消さない。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。
- 4 を見た時だけ `MARK: OWARI`。
