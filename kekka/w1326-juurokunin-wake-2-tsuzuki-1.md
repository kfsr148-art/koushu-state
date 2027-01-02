# kekka w1326-juurokunin-wake-2-tsuzuki-1.md

2027-01-02 20:03 / machine: second

済み

分け・その一がまだ main に入っていないので、この紙の残りは今回も止まったままです。今回は何も書き替えておらず、commit も push もしていません。

## この回にしたこと
- `kakari.js mite 1326 --kami w1326-juurokunin-wake-2-tsuzuki-1.md` の答えは `suru: tsuzukeru`・`hajime: false` でした。分けずにそのまま続けました。
- 門(1)：`git -C C:\Users\kokoa\Desktop\mahjong\wt\1 config core.hooksPath` は `.githooks` でした。
- `git fetch` の後に `git ls-tree -r --name-only origin/main -- w1326-juurokunin` を打ちましたが、何も出ません。その一の `juurokunin.js` は origin/main にまだありません。
- その一の枝 `nidaime/ww1326-juurokunin-wake-1` は 55512f8a9 のままで、その一の commit は一つもありません。
- その一の作業の場所 `nidaime-jobs/w1326-juurokunin-wake-1` では `out.txt`・`err.txt` がどちらも 0 バイトです。19:56 に起きたきり、返りが出ていません。
- その二の直し（/mawashi の決めと `w1326-juurokunin/ireru/` の違い・当て方）は、前の回から `nidaime/ww1326-juurokunin-wake-2` に置いてあります。紙の「無いまま押さない」に従い、今回も押していません。
- commit も push もしていないので、門(2)〜(4) はどれも走らせていません。版も上げていません。

## 残り：3件
1. その一が main に入ったのを同じ ls-tree で確かめる。その後 `nidaime/ww1326-juurokunin-wake-2` の直し（83d7d2b62・0e93a9827）を取り込み、push-mine.ps1 で押す。
2. `ateru.md` の手順で本物の雛形へ当てる。
3. 写しの列で通しの試しを一回回し、合った数を返りに書く。

止まり：
- 何：その一の `w1326-juurokunin/juurokunin.js` が origin/main に無いので、押す・本物の雛形へ当てる・写しの列で試すの三つが止まっています。
- 出た字：「`git ls-tree -r --name-only origin/main -- w1326-juurokunin` を打っても何も出ない」
- 試した道：`git fetch` の後の ls-tree ×1（この回）／その一の枝 `nidaime/ww1326-juurokunin-wake-1` の git log ×1（55512f8a9 のままで commit なし）／その一の作業の場所 `nidaime-jobs/w1326-juurokunin-wake-1` の返りを見る ×1（`out.txt`・`err.txt` とも 0 バイト）
- 次：その一の働き手が押した後、この紙を拾った働き手が同じ ls-tree を打つ。名前が出たら、上の残り 1→2→3 を順にする。
- 足りない：その一の働き手が押すことだけで、本人の手は要りません。

確かめ：git log --oneline -2 nidaime/ww1326-juurokunin-wake-2
出るはず：w1326 分け二
MARK: TOCHUU
