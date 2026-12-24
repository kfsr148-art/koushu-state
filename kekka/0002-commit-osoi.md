# 0002 koushu-handan の commit が遅い元 — 結果

- 始めた刻：2026-12-24 09:20
- 終えた刻：2026-12-24 09:41
- 測った所：二代目（VAIO SVJ・i5-3337U・メモリ 4GB・HDD・Windows 10）。一代目では測っていない。
- 本物の置き場（~/Desktop/mahjong/koushu-handan）には読む・status・diff だけをした。commit は写しの中だけ。設定は変えていない。

## 1 置き場の大きさ（本物の写し・main）

- 追っているファイル：65,842（作業の場のファイル 65,844）
- 多い置き場：voice 40,615・reports 24,244（次は "reports…"（名に引用符の付く物）220・scratchpad 167・tools 136）
- .git：約 4,008 MB（パック 1 つ・3.90 GiB・ばらの物 0）
- 索引（.git/index）：6,412 KB・版 2
- 二代目の手元では `core.hooksPath` が空＝ .githooks の門は手元の commit で走っていない。

## 2 commit の時に走る物（.githooks/pre-commit の順）

1. `git diff --cached --name-only -- 'voice/*.m4a' …` で声の m4a が入っていないかを見る（VOICE_COMMIT_OK=1 の時は飛ばす）。
2. `parts/` の下の 2 つ（koushu-handan・panel）ごとに：node で parts.json を読む → 本体だけか部品だけが入っていれば `split-build.js absorb / build` → `split-build.js check`（部品を繋いだ物と本体が一字も違わないか）。
3. もう一度 `git diff --cached --name-only`。panel.html と panel-ver.txt、koushu-handan.html と ver.txt の組を見る。
4. 版の字の食い違いを node で見る（入っている時だけ・`git show :koushu-handan.html` で 12.9 MB の本体を読む）。
5. panel を変えて panel-check.js を変えていない時は一行言うだけ。

重そうな物：門そのものは軽い。split-build check は 2 つで 0.44 秒（koushu-handan 0.30・panel 0.14）、node の起動は 1 回 0.22 秒。門を一人で回すと 5.91 秒で、残りは sh の起動と `git diff --cached` を数回（65,842 件の索引を毎回読む）の分と見込む（一つずつは測っていない）。

## 3 本物で測った刻

| 指令 | 1 回目（冷えた時） | 2 回目（温まった時） |
|---|---|---|
| git status --porcelain | 7.01 秒 | 0.41 秒 |
| git diff --cached --name-only | 0.17 秒 | 0.14 秒 |

「冷えた」は、その日に初めて回したという意味だけ。ディスクのキャッシュを空けてはいない。

## 4 写しでの commit（~/sokutei/koushu-handan-0002 ・消していない）

- `git clone --local`：816 秒（約 13.6 分）。写しの origin は外した（押せない形）。始める前の空きメモリは 580 MB。
- 写しの status：1 回目 12.14 秒・2 回目 0.35 秒
- 小さなファイル一つの commit（`gc.auto=0` で自動の gc は止めて測った）：

| 形 | 刻 |
|---|---|
| 門あり・1 回目（写した直後・冷えた時） | **49.67 秒** |
| 門なし（--no-verify・写しの中だけ） | 0.85 秒 |
| 門あり・2 回目（温まった時） | 5.50 秒 |
| 門だけを sh で回す | 5.91 秒 |

- 測る台本の失敗：門なしの 1 回目は、足すファイルが出来ておらず（Set-Content が黙って落ちた見込み）commit されなかった（6.22 秒・exit 1）。書き方を替えて測り直したのが上の 0.85 秒。
- 写しの中で `git update-index --index-version 2` を一度回した（もう 2 だったので変わっていない）。
- `git update-index --test-untracked-cache`：この HDD では OK（mtime が効く）。

## 遅い元の見立て

