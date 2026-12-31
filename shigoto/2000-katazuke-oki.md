# 紙 2000：月2回の片付けの予定を koushu-state の main に置いて、一回起こす（印：普通）

- 触：koushu-state の .github/workflows/katazuke-oki.yml
- 見：nidaime:kekka/1997-touroku-3.md で、二代目が 11:23 に手の空いたのを見た。橋の枠 1248 足し1（11:19）で、一代目の gh の許しに workflow が無く、予定の置き場に書けずに止まったのを読んだ。`teiki/katazuke.md` はもう nidaime に在り、main の `.github/workflows/katazuke-oki.yml` はまだ無い。
- 元：koushu-handan の main の `w1888-katazuke/README.md`「入れ方」1〜3 と `w1888-katazuke/katazuke-oki.yml`。
- 本人の頼み（12-30・声・ニンニク）：片付けを月2回。1月働いてないものだけ外す。
- 動：無し（画面と本体は変えないので、版の番号を上げる物は無い）

## する事
1. koushu-state の main をもう一度見て、`katazuke-oki.yml` がまだ無いのを確かめる。在れば 3 へ飛ぶ。
2. koushu-state の別の作業場（main から切った物）で、`katazuke-oki.yml` を一字も変えずに `.github/workflows/` に足し、いつもの git の押しで main へ押す。足すのはこの一つだけ。ほかのファイルは触らない。
3. `gh workflow run katazuke-oki.yml -R kfsr148-art/koushu-state -f hi=2026-12-31` で一回だけ起こし、nidaime に `shigoto/katazuke-2026-12-31.md` が出たのを見る。

## 守る事
- 押しや起こしが許しで断られたら、鍵や許しを足さず、別の道でも書かず、出た字を書いて `MARK: TOCHUU`。
- 今の作業場と main の他の物は変えない。書き込みの git に `timeout` を付けない。鍵は消さない。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。
- 3 を見た時だけ `MARK: OWARI`。
