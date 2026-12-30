# kekka 1914-pc-static-omosa.md

2026-12-30 20:00 / machine: second

済み

# 紙 1914 の答え：`panel-check.js --static` の重さの見積もり（読むだけ）

読んだのは origin/main の 9ce674a27 です。手元の main も同じ commit で、`panel-check.js` に差はありません。走らせず、変えず、commit も押しもしていません。時間は作りの数から出した**見積もり**で、測った値ではありません。

**結論**：重い当たりは、皿（作り値の置き場）を立てずに本物の `~/.claude` を読む約 380 回の `panelView` と、⑤の二十五の 9600 組と、⑤の十六の 1728 組の三つです。三つを足しても、空いた時の見積もりは数分です。20 分を超える事が在るのは、機械が混んで何倍にも遅くなった時だと見ます（枠 918 の注に、単独 9 秒の検査が混むと 60 秒を超えた、と在るのが元です）。

## 1. `--static` の時に通る道（ファイルと行）
- **40**：`STATIC` の旗。**485**：`BROWSER = STATIC ? null : findBrowser()` なので、ブラウザは探しません。
- **41〜44**：`PART` と `inPart` の決め。ただし `--static` の分かれ（2902〜2904）は `inPart` を見ずに `staticParts(); part17();` を両方回します。`PC_PART` を付けても手元の static は割れません。
- **48**：`panel.html` を読む（1 回目）。**51**：`require(panel-core.js)`。
- **837〜871**：作り値（MIX・U_*・ST）を組むだけです。
- top で走る物（`staticParts` の前）：
  - **875〜885**：① 構文（script の塊ごとに `new vm.Script`）。
  - **892**：`scope-pick-test.js` を子の node で起こす（timeout 60 秒）。
  - **898**：`orders-count-test.js` を子で起こす（timeout 60 秒）。孫の `orders-count.js` を 4 本起こし、置き場を 1 個作ります。
  - **903**：`state-decide-test.js` を子で起こす（timeout 180 秒・注に「単独なら9秒」）。中は `decide` の総当たり（|EV|×3×2×4×4×2 組・同じ中で回すだけ）と、孫の `state-decide.js` 約 12 本です。孫ごとに置き場を 1 個作り、消しません。
- **909〜2898**：`staticParts()`。`w1094Checks`・`w1135Checks`・`w1150Checks`・`w1214Checks`（72〜476 で定義）は 2558〜2564 から呼ばれます。
- **3813〜**：`part17()`。2900〜2911 の分かれで exit するので、2911 から後（ブラウザの部分）は通りません。

## 2・3. 見出しごとの表（組の数は配列の長さの積）
| 見出し（行） | 総当たりの組 | 一組でする事 | 組の数×重さの当たり |
|---|---|---|---|
| ⑤の十六 本体（1775） | stats 8 × det 3 × URAS 3 × owed 4 × kum 2 × newest 3 ＝ **1728** | `panelView` 1 回・`new Function` 1 回（`mk` が 14 の関数の字を毎組つなぎ直して作り直す）・`require(panel-core)` 2 回（取り置き済み） | **1728 回の作り直し**＋皿の中の `panelView` 1728 回。皿は `SHADOW_HOME` だけ（1771）で、`KS_HOME` は立てていない。そのため `loopDetail` が毎組、本物の `koushu-state/senko/advice-sample.md`（約 63KB）を読む |
| ⑤の十六 猫と字（1805） | 7×2×2×2×2×2×2×3 ＝ 1344 | panel-core の関数だけ（ファイルを触らない） | 軽い |
| ⑤の十六 する事の字（1847） | 7×2^8 ＝ 1792 | panel-core の関数だけ | 軽い |
| ⑤の十六 後ろ（1920〜1929） | 10 回 | `panelView`。1918 で皿を戻した**後**なので本物の `~/.claude` | 一回が重い |
| ⑤の二十一（2463） | 9 × URAS 3 × ow 3 × k 2 × rw 2 ＝ **324**（＋2469 で 3） | `panelView` 1 回。**皿無し**で本物の `~/.claude` と `koushu-state` | **一回が重い×324** |
| ⑤の二十五の四（2714） | CARDS 4 × NTFYS 5 × READS 5 × STATS 8 × URAS 2 × ow 3 × k 2 ＝ **9600** | `panelView` 1 回・`pf` 1 回。`pf` の `new Function` は 2700 で**外に一度だけ**作る | 9600 回。皿は空の 1 個（2711・`SHADOW_HOME` と `KS_HOME` の両方）で、毎組は作り直さない |
| ⑤の二十四・十七・十八・十九・二十七・二十八（1958〜2864） | 組は数個〜25（`run` 7・`paint` 25・CASES 5 など） | `panelView` を**皿無し**で計約 50 回。⑤の二十四は `run` ごとに `new Function`（7 回） | 一回が重い×約 50 |
| ⑰ part17（4317 ほか） | 6×3×4×2×2 ＝ 288（`yw` は外で一度だけ作る） | panel-core の関数だけ。`panelView` 22 回は、それぞれの節で皿を立てた中 | 軽い〜中 |
| ほかの見出し（912〜1753・2731〜2898 など） | 組なし | 字面の検査（`indexOf`）・`new Function` を一度ずつ | 軽い |

