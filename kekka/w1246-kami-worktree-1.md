# kekka w1246-kami-worktree-1.md

2026-12-31 16:37 / machine: second

済み

w1246-kami-worktree-1：worktree・全 500 件

**読んだ件数 500／残した件数 44／開いた件数 42（開けなかった 2）／選んだ数 10**

結論：500 件のうち、私たちの回し方で効く物を 10 個選びました。一番効くのは、push-mine.ps1 が rebase する前に、作業場どうしの枝のぶつかりを `git merge-tree` で読むだけで見ておく手です。もう一つ、作業場 6 に 16 時間前の錠ファイルが今も残っていました。今の片付けの手が見ていない所です。

## 数えの突き合わせ
- origin/main の `reports/horidashi/okiba/items-0099.jsonl` を `git show` で読みました。500 行すべてがこの回（runId `2026-12-31T00:10:28.923Z`）の行です。1 件目は `3e5137aa1e84`、500 件目は `10311bf303fd` で、紙と合います。
- q の内訳は「claude worktree」440・q の無い行 29・「tag:claudecode worktree」31 で、これも合います。
- `ichi.drop` は 36 件で、残りの 464 件を 232 件ずつ 2 組に分けました。
- `reports/horidashi/hori/state.json` の done は true です。今の中身は後の回（overconfident）の物です。
- 作業場の `core.hooksPath` は `.githooks` でした。
- fetch・掘り出し・`--plan`・commit・push はどれもしていません。版も上げていません。

## ichi.drop の 36 件（外された訳）
- 3e5137aa1e84：Windows で動かない（Mac だけ）
- cf43175fab23：同じ題が先に入っている（ccd47416eb62）
- 983f8d144552：同じ倉 anthropics/claude-code が先に入っている（6484fdb70fc6）
- 0b74ede8cdf9：同上
- d4fa7784ae4e：Windows で動かない（Mac だけ）
- 0e55037d04f8：Windows で動かない（Mac だけ）
- 59b0533006f5：Windows で動かない（Mac だけ）
- 34cb5cbbab86：Windows で動かない（Mac だけ）
- 8b57891cbf81：Windows で動かない（Mac だけ）
- f9c593523dac：同じ題が先に入っている（aa40bbe1632f）
- dde70b551bff：同じ倉 anthropics/claude-code が先に入っている（6484fdb70fc6）
- edab52a0585d：Windows で動かない（Mac だけ）
- 809eb945f1be：Windows で動かない（Mac だけ）
- 51f8d05d0e0f：Windows で動かない（Mac だけ）
- 23dd7bd8a4a7：Windows で動かない（Mac だけ）
- bbd89416fa00：Windows で動かない（Mac だけ）
- dae7d74ff046：Windows で動かない（Mac だけ）
- a83c81765e55：Windows で動かない（Mac だけ）
- 0fd4697decd2：同じ倉 anthropics/claude-code が先に入っている（6484fdb70fc6）
- a7995d90c2f9：同上
- f963f2def453：同上
- 77ad83f043f9：同上
- bfcad3594116：同上
- 445f791a5568：同上
- 7bcd179b76cc：同上
- 52733fb5ec9d：同上
- ec53d4bc2ac7：同上
- 682ac50a45df：同上
- 1bc8b06378f3：同上
- 09ed4ebca6f7：同上
- d00e43f1073b：同上
- f8774fdbb32f：同上
- 8c4ed1ad320e：同上
- 30b1239156c6：同上
- 6a76024620ee：同上
- b9b3ac5b1636：同じ題が先に入っている（85912c579c1a）

## 2. 組ごとに落とした数
説明の空・別の道具だけ・Mac だけの三つは、目で読んだうえで字の決まりで数えました。四つ目の「並べる台・宣伝」は、目で読んで分けた物です。

**組 1（232 件）：残し 25・落とし 207**
- 説明が空：5
- 別の道具だけの話（Pi・DSH・Paseo・Godot・Unity・Android など）：13
- Mac だけ：13
- 並べる台・宣伝で、困り事への具体の手が無い：176
  - 板・司令室・「働き手ごとに作業場」を出すだけの物です。
  - 二代目の wt\N・sagyouba.ps1・kakari.js と同じ働きになります。

