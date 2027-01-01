# kekka w1272-retsu-botan.md

2027-01-01 13:53 / machine: second

済み

枠 1272 は押せずに止まりました。直しと試しは自分の作業場で commit 済みですが、main には入っていません。push-mine.ps1 の rebase がぶつかったので、決めのとおり別の道は試していません。

## 止まった所
命令：
```
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\wt\2"
```
出た字（終了 8・要の所）：
```
押す前の読み（紙 2018）：origin/main とぶつかるファイル 5 本（知らせるだけ・取り込みは今までどおり・0.7 秒）
  ぶつかり：panel-check.js
  ぶつかり：panel.html
  ぶつかり：parts/panel/20-body.html
  ぶつかり：parts/panel/30-ver.html.part
  ぶつかり：parts/panel/95-js-pullstate-tail.js.part
CONFLICT (content): Merge conflict in panel-check.js
CONFLICT (content): Merge conflict in panel.html
CONFLICT (content): Merge conflict in parts/panel/20-body.html
CONFLICT (content): Merge conflict in parts/panel/30-ver.html.part
CONFLICT (content): Merge conflict in parts/panel/95-js-pullstate-tail.js.part
error: could not apply 9affcd223... 紙 w1272-retsu-botan（枠 1272）：…
取り込みがぶつかった（1）。rebase --abort で元に戻して止めた。commit は枝 nidaime/ww1272-retsu-botan に残っている。押していない
```
- 訳：同じ時に枠 1271（「鳴らし直す」を「箱」に替える紙）が先に main に入りました（84492f6bf・9573c4060・ddf8f6899）。同じパネルの所を直していて、版も同じ v426 を取っています。次に押す時は 1271 の字と繋ぎ直し、版を v427 に上げる必要があります。
- 作業場の今：rebase は戻してあり、枝は nidaime/ww1272-retsu-botan のまま、commit していない物はありません。

## 変えた事（作業場の commit に入っている）
- **パネル（v426・`panel-ver.txt`・`PANEL_VER`・`verTag`・`panel-core.js` の `VER`・`?_v=` を揃えた）**
  - 二段目の四つ目の「指さす」（`#btnPoint`）を外し、同じ場所に「共通の列」（`#btnRetsu`）を置いた。並べ直した並びを端末に控えてあれば、その中の `btnPoint` は `btnRetsu` と読むので、並べ直した場所のまま替わる。
  - 押すと列の仕事が段の高い順に並ぶ。一行に、枠の番号・段の名・今やっている台・待ち（列に入った刻から今までの分）・簡単な説明（紙の一行目）が出る。
  - 一行ごとにニンニクマシマシ・ニンニクマシ・ニンニク・ニンニク少なめの釦があり、押すと `dan <枠> <3|2|0|-1>` を「消す」と同じ道（ntPub）で送る。
  - 箱に入った枠は並びに出ない。`modosu` で列に戻すと並びに出て、段を替えられる。
- **kakari.js に `dan <枠> --tier N` を足した**
  - 紙には無い決めを一つ入れた：最優先の旗は、その枠にまだ済んでいない部がある時だけ立てる。旗の立った枠を段 3 から外すと、旗は次の段 3 の枠へ渡るか、下りる。
  - 訳：今の `ageru` で部の無い枠を 3 にすると、両方の台が止まる（1268 の形）。本人の「他のやつを進めていかないと止まっちゃう」に合わせた。部の無い枠を 3 にしてもその枠は誰も取らずに残り、ほかの仕事は進む。
- **受け手**：`yoshi-btn-recv.js` が `dan` を受けて `kakari.js dan` を起こす。入れる台本は `w1272-retsu-botan/ireru1272.js`。
- **検査**：panel-check の「指さす」を見ていた所を新しい釦に合わせ、検査「紙 w1272 共通の列」を二本（画面で測る物と、ブラウザを使わない物）足した。

## 試し
- **写しの列（`tameshi1272.js`）**：12人同時を二回（取る6人・段を替える6人）と、1268 の形の通しを回した。後の字は RESULT: ALL OK、前の字は FAIL 10。
  - 通し：部の無い 1268 を 3 にして旗が立つと両方の台が止まる。パネルからの `dan 1268 -1` を受け手が受けると旗が下り、台はまた取り始め、最後まで全部済んだ。
  - 箱から戻した枠も並びに出て、段を替えられた。
- **二代目（この台）**：`~/.claude/kakari.js` に dan を入れた（前の字は `kakari.js.w1272-mae`）。本物の列で自分の枠 1272 だけを「ふつう→最後→ふつう」と替え、旗が立たないのを見た（14:07）。ほかの枠には触っていない。

## 門
| 門 | 結果 |
|---|---|
| `core.hooksPath` | `.githooks` |
| `node --check`（変えた .js 全部：panel-core.js・panel-view.js・panel-check.js と w1272 の七本） | 全部通る |
| `split-build.js check panel` | 一字も違わない |
| `serifu-extract.js --check` | 台詞に触っていないので回していない |
| pre-commit | 通った |
| push-mine.ps1 | 上のとおり取り込みでぶつかり、押していない。pre-push までは行っていない |

## 残り
1. 1271 の後の main に繋ぎ直して、v427 で押し直す。
2. 一代目の `~/.claude`（受け手と kakari.js）に dan を入れる。この台からは入れられない。README にある一行（`ireru1272.js`）を一代目で一度流す要がある。紙の「本人の手は0回」はまだ満たしていない。これが入るまでは、公開のパネルで段の釦を押しても受け手が「形が違う」で捨て、列の段は替わらない。
3. 320px と 390px の崩れは手元では見ていない。画面の検査は押した後に雲が回す。
4. 段を替えた数と効くまでの秒は、次の日に数える（数え方は README）。

確かめ：git grep -c "function dan(st, waku, tier)" nidaime/ww1272-retsu-botan -- w1272-retsu-botan/ato/kakari.js
出るはず：nidaime/ww1272-retsu-botan:w1272-retsu-botan/ato/kakari.js:1
MARK: TOCHUU
