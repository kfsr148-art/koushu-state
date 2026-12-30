# kekka 1910-gokenchi-hakari.md

2026-12-30 18:59 / machine: second

済み

紙 1910 の五つのうち 1〜4 は済みました（commit 953487c35）が、5 の押しが門で止まったので、main にはまだ届いていません。

**押しで止まった所**

打った命令：
```
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\koushu-handan"
```
出た字（要の所）：
```
secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
{"ok":true,"mita":["1910","1906","1907"],"tooru":[]}
押します（pre-push の検査は今までどおり走ります）
pre-push: 遠くの commit（d578c19）が手元に無く、消える数を数えられないので止めた（refs/heads/main）。git fetch してから押すこと
pre-push: 大量にファイルが消える押しか、消える数を数えられない押しなので止めた。木が正しいかを確かめること（枠 1090）。
fatal: Invalid revision range d578c1902184e50d10c1b84e366b70245c1d33f8..953487c35e19a206f678ee3d63c6b3d3c857b1c6
secret-gate: 見られなかった（Command failed: git -C … log -p -U0 … d578c190…..953487c3…）
pre-push: 秘密の見張りが動かなかった（2）。この回は見ずに通す
error: failed to push some refs to 'https://github.com/kfsr148-art/koushu-handan.git'
git push の終了コード 1
```
遠くの main が先へ進んでいて（d578c19 が手元に無い）、pre-push が止めました。決まりどおり、fetch や rebase などの別のやり方は試していません。commit 953487c35 は手元の main にだけあります。

**分かった事（数）**
- 試しの組は 41 件です。どの組も、12-30 の settings.json に入っている見張り 13 に当てました（block-wait.js の中の 9 つ、grep-gate、ぶつかりの書き込み、ぶつかりの git、管の尻）。
- 今の見張りでは、合っている 32・止めすぎ 9・見逃し 0 でした。
  - 何も走らせない命令を止めた物が 7 件：grep の字の中の check-all・panel-check・gh workflow run、`head`／`cat` で local-run.ps1 を読むだけの命令、書くだけのヒアドキュメントの中の sleep と local-run。
  - ぶつかりの見張りが、同じ紙の前の会話の札を「ほかの働き手」と見た物が 2 件。紙 1905 で git add が止まったのはこれです。
- 下調べの間にも、`check-all` の字を含む grep が 2 回、本当に止められました。この形は止めすぎの組（id 17）に入れてあります。
- 直す案を写しに当てて流すと、41 件とも合いました（止めすぎ 0・見逃し 0）。案で見逃しが増えないかを見る止まるべき組を 8 件（id 34〜41）足してあり、どれも案の前も後も止まりました。
- 今日の記録に案を当てた目安：
  - ぶつかり：止めた 20 件のうち 19 件が、止めた側と札の持ち主の紙の番号が同じでした（案で通る）。
  - block-wait：local-run の止め 22 件のうち 7 件、check-all の止め 20 件のうち 7 件が、案で通る形に見えます。記録の字は 120 字で切れているので、これは目安です。

**直す案**（差分は `w1910-gokenchi/naoshi.diff`。本物には当てていないので、当てるかは数を見て決めてください）
- **案 A（block-wait.js）**：一手のどの段も、頭が読む命令（cat・grep・head・`git log` など）だけで、殻へ流す形が無い時は、名前で止める決め（sleep・local-run・gh workflow run・panel-check・check-all・check.js）を見ないようにします。錠オ・台帳の書き込み・reset・時間切れ・前置き・重い走りの決めは変えません。
- **案 B（butsukari.js）**：二代目の紙で紙の番号が同じなら、別の会話の札でも自分の札と見ます。窓どうしは今の通り会話で見分けます。残る穴は、同じ紙を二つの会話が同時に回した時に互いを止めない事です。今の二代目の回し方では起きない形です。

**置いた物**（`w1910-gokenchi/`）
- `kumi.json`（組）と `nagasu.js`（判定だけに JSON を流す試し）。
  - 手で回した時だけ動き、命令は走らせません。
  - 見張りは一時の置き場へ写して写しを走らせるので、本物の札や記録には書きません。
  - 一回 29 秒ほどかかります。
- `naoshi.js`（直す案）と `naoshi.diff`。
- `kekka.md`／`kekka.json`（今の見張りの数）と `kekka-naoshi.md`／`kekka-naoshi.json`（案を当てた後の数）。
- `kiroku-ate.js`（今日の記録に案を当てた目安を、数だけ出す）。
- `README.md`。

本物の `~/.claude`・settings.json・hook・見張りには触っていません。本体と画面も変えていないので、版は上げていません。stable も動かしていません。

**門**
1. `core.hooksPath` は `.githooks` でした。
2. `node --check` は nagasu.js・naoshi.js・kiroku-ate.js の三つとも通りました。parts と台詞には触っていないので、split-build と serifu-extract は要りませんでした。
3. `git commit` は pre-commit が走って通りました（部品と一枚の照合 ok）。
4. push-mine.ps1 は、上の字で押さずに終わりました。

**残り 2 件**
1. 遠くの main（d578c19）を取り込んでから、push-mine.ps1 で 953487c35 を押し直し、main に在るのを確かめる。
2. 案 A・案 B を本物の見張りに当てるかを、本人が決める。

MARK: TOCHUU
