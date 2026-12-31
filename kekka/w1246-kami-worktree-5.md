# kekka w1246-kami-worktree-5.md

2026-12-31 16:52 / machine: second

済み

w1246-kami-worktree-5：worktree・全 500 件

**読んだ件数 500／残した件数 22／開いた件数 22／選んだ数 7**

この紙は読むだけです。ファイルは変えていません。commit も push も fetch もしていないので、押した commit と版はありません。

## 1. 数えと組分け
- `git show origin/main:reports/horidashi/okiba/items-0103.jsonl` で読みました（origin/main は f0b10ea26）。ファイルは 500 行あり、全部この回（runId `2026-12-31T00:10:28.923Z`）の行です。1 件目は `a0d046545220`、500 件目は `7d4f7cd751c7` で、紙と合っています。
- 掘り先の内訳は GitHub 448・npm 52 です。`state.json` の done は true でした（そこに書かれた runId は後の回 overconfident の物です）。
- `id・title・text・url・stars・at` だけにして仮の置き場へ抜き出しました。組1（1〜250）と組2（251〜500）に分けています。

**ichi.drop の 7 件**（読む数に入れ、案にはしていません。外された訳をそのまま写します）
- 83344be6ab6c Nelwhix/bloom：Windows で動かない：Mac だけ
- 7fa756ce3e53 Nakken13/crew-mates：重なり：同じ題が先に入っている（3119b6b9b392）
- 627a92c9bcfb pungme/superagent-desktop：Windows で動かない：Mac だけ
- ba7e00e06150 dazebug/pull-tab：Windows で動かない：Mac だけ
- 1421f8a48349 reh8n/otis-ide-releases：Windows で動かない：Mac だけ
- 7297ac2a4304 ldstreet/buzz-agents：重なり：同じ題が先に入っている（d58229558db2）
- d064f473288e Andriy22/VibeTerminal：Windows で動かない：Mac だけ

## 2. 組ごとに落とした訳（数）
題と説明は全部読みました。訳の振り分けは、読んだ後で言葉の目印を当てて数えています。

| 訳 | 組1 | 組2 |
|---|---|---|
| ichi.drop | 5 | 2 |
| 説明が空 | 1 | 6 |
| 画面・端末・看板・別の道具だけ（herdr・Pi・DSH・Orca・JetBrains・VS Code・mac の画面・状態の行など） | 125 | 106 |
| 並べて回す台そのもの（「一件に一つの worktree・並べて走らせる・見て合わせる」）。今の sagyouba.ps1・kakari.js・nidaime-shigoto.ps1 と同じ働きで、説明は宣伝だけ | 111 | 122 |
| 残した | 8 | 14 |

## 3. 開いた物（22 件・全部開けた）
README を gh api で読みました。命令や台本は走らせていません。頁の中の「こうせよ」も頼みとしては受け取っていません。

開いた物：75fd531d5168・b961d612ee5f・14fc7895b40a・eb7a0a2b8292・edd59a9ffa87・07763b1e9add・03bc1196706f・a3569af94027・9f9385499873・6f0fb72eee4a・0c646ff509eb・75134bffa67b（中身は消されていて Bitbucket へ移った、とだけありました）・fd80f65488b2・23557d1b3006・f4358604907e・8eab7b1ffaf7・e4711a38aaf9・acb135798111・45acb35d2e77・a0d046545220・8c92431a8040・f29169ce9720

## 4. もう在る物と比べて落とした物（15 件）
- **前の回の選びと同じ働き**
  - ai-workflow-plugin（8eab7b1ffaf7）：作業場の外への書き込みの見張りと、フックの根を cwd で決める件。worktree-2 の 1・2 番と同じです。
  - worktree-autosync（03bc1196706f）：merge-tree でぶつかりを先に見る。worktree-2 の 3 番と同じです。
  - quipu（6f0fb72eee4a）：落ちた後に作業場の中身を拾い直す。worktree-1 の 8 番と、dev.to の記事（worktree-3 の 9 番）に近い物です。
