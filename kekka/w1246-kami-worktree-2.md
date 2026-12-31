# kekka w1246-kami-worktree-2.md

2026-12-31 16:38 / machine: second

済み

w1246-kami-worktree-2：worktree・全 500 件

**読んだ件数 500／残した件数 34／開いた件数 17／選んだ数 8**

- 数えた結果は紙と合いました。origin/main（f0b10ea26）の `items-0100.jsonl` の中で、この回の行は 500 件です。1 件目は `261d5f01b04f`、500 件目は `b82e1fd6e0b1` です。q の内訳は「claude worktree」467・「tag:claudecode worktree」30・q の無い行 3 で、紙のとおりです。`state.json` の done は true でした。ただし、そこに書かれた runId は後の回（overconfident）の物です。
- この仕事は読むだけです。ファイルの変更・commit・押す・fetch・掘り出しは、どれもしていません。版の番号も上げていません。hooksPath が `.githooks` なのは確かめました。commit をしていないので、commit 前の門と push-mine.ps1 は走らせていません。

## 1. 抜き出しと組分け
- この回の行だけを `id・title・text・url・stars・at` にして、手元の仮の置き場へ抜き出しました。
- 1 組＝1〜250 件目、2 組＝251〜500 件目です。説明の長さは最大で 300 字で、空の物は 0 件でした。題と説明は全部読みました。

## 2. 落とした訳（組ごとの数）
| 訳 | 1 組 | 2 組 |
|---|---|---|
| ichi.drop（下に一行ずつ写す） | 8 | 5 |
| 別の道具だけの話（pi・DSH・Herdr・Orca・Rex・Godot・Expo・Paseo・Postgres やポートの話など） | 57 | 64 |
| 説明が短く、宣伝だけ | 5 | 17 |
| 多エージェントの箱物（並べる・板・差分を見る）。worktree の困り事への具体的な手が無く、二代目の作業場（wt\1〜12・sagyouba.ps1）と司令塔の分け方で間に合っている | 164 | 146 |
| 残した | 16 | 18 |

訳の振り分けは、手で選んだ「残す」物のほかを、言葉の目印で機械に分けさせた数です。なので境目の数件は前後します。

外された 13 件は、どれも「Windows で動かない：Mac だけ」です：2b272d39b68e、b56122e2d0e4、ec78327f61ad、651ce9527972、abe2a057c5d6、ec3e196b4096、b6d4245a7567、5e9e3d51788f、b0c0249d88d1、078cb2765760、b84652af089f、e351f7dd73b2、908f448d99ca。

## 3. 開いた頁（17 件・全部開けた）
頁は下請けの web-fetch 3 本に読ませました。そのため、下の中身は下請けの返しに頼っています。下請けは git を持たないので、確かめの命令は「なし」でした。

- Qiita：kai_kou（Windows のジャンクション）、yurukusa（#70069）、itaraiguma、genkun、Koukyosyumei、moha0918_、GYact
- GitHub：claude-code-guards、treekeep、git-grove、worktreeradar、claude-code-papercuts、worktree-handoff、agent-worktree-queue、agent-bay、claude_worktrees_panel、RawBench/claude-worktree-queue

## 4. もう在る物と比べて落とした物
- **作業場の割り当て**：sagyouba.ps1 がもうしています。使い回す決まった作業場で、錠（index.lock・HEAD.lock）や rebase の途中が残る作業場は使いません。何も消さない決めです。なので、片付けて消す道具は落としました：worktidy、claude-worktree-cleanup、claude-worktree-pruner、agent-bay の cleanup。
- **ファイルの札**：butsukari.js が同じファイルを掴む札を持っています。なので worktree-agent-coordination と kith を落としました。
- **押す時の重なりの比べ**：push-mine.ps1 が、先に入った commit と触ったファイルが重なれば 7 で止めます。
- **stash**：git-makikomi の見張りと、push-mine の autostash の数の確かめが在ります。なので claude-code-guards の stash 止めは同じ働きとして落としました。
- **選ばなかった物**：
  - git-grove（Windows は対象外と明記）、claude-code-papercuts（Windows のそのままは対象外）、agent-bay（Windows 非対応）。
  - worktree-handoff（二台で未 commit の作業を運ぶ道具。今は二台が別々の作業場で押す決めで、要らない）。
  - claude_worktrees_panel（Windows 用だが、消す・押すを中に持つ）。
- **前の回との重なり**：前の kekka（w1194-kami-1/3、w1246-kami-handoff-1〜3、w1246-kami-deadlock-overconfident、w9194-yomu-39〜43）で選ばれた id とは、どれも重なっていません。handoff-2 の 3 番「carry-on」は、手を離す前の残りの数えです。下の 4 番（消す前の監査）とは働きが違うので残しました。

## 5. 良い順（8 個）
1. **作業場の外への書き込みを止める見張り**（Qiita yurukusa「worktreeで隔離したはずが、編集が全部mainに着地していた」・掘り先 d-qiita・id `a361f6f1c048`）
   - 何が良くなるか：worktree の枝が古い origin から切られると、目当てのファイルが作業場に在りません。するとモデルが、本体の checkout の絶対の道へ黙って書き替えます（約 70 件）。記事は、Edit/Write の file_path が作業場の外なら exit 2 で止める PreToolUse を出しています。二代目では「koushu-handan そのものを触らない」が紙の字だけで、見張りが無いので、これに効きます（sumi-gate.js も butsukari.js も作業場の外への書き込みは見ていない）。
   - 手間：小（node で一本・判定は道の頭の比べ）
   - 危ない所：元の台本は bash と jq 用なので、node へ書き直しが要ります。~/.claude などの正しい書き先を通す一覧が要ります。