**組 2（232 件）：残し 19・落とし 213**
- 説明が空：11
- 別の道具だけ：24
- Mac だけ：9
- 並べる台・宣伝、または同じ記事の別の言葉の版（osFoundry の merge-tree 記事の韓国語・中国語・ヒンディー語・スペイン語版など）：169

言葉が別の意味でしか使われていない物はありませんでした。

## 3. 開いた物
残した 44 件を開き、42 件は開けました。開けなかった 2 件は次のとおりで、残したまま選びには入れていません。
- d-npm `@getcollet/worktree-guard`（1c30cd3bd5e7）：403 で開けなかった
- d-npm `@joaodotwork/plantas-cli`（c788095332bc）：404 で開けなかった

頁の中の命令は走らせていません。「こうせよ」という字も頼みとしては受けていません。

## 4. 今ある物と比べて落とした物（開いた 42 件のうち 32 件）
- **今の錠・作業場の仕組みと同じ**：483ce27934e9（ジョブごとの錠と専用の作業場）、239a28230657・fda553542dbb（作業場を分けて押す流れ）
  - kakari.js と nidaime-slot-N.lock、sagyouba.ps1、push-mine.ps1 が同じ働きをしています。
- **ぶつかり見張りと同じ働き**：c43cdedbb54f agentlocks、e35bd3b48004 teamroom、8e70fc96be53 lanekeeper、61d75f94a7e4 Foremerge、49bc6e7d844f Clash、ed6d78035f8e mergeahead、218e08cf2c49 gitguardex、40abed77b167 git-stint
  - `~/.claude/hooks-w1166/butsukari.js`（写し・まだ入れていない）と同じ働きです。
  - mergeahead と gitguardex は Windows に対応していません。
- **本体の clone に触らない守りと同じ**：3db77fcba107 agent-worktree、5700d3be2e53 worktree-supervisor、c5b96fda12c2 onetree、8419f56bc190 workgate、5acd87e5d864 orca-flow、40990c3e49cd kavach
  - 紙の決め（本体の clone で編集しない）と hooks-w1166 の見張りに当たります。多くは Windows で動きません。
- **片付けで消す物**：c09268011cfd・285775a5f14f mopup、571433714393 Lopper、ee901f684f61（月一回の片付け）
  - 「ファイルを消さない」の決めに当たります。
  - 残りの数え上げは、前の回の w1246-kami-handoff-2 で選んだ物と同じ働きです。
- **重い命令を順番にする物**：7236c688fab8 hogtop、09eec81c47f0 CPUPlumber
  - どちらも Windows で動きません。block-wait.js と heavy-local.js がもう在ります。
- **ポート・Docker・.env・node_modules の物**：388d5ac05d2f workz、4a64fbd4346b portlock、8ccfe6fdc338、04210dfa3c59（議論だけ）
  - 本体は一枚の html で、どれも使っていません。
- **使っていない機能の物**：cd2c0ed0a9d3（`.worktreeinclude` と .env）
  - `claude --worktree` を使っていません（nidaime-shigoto.ps1・kakari.js の中に 0 か所）。
- **雲の検査と同じ働き**：aecbb26fbe9e pytxo（使い捨ての作業場でまとめて試す）
  - 雲の check-all（作法18）と同じです。
- **枝の取りと同じ働き**：749ad67678a8（作業場ごとに枝を取る）
  - kakari.js の札の取りと同じです。

前の回の選び（kekka の w1194・w1246 の kami など）と同じ id や名前は、ありませんでした。

## 5. 選んだ 10 個（良い順）
使うかは本人が決めます。どの台にも入れていません。