`panelView` は static の道の中で合わせて約 **11,750 回**呼ばれます。皿の中が約 11,370 回、皿の外が約 380 回です。`new Function` は合わせて約 **1,800 回**で、そのうち 1728 回が ⑤の十六です。

## 4. ファイル・置き場・子の数（字面の数、static の道だけ）
| 種類 | static の道の数 | 主な内訳 |
|---|---|---|
| `readFileSync` | 44 か所 | w10xx/w12xx 関数 8・⑤の十六 7・⑤の二十一 8・⑰ 8・⑤の二十五 3 など |
| `mkdtempSync` | 26 か所（作られるのも約 26 個） | ⑰ 8・⑤の十九 4・⑤の二十一 3・w 関数 3・枠 1156 2・ほかの見出しに 1 ずつ。子の中にも state-decide-test 約 12（消さない）と orders-count-test 1 |
| `rmSync` | 25 か所 | 置き場より 1 つ少なく、w 関数の 134 行の置き場に対の消しが見当たらない |
| 子の node | top の `spawnSync` 3 本 | 孫が約 16 本（orders-count 4・state-decide 約 12） |

同じファイルの読み直し：
- `panel.html`：9 回（48・1814・1821・1857・1864・4007・4010・4014・4023）。
- `panel-view.js` の字：6 回（1187・1864・2529×2・2567・2676）。
- `panel-view.js` の取り置きを消して読み直し：3 回（324・2281・2842）。

`--static` で通らないので外した数：
- `mkdtempSync` 1（2911）と `rmSync` 1。
- `execFileSync` 2（497 の較正・825 の cdp-run）と 38 行の import 1。
- `panelView` 1（3799）。

## 5. `panelView` 一回が読む物（panel-view.js 646〜665）
**皿の中（空）でも、毎回この所を開こうとします。** どれも無いので投げて、拾われます。
- 皿の中の物：`saiki-mark.js`（読み込みの失敗・2 回）、`human-op.js`／`human-op-open.json`、`tsumari-now.json`、`inbox.txt`、`ochita.js`（読み込みの失敗）、`shelf-run.json`、`bell-noframe.json`、`mimawari-red.json`、`yoshi-open.tsv`（×3）、`shelf.json`、`cloud-queue.json`、`statusline-last.json`、`work-note.txt`、`shadow-last.json`、`okiba.json`、`job-steps`、`window-history.tsv`、`yubisashi.json`。
- 皿の外を読む物：
  - 本物の `~/.claude/usage-band.json`。
  - repo の `fix-loop.json` と `reports/horidashi/hori/state.json`。
  - `redThree` の錠の見回り（548〜550）。`IHEN_LOCK_ROOTS` は panel-check のどこにも無いので、毎回、本物の `koushu-handan/.git` と `koushu-state/.git` を `readdirSync` で 4 段までたどります。
- 合わせて一回に、開く・調べる・ディレクトリを読む事が約 60〜80 回と、投げが約 25 回です。

