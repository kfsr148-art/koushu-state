# 紙 1887：二代目で一度も働いていない下請けの型四つと見張り一つを片付ける（印：最後）

- 見：nidaime:kekka/1862-hori-hataraki.md で、二代目の 7 日の記録に、下請けの型 shireitou・hataraki-1・hataraki-2・hataraki-3 が 0 回、見張り naoshi-bag-hook.js が 0 回（登録の道が一代目の家を指す）と出たのを見た。main:state.json で、一代目は 12-30 に hataraki-1・hataraki-3 を使っているのを見た。
- 本人の頼み（12-30 15:09・声・ニンニク少なめ）：働いていない型四つと見張り一つを、今、一回外す。続けて片付ける機械は作らない。
- 動：無し（画面と本体は変えないので、版の番号を上げる物は無い）

## する事
1. 五つが、二代目だけの置き場に在るか、一代目と同じ置き場（koushu-handan の `.claude/`）に在るかを先に見る。一代目が使う物は、共通の置き場から消さない。
2. 二代目だけの物は、消さずに `~/.claude/hazushi-w1887/` へ移す。戻し方を一行で書く。
3. 共通の置き場の物は、二代目でだけ効かなくする手を探す。無ければ外さずに、そう書く。
4. settings.json か hook の登録を変えないと外れない物は変えずに、本人が貼る一行の下書きにする。
5. 外した後に、紙を一枚いつも通り仕上げて、止まらないのを見る。

## 守る事
- 外さない物：secret-gate・rules・uradori・deepdive・kiji-wake・yume・block-wait.js.backup-w1168。
- ファイルは消さない。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。断られたら別の道で通さず、出た字を書いて `MARK: TOCHUU`。
- 返りに、五つの一つずつについて、外した・外せない（訳）を書く。五つとも書けたら `MARK: OWARI`。