### 1. 作業場どうしの枝のぶつかりを、rebase の前に読むだけで見る
- 元：d-devto a480ba61ed3a
- 良くなる事：
  - `git merge-tree --write-tree --name-only <A> <B>` を枝の組ごとに打ち、終わりの番号を見ます（0 ならぶつからず、1 ならぶつかる）。
  - wt\N の枝が main に対しては綺麗でも、互いにはぶつかる事が、push-mine.ps1 の rebase より先に分かります。何も書き換えません。
  - 今の push-mine.ps1・git-push.ps1 には merge-tree が 0 か所です。butsukari.js は同じ clone の中しか見ません。
- 手間：小（道具は入れず、git 2.38 以上の命令だけ）
- 危ない所：
  - 空の一覧を綺麗と読まないように、と元に書かれています。
  - 枝の組の数は、本数の 2 乗で増えます。

### 2. 残った錠ファイルを「その git が死んでいる時だけ外す」判定を、作業場の側にも広げる
- 元：d-qiita b06e2c5264b9
  - 中身：`claude -w -p` の後に作業場の錠が残る件です。錠の pid が生きていない事を確かめてから外す、という台本が載っています。
- 良くなる事：
  - いま `koushu-handan/.git/worktrees/6/` に `index.lock` と `info/sparse-checkout.lock` が残っています。どちらも 12-31 00:23 の物で、見た時は 16:40 でした。前の回の kekka（1947・1978・1995）にも、同じ「File exists」の止まりが何度も出ています。
  - git-push.ps1 の古い錠の片付け（何分前の錠か・走っている git の本数を見る）は、本体の `.git\index.lock` だけを見ています。
  - sagyouba.ps1 が見る錠の一覧に `sparse-checkout.lock` は入っていません（0 か所）。
- 手間：小
- 危ない所：
  - 錠を外すのは「ファイルを消す」です。入れるかどうか、外すのか知らせるだけにするのかは、本人が決める所です。
  - 走っている git の錠を外すと、index が壊れます。

### 3. 作業場を消したり使い回したりする前に、そこにしか無いファイルを数える
- 元：d-gh-token 387c810d14ba wt-lastcopy
- 良くなる事：
  - 無視されたファイルや追跡されていないファイルのうち、消すと最後の一つが無くなる物を、読むだけで出します。
  - 中は `git worktree list --porcelain -z` で、CLI・PreToolUse の hook・MCP の三つがあります。
  - 紙の決め（書きかけは残して答えに書く）で wt\N に残った物を、sagyouba.ps1 が作業場を使い回す時に失わずに済みます。
- 手間：小〜中（Python・MIT。hook の例に Windows の道が載っています）
- 危ない所：
  - Windows で動くとは書かれていません。
  - まだ若い倉です（commit 4 件・星 0）。

### 4. 作業場から共通の `.git`（config・hooks）へ書けてしまう件を見張る
- 元：d-qiita 053693e73d2f
- 良くなる事：
  - 作業場の `.git` は本体の `.git` を指します。そのため、働き手が共通の config や hooks を書き換えると、全部の wt\N に効いてしまいます。
  - `git rev-parse --path-format=absolute --git-common-dir` で場所を取り、押す前に共通の config と hooks の写しの印を比べれば、書き換えが分かります（読むだけ）。
  - 元の記事が勧める sandbox の denyWrite は、settings.json に 0 か所でした。
- 手間：中
- 危ない所：
  - 見張りの決めは本人だけが変えられる所です。読むだけの比べに留めます。
  - 元は macOS で確かめた物です。

### 5. 作業場で走る台本が本体の clone に書かないか、道の決め方で確かめる
- 元：d-qiita 1ac643960e97
- 良くなる事：
  - 書き先を絶対の道・`__file__`・cwd・環境の値のどれで決めたかによって、作業場から本体の作業ツリーを書き換えてしまう、という件です。終わりの番号は 0 のままでした。
  - Windows 11 で確かめた記事です。ドライブ文字の道を grep で探し、`git rev-parse --show-toplevel` と合わなければ止める、という手が載っています。
  - 「本体の clone で編集しない」の決めを、台本の側からも守れます。
