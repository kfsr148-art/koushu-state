# kekka w1328-wake-kazu-wake-30-tsuzuki-1.md

2027-01-02 21:30 / machine: second

済み

v435 を push しました。残っているのは雲の検査が終わるのを待つことだけです。

## やった事
- 前の答えで押せていなかった v435 の commit（枠 1328 分け30）は、手元の枝 `nidaime/ww1328-wake-kazu-wake-30` に残っていました。これを今の origin/main（c02b45daf）の上に載せ直しました。c02b45daf 以降、パネルの5つのファイルを触った commit はありませんでした。
- 中身は前の答えと同じです。「様子」の釦を押すと16人（1台目4人・2台目12人）が一人一行で開き、もう一度押すと閉じます。例は「2の3人目 1328 表の直し 12分」です。
  - 手の空いている人は「空き」と出ます。材料が無い時は「読めない」、古い時は「分からない（材料が古い）」と出るので、空きとは見分けられます。
  - 何分たったかは、紙を取った刻から数えます。
  - 様子の字を写す・VAIO へ送る働き（copyUrl）はこの釦から外しました。ほかの所が使っている vaio-look（まとめて写す）と statusText（指さす）は今のまま残しました。
  - panel-check には16人の検査と、320・375・390px の幅の検査を足しました。
- cherry-pick では pre-commit が走りません。そのため `git reset --soft HEAD~1` で戻してから、同じ題で commit し直しました。
- 版：パネル v435（panel-ver.txt は 435）

## push
- push-mine.ps1 で押しました。**押した commit：1861a39b2**（main）

## 門と結果
1. `core.hooksPath` は `.githooks` でした。
2. `node --check`：panel-core.js・panel-view.js・panel-check.js の3つとも通りました。
3. `node tools/split-build.js check panel`：「部品 10 を繋いだ物は panel.html と一字も違わない」で通りました。台詞には触っていないので、serifu-extract は要りません。
4. pre-commit：commit のときに走って通りました（koushu-handan・panel とも ok）。
5. push-mine.ps1：
   - kakari.js oseru は通りました（1328 を通す）。
   - secret-gate は秘密の字0個でした。
   - pre-push は構文の NG が0件でした。
   - git push は終了コード0でした。

## 残り1件
1. 雲の「自動検査と配信」（走り 53297829446）で、v435 の panel-check（幅の検査を含む）の結果を見る。見た時点ではまだ順番待ち（queued）で、結果はまだ出ていません。

残りの種：待つだけ
確かめ：git show 1861a39b2:panel-ver.txt
出るはず：435

（残りは待つ・後で数えるだけなので済みで返した・枠 1284）
MARK: OWARI