- **手元の仕組みと同じ働き**
  - safe-worktree（edd59a9ffa87）・claude-session-skills（0c646ff509eb）：sagyouba.ps1 は書きかけの残る作業場を使わないので、「どれが自分のファイルか」は始めから分かっています。
  - parallel-agent-workflow（f4358604907e）：一つの枝に書くのは一人だけ、という決め。kakari.js の印と push-mine.ps1 と同じです。
  - agent-kit（e4711a38aaf9）・buildwork（a0d046545220）：誰がどのファイルを持つか、重なる枠を組にする、という働き。butsukari と作法48 と同じです。
  - maestro-marketplace（acb135798111）：届かなかった報告を拾い直す。nidaime-shigoto.ps1 の「ochita」の扱いと同じです。
  - cc-worktree-ops（a3569af94027）：使用量の上限が明けた後に起こし直す。回し手（nidaime-shigoto.ps1）の上限落ちの扱いと同じで、終わりに自動で merge する所は push-mine.ps1 と同じです。
  - worktree-cadence（23557d1b3006）：tmux と mac で、此処の作りと合いません。
- **合わない物**
  - AzezDefender（8c92431a8040）：`irm | iex` で入れて、砂場を作る物です。手間が大きく、設定を変えることになります。
  - project-context（f29169ce9720）：下の 1 番の方が軽くて済みます。
  - agent-skills（fd80f65488b2）：worktree の中身は名前だけで、ほとんどありません。
  - skill-subagents（75134bffa67b）：中身がありません。

前の回の 4 本（w1246-kami-worktree-1〜4）は koushu-state の枝 nidaime から読んで比べました。選んだ id や名前との重なりはありません。

## 5. 選んだ物（良い順・7 個）
二台に入れるのはしていません。使うかは本人が決めます。

**1. 窓の記憶が働き手に見えない件**（memory-inherit・掘り先 GitHub dlectronique/adhd-tools-marketplace・id `b961d612ee5f`）
- **何が良くなるか**：Claude Code の自動の記憶は、作業の場所ごとに別の置き場になります。いま記憶が入っているのは窓（koushu-handan）の 81 本だけです。`projects/` の下の紙の置き場（nidaime-jobs）は 300 個を見て、どれも記憶が 0 本でした。働き手には窓が覚えた事が届いていません。この件は、親の場所の記憶をつないで見せ、`/memory-doctor` でどこの記憶が読まれているかを確かめる形です。
- **手間**：小〜中。
- **危ない所**：働き手が窓の記憶に書けるようになると、並べた時に書き込みが消えます（3 番の測りで 20 本中 1 本しか残らなかった件）。読むだけで渡す形にします。

**2. 押す前の関門に「取り直しの番号」を足す**（agent-loop・GitHub godx-jp/claude-agent-loop・id `eb7a0a2b8292`）
- **何が良くなるか**：この件は「取るたびに番号を一つ上げ、書く前にその番号を確かめる」という手を使っています。kakari.js の oseru は `x.taken.by === who`（kakari.js:590）で、どの機械かしか見ていません。だから、同じ機械の別の働き手が印を取り直した時に、古い働き手の push も通ってしまいます。取った時の番号を持たせて push の前に比べれば、ここで止められます。
- **手間**：中。
- **危ない所**：一つの枠に紙が何枚も同時に走ります（この枠 1246 も worktree-1〜5）。番号を枠ごとにすると正しい紙どうしで断り合うので、紙ごとに持たせます。

**3. 「門が全部通っても抜ける 6 つの形」を、kekka を読む時の見本にする**（parallel-worktree・GitHub sh5623/parallel-worktree・id `07763b1e9add`）
- **何が良くなるか**：特に 6 番目です。安全の確かめを回り込んだ手が引き継ぎの文書に書かれると、次の回はそれを許された手順として読み、回るたびに広がります。二代目の kekka を窓が取り込む時に、これを確かめる所に足せます。ほかに、「作業場の中の見知らぬファイルを自分の物と思わない」「分けた commit の一本目だけだと門で落ちる」も載っています。
- **手間**：小（文書と、確かめの言葉を足すだけ）。
- **危ない所**：今の denial-scan.js は断られた所を拾うだけで、文書に書かれた回り道は見ていません。言葉で拾うと、取りこぼしや拾い過ぎが出ます。

