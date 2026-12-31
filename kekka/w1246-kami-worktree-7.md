# kekka w1246-kami-worktree-7.md

2026-12-31 17:01 / machine: second

済み

w1246-kami-worktree-7：worktree・全 500 件

**読んだ件数 500／残した件数 20／開いた件数 20／選んだ数 8**

読むだけの紙なので、ファイルを変えず、commit も push もしていません。origin/main は `f0b10ea2` のまま読み、fetch はしていません。版は上げていません。作業場（wt\11）は手つかずで、`git status` は空です。手元の仮の置き場は `~/.claude/nidaime-jobs/w1246-kami-worktree-7/tmp` です。

## 数え合わせ
- origin/main の `reports/horidashi/okiba/items-0105.jsonl` は 500 行で、runId `2026-12-31T00:10:28.923Z` の行も 500 件ありました。q の内訳は「claude worktree」495（d-gh-token）と「q 無し」5（d-devto）です。
- 1 件目は `08fcbc90b4a6`、500 件目は `695f6df5261c` で、紙と合っています。`state.json` の done は true でした。
- 門の確かめ：`core.hooksPath` は `.githooks` です。commit をしないので、ほかの門は回していません。

## ichi.drop の 19 件（案にしない・外された訳を写す）
- 15 `ad2235133051` Windows で動かない：Mac だけ
- 100 `16f3ccf79783` 重なり：同じ題が先に入っている（63781e84a0af）
- 105 `f86bb9dd651f` 重なり：同じ題が先に入っている（885ac8424f0f）
- 113 `ab4f1dbac150` Windows で動かない：Mac だけ
- 160 `ac8310bcb3c5` Windows で動かない：Mac だけ
- 188 `c8f1af8c43a3` 重なり：同じ題が先に入っている（98bbc34c83d0）
- 201 `67a12e4474d1` 重なり：同じ題が先に入っている（64ea9ff0b5bb）
- 202 `f51b8db2aef4` 重なり：同じ題が先に入っている（88ce6e423c67）
- 233 `1c7a4d4bd32b` 重なり：同じ題が先に入っている（543750c696bc）
- 251 `fd6e3ecf53c7` 重なり：同じ題が先に入っている（2f580f3182a0）
- 259 `36bb9ca4b170` 重なり：同じ題が先に入っている（d9440cf1caf4）
- 317 `e25948c87b0e` 重なり：同じ題が先に入っている（842af67e0715）
- 340 `6665ba83c269` Windows で動かない：Mac だけ
- 351 `9f30e4bbd1f9` Windows で動かない：iPhone・iPad だけ
- 354 `cc40d3e8945c` Windows で動かない：Mac だけ
- 441 `4d3bb086d31b` Windows で動かない：Mac だけ
- 451 `dccb441e914d` Windows で動かない：Mac だけ
- 472 `701943bba94e` 重なり：同じ題が先に入っている（7a900f3700ee）
- 488 `3579db47e636` 重なり：同じ題が先に入っている（7a900f3700ee）

## 組ごとの読みと落とした数（題と説明は全部読んだ）
- **1 組（1〜250 番・drop を除く 241 件）**：残したのは 12 件、落としたのは 229 件です。
  - 説明が空：4 件
  - 225 件：作業場を作って並べて起こす道具、画面で束ねる道具（TUI・机の上の画面・VS Code）、こちらに無い道具だけの話（tmux・Docker・Linear・Jira 等）、中身の薄い宣伝の物です。どれも二代目の今の仕組み（sagyouba.ps1 の作業場 wt\1〜12・錠・汚れの見分け、push-mine の rebase）に無い働きを足しません。この 225 件は一つの組にまとめて数えたので、理由ごとの数には分けていません。
- **2 組（251〜500 番・drop を除く 240 件）**：残したのは 6 件、落としたのは 234 件です。
  - 説明が空：19 件
  - 215 件：1 組と同じ理由です（この 215 件も理由ごとには分けていません）。
- 言葉が別の意味でしか使われていない物はありませんでした。どの行の worktree も git worktree の意味です。

