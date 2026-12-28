# kekka w1154-2-panel-saikidou.md

2026-12-28 23:46 / machine: second

済み

# 枠 1154：返事パネルの右の四角に「再起動中」の形を足し、公開に出しました（panel v389）

公開の main は自分の commit と同じになりました。`git ls-remote origin refs/heads/main` が `d75688eef7899cc83c91fedfe0245994f89f186b` を返しています。

- **commit**：`d75688eef`「panel v389 右の四角に「再起動中」の形（枠 1154）」
- **版**：389（`panel-ver.txt`・`PANEL_VER`・`panel-core.js` の `VER`・`verTag`・`?_v=` を揃えました）

## 直す前に見た事
- 写しで変わっていたのは、入れない決めの `.claude/settings.local.json.vaio`（git に載っていない物）だけでした。
- 枝は main、`core.hooksPath` は `.githooks` でした。
- `git fetch origin` の後、公開との差は 0/0 で、進んでいませんでした。
- `user.name` と `user.email` は有ったので、`-c` は付けていません。
- 下書きは koushu-handan ではなく、koushu-state の `origin/nidaime` の方にありました。そこから読んでいます。

## 変えたファイル
- **`panel-core.js`**
  - 印を読む `saikiMark` と、四角の形を決める `saikiBox` を足しました。`daiView` の三台の四角を `panelView.saiki[台]` で上書きします。
  - 上の字は「再起動中」です。訳が「止まり」の時は「手動再起動中」にします。
  - 下の字は「あと約N分」で、いつもの分を過ぎたら「もうすぐ」にします。
  - いつもの分の二倍を過ぎるか、戻った印（`backAt` が落とした刻以後）が来たら、今まで通りの四角に戻します。三台目は監視中・停止中に戻ります。
  - 四角の色は黄（late）にしました。
  - くわしくの欄にも「再起動中（落とした刻…）」の行を出します。監視の図は同じ計算から出るので、同じ字になります。
  - 答え 3 のとおり、「生きている印が新しければ戻ったと見る」予備は入れていません。
- **`parts/panel/95-js-pullstate-tail.js.part`**：`paintDai` に `dai-long` の切り替えを一行足しました。
- **`parts/panel/10-head-css.html`**：`.dai-box.dai-long .dai-top`（11px）を一行足しました。「手動再起動中」の 6 字を 74px の四角に収めるためです。
- **`parts/panel/30-ver.html.part`**：版を 389 にし、注を足しました。
- **`panel-check.js`**：枠 1154 の検査の塊を、枠 1118 の塊の後に足しました。
  - `back` の塊は、`backAt` で戻る形に直しています。
  - 前の回の古い `backAt` では戻ったと見ない事、印が無い時（無い・空・null）に今までと同じ事も見ます。
- **`panel.html`**：部品から組み直しました。
- **`panel-ver.txt`**：389 にしました。

`panel-view.js`（印を書く側・写す側）には触れていません（答え 4 のとおり）。

## 通した検査
- `node --check`：`panel-core.js`・`panel-check.js` とも通りました。
- `node tools/split-build.js check panel`：ok（部品 10 を繋いだ物が `panel.html` と一字も違わない）。
- **作り値の台本**（`nidaime-jobs/w1154-2-panel-saikidou/work/run-block.js`）：足した検査の塊をそのまま回し、ok でした。三台とも次のとおりに出ました。

  | 落としてから | 1台目 | 2台目 | 3台目 |
  |---|---|---|---|
  | 1 分 | 再起動中／あと約5分 | 再起動中／あと約5分 | 再起動中／あと約5分 |
  | 7 分 | 再起動中／もうすぐ | 再起動中／もうすぐ | 再起動中／もうすぐ |
  | 1 分・訳「止まり」 | 手動再起動中／あと約5分 | 手動再起動中／あと約5分 | 手動再起動中／あと約5分 |
  | 13 分（二倍を過ぎた） | 切断中 | まだ | 監視中 |

  13 分の行は、その台の今まで通りの字に戻ったという事です。
- **v388 との比べ**：印が無い作り値 16 通りで、前の `panel-core.js`（HEAD の物）と `daiView`・`kanshiView` の出す物を比べました。違いは 0 件で、印が無い間は今までと一字も変わりません。
- **pre-commit**：通りました（koushu-handan・panel の部品の確かめとも ok）。
- **`serifu-extract.js --check`**：台詞には触れていないので、回していません。
- **`node panel-check.js --static`**（CLAUDE.md 作法43）：前面の見張り（`block-wait.js`）に止められました。出た字は「前面の長い一手：panel-check（--static も手元で 2 分を超える）」です。紙のとおり、全体は押した後に雲が回すのに任せました。

## 押した時の様子
`local-run.ps1 -Name w1154push -Minutes 10` と `kumo-set.ps1 -State waiting -Mark w1154push` を一つの命令で打って、切り離して走らせました。中で走ったのは `push-mine.ps1` の決まりの一行だけです。終わりの印は `OK` でした。

`push-mine.ps1` が出した字です（一行だけ字化けして読めませんでした。pre-push の検査が始まる知らせの行と思われます）。
```
start 2026-12-28 23:50:55
secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
（字化けした一行）
  usage-widget-loader.js … モジュールとして通った
pre-push: 構文検査 … 本体の <script> 7塊 ＋ 直下の .js。NG 0件
ok koushu-handan：部品 12 を繋いだ物は koushu-handan.html と一字も違わない
ok panel：部品 10 を繋いだ物は panel.html と一字も違わない
secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
To https://github.com/kfsr148-art/koushu-handan.git
   0cd08e6ab..d75688eef  main -> main
git push の終了コード 0
end 2026-12-28 23:51:24 rc=0 sec=30
```
- 台帳に載せたのは自分の `w1154push` だけでした。`kumo-set.ps1 -State clear` で片付け、`clear` が返り、`kumo-wait.txt` は消えています。
- stable のタグは動かしていません。

## 実機で見る所（作法24）
- 印が無い間は、見出しの帯の右の四角が v388 と同じに見えれば合格です。
- `panelView.saiki` に印が入った時、その台の四角が黄の枠で「再起動中／あと約N分」になれば合格です。「手動再起動中」が 74px の四角からはみ出さない事も見てください。
- 幅いっぱいに収まるかを測るのは、雲の check の回に任せています。

## 掛かった時間
押す所は 30 秒でした。紙を受けてから押し終わるまで、全体でおよそ 40 分です。

MARK: OWARI