2. **フックが見る場所を cwd で決める**（Qiita itaraiguma「push前フックをworktree対応にする(CLAUDE_PROJECT_DIRの罠)」・d-qiita・id `9fd0b7f2420c`）
   - 何が良くなるか：CLAUDE_PROJECT_DIR は会話の始めで固定されます。そのため作業場で動く見張りが本体を見てしまい、関係の無い差分で止めたり、見るべき物を素通しにしたりします。直し方は、フックの入力の `cwd` を先に使うことです。hooks-w1166 の見張りが wt\N で正しい木を見ているかの確かめに使えます。
   - 手間：小（読み比べ一回）
   - 危ない所：記事は bash 用の例です。直すのは見張りの台本なので、作法27 の写し→直す→構文検査の手順で。
3. **取り込む前に merge-tree で、ぶつかりを先に見る**（worktreeradar・d-npm・id `bb1db0990a09`／手順は Qiita GYact・id `3cf3d39195cc`）
   - 何が良くなるか：今の push-mine はファイル名の重なりで止めるだけです。`git merge-tree --write-tree --name-only` を使えば、同じファイルでもぶつからない取り込みは通せ、本当にぶつかる物だけを先に出せます。.git へは書きません（worktreeradar は使い捨ての置き場を使う・読むだけ）。紙が重なって 7 で止まる回が減ります。
   - 手間：中
   - 危ない所：git 2.38 以上が要ります。worktreeradar は星 0・commit 5 件・Windows 対応は明記なしです。道具ごと入れず、考え方だけを push-mine に借りるのが穏当です。
4. **消す前の監査（読むだけ）**（treekeep・d-gh・id `6a2517f6b627`）
   - 何が良くなるか：`git worktree remove` が黙って消す物を、KEEP/REVIEW/SAFE に分けて出します。消す物は、無視したファイル・木の外へ出る繋ぎ（ジャンクションを含む）・どこからも届かない detached の commit・途中の rebase などです。消さない決めは変えずに、wt\N と sute 枝の残りを読むだけで数える道具として使えます。
   - 手間：小（python3 の標準ライブラリだけ）
   - 危ない所：星 0・commit 1 件で、Windows で走るとは書いていません。付いている消しを止めるフックは入れません。
5. **Windows のジャンクションで木の外まで消える**（Qiita kai_kou「Windowsのworktree削除、ネストしたジャンクションで外側まで消えていた」・d-qiita・id `21af15bbe329`）
   - 何が良くなるか：作業場の中に NTFS のジャンクションがあると、削除がそれを辿って外の中身まで消します。Claude Code v2.1.205 で直ったとあります。二代目が Windows でこの版より上かを確かめる時と、作業場の中にジャンクションを作らない決めの元に使えます。
   - 手間：小（版を見るだけ）
   - 危ない所：記事にある試し方（ジャンクションを作って消してみる）は、ここでは走らせません。
6. **枝の元（baseRef）と、隔離の穴の直り**（Qiita genkun・d-qiita・id `1dfc1d8d9a6a`／moha0918_「v2.1.222 worktree 隔離の穴が塞がる」・id `fc3e3a374f14`）
   - 何が良くなるか：
     - genkun：下請けを isolation:"worktree" で出すと、枝が遠くの既定の枝から切られ、手元の作業が渡りません（baseRef を "head" に）。
     - moha0918_：v2.1.222 より前は、Bash の道で本体の checkout へ壊す git を打てました。
   - 窓が Agent の worktree 隔離を使う時と、版の確かめに要ります。
   - 手間：小
   - 危ない所：baseRef は設定の変更なので、窓ではせず、本人が足す物です。
7. **組み合わせを試してから進める列**（agent-worktree-queue・d-npm・id `355ea1b5f2ac`）
   - 何が良くなるか：一本ずつ通った commit でも、組み合わせると壊れることがあります。使い捨ての detached の checkout で順に重ねて試し、通った物だけを fast-forward します（`--check` は確かめだけ・押さない）。雲の検査の前に、同時に入る複数の紙の組み合わせを見る案になります。
   - 手間：中
   - 危ない所：Node 22 以上・星 0・commit 2 件で、Windows の記載はありません。押す道は push-mine の一本のままにします。
8. **作業場を通して、隣の checkout に書くスクリプト**（Qiita Koukyosyumei「Claude CodeがGit Worktreeをめちゃくちゃに壊した話」・d-qiita・id `5fc18a775e5a`）
   - 何が良くなるか：worktree は木と枝を分けるだけで、ファイルの権限は分けません。`../repo/...` の相対の道を持つ build のスクリプトが、隣の本体を書き替えた例です。1 番の見張りが Bash の書き込みでは見落とす所なので、注意書きとして使えます。
   - 手間：小（注意を一行）
   - 危ない所：記事は h5i の宣伝を兼ねているので、道具は入れません。

**付記**（案ではなく、読んで見つけた事）：sagyouba.ps1 の「残っていたら使わない」一覧（`$script:SgbLeft`）に、`info/sparse-checkout.lock` が入っていません。これまでの kekka（1978・1995）では、この錠が残っていて `sparse-checkout add` が止まった回があります。

確かめ：git grep -o a361f6f1c048 origin/main -- reports/horidashi/okiba/items-0100.jsonl
出るはず：a361f6f1c048

MARK: OWARI
