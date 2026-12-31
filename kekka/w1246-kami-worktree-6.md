# kekka w1246-kami-worktree-6.md

2026-12-31 16:53 / machine: second

済み

w1246-kami-worktree-6：worktree・全 500 件

**読んだ件数 500／残した件数 33／開いた件数 33（開けなかった物 0）／選んだ数 5**

読むだけの紙なので、ファイルの変更・commit・押しはしていません。版も上げていません。

## 数えの確かめ
- `origin/main`（f0b10ea26）の `reports/horidashi/okiba/items-0104.jsonl` は 500 行あり、全部が runId `2026-12-31T00:10:28.923Z`（q は「claude worktree」）でした。
- 1 件目の id は `7f486e758def`、500 件目は `a55fa4a4f8e4` で、紙と合っています。`hori/state.json` の done は true でした。
- 作業の木には触らず、`git show` で手元の仮の置き場（`nidaime-jobs/w1246-kami-worktree-6/`）へ抜き出しました。`id・title・text・url・stars・at` だけにして、1〜250 を組 1、251〜500 を組 2 にしました。

## ichi.drop の 18 件（案にしていない・外された訳を写す）
- 「Windows で動かない：Mac だけ」の 11 件：aab4a733bb7c、de4a526ef668、4ef80eb4a96b、8b0a5793f229、94e5d05f88a7、6d17d2d9f7c0、84f1b3c505ce、ff6824efd137、5ca5c97653bd、be08a3dcc6d6、ae5acd3df402
- 「重なり：同じ題が先に入っている」の 7 件：
  - 5ace6c522bdd（先は b769cd972d56）
  - 17edea558855（先は f23f28c4a6ff）
  - e9c10bfd0c92（先は 6d39cc7ac91c）
  - 462d4fb9abf0（先は a4f55ad52e7f）
  - c5da8e0f2fe4（先は c22ba01bd69c）
  - 5cf1512c2a68（先は 032484906473）
  - 10eb56edbf83（先は 2ec1eb9d302c）

## 2. 組ごとに落とした数
**組 1（250 件）：残し 17・落とし 233**
- ichi.drop：8
- 説明が空：3
- 別の道具だけの話：8（Laravel・Unity・Zellij・fish・Apache の口・Docker の口など）
- Mac だけ：6
- 言葉が別の意味：1
- 207 件：宣伝だけの物か、「並べて回す板・GUI・指揮台」そのものの物。困り事に効く仕組みが説明に書かれていないか、二代目の作業場（sagyouba.ps1）・枠の取り（kakari.js）・押しの錠（push-mine.ps1）と同じ働きでした。

**組 2（250 件）：残し 16・落とし 234**
- ichi.drop：10
- 説明が空：1
- 別の道具だけの話：19（Convex・Elixir・Perforce・Laravel・React Native・jj・Maven・Xcode・WordPress・zsh・IntelliJ・nvim など）
- Mac だけ：9
- 言葉が別の意味：9（working tree の意味の自動 commit、名前だけが worktree の版管理、デモや練習の倉庫だけの物）
- 186 件：組 1 と同じ訳です。

## 3. 開いた物
残した 33 件は全部、GitHub の README を開いて読みました。書いてある命令は走らせていません。頁の中の「こうせよ」も頼みとしては受けていません。

## 4. もう在る物と比べて落とした物（33 件のうち 28 件）
- **今の作業場・枠の取り・押しの錠と同じ**：
  - 落とした物：git-desks 5d4f72f61f5a、parallel-claude-agents 95bfb2557a2e、claude-worktree-hub e6967885f9f0、worktree-swarm a2836c1b2516、worktree-merge-flow の合わせる列 f69879c6cf85、claude-shard 652b5f1f66c1、git-tracks af310d4c2e7d
  - 同じ働きの物：sagyouba.ps1、kakari.js、push-mine.ps1 の錠と rebase、まとめて押す w729-push-fold.yml
- **使っていない機能、または要らない物**：
  - 落とした物：worktree-env-copy 3d946bb05d54、claude-repath cc3f2a78a265、token-metrics 33761483e302、Claunch（MEMORY.md をジャンクションで分け合う）fc09cb1b625d、session-recovery 92732fc78754、git-warp b35c8a4e4baf
  - 訳：.env も開発用サーバーも無く、作業場は消さずに使い回しています。記憶を分け合うと、同時に書いた時にぶつかります。
