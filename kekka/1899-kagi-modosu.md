# kekka 1899-kagi-modosu.md

2026-12-30 16:22 / machine: second

済み

紙 1899 は途中で止めました。鍵は移せましたが、溜まった本を stash に入れる所で見張りに止められ、取り込みも押しもしていません。

## したこと
1. **数えた物**
   - `core.hooksPath` は `.githooks` でした。
   - この機で走っている git は 0 本でした。
   - 写しを触っている `claude -p` は 5 本で、この紙も 1 本に数えています。そのうち 1895 と 1897 が動いています。
2. **鍵**
   - `.git/index.lock` は 3,801,088 バイトで、刻は 16:12:29 でした。紙 1898 の out.txt に書かれた大きさと刻と合いました。
   - 見た時は 10.8 分前の物で、git は 0 本でした。
   - 条件が全部合ったので、消さずに `~/.claude/nidaime-jobs/1899-kagi-modosu/index.lock.1898-kirareta-merge` へ移しました。移した先でも大きさは 3,801,088 です。
   - いま `.git/index.lock` は在りません。
3. **origin/main と比べた結果**（`kurabe.js`・読むだけ）
   - 一字も違わない物：書き替わった本が 118 本（`voice/advy` 115・`reports/horidashi` 2・`reports/voice-kana.tsv` 1）でした。追跡外の `reports/horidashi/okiba/items-0095〜0097.jsonl` の 3 本も同じでした。名は `same.txt` と `stash-paths.txt` に控えました。
   - 違う物はほかの紙の書きかけなので触っていません：
     - `panel-check.js`・`panel-core.js`・`panel-ver.txt`・`panel.html`
     - `parts/panel/10-head-css.html`・`20-body.html`・`30-ver.html.part`・`95-js-pullstate-tail.js.part`
     - `w1868-mimi3/kaeri/okinawa.tsv`
   - 置かれたままの `A  w1895-sudoori/README.md` も紙 1895 の物なので、そのままです。

## 止まった所（する事 3）
打った命令：
```
git stash push -u -m "紙1899：切られたmerge(紙1898)の書きかけ・origin/mainと同じ121本" --pathspec-from-file=/c/Users/kokoa/.claude/nidaime-jobs/1899-kagi-modosu/stash-paths.txt
```
見張りが出した字：
```
止めました（紙 1827 ぶつかりの見張り）：「git stash push」は、ほかの働き手の書きかけを巻き込みます：wt-hakaru.sh（働き手 w1893・会話 197f… が 12-30 16:14 に触った・まだ commit 前）、tameshi.js（働き手 w1894・会話 0faf… が 12-30 16:07 に触った・まだ commit 前）、tomeru-mono.md（働き手 w1897・会話 fc14… が 12-30 16:12 に触った・まだ commit 前）、dashi.js（働き手 w1897・会話 fc14… が 12-30 16:12 に触った・まだ commit 前） ほか 19 件。自分の書いたファイルを名指しで git add <道>・git commit -m … -- <道> にしてください（重い git は git-heavy.sh）。次の手：別のファイルから進める／数分後にもう一度（相手の commit で外れる・相手が 30 分動かなければ外れる・長くても 90 分）。自分のファイルだけ名指しで add・commit するのは止めない。
```
- 道の一覧はファイルで渡しているので、実際には 121 本しか stash に入りません。それでも、見張りは書きかけ全体を巻き込むと見て止めました。
- 紙と CLAUDE.md の決めに従い、別の書き方では打ち直していません。
- このため、する事 4（取り込み）・5（cherry-pick）・6（push-mine.ps1）は打っていません。

## 九つの commit の居場所（読むだけで見た）
- 09363de76・01183c227・b5438297c・3ce98764f・ebbefb271・26470366e・cfea9ccc0・3764c7dea の 8 つは、手元の main に在ります。origin/main には在りません。
- **18355a33a（1889）は、手元の main にも origin/main にもありません。** 別の枝に在るのか、番号が替わったのかはまだ見ていないので、続きで中身から探す要があります。
- origin/main はまだ `7da22218a` です。HEAD は `ebbefb271` で、枝は main の上です。

## 門と結果
- hooksPath：`.githooks` で合格です。
- `node --check`：この紙で作った `kurabe.js` は通りました。写しの中の .js には触れていません。
- split-build と serifu-extract：部品にも台詞にも触れていないので、走らせていません。
- commit：していないので、commit の番号はありません。
- push-mine.ps1：走らせていません。
- 版：変えていません。

## 残り4件
1. 見張りの「ぶつかり」が外れた後に、121 本を名指しで stash に入れる。見張りの字では、相手の紙が commit するか、30〜90 分たてば外れます。それとも、見張りが `--pathspec-from-file` を読めるように直すかを決めてください。
2. origin/main を `local-run.ps1` で取り込む。
3. 九つが main に入っているかを中身で見る。18355a33a はどこに在るかを探す所からです。落ちている物は cherry-pick で足す。
4. `push-mine.ps1` で押し、origin/main に載った番号を見る。

MARK: TOCHUU
