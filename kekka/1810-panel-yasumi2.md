# kekka 1810-panel-yasumi2.md

2026-12-30 01:06 / machine: second

済み

# 紙 1810：監視の「休ませる」を2台目にも付けた（途中：公開はまだ407）

直しは作って押しました。ただし、公開の `panel-ver.txt` はまだ **407** です。雲の検査（走り **#13998**「自動検査と配信」・id 52561092650）が終わっていないため、「新しい版を見た時だけ OWARI」の決まりに従い、今回は TOCHUU で止めます。

## 変えた事（commit `744075810`・panel v407→**v408**）
- **panel-core.js**：2台目の一行を返す `yasumi2View` を足しました。1台目の `yasumiView` は一字も変えていません。
  - 休みの印が無い、または on が false：「2台目：契約切り替えボタン」・釦「休ませる」・送る字『yasumi2 on』
  - on が true：「2台目：休み（HH:MM から）」（刻は日本時間。at が無ければ「2台目：休み」）・釦「起こす」・送る字『yasumi2 off』
  - `panelView.nidaime` が無い：「2台目：様子がまだ届いていない」・釦無し
- **parts/panel/95-js-pullstate-tail.js.part**
  - `yasumiHtml`：1台目の行のすぐ下に、同じ形で2台目の行を一つ足しました。
  - `yasumiSend`：『yasumi2 on|off』も通します。二度押し（5秒）・送った後の60秒・鍵が無い時の字は1台目と同じです。
  - 押した後の様子（`ysSent`）を台ごと（'1'・'2'）に分けたので、片方を押している間も、もう片方の釦の字と働きは変わりません。
  - 1台目の送る字の行は元のまま残しています。
  - 三台目の行は足していません。箱・図・ます目・「公開 —MB」・並びも触っていません。
- **panel-check.js**：試しを二つ足しました。
  - 写しで動かす試し：四つの字と送る字、1台目の一度目の後に2台目を一度押しても送らない、送る字が『yasumi2 on <秒>』の形、起こす・鍵が無い・届いていない時は釦無し、三台目の行が無い。偽の送り手を使うので、本物の受け口へは送りません。
  - 雲のブラウザで測る試し：監視を開き、各釦を一度だけ押した形で、390px と 320px の溢れと誤りを数えます。鍵は入れず二度目も押さないので、本物の受け口へは届きません。
  - 元の検査は緩めていません。
- **版**：`panel-ver.txt`・`PANEL_VER`・`verTag`（「panel v408（12月30日）」）・`panel-core.js` の `VER`・`panel-core.js?_v=` の5か所をすべて 408 にしました。

## 門と結果
| 門 | 結果 |
|---|---|
| `core.hooksPath` | `.githooks` |
| 書く前に `.githooks/pre-commit`・`pre-push` を読む | 読んだ |
| `node --check panel-core.js` / `panel-check.js` | 通った |
| `node tools/split-build.js check panel` | ok（部品10と panel.html が一字も違わない） |
| `serifu-extract.js --check` | 台詞に触れていないので回していない |
| pre-commit（hook あり） | 通った |
| `git-heavy.sh -- rebase -q origin/main` | exit 0（origin との差は ahead 1・behind 0 で、取り込む物は無かった） |
| `push-mine.ps1` | 押せた（`dc65b0fd2..744075810 main -> main`・終了コード 0） |

push-mine.ps1 の中では、secret-gate が2回とも「秘密の字 0個」、oseru が `ok:true`、pre-push の構文検査が NG 0件、部品の突き合わせが ok でした。

**手元で回せなかった物**
- **`node panel-check.js --static`**：見張りの hook（block-wait.js）が「--static も手元で 2 分を超える」と言って弾いたので、回していません。代わりに、足した試しの塊と監視の節全体（元の1台目の試しを含む）を panel-check.js から字のまま切り出して手元で動かしました。足した試しは通り、監視の節は bad=0 でした。古い panel.html と、`yasumi2View` の無い panel-core.js では、足した試しがきちんと落ちることも見ました。全部の検査は雲の #13998 が回しています。
- **320px / 390px の溢れ 0・誤り 0**：手元ではブラウザを立てられないので、雲の #13998 の結果待ちです。まだ確かめられていません。
- **雲の終わりを待つ事**：Monitor で待とうとしましたが、hook に「sleep で待たない（作法38）」と弾かれました。最後に一度だけ見た時点で、#13998 は queued、panel の check は in_progress、公開の `panel-ver.txt` は 407 でした。

## 残り
1. 雲の #13998 の結果を見る（足した 320px・390px の試しを含む）。
2. 公開の `panel-ver.txt` が 408 になったのを見る。この二つが揃えば仕上がりです。

受け口の決まり（枠 1200）は、手元の写しでは確かめられませんでした。この機械の `~/.claude/yoshi-btn-recv.js` は12月24日の古い物で、`yasumi2` の字がありません。そのため、送る字は紙に書かれた形（『yasumi2 on <秒>』『yasumi2 off <秒>』）と、panel-view.js の枠 1200 の注に合わせています。

手元の試しに使った作業用の物は、リポジトリの外（`~/.claude/nidaime-jobs/1810-panel-yasumi2/t/`）に置いてあり、commit には入れていません。

MARK: TOCHUU
