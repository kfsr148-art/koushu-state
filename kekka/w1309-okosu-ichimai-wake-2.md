# kekka w1309-okosu-ichimai-wake-2.md

2027-01-02 12:18 / machine: second

済み

この紙は最後まで済みました。新しく直した所は無く、commit も push もしていません。

**手順1・2：もう origin/main に入っていた**
- 前の走り（commit `2ec4c8078`）が、次の物を作って押してありました。`origin/main` に入っているのも確かめました。
  - `w1309-okosu-ichimai/kumo1309.js`（手伝い役の `kumo1309/worker1309.js` と `kumo1309/retsu.js` も）
  - `scratchpad/jobs/w1309-B.js`（中身は `require('../../w1309-okosu-ichimai/kumo1309.js');` の一行だけ）
- 台本の中身は紙のとおりです。写しの列（偽の倉）の上で、12人が同時に二回、分ける・retsuToreru で取れると見る・取る・済みにするを回し、ALL OK か NG を書きます。
  - 分けた枠 9701 の1枚目に、やれない紙（この機械に無い道 `~/.claude/nai-w1309/`）を混ぜてある。
  - 見る物：二重取り 0・やれる紙が全部済む・やれない紙は取られず残る・取れるのに名指されない回 0。
- 前の走りでは、分け1 が直した idle-wake.js（`ato/idle-wake.js`）を置くまで雲に回せませんでした。今はそれが `eaba33395` で入ったので、回せます。

**手元の軽い回し（`--karui`：2人・約20秒）**
- 直した `ato/idle-wake.js` と `~/.claude/kakari.js`（`--kai 1`）：ALL OK 10/10。二重取り 0、名指されない回 0。やれない紙は残りました。
- 雲と同じく `w1306-okoshi-kotoba/kakari-ichidai.js` を使った場合（`--kai 2`）：ALL OK 10/10。
- 同じ列で、直す前の `mae/idle-wake.js` は retsuToreru が 9701 を名指さず `[]` でした。直した方は `[9701]` でした。

**手順3：回し方の一行（窓が押す）**
- `gh workflow run job.yml -f only=w1309-B.js -f mark=w1309-kumo12`
- 結果は cloud-out の枝の `reports/cloud-w1309-B-*.md` に返ります。
- 紙の書いた `only=w1309-B` のままでは、どの台本にも当たらず何も走りません。job.yml は台本の名を `.js` 付きの名（`b="$(basename "$f")"`）と突き合わせるからです。`.js` を付けてください。
- 雲を起こすのは窓の手番なので、ここでは起こしていません。

**門**
- `core.hooksPath` は `.githooks` で合っていました。
- `node --check w1309-okosu-ichimai/kumo1309.js` は通りました。
- ほかの門（split-build・serifu・commit・push-mine.ps1）は、直した物が無いので使っていません。
- 読むために `w1309-okosu-ichimai` と `w1306-okoshi-kotoba` を sparse-checkout に足しました。作業場は綺麗なままです。
- 版は上げていません。

残り0件

確かめ：git ls-tree --name-only origin/main w1309-okosu-ichimai/kumo1309.js
出るはず：w1309-okosu-ichimai/kumo1309.js
MARK: OWARI