**皿の外（本物の `~/.claude`）では、さらに次も回ります。**
- `redThree` が `inbox.txt`・`frame-flow.tsv`・`orders-open.tsv`（2710 の注では、`inbox.txt` と合わせて約 1.4MB）を読み、条件しだいで `job-steps/done` の全部も読みます。
- `human-op.js` の sweep が `job-sync.log` と `orders-open.tsv` を読みます。
- `yoshi-shown.js` の compute が 3 回走り、そのたびに koushu-state の `notices.json` を読みます。
- `cloudQueueView` は、`cloud-queue.json` が本当の刻で 60 秒より古ければ、`node cloud-queue.js` を子で起こします。その中で `gh run list` が走ります（timeout 30 秒）。
- `tsumari-now.json` は、渡す刻が固定の過去なので「新しい」と見られず、読み込みも起きません。

皿の作り方：⑤の十六は空の皿を 1 個（`SHADOW_HOME` だけ）、⑤の二十五は空の皿を 1 個（`SHADOW_HOME` と `KS_HOME`）、どちらも総当たりの間は作り直しません。⑤の二十一と 1920〜2864 の約 50 回は皿を立てません。

## 6. 20 分を超える訳の当たり（重い順・どれも見積もり）
1. **皿無しの `panelView` 約 380 回**（⑤の二十一 2463 の 324 組＋2469 の 3、1920〜1929 の 10、1958〜2864 の約 50）。
   - 一回ごとに、本物の数 MB の台帳を何度も読み、`yoshi-shown` を 3 回回します。
   - 2710 の注の「9600 組で数十分」は一組 0.1〜0.3 秒にあたるので、×380 で**約 1〜2 分**です。
   - これに `gh run list` の子（一本 30 秒まで）が、走っている 60 秒ごとに 1 本ずつ足されます。
   - 台帳が太るほど伸び、機械ごとに変わります。
2. **⑤の二十五の四 2714 の 9600 組**。一組は軽いものの、上の約 60〜80 回のファイルの手と約 25 回の投げ（本物の `.git` 二つの見回りを含む）× 9600 で、Windows の見張りの下では一回 50〜200µs として**約 0.5〜2.5 分**です。
3. **⑤の十六 1775 の 1728 組**。毎組の `new Function`（14 の関数）と、`KS_HOME` を立てていない `advice-sample.md`（約 63KB）の読みで、**約 10〜30 秒**です。
   - 次点は子の node 約 19 本です。Windows では一本の立ち上げが 0.3〜1 秒なので、6〜20 秒です。state-decide-test には 180 秒の上限が付いています。

三つを足すと、空いた時で約 2〜5 分です。混んだ時に約 7 倍（枠 918 の注の数）遅くなると、20 分を超えます。そこへ、`--static` が `PC_PART` を見ずに全部を一本で回すことが重なります。

## 7. 直す時の案（走らせ方だけ）
1. ⑤の二十一の 324 組と、1920〜2864 の皿無しの `panelView` を、⑤の二十五と同じ空の皿（`SHADOW_HOME`・`KS_HOME` を空の一時ディレクトリ）の中で回す。
   - 判定が変わらない訳：組の `d`・`rows`・判定の字・合否の式はそのままで、変わるのは機械ごとの台帳を読まない事だけです。v299 の枠 551 で ⑤の二十五に入れた手と同じです。
2. ⑤の二十五の総当たりの間だけ `IHEN_LOCK_ROOTS` を空の皿に向け、さらに外の CARDS 4 つを 4 本の子に割って並べ、`badN` と `n` を足し合わせる。
   - 判定が変わらない訳：9600 組の中身と「全部同じ」の決めは変わらず、本物の `.git` を作り値の外から見ない事と、並べ方だけが変わります。
3. ⑤の十六で、関数の字から作る包みを外で一度だけ作り（`pf` と同じく変数を S から受け取る形にする）、皿に `KS_HOME` も立てる。
   - 判定が変わらない訳：毎組わたす値と `headText()` の比べ方は同じで、同じ字の作り直しと、固定の作り値の外の読みを無くすだけです。

## 守りの記録
- 門(1)：`git -C C:\Users\kokoa\Desktop\mahjong\koushu-handan config core.hooksPath` は `.githooks` で合格でした。
- 門(2)〜(4)：読むだけの紙で、変えた物も commit も無いので、構文検査・split-build・serifu・pre-commit・push-mine.ps1 は回していません。
- 版：触っていないので、上げた物はありません。commit も push もありません。

MARK: OWARI
