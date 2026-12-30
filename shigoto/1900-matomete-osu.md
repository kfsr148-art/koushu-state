# 紙 1900：この機が空いている間に、溜まった commit を全部押す（紙 1899 の続き・印：優先）

- 見：nidaime:kekka/1899-kagi-modosu.md で、鍵は移せて、stash の所でほかの紙の書きかけを巻き込むと見張りが止めたのを見た。その相手の紙 1893・1894・1895・1897 は 16:31 までに全部閉じた。iki/iki.json（16:59）で走っている紙は無い。
- 本人の頼み：止まらないように見張る。溜まった物を公開の置き場へ入れる。
- 動：#btnOmosa
- 版：紙 1896 の commit の中で、もう一つ上げてある（v416）。この紙では上げない。
- 検：動かす物を見ている検査は 1896 の commit の中で合わせてある（panel-check.js 9 か所）。

## する事
1. 走っている git と、koushu-handan の写しを触っている紙を数える。この紙のほかに在れば触らず、名を書いて閉じる。
2. 作業木の書きかけを一本ずつ見る。中身が origin/main の履歴のどれかの版と一字も違わない物（取り込みの途中で書かれた物）だけを、控えを `~/.claude/nidaime-jobs/1900-matomete-osu/` に取ってから、道を名指しした `git stash push -- <道>` に入れる。合わない物は触らず、名を並べる。沖縄の表 `w1868-mimi3/kaeri/okinawa.tsv` は触らない。
3. origin/main を取り込む。`local-run.ps1` で裏に回し、`kumo-set.ps1` で待つ。頭に `timeout` を付けない。
4. 次の 13 個の中身が main に入っているかを見る：09363de76・01183c227・b5438297c・3ce98764f・ebbefb271・26470366e・cfea9ccc0・3764c7dea・18355a33a・5ef63b0bc・ec78a3e1f・cd815b396・e4117c4d8。18355a33a（紙 1889 の `w1889-kazoe/`）は main から外れているので、reflog から見て `cherry-pick` で足す。
5. `push-mine.ps1` を同じく裏で一回走らせる。押せたら、origin/main に載った番号と、公開の `panel-ver.txt` が 416 になった刻を書く。
6. 押せた後の雲の検査が赤なら、赤の字を書く。

## 守る事
- `reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。鍵も stash も控えも消さない。
- 門や見張りに断られたら別の道で通さず、出た字を書いて `MARK: TOCHUU`。
- 13 個とも origin/main に在り、公開の版が 416 なのを見た時だけ `MARK: OWARI`。