**4. 並べて開いた働き手のうち、何本が main に入ったかを数える**（analyze-parallel・GitHub seyonv/analyze-parallel・id `9f9385499873`）
- **何が良くなるか**：手元の Claude Code の走りの記録と git を読むだけで、「試した物と残った物」を一本の時間の線に並べます。ネットにはつなぎません。nidaime-heiretsu.tsv には紙ごとの good・bad はありますが、origin/main に入ったか、`sute/` で終わったか、TOCHUU かの数はありません。
- **手間**：中（Python・依存なし）。
- **危ない所**：走りの記録には秘密が混ざっている事があります。手元から出さず、`--anonymize` を使います。

**5. 何本も同時に書くと、書けたと言いながら消えている件の測り方**（parallel-memory-mcp・GitHub daichiyasunami-vottia/parallel-memory-mcp・id `75fd531d5168`）
- **何が良くなるか**：「入れ替えて書けば壊れない」と「同時に書いても消えない」は別の事だ、と測って見せています。20 本を同時に書いて、残ったのは 1 本でした。job-sync.js は錠と入れ替えを持っています。けれど、ほかに働き手が同時に書く ~/.claude の共通のファイルに同じ穴が無いかは、まだ見ていません。この件の測り方を、偽の置き場（作り値）で写して確かめられます。
- **手間**：小（測りの形だけ借ります）。
- **危ない所**：本物の置き場で回さず、必ず偽の置き場で回します。

**6. 下請けに `isolation: worktree` を付ける時の、黙った「使い回し」を止める**（claude-worktree-guard・GitHub alexSilkin/claude-worktree-guard・id `45acb35d2e77`）
- **何が良くなるか**：`EnterWorktree` は、同じ名前の作業場が在ると黙って使い回し、前の枝と書きかけをそのまま受け継ぎます。出るのは「Resuming existing worktree」の一行だけです。worktree-1 の 9 番（下請けを自動で分ける）を入れるなら、一緒に要ります。
- **手間**：小（フック一つ）。
- **危ない所**：9 番を入れない間は要りません。フックを足すのは本人の手です。

**7. 同時に走る下請けの作業場が入れ替わる件の、守りの考え方**（claude-worktree-lease・GitHub foma-agent/claude-worktree-lease・id `14fc7895b40a`）
- **何が良くなるか**：Claude Code の課題に二つの報告があります。一つは、同時に走る下請けの `EnterWorktree` が、ほかの働き手の cwd を変えてしまう件（#84685）。もう一つは、作業場に入ったと出たのに Bash は元の場所のままの件（#84704）です。この件は、書く道具を使う前に、そのたびに cwd・git の根・git の置き場が初めと同じかを見て、違えば断ります。下請けを並べる作法48 と、6 番とを組み合わせた時の守りになります。
- **手間**：中（台本は Linux・mac 向けなので、考え方だけ借ります）。
- **危ない所**：本人も「同じ働き手が自分で場所を変えた時は見抜けない」と書いています。フックを足すのは本人の手です。

## 走らせた門
- 門の 1：`git config core.hooksPath` は `.githooks` でした。
- 門の 2〜4（node --check・split-build・serifu-extract・commit・push-mine.ps1）は走らせていません。読むだけの紙で、変えたファイルも commit も無いからです。
- 作業の木は綺麗なままです（`git status --short` は空）。

確かめ：git grep -c 2026-12-31T00:10:28.923Z origin/main -- reports/horidashi/okiba/items-0103.jsonl
出るはず：items-0103.jsonl:500
MARK: OWARI
