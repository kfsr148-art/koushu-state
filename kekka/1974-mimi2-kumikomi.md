# kekka 1974-mimi2-kumikomi.md

2026-12-31 05:18 / machine: second

済み

# 紙 1974：耳打ちの続き（v1666）— 作業場の枝に commit はできていますが、押せていません

する事の 1〜4 は手元で済み、自分の枝に commit が一つできています。5 の押し（`push-mine.ps1`）は走らなかったので、origin/main には何も入っていません。公開の版も v1665 のままです。

## commit の記録
- `git log -1` の出力：`HEAD -> nidaime/w1974-mimi2-kumikomi`。題は「v1666 紙 1974：耳打ちの続き（標準と七方言の 4,107 行）を表へ組み込み、場面を 27 に分けた（ADV_MIMI 1,089→5,196 行）」です。
- `git show --stat`：21 ファイル（20,965 行足し・7,293 行消し）。
- `git rev-list --count origin/main..HEAD`：1（まだ押していない commit が 1 つ）。
- commit の時に pre-commit の門が出した字は次の二行で、止められずに通りました：
  - `ok koushu-handan：部品 12 を繋いだ物は koushu-handan.html と一字も違わない`
  - `ok panel：部品 10 を繋いだ物は panel.html と一字も違わない`
- 押した後の commit の印は、まだありません。

## 止まった所（押し）
- 打った命令：`local-run.ps1 -Name w1974-push -Script .../push-w1974.sh -Dir C:/Users/kokoa/Desktop/mahjong/wt/4 -Minutes 15`
  - 台本の中身は `push-mine.ps1 -Repo "C:\Users\kokoa\Desktop\mahjong\wt\4"` の一行だけです。
- 出た字：`始めなかった（05:30 の再起動の前・枠 968）：今日の定時の再起動がまだ通っていない…見送りの回が 07:00 まである…手元の長い仕事を始めない`
- `push-mine.ps1` そのものは一度も走っていません。
- 前で直に打たなかった訳：pre-push が Edge を起こすので、60 秒の時間切れで途中で切れます。別の道は試していません。
- 一緒に立った待ちの登録（w1974-push）は `kumo-set.ps1 -State clear` で消しました（出た字 `clear`）。

## 変えた事（commit の中身）
- **表**：`w1832-mimi/hyou.js` で、今の 1,089 行に `w1840-mimi2/kaeri/` の行を足しました。
  - 足したのは標準と七方言の 4,112 行です。幼児（yoji）は入れていません。
  - 声の無い 5 本を使う 5 行は外しました（`w1974-mimi2/hazusu.tsv`）。足したのは 4,107 行です。
  - 表は合わせて 5,196 行です。今の 1,089 行は一行も消していません。
- **場面**：本体の場面分けを 27 にしました。決めは `bamen2.js` と同じです。
  - E1 の残す牌：2 枚以上ある字牌の一つ目。
  - ク の切る牌：孤立した么九牌の一枚目。
  - チ（九種九牌）は牌を言わない文だけにしました。
  - 今のエの行は E7 に入れました。yoji の E1〜E6 の手は E7 の行から選びます。
- **声の台帳**：新しい声 6,586 本を `voice-advice-dial.json`・`voice-advice-dial.txt` に足しました。
  - `voice-used.txt` は 42,001 本から 48,587 本になりました。足しただけで、消えた名は 0 です。
- **検査**：`check.js` で、足した声も「在るか」「台帳に在るか」を見るようにしました（一行足しただけで、緩めた所はありません）。
- **版**：v1666。`data-ver`・`verTag`・`ver.txt` の三か所が同じ値です。
- **台詞の写し**：`serifu.txt`・`serifu-adv.txt` を抜き直しました。

## 写しで見た数（手元）
| 見た物 | 結果 |
|---|---|
| 5,196 行の字と声の名 | 食い違い 0 |
| 足した声の読み（6,586 本） | カナの無い名 0・読み違い 0 |
| 27 場面の見本 51 手（写しの本体で） | 場面の付かない手 0・`bamen2.js` との食い違い 0 |
| 3,000 手（`bamen2.js` の式で数えた物） | 場面の付かない手 0 |
| 同じ文がもう一度出る割合 | 60.4% → 9.8% |
| 公開の声の荷 | 848MB → 約 915.6MB（1,000MB より下） |

- 写しの本体で 3,000 手を全部回すのはまだしていません。雲の台本 `scratchpad/jobs/w1974-mimi-tameshi.js` を commit に入れてあり、押した時に回ります。

## 門
- (1) `core.hooksPath` は `.githooks`。
- (2) 変えた .js 全部と本体の script 7 つの `node --check`、`split-build.js check koushu-handan`、`serifu-extract.js --check`：どれも通りました。
- (3) pre-commit の門：通りました（上の「commit の記録」の二行）。
- (4) `push-mine.ps1`：まだ走っていません。
- 前からの食い違い：`voice-advice-mimi.js --check` は「台本が今の表と違う」と出ます。この確かめが読むファイルには触っていないので、前からの物です。

## 残り3件
1. 07:00 を過ぎてから `local-run.ps1` と `kumo-set.ps1` で `push-mine.ps1` を切り離しで押し、出た commit の印を書く。
2. 雲の check-fast と、3,000 手の試し（`w1974-mimi-tameshi.js`）の結果を読む。
3. 公開の `ver.txt` が 1666 になったのを見る。

- 押す前に origin の版が先に進んでいたら、版を一つ上げ直します。
- commit していない物は `w1974-mimi2/out/bamen-00000.json`（手元の 60 手の試しの残り）だけです。消さずに残しました。

MARK: TOCHUU
