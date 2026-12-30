# kekka 1933-mimi2-koe-3.md

2026-12-30 23:11 / machine: second

済み

紙 1933 の 4 つの手は全部済みました。出来ている直しを押し、片 1 の声の走りを起こしました。ただ、その走りを雲待ちの台帳に載せる所だけは落ちています（終わりの方に書きます）。

**1. 直しの取り込み**
- 枝 `nidaime/w1932-mimi2-koe-2` の commit 1 つを、字を変えずに `git cherry-pick` でこの作業場へ取り込みました。
- 先に、要る場所 4 つ（`.github`・`voice-plan`・`w1870-yomi`・`w1924-mimi2-koe`）を作業場に足しています。
- `node w1924-mimi2-koe/wari.js --check` の結果：台本 6594 本・片 1649／1649／1649／1647・違い 0（終了 0）。
- 黙って抜けないかも見ました。読みの関門で外した声は、名を `reports/voice-m4a-out/yomi-gate.tsv` に書き、その tsv を一緒に押します。走りの記録にも、外した本の頭 40 行と「関門で外した声 N本／押す声 N本」が出ます。
- 関門は緩めていません。止まるのが終了 0・1 以外になっただけで、終了 1 は違う本を外してから残りを押します。

**2. 押し**
- `push-mine.ps1` を、`local-run.ps1` で切り離して（名 w1933-push）打ち切りなしで走らせ、`kumo-set.ps1` に待ち w1933-push として載せました。
- 最初の登録は「waiting には -Sha が要る」で断られたので、`-Sha` を足して登録し直しています。
- 押しは `OK` で終わり、最後に「押した commit 2be3d073c83aab3ad8c47635b7e35f5a51eedb02（main へ）」と出ました。
- fetch すると origin/main の先頭が 2be3d073c で、入っているのを確かめました。

**3. 片 1 の走り**
- `gh run list --workflow voice-m4a.yml --limit 5` で、走っている声の走りが無いのを見てから起こしました。
- 起こした命令：`kumo-run.ps1 -Workflow voice-m4a.yml -Mark w1933-1 -Field kind=dial`
- **走りの番号：52767578077**（題「声をm4aで作る（印 w1933-1）」・押した commit 2be3d073c の上・起こした時は in_progress）。窓の中では待っていません。

**落ちた所：雲待ちの台帳に載っていない**
- kumo-run.ps1 は終了 3 で終わり、「走りが拾えないので台帳を書かなかった：w1933-1」と出しました。
- 記録（kumo-wait.log）に残った訳は「元：token が取れない」です。sha も、この作業場の 2be3d073c ではなく元の clone の HEAD（72c15c7e0…）で引かれていました。
- kumo-set はこれを異変（ochita の bango）として控えています。見張りは題の「（印 w1933-1）」で後から走りを引き直せる作りですが、そうなったかは見ていません。
- 作法に従い、同じ登録はやり直していません。

**関門とその結果**
- `core.hooksPath` は `.githooks` でした。
- `node --check`：変えた .js が無いので掛けていません。`split-build.js check`：parts は触っていないので掛けていません。
- `node serifu-extract.js --check`：serifu.txt・serifu-adv.txt とも本体と一致（終了 0）。
- pre-commit：cherry-pick なので掛かっていません（git は cherry-pick で pre-commit を起こしません）。
- pre-push：構文検査 NG 0件、部品と一枚は一字も違わず、通りました。
- secret-gate：秘密の字 0個。
- 版は上げていません（声だけで、本体の表と画面は変えていないため）。`stable` は触っていません。
- 押した後の commit hash：**2be3d073c**

**次の一手**
1. 走り 52767578077 が済んだら、片 1 が `voice/` に入ったのを見る。
2. `node w1924-mimi2-koe/wari.js --add 2` を打ち、`push-mine.ps1` で押す。
3. `kumo-run.ps1 -Workflow voice-m4a.yml -Mark w1933-2 -Field kind=dial` で片 2 を起こす。
4. 起こす前に、走り 52767578077 の雲待ちが拾い直されたかを見る。拾われていなければ、片 2 の時の kumo-run も、この作業場の sha と token の所で同じように落ちうる。

残り 1 件：走り 52767578077 の終わりを見てから、上の次の一手へ進む（雲の待ち）。

MARK: TOCHUU