- 手間：小
- 危ない所：
  - 拾った道を直すのは書き換えになるので、別の枠になります。

### 6. 同じ作業コピーで index も分け合っている件の守り
- 元：d-qiita 10f74951efd6
- 良くなる事：
  - 二つのセッションが同じ作業コピーを触ると、index（stage）も分け合います。自分のファイルだけ add しても、他が stage した物まで commit に入ります。
  - `git commit --only -- <path>` と、commit の前の `git diff --cached --name-only` で防げます。
  - 窓と git-push.ps1 が同じ本体の clone で commit する所に効きます。
- 手間：小
- 危ない所：
  - `--only` は、stage 済みでも道に入らない物を置いていきます。

### 7. 作業場から出した「いつも許す」が、本体の settings.local.json に溜まる件を見張る
- 元：d-qiita 5507ebed72a1
  - 中身：公式文書の更新の解説です。作業場から出した許しの決まりが本体の `.claude/settings.local.json` に入り、作業場を消しても残る、と書かれています。
- 良くなる事：
  - 許しは本人だけが足す決めです。働き手の作業場から許しが紛れ込んでいないかを、枠の後に読むだけで比べられます。
- 手間：小
- 危ない所：
  - 二次の元が一つだけで、公式の文書とは照らし合わせていません。なので「確かめた」には数えていません。

### 8. 途中で返った枠を拾い直す時、作業場が変わっていないかを先に見る
- 元：d-gh-token dbf97f5b7835 HandoffLatch
- 良くなる事：
  - 札を残した後に作業場が変わっていたら、再開を止めます。
  - MARK: TOCHUU で列に戻った枠を、別の機械や別の働き手が拾い直す時に効きます。
  - Windows でも試した、と書かれています（Node 22・MIT・読むだけの MCP）。
  - 前の回で選んだ物は「手を離す前の数え」で、これは「拾い直す時の確かめ」なので働きが違います。
- 手間：中
- 危ない所：
  - git の命令の中身は README に書かれていません。
  - 星 1 の若い道具です。

### 9. 下請けに `isolation: worktree` を付けて、作業場を自動で分ける
- 元：d-qiita 9ee1d9363775
- 良くなる事：
  - 下請けの定め書き（`.claude/agents/*.md`）の頭に `isolation: worktree` を書けば、並べた下請けが stash・checkout・`add -A` でお互いの作業を巻き込みません。
  - いまの agents は 0 件がこれを使っていて、作業場は手で渡しています。
  - 取り込みは `git merge --ff-only`、後片付けは `git worktree prune --dry-run -v` を使います。
- 手間：中
- 危ない所：
  - 一部だけ取り出した作業場（sparse）や Windows での振る舞いは、元に書かれていません。
  - .gitignore にあるファイルは作業場に来ません。

### 10. symlink の commit を pre-commit で止める
- 元：d-qiita 16c89af7a7f7
- 良くなる事：
  - 作業場で symlink を commit したら、main の画像が自分自身を指すリンクになって消えた、という件です。
  - `git diff --cached --raw --no-renames` でモード 120000 を見つけたら止めます。
  - `.githooks` に symlink を見る所は 0 か所でした。
- 手間：小
- 危ない所：
  - Windows では symlink がまれで、効く場面は少なめです。
  - hooks を変えるのは本人の決める所です。

## 確かめた手・門
- 読むだけの git（`git show`・`git grep`・`git worktree list`）と、`~/.claude` の grep・ls だけを使いました。
- 頁は web-fetch の下請け 3 本で開き、中身の要点を返させました。下請けが出した確かめの一行は `git worktree list` で、私も作業場で打ち、作業場 13 本・錠のかかった作業場 0 本を見ました。
- commit・push はしていないので、commit の hash はありません。push-mine.ps1・pre-commit・serifu・split-build は、使う所が無かったので走らせていません。

確かめ：git grep -c 2026-12-31T00:10:28.923Z origin/main -- reports/horidashi/okiba/items-0099.jsonl
出るはず：items-0099.jsonl:500
MARK: OWARI
