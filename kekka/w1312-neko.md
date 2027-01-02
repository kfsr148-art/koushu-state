# kekka w1312-neko.md

2027-01-02 12:25 / machine: second

済み

枠 1312 の紙 w1312-neko.md は直さずに二枚に分けて列に戻しました。`kakari.js mite 1312 --kami w1312-neko.md` が `suru: wakeru`・`hajime: true` を返したので、決まりどおり分けるところまでで止めています。

**分けた紙**（`kakari.js wakeru 1312 --moto w1312-neko.md …` の返り：`{"waketa":"1312","kami":["w1312-neko-wake-1.md","w1312-neko-wake-2.md"],"aki":2,"shu":"toru"}`）
1. **w1312-neko-wake-1.md（直す所）**
   - 札が残っていても、台が止まっていればいつもの止まっている猫（genba-taiki-80.png）を出します。
   - 札の字（「まとめて写すヨシ！」）は今のまま出します。
   - 触る物：panel-core.js（headCat・VER）、panel.html（runCatTick の `copyLeft > 0` の所・PANEL_VER・verTag・?_v=）、panel-ver.txt、panel-check.js（11 か所の合わせと、新しい組の検査）。
   - 同じファイルを触る段なので一枚にまとめました。版を一つ上げ、320px と 390px で崩れないのを見るところまでこの紙に入れてあります。
2. **w1312-neko-wake-2.md（確かめの数）**
   - 次の三つの数を出します：
     - 12人同時で二回、写しの列で取る・済みにするを重ねて、猫と台の様子が食い違わないか。
     - 直す前（版 431）と後で、台が止まっているのに指差しの猫が出た回数。
     - 30分・1時間・2時間たって開き直した時の猫。
   - 触るのは新しい試しの台本と返りのファイルだけで、パネルの本体には触りません。版は上げません。
   - 直した後の数は、分け 1 が main に入ってから出す、と紙に書きました。

**この回にした事と門**
- `git config core.hooksPath` は `.githooks` でした。
- ファイルの書き替え・commit・push はしていません。押したものが無いので、commit の番号はありません。版も上げていません。
- 分けた紙二枚は、写しの外の `C:\Users\kokoa\.claude\nidaime-jobs\w1312-neko\` に置きました。
- node --check・split-build・serifu-extract・pre-commit・push-mine.ps1 は、どれも走らせていません（直した物が無いため）。

残り2件：
1. w1312-neko-wake-1（直す所）が列で待っています。
2. w1312-neko-wake-2（確かめの数）が列で待っています。

止まり：
- 何：枠 1312 は最初の一手で分ける決まりに当たり、この回では直していません。二枚の紙が列で、空いた働き手を待っています。
- 出た字：```{"waketa":"1312","kami":["w1312-neko-wake-1.md","w1312-neko-wake-2.md"],"moto":["w1312-neko.md"],"aki":2,"shu":"toru"}```
- 試した道：打ち直していない ×0
- 次：空いた働き手が w1312-neko-wake-1 を取って直し、それが main に入ってから w1312-neko-wake-2 が数を出します。
- 足りない：本人の手は要りません。要るのは空いた働き手だけです。

確かめ：git grep -n "copyLeft > 0" origin/main -- panel.html
出るはず：kumoEtaSec() > 0 || copyLeft > 0
MARK: TOCHUU
