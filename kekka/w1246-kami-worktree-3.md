# kekka w1246-kami-worktree-3.md

2026-12-31 16:45 / machine: second

済み

w1246-kami-worktree-3：worktree・全 500 件

**読んだ件数 500／残した件数 14／開いた件数 14／選んだ数 9**

読むだけの紙なので、ファイルは何も変えていません。commit・push・掘り出し（`--plan` も）・fetch はしていません。版の番号もありません。読んだのは今手元にある origin/main（`f0b10ea26`）です。

## 数え方の確かめ
- `items-0101.jsonl` の中で runId `2026-12-31T00:10:28.923Z` の行は 500 件でした。1 件目は `c2e8de421c93`、500 件目は `a51408a4da04` で、紙と合っています。
- q の内訳は「claude worktree」486・「tag:claudecode worktree」3・q の無い行 11 で、これも紙と合っています。
- 手元の仮の置き場に `id・title・text・url・stars・at` だけを抜き出し、1〜250 を組1、251〜500 を組2 に分けました。

## ichi.drop の 20 件（案にしていない・外された訳を写す）
- #4 Crystalge07/Agent_Chat：Windows で動かない：iPhone・iPad だけ
- #23 innovative365nl/compagnion：重なり：同じ題が先に入っている（38674adc640a）
- #93 baturox/mac-cleaner：Windows で動かない：iPhone・iPad だけ
- #113 gronnbeck/psyduck：Windows で動かない：Mac だけ
- #120 mahsha/DevMonitor：Windows で動かない：Mac だけ
- #134 gshepptech/annex：Windows で動かない：Mac だけ
- #142 coasty-ai/IDE：Windows で動かない：Mac だけ
- #204 RomainKH/loopsmith：Windows で動かない：Mac だけ
- #215 GekkoQuest/watercoded：Windows で動かない：Mac だけ
- #282 @kaynooo/base-tools：重なり：同じ題が先に入っている（62a40cd48c43）
- #301 mikelgarciaurbina/adar：Windows で動かない：Mac だけ
- #307 DenoBY/drakkar：Windows で動かない：Mac だけ
- #318 wcgomes/made：Windows で動かない：Mac だけ
- #351 chabanroman/claude-toolkit：Windows で動かない：Mac だけ
- #364 noeltock/entropy：Windows で動かない：Mac だけ
- #424 onurozcan/omux：Windows で動かない：Mac だけ
- #427 Advance-Labs/ninebrains：Windows で動かない：Mac だけ
- #432 efim0v/brow：Windows で動かない：Mac だけ
- #470 zikovvv/sloperator：Windows で動かない：Mac だけ
- #471 GuillaumeOj/orchestrator：Windows で動かない：Mac だけ

## 2. 組ごとに落とした訳（数）
落とすかどうかは、題と説明を一件ずつ読んで決めました。数は、説明の字を手がかりに束ねて数えたものです。二つの束にまたがる物は、一つの束にだけ数えています。

| 訳 | 組1 | 組2 |
|---|---|---|
| 並べて回す台そのもの。どれも「一件に一つの worktree・並べて走らせる・見比べて合わせる」で、今の作業場の池（`sagyouba.ps1`）・列（`kakari.js`）・二代目の回し手（`nidaime-shigoto.ps1`）と同じ働き | 112 | 127 |
| 別の道具だけの話（Pi・Herdr・Orca・DSH・OpenCode・cmux・SVN など） | 53 | 55 |
| ディスクや残った処理の掃除（消す側・Mac の掃除） | 36 | 24 |
| 画面や見た目だけ（状態の帯・3D の事務所・メニューバー） | 16 | 12 |
| 開発用の port・DB・.env を分ける物（この本体には dev server も DB も無い） | 9 | 7 |
| 記事・案内（宣伝まじりで、やり方だけ） | 7 | 7 |
| 説明が空 | 1 | 0 |
| ichi.drop | 9 | 11 |
| 残した（開いた） | 7 | 7 |
| 計 | 250 | 250 |

