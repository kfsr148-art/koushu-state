# kekka w1276-sumi-in.md

2027-01-01 14:30 / machine: second

済み

1268 に済みの印を付けました。narabi.json を読み直すと、1268 の `sumi` に刻が入っています。

**したこと**（koushu-state の枝 nidaime、narabi/narabi.json）
1. `node kakari.js toru-na 1268 --kami w1268-ni-naosu.md` → `{"kakanai":false,"akiMB":8217,"waku":"1268","kami":"w1268-ni-naosu.md","hashiru":["w1268-ni-naosu.md"]}`、exit 0
2. `node kakari.js sumi 1268 --kami w1268-ni-naosu.md` → `{"sumi":true}`、exit 0
3. 1268 の仕事そのものはやり直していません。ほかに足した物もありません。

**列の読み直し**（`gh api` で narabi.json を読み、1268 の行だけ抜き出した）
- `"sumi":{"at":1798781493}`（刻が入った）
- `"kami":["w1268-ni-naosu.md","w1268-ni-naosu-tsuzuki-1.md"]`
- `"kamiSumi":["w1268-ni-naosu-tsuzuki-1.md","w1268-ni-naosu.md"]`（紙が二枚とも入った）
- `kakari.js narabi` の表でも `1268 最優先 38 nidaime 済み` になりました。

**無駄：済んでいない枠の数**
- 付ける前は 13 件、付けた後は 12 件です。
- 付ける前の `kakari.js narabi` で「済み」の無い行を数えると 13 でした。付けた後は、同じ数え方でも、列の JSON で `sumi` の無い項目を数えても 12 です。

**commit・版・門**
- この紙は列に印を付けるだけで、koushu-handan の本体は直していません。そのため clone（wt/1）での commit と push は無く、commit hash も版もありません。
- 門は (1) だけ見ました。`core.hooksPath` は `.githooks` で合っています。
- (2)〜(4) は、commit も push もしていないので走らせていません。
- settings・hook・許し・stable タグには触っていません。消したファイルもありません。

残り0件

確かめ：今回の印は koushu-state の列にあり、wt/1 の clone の中には跡が残りません。そのため次の一行は、使った kakari.js の構文が壊れていないことしか確かめられません。1268 の印そのものの証は、上の narabi.json の読み直し（`"sumi":{"at":1798781493}`）です。
確かめ：node --check C:/Users/kokoa/.claude/kakari.js
出るはず：通る
MARK: OWARI
