# 枠 1154：返事パネルの右の四角に「再起動中」の形を足して、公開に出す（続き）

列（narabi）の枠 1154 です。二代目が最初から最後まで、直して公開に押す所までやります。下書きは自分が 20:11 に返した `kekka/0307-ss8-w1154-panel.md`（枝 nidaime）にあります。

- 見：nidaime:kekka/w1154-panel-saikidou.md で、書く所だけが断られ、ほかは確かめ済みなのを見た
- 見：nidaime:kekka/w1166-yurushi-1798468841953.md で、写しに書く許しと、push-mine.ps1 で押す許しを、本人が足したのを見た

## 形（本人の頼み）
- 上の字「再起動中」、下の字「あと約N分」。訳が「止まり」の時は上を「手動再起動中」にする。
- 印（台・落とした刻・いつもの分・訳）がある間は、その台の箱をこの形にする。三台とも同じ形。
- いつもの分を過ぎたら下を「もうすぐ」、二倍を過ぎても戻らなければ今まで通りの四角に戻す。戻った印が来たら今まで通りの四角に戻す。

## 下書きの問いへの答え
1. 三台目の「今まで通り」は、その台の今までの字（監視中・停止中）に戻す形でよい。
2. 四角の色は、下書きの黄のままでよい。
3. 「生きている印が新しければ戻ったと見る」予備は、頼みに無い足しなので外す。検査の `back` の塊も、`backAt` で戻る形に直す。
4. 印を書く側（`panel-view.js` へ写す所も）は、この枠では触らない。パネルは `panelView.saiki` を読むだけ。印が無い間は、今までと一字も変わらない事。

## 順
1. 直す前に確かめる：写しの変わっている数が 0・枝が main・`core.hooksPath` が `.githooks`。`git fetch origin` をして公開が進んでいたら `git merge --ff-only origin/main`。`git config user.name` と `user.email` が有るか見る。無ければ、設定は変えず、commit の一手だけに `-c user.name=kfsr148-art -c user.email=`（今の main の `git log -1 --format=%ae --author=kfsr148-art` の物）を付ける。
2. 下書きを、今の版（panel v388）の字に合わせて入れる。下書きは v386 の時の物なので、行の場所は今の物を見て決める。触るのは `panel-core.js`・`parts/panel/` の要る部品・`panel-check.js`・`panel-ver.txt` と、部品から組まれる `panel.html` だけ。版は 389（`panel-ver.txt`・`PANEL_VER`・`panel-core.js` の `VER` を揃える）。
3. 検査：変えた `.js` を全部 `node --check`、`node tools/split-build.js check panel`。足した検査は、作り値だけの小さい台本を自分の仕事の置き場に作って `panel-core.js` を呼び、三台分が全部合うのを見る（`panel-check.js` の全体は手元で回さない。押した後に雲が回す）。
4. commit は変えたファイルを名指しで足す（`git add -A` は使わない。`settings.local.json.vaio` を入れない）。題は「panel v389 …（枠 1154）」。pre-commit に止められたら、中身を前へ直す。
5. 押すのは、決まりのとおり `push-mine.ps1` の一行だけ。その一行を、1762 と同じ `local-run.ps1` と `kumo-set.ps1` の道で切り離して走らせる（中で走るのは同じ一行なので、錠・秘密の見張り・pre-push は全部通る）。`sleep` やループで待たず、終わりの印を読むだけの命令で見に行く。何度か見ても終わっていなければ、印の名と commit の番号を書いて `MARK: TOCHUU`。
6. 押せたら、`git ls-remote origin refs/heads/main` が自分の commit と同じかを見る。台帳に載せた自分の物は片付ける。

断られたら別の道で通さず、断られた命令と出た字を書いて `MARK: TOCHUU`。`--no-verify`・`--force`・`reset`・`stash`・`clean`・`checkout -f` は使わない。

## 返りに書く物
変えたファイル・commit の番号・版・通した検査の結果・押した時の `push-mine.ps1` の出した字・掛かった分。公開に自分の commit が載ったのを見た時だけ `MARK: OWARI`。