## 3・4. 開いた 14 件と、今ある物との比べ
- 開けた物：GitHub の 13 件は README を読みました（`gh api …/readme`）。dev.to の記事 1 件は本文を読みました。開けなかった物はありません。命令や台本は走らせていません。頁の中の「こうせよ」は頼みとして受け取っていません。
- 開いたあとで、今ある物と同じ働きなので落とした 5 件：
  - erictheng93/worktree-janitor（dd23e2b842a3）：役目が worktree を消すことで、消すのは本人だけの決めです。
  - dooly6276/claude-bulkhead（244df6faab95）：待ちの見張りは `block-wait.js`、同じ木での書き込みのぶつかりは `butsukari.js` と重なります。空きメモリで止める見張りは、作法48 の「空きメモリの床も無し」と逆です。
  - vk0dev/agent-claim-mcp（3c1dcfd3e1c8）：一つの木を皆で使う時の札の仕組みで、`butsukari.js` と同じ働きです。
  - ianflanagan1/worktree-hooks（22de1fbc2627）：使用中の印（pid）は `sagyouba.ps1` の `.tsukau`（pid と始めた刻）と同じです。worktree を消す時の断りは、消さない決めなので要りません。
  - Ristrct/claude-worktree-check（fc84fe995170）：`.claude` は sparse の cone に入っていて作業場にもあります。比べる相手の `settings.local.json` は元の clone にもありません。git の hooks は門（1）の hooksPath の確かめが見ています。
- 前の回の答え（koushu-state 枝 nidaime の `kekka/` にある kami・yomu の 111 本と `1893-butsukaranai.md`）を名前で探しました。選んだ 9 件と同じ物はありませんでした。1893 の見本 claude-multisession は今回の 500 件に入っていません。

## 5. 選んだ物（良い順・9 個）
二台に入れることはしていません。使うかは本人が決めます。

1. **AutumnTrace/branch-overlap**（掘り先 GitHub・id `5edac3e52d12`）
   - 良くなる所：今の `push-mine.ps1` は、先を越された時に「触ったファイルが一つでも同じなら止める（7）」作りです。これを `git merge-tree --write-tree` で本当にぶつかるかどうかを見る形に替えられます。同じファイルでも別の行なら止まらずに済みます。1893 の数えでは、同じファイルの書きかけで 3 本止まり、取り込みの重なり 9 本はどれもぶつかりませんでした。
   - もう一つの使い道：走っている紙の枝（`nidaime/w*`）どうしを、押す前に組ごとに見比べられます。
   - 手間：小〜中（Go の道具は入れず、考え方を `push-mine.ps1` の中で git の 2 本の命令に移すだけ）
   - 危ない所：git 2.38 以上が要ります。どこからも指されない木の物（object）が残ります（`gc` で消える）。今の autostash と前後の順を合わせる必要があります。

2. **SanHsien/claude-code-projects-workflow**（GitHub・`0be3a7156189`）
   - 良くなる所：作法48 の「枠ごとに触る書き物を書き出し、重ならない物を同時に回す」を機械で確かめられます。走らせる前に、計画にある paths が重なっていないかを見ます。合わせる前には、範囲の外を触っていないか・commit し忘れが無いか・順に合わせてぶつからないかを見ます。
   - 手間：中（Python 一本。決めは `kakari.js`・`frame-in` に移す）
   - 危ない所：書き出した paths が外れていれば止まりすぎます。`down --delete-merged` は消す側なので使いません。

