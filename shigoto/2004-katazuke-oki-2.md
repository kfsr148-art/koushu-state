# 紙 2004：月2回の片付けの予定を koushu-state の main に置いて、一回起こす（紙 2000 の続き・本人の許しあり・印：普通）

- 触：koushu-state の .github/workflows/katazuke-oki.yml
- 見：main:state.json で、一代目がこの置き場に触る枠を動かしていないのを見た。nidaime:kekka/2000-katazuke-oki.md で、二代目の gh の許しに workflow が在る事と、koushu-state の main へ押すのは器の決めの外なので止めた事を読んだ。
- 検査の事：この返りは 11:42 の物で、送る前の検査の「60分まで」を越えている（173分前・検査は「置かない」と出した）。字は変えず、古いまま書いた。本人が 14:36 に声で、この紙一枚だけ、検査を通さずに一回送る事を許した（「送って。」「ニンニクで。」）。
- 本人の頼み（12-30・声・ニンニク）：片付けを月2回。1月働いてないものだけ外す。
- 本人の許し（12-31 14:35・声）：「二代目に今回だけ、いつもと違う置き場へ、その予定のファイル一つを置かせていい？」と聞いて、「置いていいよ。」「ニンニクで。」。許しは、下のファイル一つを、この紙で一回、koushu-state の main へ押す事だけ。ほかの押しには使わない。
- 動：無し（画面と本体は変えないので、版の番号を上げる物は無い）

## する事
1. koushu-state の main に `.github/workflows/katazuke-oki.yml` がまだ無いのを見る。在れば 3 へ飛ぶ。
2. 今の作業場とは別の、main から切った作業場で、koushu-handan の main の `w1888-katazuke/katazuke-oki.yml`（blob `86dbf126b`）を一字も変えずに足し、commit して main へ押す。押す前に、差がこの一つだけなのを見る。
3. `gh workflow run katazuke-oki.yml -R kfsr148-art/koushu-state -f hi=2026-12-31` で一回だけ起こし、枝 nidaime に `shigoto/katazuke-2026-12-31.md` が出たのを見る。

## 守る事
- 見張りや許しに断られたら、鍵や許しを足さず、別の道でも置かず、出た字を書いて `MARK: TOCHUU`。
- main のほかの物は変えない。書き込みの git に `timeout` を付けない。鍵は消さない。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。
- 3 を見た時だけ `MARK: OWARI`。