- **二代目では 20 分は出なかった。** 一番遅くて 49.7 秒（冷えた時の門ありの commit）。
- 測って分かった事：冷えた時は、65,842 件を HDD で調べる分（status 7〜12 秒）と、門の中で索引を何度も読む分が重なる。温まると 5.5 秒まで縮む。門なしは 1 秒もかからない。
- 一代目の 20 分の元は、**見込み**で二つ：
  1. **commit の後に動く `git gc --auto`**：ばらの物が約 6,700 を超えるか、パックが 50 を超えると走り、3.9 GiB のパックを HDD の上で作り直せば十分 20 分になり得る。声の bot の commit を取り込むたびに物が増える。二代目の写しではばらの物 0・パック 1 なので、ここでは確かめていない。一代目の `git count-objects -v` と `.git/gc.log` の有る無しを見れば分かる。
  2. **冷えた HDD と Defender の見張り**：一代目でも、その日に初めての status・commit が数十秒以上かかり、ほかの重い仕事（メモリ不足でページの出し入れ）と重なって延びた。MsMpEng は二代目でも 327 MB を使っていた。延びた長さは測っていない。

## 直し方（効きそうな順・三つまで・どれもまだしていない）

1. **fsmonitor と untracked cache**（一代目の koushu-handan だけに）
   - する：`git config core.fsmonitor true` と `git config core.untrackedCache true`
   - 効く訳：公式の文書では、組み込みの fsmonitor は Windows と macOS で使え、変わったファイルを daemon が教えるので、Git は全部のファイルを lstat() しなくて済む。untracked cache と組むと、新しいファイルを探すための作業の場の見回りも省ける。
   - 困る事：daemon が一本常に走る（メモリ 8GB の一代目では少し重くなる）。網の向こうのドライブでは既定で動かない。untracked cache は mtime が効くのが前提（二代目の HDD では test が OK・一代目では見ていない）。
   - 戻す：`git config --unset core.fsmonitor`、`git config --unset core.untrackedCache`、`git fsmonitor--daemon stop`
2. **feature.manyFiles**（索引を軽くする）
   - する：`git config feature.manyFiles true`（index.version=4、index.skipHash=true、core.untrackedCache=true の既定がまとめて付く）
   - 効く訳：版 4 は道の名を縮め、大きな置き場で索引を 30〜50% 小さくして読み込みを速める（公式）。skipHash は索引を書く時の後ろのハッシュを省き、add・commit・status を速める（公式）。今の 6.4 MB の索引を、門の中でも何度も読み書きしている。
   - 困る事：skipHash の索引は、2.13.0 より古い Git が読めず、2.40.0 より古い Git の `git fsck` が壊れていると言う。index.version は新しく作る索引にしか効かないので、今の索引は `git update-index --index-version 4` で替える。
   - 戻す：`git config --unset feature.manyFiles` の後、`git update-index --index-version 2`
3. **gc --auto を、commit の時から外す**（見込み 1 が当たっていた時だけ）
   - 先に見る：一代目で `git count-objects -v`（count が約 6,700 に近いか・packs が 50 に近いか）と `.git/gc.log`。
   - する：`git config gc.auto 0` で commit の後の自動 gc を止め、人のいない時に `git gc`（または `git maintenance run`）を回す。
   - 困る事：公式の文書では gc.auto=0 は autoPackLimit などほかの判断も全部止めるので、片付けを別の時に回し忘れると、ばらの物とパックが溜まり続けて遅くなる。
   - 戻す：`git config --unset gc.auto`

## 出来なかった事

- 一代目そのものでは測っていない（二代目の紙なので）。20 分の元は確かめておらず、見込みのまま。
- 冷えた時は「その日に初めて」というだけで、キャッシュを空けてはいない。
- 門の 5.9 秒の内訳（sh の起動・git diff を 1 回ずつ）は、一つずつ測っていない。
