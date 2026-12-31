# 紙 1995：紙 1990 の出来ている commit（stable を月に一回進める）を押して、一回空で回す（印：普通）

- 見：nidaime:kekka/1990-stable-tsuki1.md で、枝 `nidaime/w1990-stable-tsuki1` に commit が在り、押しの錠を 600 秒待って取れずに止まったのを見た。
- 本人の頼み（12-31 09:17・声・ニンニク）：月に一回、検査を全部通った一番新しい版へ自動で進める。
- 動：無し（画面と本体は変えないので、版の番号を上げる物は無い）

## する事
1. 自分の枝に `nidaime/w1990-stable-tsuki1` の commit を cherry-pick する。もう main に在れば飛ばす。
2. `push-mine.ps1` を `local-run.ps1` の切り離しで押す（待ちの登録を同じ命令に付ける）。
3. `stable-tsuki1.yml` を `dry=1` で一回起こし、出た先が 918b50dce かそれより新しい通った版で、`stable` が動いていないのを見る。待ちは雲の台帳に載せ、窓の中で待たない。

## 守る事
- `stable` と `check-pass` は動かさない。元の枝は変えない。
- 書き込みの git に `timeout` を付けない。鍵は消さない。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。断られたら出た字を書いて `MARK: TOCHUU`。
- 3 を見た時だけ `MARK: OWARI`。
