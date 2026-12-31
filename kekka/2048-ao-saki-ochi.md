# kekka 2048-ao-saki-ochi.md

2027-01-01 03:57 / machine: second

済み

panel v421 は公開に出せませんでした。`push-mine.ps1` が取り込みの途中でぶつかって止まり、押せていません。決まりのとおり、そこで手を止めました。ただ同じ直しはもう main に入っています：別の紙 2049 の commit `bb59f1003`（panel v422）です。

**1. 落ちた記録（run 53016244208、`gh run view 53016244208 --log-failed`）**
✗ は A と B の二つの脚を合わせて **16 件**で、中身は 2 種類でした。
- 15 件：`✗ 視野の幅が言った幅と合わない（言った 390・innerWidth 395・右端の要素 span#weekJob.weekjob@395/w272 ／ div#main@390/w390 ／ div#gateAsk.gateask@390/w390）`
  - 出た所は「② 六つの状態」「横 844x390 の次」「⑤の七」「⑤の八」「⑤の二十二」「枠 1212」などです。A に 13 件、B に 2 件でした。
- 1 件：`✗ 390px：「記録待ち」が折れるか溢れる：{"top":"記録待ち","sub":"02:42",…,"right":362,"vw":390,"docOver":true}`
  - これも頁が 395px に広がったために出たもので、元は上と同じです。
- 紙 2038 で足した試し（青の角、「予定 刻（N%）」の字）は、どれも ✓ でした。

**2. 訳と直し方（悪いのは画面の側でした。検査は変えていません）**
- 一番上の字を真ん中へ寄せる `wjCenter` は、`#weekJob` の箱を左の欄の幅（272px）のまま横へずらします。
- v420 で「終了」を削って 390px の字が 16px になり、字が短くなりました。その分ずらす量が増え、箱の空いた右の端が画面の外へ出て、視野が 395px に広がりました。
- `parts/panel/10-head-css.html` に `.weekjob{justify-self:start; max-width:100%;}` を足し、箱を字の幅だけにしました。版は 421 にしました（`panel-ver.txt`・`panel-core.js` の VER・verTag・`?_v=`・PANEL_VER）。
- 手元の Edge で写しを開き、本物の送り先は偽に差し替えて測りました。
  - 前の v420 の 390px：箱が 70〜342px、字が 70〜240px でした。
  - 直した後の 390px：箱も字も 70〜240px で、innerWidth 390・scrollWidth 390 でした。
  - 直した後の 320px：箱も字も 57〜183px で、innerWidth 320 でした。

**3. 押した所で止まった事**
- 打った命令：`powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\wt\1"`（`timeout 50` を付けて打ちました。`timeout 58` は見張りに弾かれたので、言われたとおり下げて打ち直しました）
- 出た字（要点）：`ぶつかり：panel-core.js／panel-ver.txt／panel.html／parts/panel/30-ver.html.part`、`CONFLICT (content): Merge conflict in panel-core.js`（ほかの三つも同じ）、`error: could not apply … panel v421 紙 2048…`。押されていません。
- その後、ぶつかりを片付けようとして `bash ~/.claude/git-heavy.sh -- rebase --abort` を一度打ちました。答えは `fatal: no rebase in progress` で、何も変わっていません。この手元でない所で打たれたようで、それ以上は試していません。
- **今の作業場**：wt/1 は取り込みの途中のまま（onto `bb59f1003`）で、ぶつかった四つが UU のままです。私の commit は枝 `nidaime/w2048-ao-saki-ochi` に残っていますが、main と同じ直しなので押さなくてよい物です。この作業場を片付けるか、そのまま捨てるかは決めてもらう事になります。

**4. 公開の様子**
- 公開の頁の `panel-ver.txt` は、見た時は `419` のままでした。
- main の v422 を回す「自動検査と配信」は run 53022518441 で、見た時は走り中でした。その一つ前の run 53021812575（v421 紙 2049）も走り中でした。
- 公開が v422 になったかは、まだ見ていません。

**通した門と結果**
- `core.hooksPath` は `.githooks`：合格
- `node --check` を panel-core.js と panel-check.js に：通る
- `node tools/split-build.js check panel`：ok
- 台詞には触っていないので、serifu-extract は回していません
- commit の pre-commit：通りました。作法43 の知らせ（panel-check.js が変わっていない）が出ましたが、新しい表示ではないので試しは足していません
- push-mine.ps1：取り込みでぶつかって止まり、押せていません

確かめ：git grep -n justify-self:start origin/main -- parts/panel/10-head-css.html
出るはず：紙 2049（v422）
MARK: TOCHUU
