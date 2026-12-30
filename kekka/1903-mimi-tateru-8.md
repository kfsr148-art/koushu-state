# kekka 1903-mimi-tateru-8.md

2026-12-30 17:46 / machine: second

済み

紙 1903 は押すところまで済みましたが、公開の `ver.txt` が 1665 になったのはまだ見ていないので、途中で閉じます。

## する事 1：8 片を揺れとして足す
- 足していません。紙 1875 の commit `63bdfcb41`（14:48）で、この 8 片はもう揺れとして `w1853-mimi/wake.tsv` に在りました（`0db14714`・`0e0708a9`・`48047270`・`6624347e`・`bdda8003`・`ab063f3d`・`da73f4b3`・`f13859fe`）。紙 1892 で「まだ分けていない」と出たのは、写しが rebase の途中で、この commit が入っていなかったためと見ています。同じ行を二度足すと重なるので、足さない側を取りました。
- 今の手元で突き合わせ（`tsukiawase.js`）を `local-run.ps1` で回し直しました。結果は、台本 1,752 本・声のカナが無い 0・同じ 1,605・違う 147 です。違う 147 本は**読み違い 0**・揺れ 147・**まだ分けていない 0** でした。外した 110 片は、96 片が違い無し、14 片が揺れでした。

## する事 2：110 行を表へ戻す
- `w1842-mimi/hazusu.tsv` は見出しの一行だけにしました。
- `node w1832-mimi/hyou.js` で、部品 `parts/koushu-handan/40-advice-text.js.part` の ADV_MIMI の一行を作り直しました。表は 979 行から **1,089 行**になり、替の行が無い組は 0 です。
- `ADV_MIMI_ON` は、紙 1842 から部品の 2398 行で `true` のままでした。なので字は変えていません。

## する事 3：版と commit と押し
- 版は origin の 1664 の次の **1665** です。`data-ver`・`verTag`・`ver.txt` の三箇所を同じ commit に入れました。
- commit は **`c366ff028`**（「v1665 紙 1903：耳打ちの外した 110 行を表へ戻した…」）です。自分の書いた 8 本だけを名指しして入れました。
- `local-run.ps1`（印 w1903-osu）で取り込みと押しを裏で回しました。走らせた時、origin/main の `6a183e5da`（紙 1902 の取り込み）はもう手元に在ったので、取り込みは要りませんでした。
- 押しの結果は `6a183e5da..c366ff028 main -> main`、git push の終了コードは 0 です。紙 1901 の三つの commit（宮崎・沖縄・武士の表）は手元の main の上に在ったので、私の commit と一緒に origin へ出ています。

## する事 4：公開の刻と試し
- 公開の前の試しは通りました。
  - `tameshi.js gyou` を `local-run.ps1` で写しの上で回し、外した行 0・1,089 行・表の文 1,089・食い違い 0・声の名 1,778・手元に声の無い名 0・voice-used に無い声 0 でした。
- 公開はまだです。
  - 17:54:27 に公開の本体を見た時は、`ver.txt` が 1664、表が 979 行でした。
  - 雲の `check.yml`（run 52715777131）は、17:54:51 の時点で 12 本が走っている途中で、落ちは 0 です。
  - 待ちは `kumo-set.ps1`（印 w1903-haishin）で台帳に載せました。CLAUDE.md の作法35・38（窓の中で長く待たない・終わりを繰り返し見るループを使わない）に従い、ここで閉じます。
- 公開の後に見る台本は `~/.claude/nidaime-jobs/1903-mimi-tateru-8/koukai-mi.js` に作ってあります。公開の版・旗・表の行数・替の無い組を一度に出します。

## 門
| 門 | 結果 |
|---|---|
| (1) `core.hooksPath` | `.githooks` で合格 |
| (2) `node --check` | 本体の .js は変えていないので対象なし。写しの外で作った `koukai-mi.js` は通った |
| (2) `split-build.js check koushu-handan` | 部品 12 を繋いだ物と一枚は一字も違わない |
| (2) `serifu-extract.js --check` | 最初は版の行でずれていた。`node serifu-extract.js` で作り直した後は一致・口調の混入 0 件 |
| (2) `hyou.js --check` | 1,089 行・表と同じ・替の行が無い組 0 |
| (3) pre-commit | 鉤を通して commit。止まらず、部品と一枚は koushu-handan・panel とも一致 |
| (4) `push-mine.ps1` | secret-gate は秘密の字 0 個、`kakari.js oseru` は ok、pre-push は通り、push の終了コードは 0 |

stable のタグには触っていません。

## 残り1件
1. 雲の `check.yml`（run 52715777131）が済むのを待ちます（待ち w1903-haishin）。済んだら次を書きます。
   - 公開の `ver.txt` が 1665 になった刻
   - `node ~/.claude/nidaime-jobs/1903-mimi-tateru-8/koukai-mi.js` の結果（公開の表の文が 1,089、外した行 0）
   - 赤が出たら、その字

MARK: TOCHUU
