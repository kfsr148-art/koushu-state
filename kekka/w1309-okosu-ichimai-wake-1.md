# kekka w1309-okosu-ichimai-wake-1.md

2027-01-02 12:14 / machine: second

済み

直しは入れて、押しました（commit `eaba33395`）。ただ、常駐が実際に読んでいる一代目の台の `~/.claude/idle-wake.js` にはまだ入っていないので、この紙は途中で返します。

**この台で入れられなかった訳**
この台（二代目）の `~/.claude/idle-wake.js` は窓の頃の295行の物で、retsuToreru がそもそもありません。列を見る常駐は一代目の台の物です（元の写し `w1306-okoshi-kotoba/ato/idle-wake.js` は `C:/Users/user/.claude` を前提にしています）。そこで、この台の `~/.claude/idle-wake.js` には触らず、控えの idle-wake.js.w1309-mae も作っていません。その代わりに直しを repo に置きました。場所は分け 2 の雲の台本 kumo1309.js が読む所で、一代目の常駐へ入れる時の元になります。

**直した所（`w1309-okosu-ichimai/`）**
- `ato/idle-wake.js`：retsuToreru で、分けた枠（x.wake）だけは `K.wakeAki(x)` の紙を一枚ずつ `K.yareruMiru(st, cache, x, who, 紙の名)` で見ます。一枚でも ok なら「取れる」に数えます。分けていない枠は今のままで、ほかは足していません。
- `mae/idle-wake.js`：直す前の控えです。main の `w1306-okoshi-kotoba/ato/idle-wake.js` を一字も変えずに写しました。
- `tameshi1309-1.js`：写しの列で刻を早回しする試しです。写しの列と一時の家だけを使い、IW_RETSU は使いません。本物の列・gh・ntfy・push・claude -p は叩きません。
- `kekka-1.md`：試しの結果です。

**試しの結果**
列には、やれない紙が一枚まざった分けた枠を2つ（9801・9802）と、分けない枠を1つ（9803）置き、手の空いた台2つで回しました。前と後は同じ数え方です。

| 刻 | 直す前 残り | 直す前 取り逃し | 直した後 残り | 直した後 取り逃し |
|---|---|---|---|---|
| 30分 | 3 | 144 | 0（走っている紙 2） | 0 |
| 1時間 | 3 | 324 | 0 | 0 |
| 2時間 | 3 | 684 | 0 | 0 |

- 前も後も、二重取りは0、やれない紙を取ったのも0で、やれない紙は済みにならずに残りました。
- kakari.js を一代目の写し（kakari-ichidai.js）に替えても同じ数でした。
- 分け 2 の軽い回し `kumo1309.js --kai 1 --karui` は ALL OK (10/10) です。同じ列で、直す前の retsuToreru は [] を返しました。

**版と門**
- 版は上げていません（本体には触っていません）。
- core.hooksPath は `.githooks` でした。
- 変えた .js 3本すべてに node --check を掛け、通りました。
- parts と台詞には触っていないので、split-build と serifu-extract の検査は要りませんでした。
- pre-commit は部品の揃えが ok で通りました。
- push-mine.ps1 では、secret-gate が秘密の字0個、oseru が ok、pre-push の構文検査が NG 0件で、押せました（`2ec4c8078..eaba33395 HEAD -> main`）。
- 途中の mite は2回とも tsuzukeru でした。

**残り1件**
1. 一代目の台で、常駐の `~/.claude/idle-wake.js` に控え（idle-wake.js.w1309-mae）を取ってから、`w1309-okosu-ichimai/ato/idle-wake.js` と同じ直し（retsuToreru の2行）を入れて node --check を通すこと。これは二代目からは手が届かないので、一代目の台が取る分です。本人の手は要りません。

止まり：
- 何：常駐の `~/.claude/idle-wake.js` へ直しを入れる所（二代目の台の物には retsuToreru が無く、直す相手が一代目の台にしか無い）
- 出た字：「grep -n "Toreru\|toreru\|yareru" idle-wake.js」が一行も返さず、終わりの番号は 1（この台の `~/.claude/idle-wake.js` は295行）
- 試した道：打ち直していない ×0
- 次：一代目の台がこの紙を取り、`w1309-okosu-ichimai/ato/idle-wake.js` の retsuToreru の2行を常駐の `~/.claude/idle-wake.js` へ入れる（先に控え idle-wake.js.w1309-mae を取る）
- 足りない：一代目の台の手（本人の手・許し・答えは要らない）

確かめ：git grep -n wakeAki eaba33395 -- w1309-okosu-ichimai/ato/idle-wake.js
出るはず：K.wakeAki(x).some(k => { const v = K.yareruMiru(st, cache, x, who, k)
MARK: TOCHUU