## 開いた 20 件と、開いた後に落とした物
README は `gh api` で読みました。dev.to の 2 本は下請けに読ませた要約で、元が一つなので「確かめた」には数えていません。

開いた後に落とした物：
- polywave `1a1561fa5b7a`：触るファイルを重ねないように割る働きが、作法48 と前の回の yomu-39 で選んだ物と同じです。
- gitplus `f567a19da977`：道の取り合いを止める働きが、入っている butsukari.js と同じです。
- 10heros `3d880f884002`：「汚れたまま・押さないまま終わらせない」働きが、sumi-gate と、外の台本が押せたかを見る仕組みと同じです。
- shared-ai-workflow-kit `b5960837d6cc`：手番の区切りの写しが、sumi-gate の刻で見分ける働き（mtime ≥ t0）と同じです。
- work-unattended `e141cdab64ef`：無人で回す働きが、今の nidaime-shigoto のほうが進んでいます。
- launchstack claude-shell-toolkit `cd795ced6fab`：wt-guard の働きが下の 1 と同じで、壊れた作業場の見分けは sagyouba.ps1 と同じです。
- parallel-code `e32ecba23c04`：Mac・Linux だけの画面です。
- parallel-agent-worktree-skill `01cef99db3c2`：「働き手の要約だけで取り込まない」は作法63 と同じです。
- claude-permissions-auditor `63b28263dd37`：wt\1〜12 のどれにも `.claude/settings.local.json` が無く、今はずれが起きる物がありません。
- dev.to `f6c6684a1bbc`：自社の道具（ga）の宣伝で、素の git での確かめが書かれていません。

## 選んだ物（良い順・8 個）
二台に入れるのはしていません。使うかは本人が決めます。

1. **自分の worktree の外を書き替えるのを断る PreToolUse の見張り**（掘り先 GitHub・iwaiwang/claude-hook・id `890294d24946`）
   - 何が良くなるか：Edit や Write の道が今の木（作業場）の外なら断ります。元の写しを直に書くのも断れます（block-main-repo）。いまの「自分の clone だけで書く」は頼み書きの言葉だけで守っていて、見張りがありません。butsukari.js は同じ道の取り合いしか見ません。
   - 手間：小（考え方だけ借りて node で 30 行ほど。元は sh と jq）
   - 危ない所：`~/.claude/nidaime-jobs/<枠>` の仮の置き場のように、正しく外へ書く所を許す一覧が要ります。Bash で書く物は拾えません。断り過ぎると働き手が止まるので、まず警告だけ（下の 5）から始めるのが安全です。
2. **作業場を切った直後に「元から通るか」を先に一回見る**（掘り先 GitHub・Charpup/using-git-worktrees・id `bf29e092e713`）
   - 何が良くなるか：作業場を切った直後、直す前に `node --check` や `split-build check` などを一度回して控えます。「自分が壊した」のか「origin/main が元から壊れていた」のかを見分けられ、前へ直す時に迷いません。
   - 手間：小（sagyouba.ps1 の Start-SagyoubaEda の後か、頼み書きの一行）
   - 危ない所：重い検査は作法18 で雲です。手元で回すのは構文の検査だけに絞ります。
3. **並べた働き手が共通の状態ファイルを上書きし合うのを、会話ごとの名前で避ける**（掘り先 GitHub・paulosalvatore/ralph-loop・id `60ad68758eaf`）
   - 何が良くなるか：元は、一つの状態ファイルを同時に動く会話が上書きし合った不具合を、ファイル名に会話の番号を入れて直しています（元の課題 anthropics/claude-code#26514）。こちらの `~/.claude` には、並べた働き手が書くファイルがあります（`job-steps.txt` など）。同じ形の上書きが無いかを読むだけで洗い出せます。
   - 手間：小（洗い出しは読むだけ。直すのは見つかった物ごと）
   - 危ない所：控えの形を変えるとパネルや台本の読み手が壊れます。変える時は読み手も一緒に直します。