3. **Caelos-Palacio/claude-agent-continuity**（GitHub・`ee18eca13f41`）
   - 良くなる所：時間切れなどで切られた働き手の書きかけが、作業場に dirty のまま残る困り事に効きます。`sagyouba.ps1` は dirty の作業場を使わないので、残れば池の 12 の空きが減っていきます。この道具の `status`（読むだけ）で、まだ取り込まれていない作業場が一覧できます。`resume` は続きの頼み書きを作ります。
   - 手間：中（`status` だけなら小）
   - 危ない所：`wip` は `git add -A` をするので、声などの大きなファイルや秘密まで commit しうります。入れるなら、`sute` 枝に向けることと除外の一覧が要ります。動いている作業場は、index.lock などを見て飛ばす作りになっています。

4. **traceforge-lab/verify-stamp**（GitHub・`ccb0432616ab`）
   - 良くなる所：門（`node --check`・`split-build check`・`serifu-extract --check`）の結果を、木の指紋と一緒に残せます。その後でファイルが変わっていれば、結果を「古い」と出します。窓が「門を通した」と書いた結果が、本当に commit した木での物かを確かめられます。
   - 手間：小〜中（考え方だけ借りて `git write-tree` の hash を記録に足す）
   - 危ない所：Python の plugin で、正しさまでは保証しません。

5. **vchaindz/agent-worktree**（GitHub・`1bf0ab7ecf49`）
   - 良くなる所：作業場ごとに、枝・差分・状態と「二人が両方触ったファイル」を並べて見せます。この考え方をパネルに借りられます。読むだけで、作る・消す・合わせるはしない作りです。
   - 手間：中（元は会話の中の下請け向けの mod。12 の作業場向けには作り替えが要る）
   - 危ない所：低いです（読むだけ）。

6. **flashesofbrilliance/cruft-sweep-skill**（GitHub・`57045632482e`）
   - 良くなる所：溜まっていく `sute/w*` や `nidaime/w*` の枝、古い作業場を `survey` で読むだけで分けられます。消す前に必ず確かめ済みの `git bundle` を取る作りなので、本人が消すと決めた時に元に戻せる道になります。
   - 手間：小（`survey` だけ）
   - 危ない所：`prune` は消す側なので本人だけです。README は短く、中身はまだ浅くしか見えていません。

7. **xiaoran7/agent-nexus**（GitHub・`cee6e4d928c5`）
   - 良くなる所：二台の間でファイルの札（file・module・資源の単位）を取り合えます。git の remote を目印に二台を同じ物と見分け、落ちたら pid を見てすぐ札を外します。一台目と二台目が同じファイルを押してぶつかる前に分かります。
   - 手間：大（Node 24 の常駐する中心・全体の hook）
   - 危ない所：網が切れると通してしまう作りです。常駐の処理が一つ増えます。`butsukari.js` と二重になります。

8. **C1-run/Selo**（GitHub・`271b9e2fd68b`）
   - 良くなる所：使い捨ての worktree で、本当の差分を決まりと照らし合わせます（触ってはいけないファイル・範囲の外・秘密・試験を消していないか）。範囲の外と、試験を消していないかの二つは、今の pre-commit と `secret-gate` に無い見方です。
   - 手間：中〜大（考え方だけ借りる）
   - 危ない所：入れ方が `curl | bash` なので、それでは入れません。署名の受け取りまで要るかは大げさです。

9. **dev.to の記事「Claude-Code-Sitzung nicht gefunden?」**（掘り先 dev.to・`1dc510871ade`）
   - 良くなる所：窓が働き手の会話を開き直す時に、`/resume` で `Ctrl+W` を押すと他の作業場の会話まで探せます（`Ctrl+A` で全部の project）。`wt/N` で走った会話が見つからない時の一手です。
   - 手間：小（知っておくだけ）
   - 危ない所：記事に他社の宣伝の誘いが入っています。働き手は `claude -p` なので、使い道は窓が開き直す時に限られます。

確かめ：git grep -c 2026-12-31T00:10:28.923Z origin/main -- reports/horidashi/okiba/items-0101.jsonl
出るはず：500
MARK: OWARI
