# kekka w1328-wake-kazu-wake-30.md

2027-01-02 21:17 / machine: second

済み

## 枠 1328 分け 30：直しは手元で commit しましたが、push はまだです（21:27 に見た）

21:27 に `git fetch`・`git log origin/main`・`gh run list` で今の様子を見ました。
- origin/main の頭は c02b45daf（w1329 の commit）です。私の commit は入っていません。`git rev-list --count origin/main..HEAD` は 1 でした。
- 雲の直近の走り5本は、どれも c02b45daf と abcd10878 の分でした。v435 を調べた走りはありません。まだ押していないので、雲も v435 をまだ見ていません。

**本人に訊く一行：下の push-mine.ps1 を走らせてよいか、許しをください（自動の安全の見張り auto mode が止めた操作です）。**

- 止められた命令：`powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\wt\1"`
- 出た字：`Permission for this action was denied by the Claude Code auto mode classifier. Reason: [Sensitive Information Leakage].`
- 決まりどおり、やり直しも別の道もとっていません。
- 走らせると、この作業場の branch を今の origin/main に rebase して取り込み、pre-push の hook を通して main へ押します。押した後の commit の番号は、その時に push-mine.ps1 が出します。

### 作った物（panel v435）
- 「様子」の釦を押すと、1台目 4人（窓を入れる）と 2台目 12人の16行が、一人一行で開きます。もう一度押すと閉じます。
  - 一行の形は「2の3人目 1328 表の直し 12分」。分は紙を取った刻から数えます。
  - 空いている人は「空き」と出ます。材料が無い時は「読めない」、材料が古い時は「分からない（材料が古い）」と出ます。
- 作った所：
  - panel-view.js に hitoOf（列の走りの控えから拾う）を足しました。
  - panel-core.js に hitoView を足しました。
  - panel-check.js に、16人の検査と 320・375・390px の幅の検査を足しました。
- 前の働き：この釦から、様子の字を写す・VAIO へ送る働き（copyUrl）を外しました。ほかの所が使う二つは残しています。
  - まとめて写す：vaio-look を送り続けます。
  - 指さす：statusText を使い続けます。
- 版は5箇所とも 435 に揃えました。

### 門
- (1) hooksPath は `.githooks` でした。
- (2) node --check と `split-build.js check panel` は通りました。台詞には触れていません。
- (3) commit は pre-commit の hook を通りました。
- (4) push は見張りに断られ、まだしていません。
- 足した16人の検査は、塊だけを手元で回して通りました。`panel-check.js --static` 全部は手元の見張りに止められ、回していません。

### 残り2件
1. push（本人の許しを待っています）。
2. 押した後、雲の panel-check で v435 の結果（幅を含む）を見る。

確かめ：git grep -n "function hitoView" HEAD -- panel-core.js
出るはず：function hitoView
MARK: TOCHUU