- **消す・片付ける物**：
  - 落とした物：bonsai 10e92118cfe7、skills-branch-cleanup b74e172a4273、ai-maestro-janitor e92ae0f75fd3
  - 訳：「ファイルを消さない」の決めに当たります。読むだけの監査は、同じ回の worktree-2 の 4、worktree-1 の 3 と同じ働きです。
- **作業場の外へ書く事を止める見張りと同じ**：
  - 落とした物：wtclaude b92f12a118e8、coding-toolkit f46329ef6ad6、Cordon 72369282a7ca
  - 同じ働きの物：同じ回の worktree-2 の 1
- **前の回と同じ**：
  - 落とした物：agent-handoff 297f6dcd2920、worktree-handoff 4780e1942453
  - 同じ働きの物：w1246-kami-handoff-1 と棚 #204・#238・#346 の agent-handoff
- **もう要らない物**：batuta-mcp b5e65aae1e17
  - 訳：本人が README で「Claude Code が自分でするようになったので終えた」と書いて閉じています。
- 同じ回のほかの紙（worktree-1〜4）が選んだ物とも突き合わせました。同じ働きの物はここに入れていません。

## 5. 選んだ 5 個（良い順）

### 1. 下請けどうしのぶつかりを、見張りが見分けられるようにする（agent_id）
- **元**：scottf007/worktree-write-guard（GitHub・`487c2ef7ebce`）
- **何が良くなるか**：
  - `hooks-w1166/butsukari.js` は持ち主を「枠＋session_id」で決めています（43〜49 行）。
  - 下請けは親と同じ会話の中で動くので、一人の働き手が出した下請けどうしはみな「自分」に見え、同じファイルを書いても止まりません。
  - 元の物は、hook に渡る JSON の `agent_id`（下請けの中でだけ入る）で窓と下請けを分けています。これを持ち主に足せば、作法48 の「下請けを同時に回す」で起きるぶつかりも、書く前に止まります。
  - あわせて元の物は、「下請けの中では hook が黙って効かない事がある」という Claude Code の課題 #23889 を挙げています。そのため、入れる前に、hook が下請けの中で本当に呼ばれるかを記録だけの hook で確かめる手順を置いています。今の見張りはどれも `agent_id` を見ていないので、この確かめも要ります。
- **手間**：小（butsukari.js の持ち主の決めに一つ足す）
- **危ない所**：
  - 下請けは commit をしないので、下請けの札は 90 分の刻切れまで残ります。その間、窓が自分の下請けの書いたファイルに触れなくなります。「同じ会話の親は下請けの札を引き継げる」の一行が要ります。
  - `agent_id` の有無は Claude Code の版で変わるかもしれません。

### 2. 「熱いファイル」は一本ずつにして、出す前に重なりを機械で見る
- **元**：
  - NeuraCerebra-AI/openweft（GitHub・`58414b8582d7`）：熱いファイルは、触るファイルの書き出しが重ならなくても一本ずつにする
  - greeun/claude-work-orchestrator（`20cb83162d0e`）：触る所を先に書いて借り、重なる間は出さない
  - marshallguillory86/parallel-sessions（`0c3282bdd3eb`）：持ち場が重なれば分けて出す事を断る
- **何が良くなるか**：
  - 今は、重なりが分かるのは終わった後だけです（push-mine の終わりの番号 7「先に入った commit と同じファイル」）。それまでの一枠分の仕事が無駄になります。
  - kakari.js には、紙が触るファイルを持つ欄がありません。紙に「触る:」の一行を書かせ、出す前に、走っている紙と比べられるようにします。
  - そのうえで koushu-handan.html・ver.txt・check.js・CLAUDE.md・voice-used.txt を「熱いファイル」とし、二本を同時に出さないようにします。
- **手間**：中（kakari.js の出し方と、紙の形の一行）
- **危ない所**：
  - 書き出した物と実際に触る物はずれます（openweft 自身がそう書いています）。終わりの番号 7 は最後の網として残します。
  - 熱いファイルを広く取りすぎると、同時に回せる本数が落ちます。

### 3. Claude Code が自分で作る worktree を、二代目の形に合わせる hook（WorktreeCreate・WorktreeRemove）
- **元**：
  - ReubenBeeler/WorktreeCreate-hook（`9259034e717a`）：無くなる物があれば作業場を消さずに残す
  - jamessoubry/claude-worktree-hooks（`83dfd538970f`）：作業場の道を hook が返す
  - rhombus-rocks/worktree-paths（`d43a272d297e`）：元のままだと `.claude/worktrees/<名>` に `worktree-<名>` の枝で作られる、と書いている