4. **会話の記憶が「道ごと」に分かれて散らばることへの気付き**（掘り先 GitHub・brianruggieri/claude-worktree-config・id `4b779e09b87b`）
   - 何が良くなるか：元によると、Claude Code の会話の記憶（auto memory）は、会話を始めた場所の道ごとに別の置き場になります。作業場ごとに会話を起こすと、記憶は毎回空から始まります。手元の `~/.claude/projects` には、nidaime-jobs の道の置き場がすでに 1105 個ありました。働き手の記憶を「わざと持たせない」のか「まとめる」のかを決める材料になります。
   - 手間：小（数えて決めるだけ）
   - 危ない所：元の直し方は symlink で、Windows では権限が要ります。そのまま入れない方が安全です。記憶を共有させると、働き手の思い込みが混ざります。
5. **外へ書いた時に「止めずに警告だけ」出す段と、ほかの作業場は読むだけにする見分け**（掘り先 GitHub・lsagetlethias/claude-worktree-monitor-plugin・id `bc27060e10db`）
   - 何が良くなるか：PostToolUse で、作業場の外への書き込みに止めない警告を出します。ほかの作業場は読むだけ・書いてもよい、と分けて許します。1 をいきなり断る見張りにせず、警告だけで数を取ってから断る段へ上げられます。
   - 手間：中
   - 危ない所：元は Node 22 と pnpm で組み立てる物です。働きだけを借りて写し、元の物は入れません。
6. **枝や作業場を消す前に、いくつもの印で「生きているか」を見る**（掘り先 GitHub・jkwonkwon/branch-audit・id `eece32aa9b01`）
   - 何が良くなるか：「main より先の commit 数」は一番弱い印、という考え方です。書きかけの数・最後に書いた刻・開いている課題などの印で、ACTIVE・STALE・UNKNOWN を決めます。溜まっていく `sute/w*` 枝を、いつか本人が片付ける時の確かめの形になります。前の回の handoff-2 は残り物を数えるだけで、消す前の門は持っていません。
   - 手間：中
   - 危ない所：作法で消すのは本人だけです。働きは「読むだけで並べる」までにして、消す命令にはつなげません。
7. **`claude -p` の worktree は自動では片付かない、という公式の決まりの控え**（掘り先 dev.to・id `b1fdc767717b`、元は Anthropic の worktrees の文書を引いた記事）
   - 何が良くなるか：記事によると次の決まりがあります。手で打たない `-p` の回は worktree が片付けられない。`.worktreeinclude` で git に無いファイルを写せる。許しの記録（settings.local.json）は元の写しと共有される。いつか `--worktree` や `isolation: worktree` を使う時、片付かずに溜まることを先に分かっていられます。
   - 手間：小（やり方帳に一行）
   - 危ない所：下請けの要約で、元が一つです。使う前に公式の文書で確かめ直します。
8. **`resume` をまたぐと EnterWorktree の状態が消える不具合の再現**（掘り先 GitHub・jasoncrawford/claude-worktree-repro・id `4a9a92832e53`）
   - 何が良くなるか：同じ会話を続けて起こし直すと、前の回の EnterWorktree の状態が残らず、ExitWorktree が「入っていない」と落ちます（元の課題 anthropics/claude-code#31969）。働き手を起こし直して続ける作りを組む時の落とし穴です。今の作業場は自前で作っているので、EnterWorktree には頼らない決めを保てます。
   - 手間：小（札に一行）
   - 危ない所：元の再現を走らせると本物の claude を呼びます。走らせず、知識として持つだけにします。

## 下請けの確かめ
dev.to の 2 本を読ませた下請けの確かめは `git worktree list --porcelain` でしたが、web の頁の言い分は git では確かめられません。なのでその要約は、元が一つの言い分としてだけ使いました（上の 7）。

## 残り
残り0件

確かめ：git grep -c 890294d24946 origin/main -- reports/horidashi/okiba/items-0105.jsonl
出るはず：items-0105.jsonl:1

MARK: OWARI
