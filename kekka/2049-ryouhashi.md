# kekka 2049-ryouhashi.md

2027-01-01 03:59 / machine: second

済み

紙 2049 は済みました。週・Fable の棒も、Max 契約の時に出るセッションの棒も、両はしが四角になり、公開の頁は v422 になっています。

途中で v420 からの不具合が見つかり、それも直しました。v420 で一番上の字（予定 刻（N%））が 390px で 16px に縮んだ結果、字の入った箱が画面の右を 5px はみ出し、雲の検査に落ちていました。このため v420 も v421 も公開に出ず、公開の頁は 419 のままでした。紙にない直しですが、する事3の「公開の panel-ver.txt が新しい版になる」には避けられないので入れました。

**変えた所**
1. 棒の角（v421）：`parts/panel/10-head-css.html` の 361・362・367 行で、`.usage .u-bar`（地）・`.usage .u-bar i`（中の色）・`.usage .u-bar.u-wk i:not(:last-child)` の角を全部 0 にしました。青の先は紙 2038 から 0 のままです。三本とも同じ決まりを使うので、セッション・週・Fable の地も中の色も四つの角が 0 になります。
2. 角の試し（`panel-check.js`）：
   - 2294 行の紙 2037 の字面を、角 0 の字面に合わせました。
   - 地の角も 0 であることを見る字面を足しました。
   - 3637〜3644 行の curRad は、青が並ぶ時も並ばない時も `0px,0px,0px,0px` と比べる形にしました。
   - 三本（セッション・週・Fable）が並ぶ形を描き、各棒の地と中の色すべての四つの角を 320px・390px で測る試しを足しました。
3. はみ出しの直し（v422）：同じファイル 570 行で、一番上の字の箱（`#weekJob`）に `justify-self:start` を足し、箱の幅を字の幅にしました。字の場所と大きさは変わりません。
4. 版：v421 と v422 で、五か所（PANEL_VER・verTag・`panel-core.js?_v=`・`panel-core.js` の VER・`panel-ver.txt`）を毎回揃えて上げました。最後は 422 です。

**雲の検査で落ちた数**
- v421：16件落ちました（A 14件・B 2件）。全部、一番上の字の箱が 390px で 395px まで広がった件で、新しく足した角の試しは 320px・390px の全場合で通っています（「三本とも地も中の色も角 0」）。
- v422：0件です（A は ✓200・✗0、B は ✓355・✗0）。印（check-pass）を進める段と deploy も通りました。

**公開**
- `panel-ver.txt` は 422 になりました（前は 419）。
- `panel.html` に `border-radius:0; overflow:hidden;}`・`.weekjob{justify-self:start;}`・`panel v422` が入っているのを見ました。

**押した commit**：push-mine.ps1 が出した hash は、1回目が `53553b5e1`（v421）、2回目が `bb59f1003`（v422）で、今の main の先端は `bb59f1003` です。

**通した門**
- (1) `core.hooksPath` が `.githooks` であることを確かめました。
- (2) `node --check` を panel-check.js と panel-core.js に掛けて通りました。`node tools/split-build.js check panel` は ok でした。台詞には触れていないので `serifu-extract.js --check` は回していません。
- (3) pre-commit は2回とも通りました。v422 では「パネルを変えたが panel-check.js は変わっていない」という知らせが出ましたが、止めではありません。新しい表示ではなく、今ある「視野の幅」の検査がこの件を見ているので、試しは足していません。
- (4) push-mine.ps1 は2回とも、secret-gate・kakari の確かめ・pre-push を通って押し終わりました（終了コード 0）。

stable には触っていません。

確かめ：git grep -n border-radius:0;.overflow:hidden; bb59f1003 -- panel.html
出るはず：border-radius:0; overflow:hidden;
MARK: OWARI
