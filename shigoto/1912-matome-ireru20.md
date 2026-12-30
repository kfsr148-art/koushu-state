# 紙 1912：二代目に入れる直しを一つにまとめ、写しの家で試す（ireru20・印：優先）

- 見：nidaime:kekka/1909-tomari-kakidashi.md で止まりの直しが OWARI、nidaime:kekka/1906-sagyouba-michi.md で作業場の差分と指紋が出来ているのを見た。どれも同じ `nidaime-shigoto.ps1` を変えるので、別々に当てると指紋が合わず入らない。
- 本人の頼み（12-30 18:20・18:56・声・ニンニクマシ）：作業場を分ける件と、止まりの直し（案 362）。貼るのは一回で済ませる。
- 動：無し（画面と本体は変えないので、版の番号を上げる物は無い）

## まとめる物（この順に重ねる）
1. `w1874-haru/ireru19.ps1` の中身（1855・1863）
2. `w1906-michi/sabun/` の三つ（作業場・push-mine・sagyouba）
3. `w1909-tomari/sabun/nidaime-shigoto.ps1.diff`
4. `w1896-omosa/shitagaki.md` の二（二代目の見張りの重さを `iki/omosa.json` に置く所）
- 三つが同じ所を変えてぶつかる時は、両方の働きが残る形に手で合わせ、合わせた行を並べて書く。
- `push-mine.ps1` の fetch の直しは紙 1911 が作っている。main に在れば入れ、まだなら差し替える所を一つに絞って、そこを README に書く。

## する事
1. 重ねた後のファイルと指紋を `w1912-haru/` に置く。
2. `ireru20.ps1` を `ireru19.ps1` と同じ作りで書く：今の指紋を見る→写しを取る→紙が走っていないのを待つ→当てる→指紋を見る→駄目なら全部戻す。
3. 写しの家で、入る・戻る・指紋が違う時は触らない、の三つと、入れた後に写しの紙が一枚仕上がるまでを試す。
4. 数と戻し方を README に書いて押す。

## 守る事
- 本人に渡す一行はこの紙では作らない（紙 1911 の数が出てから作る）。
- 本物の `~/.claude`・settings.json・hook・見張り・`push-mine.ps1` は触らない。
- git の命令の頭に `timeout` を付けない。鍵は消さない。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。門に断られたら出た字を書いて `MARK: TOCHUU`。
- する事の四つが済み、main に在るのを見た時だけ `MARK: OWARI`。
