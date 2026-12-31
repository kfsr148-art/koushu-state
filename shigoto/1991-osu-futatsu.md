# 紙 1991：紙 1981・1982 の出来ている commit を main へ押し、1981 の貼る一行を仕上げる（印：普通）

- 見：nidaime:kekka/1981-sumi-ireru.md で、作業場の枝に commit が在り、`index.lock` に当たって押せず、09:31 には錠が消えていたのを見た。nidaime:kekka/1982-kensan-ireru.md で、枝 `nidaime/w1982-kensan-ireru` に commit が在り、`timeout 58` を付けて切れたのを見た。
- 本人の頼み（12-31 08:53・声・ニンニク）：「済んだ」の前に検査を通させる物と、下請けの返事に証拠を付ける物を入れる。
- 動：無し（画面と本体は変えないので、版の番号を上げる物は無い）

## する事
1. 自分の枝に、`nidaime/w1981-sumi-ireru`（名が違えば `git branch --list 'nidaime/w1981*'` で見る）と `nidaime/w1982-kensan-ireru` の commit を cherry-pick する。二つは別の置き場なので、ぶつかったら字を書いて止まる。
2. `push-mine.ps1` を `local-run.ps1` の切り離しで押す（待ちの登録を同じ命令に付ける）。`timeout` は付けない。
3. 紙 1981 の残り 2：押した後の番号で README の 6 に貼る一行を書き、二度目を押し、GitHub から取った一行を写しの家で頭から終わりまで通す。
4. 紙 1982 の `ireru24.ps1` も、GitHub から取った物で写しの家を一回通す。
5. 二つの一行の、入れる字の指紋（前と後）を返りに並べる。同じ台本を触る物が在れば書く（まとめて一回で貼る紙で使う）。

## 守る事
- 本物の `~/.claude`・settings.json・hook・見張りは触らない。元の枝と作業場 wt\5・wt\7 は変えない。
- 書き込みの git には `fetch`・`sparse-checkout` も入る。どれにも `timeout` を付けない。鍵は消さない。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。断られたら別の書き方でやり直さず、出た字を書いて `MARK: TOCHUU`。
- 二つが main に在り、3 と 4 が通ったのを見た時だけ `MARK: OWARI`。