- **何が良くなるか**：
  - 同じ回の worktree-1 の 9（下請けに `isolation: worktree` を付ける）を入れると、Claude Code が wt\N の中にもう一つ worktree を作ります。
  - その作業場は sparse にならず全部を取り出すので、声のファイルまで来ます。sagyouba.ps1 の錠と印の外にもできます。
  - hook で「sparse の最小の形・置き場所・消さない」を決めておけば、どちらの仕組みにも揃います。
- **手間**：中
- **危ない所**：
  - hooks の設定を足すのは本人の手です。
  - WorktreeCreate が道を返さずに落ちると、下請けが起きません。
  - 消す側は何もしない形にしないと「ファイルを消さない」に当たります。何もしない形にすると、作業場が溜まります。
  - 元の物は、`claude rm --force-remove-worktree` が hook を通らないと書いています。

### 4. どの紙のどの会話が wt\N を使ったかを、読むだけで並べる
- **元**：
  - MorpheusDreamWorld/claude-code-worktree-gui（`4462c6728888`）：git・CLI・Desktop・ディスクの食い違いを、直さず色付きで並べる
  - FelixDombek-TomTom/gwt-ls（`2eb624bcc315`）：作業場ごとの最後の会話を出す
  - LiuShiyuMath/worktree-session-map（`f63a8020dc37`）：会話が一つも付いていない作業場を印にする
- **何が良くなるか**：
  - 一つの wt\N は多くの紙が順に使います。途中で返った紙や、身に覚えの無い書きかけが出た時に、どの会話がそこで動いたかが一目で分かります。
  - 突き合わせるのは、sagyouba の印・git の HEAD と枝・`~/.claude/projects` に会話が在るか・ディスクに在るか、の四つです。
  - 元の物と同じく、直さないで読むだけにします。
- **手間**：小〜中（読むだけの node 一本）
- **危ない所**：
  - 会話の記録の中身には秘密が入り得ます。番号と道だけを出し、中身は写しません。
  - 同じ回の worktree-4 の 6（働き手が置いていった物を証拠つきで出す）とは一部重なります。

### 5. 働き手が本の clone（koushu-handan）の枝を切り替えるのを止める
- **元**：
  - Forcharc/claude-config-shared（`b445059721be`）：見張りの二つ目が、本の作業コピーの枝の切り替えを断る
  - nicolas-rabault/worktree-merge-flow（`f69879c6cf85`）：合わせる途中でない時に、合わせる先の枝への書き込みを止める
- **何が良くなるか**：
  - block-wait.js が止めているのは koushu-handan への「--hard でない reset」だけです（枠 893）。
  - `git -C …\koushu-handan switch・checkout・rebase` を、作業場の働き手（cwd が nidaime-jobs の下）が打つのは止めていません。git-heavy.sh も通すだけです。
  - これを打たれると、本の clone から切ったすべての作業場の土台が揺れます。同じ回の worktree-2 の 1 は「書き込み」を見る物で、git の命令は見ていません。
- **手間**：小（block-wait.js に一つ足す）
- **危ない所**：一代目の窓が本の clone で打つ物まで止めないよう、働き手かどうかの見分けが要ります。

## 付記（案ではなく、読んでいて見つけた事）
butsukari.js 46 行で枠の番号を取る正規表現 `nidaime-jobs[-\\/]+([0-9]{1,5}[a-z]?)-` は、名前が数字で始まる作業ディレクトリしか拾えません。この紙のような `w1246-kami-…` の名前では枠の番号が取れず、`mado`（窓）として扱われます。会話ごとの見分けはそれでも効きますが、同じ枠の前の走りの札を自分の物と見る決め（59 行）は効きません。

## 走らせた物・門
- 読むだけの `git show`・`git ls-tree`・`gh api …/readme`（33 件）と、`grep`・`node -e` での数えだけです。
- 掘り出しは走らせていません（`--plan` も）。fetch・commit・押しもしていません。commit が無いので、commit の前の門は使っていません。`core.hooksPath` は `.githooks` でした。

確かめ：git grep -c 2026-12-31T00:10:28.923Z origin/main -- reports/horidashi/okiba/items-0104.jsonl
出るはず：500
MARK: OWARI
