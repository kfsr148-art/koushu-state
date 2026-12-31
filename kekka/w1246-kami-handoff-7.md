# kekka w1246-kami-handoff-7.md

2026-12-31 16:16 / machine: second

済み

w1246-kami-handoff-7：handoff・全 500 件

**読んだ件数 500／残した件数 23／開いた件数 23／選んだ数 7**

この回の行は紙のとおり 500 件でした。q の内訳は「claude handoff」498・q の無い行 2（dev.to の 2 件）です。1 件目の id は `a028f339b183`、500 件目は `f2484fa37c90` で、どちらも合っていました。読みは `git show origin/main:reports/horidashi/okiba/items-0112.jsonl` だけです（今の origin/main＝4ce9da849）。fetch・掘り出し・`--plan` は走らせていません。ファイルも変えておらず、commit も push もしていません。

## 1. 抜き出しと組分け
- `id・title・text・url・stars・at` の 6 つの欄だけを、作業の木の外にある仮の置き場（二代目の nidaime-jobs の下）へ抜き出しました。
- 2 組に分けました：1 組＝1〜250、2 組＝251〜500。両方とも読み終えています。
- `ichi.drop` の付いた 7 件は数に入れましたが、案にはしていません。外された訳はそのまま写します。
  - 72a3d853d2f8：重なり：同じ題が先に入っている（cbe57253dc58）
  - 8eef150da588：重なり：同じ題が先に入っている（cbe57253dc58）
  - 1d23a4fbcd00：Windows で動かない：iPhone・iPad だけ
  - 1e17f107dbcf：重なり：同じ題が先に入っている（a507e4a45f0b）
  - 4cb4134cdcd5：重なり：同じ題が先に入っている（3e48d74f5f0a）
  - a67155724899：重なり：同じ題が先に入っている（cbe57253dc58）
  - cf3b6d552d16：Windows で動かない：Mac だけ

## 2. 落とした訳（組ごとの数）
題と説明を全部読んで落としました。下の数は、読んで決めた事を、言葉で見分ける小さな台本で数え直したものです。訳の境目は大まかです。

| 落とした訳 | 1組 | 2組 |
|---|---|---|
| 説明が空 | 4 | 10 |
| 別の意味：Claude Design や Figma の受け渡し（作った Web の頁・試作など） | 28 | 39 |
| 別の意味：客の窓口を人へ渡す・営業・看護の交代・財布など | 7 | 20 |
| 別の道具だけ：ブラウザの拡張・ChatGPT・Cursor・Cowork・Mac だけの物など | 31 | 14 |
| 一つの窓の控えを書いて次の窓が読むだけ（HANDOFF.md の型違い）。並べて回す時の困り事に新しく効く所が無い。宣伝だけの物を含む | 162 | 155 |
| **計** | 232 | 238 |

- 1 組：250 件＝残した 13＋ichi.drop 5＋落とした 232
- 2 組：250 件＝残した 10＋ichi.drop 2＋落とした 238

## 3. 開いた物（23 件・全部開けた）
- GitHub の 22 件は README を `gh api` で読みました。
- dev.to の記事 1 件（b334841bef4c）は、頁を読む下請けに読ませました。
- 書いてある命令や台本は一つも走らせていません。頁の中の「こうせよ」も頼みとして受けていません。

## 4. もう在る物・前に選んだ物と比べて落とした物（16 件）
比べた相手は次の物です。
- 二代目の `~/.claude`：kakari・resume-note・handover-make・rewake-limit・tomari・oita-ichiran・secret-gate・role.js・push-mine
- wt/1 の `.githooks/pre-commit`
- CLAUDE.md の作法 54・63
- 前の回の返し：w1246-kami-handoff-1〜5（6 はまだ空でした）

`kekka/` は koushu-handan にも koushu-state にも無かったので、nidaime-jobs の各返し（out.txt）と突き合わせました。前の回で選んだ名前と重なる物は 23 件の中に在りませんでした。

落とした物と訳：
- **alexfmonteiro/multi-ship（e2e8e4d39ddc）**：作りの記録を見せない別の目で検めるのは、uradori と sumi-gate、前の回で落とした yumingtao と同じです。
- **KUKUNIK/ai-handoff-md（691e22649b65）**：形を機械で検めるのは前の回の katalint と、古さの警告は resume-note と同じです。
- **umekatu/claude-code-limit-wait（e999a9084256）**：使用量の上限が明けるのを待って続けるのは rewake-limit.js と同じです。
- **jerronl/agent-handoff（6b4a309dd3ae）**：行き来の新しい返事が無ければ先へ進まない作りは、前の回の herdr-handoffs の ACK と同じです。
- **Qin-C/claude-handoff-skill（d6f4aee425e2）**：もう更新を止めた（アーカイブの）repo です。古さの見張りは resume-note と同じです。
- **JackDDavis/agent-privacy（6046dca06b89）**：Windows そのままでは動かない（WSL だけ）と書いてあります。秘密を止めるのは secret-gate と同じです。
- **dev.to「Delegating to Claude Code Without Babysitting It」（b334841bef4c）**：仕事の印と会話の対応・受け箱・上限で待つ、の三つは kakari・inbox・rewake-limit と同じです。作者の有料の型を売る記事でもあります。
- **Vyntechs/claudecodework（841ddf591914）**：「置き場のフォルダ＝今の状態」で、ログインが要る物を blocked/ に置く作りです。kakari と oita-ichiran と同じです。
- **blader/baton（9dc49430908d）**：git で確かめてから書く、試して駄目だった道を残す、の二つは resume-note と tomari と同じです。
- **rcmiskin10/postbox（888765ec09ae）**：ファイルの名前を変える事を錠にして、一人だけが取る作りです。kakari と同じです。
- **yujiyamane/git-session-handoff（f4f19957a943）**：commit の本文に「済み・途中・駄目だった・次」を書く作りは、tomari と job-sync と同じです。導入の手順に CLAUDE.md への書き足しが入っています。
- **shanemhamilton/handoff-prompt-skill（d3b5b9b2943d）**：言い分ごとに確かさの印を付けるのは作法 54 の読み分けと、確かめ直す命令を付けるのは返しの「確かめ：」と同じです。
- **danya257/claude-bridge（a1c43f0606f5）**：SQLite の列で窓どうしが話し、Telegram へ写す作りです。kakari と知らせの仕組みと同じで、鍵も要ります。
- **0ywfe/claude-handoff（698712cf63d3）**：書き手ごとに置き場を分けるのは、role.js（一台目と二代目の見分け）と同じです。
- **wan-huiyan/session-handoff（09b769313d43）**：直しが main にまだ在るかを見るのは前の回の vhandoff と、道の確かめは handoff-verify と同じです。
- **apresence/wormlens（1ddf0f0ce9a4）**：会話の原文をモデルを通さずに次へ渡すのは、前の回の compact-handoff と働きが重なります。

## 5. 選んだ物（良い順・7 個）
どれも、入れるかは本人が決めます。二台には入れていません。

1. **rssprivacy-commits/handoff-fanout**（d-gh-token・8530c374088c）
   - 良くなる事：commit の時に「入れる物（staged）が、頼みで決めたファイルの組から外れていたら止める」形を足せます。働き手どうしが互いの `git add` を巻き込むのを、機械で防げます。下請けの側では git の書き込みを物理的に止め、取り込むのは一人だけにする、という作りもあります。今の pre-commit が見ているのは改行の形・部品の揃い・版の食い違いだけで、この形の確かめは在りません。「git の書き込みは窓が一本で」（作法48）は今は決まりの字だけですが、これを機械で守れるようになります。
   - 手間：中（考えだけを node と pre-commit へ写す）
   - 危ない所：
     - 元は Python で、Mac の launchd を前提にしています。
     - PATH に偽の git を挟む作りは、見張りの仕組みとぶつかるおそれがあります。
     - hooks を変えるのは本人だけです。

2. **gsailing19/agent-handoff の AHP**（d-gh-token・ae67ad587bfe）
   - 良くなる事：下請けは、出した物を `report.md` に書き、書き終えた印に `.done` を置きます。窓には道（数十字）だけを返します。下請けの返しを窓の会話越しに受けると、窓の会話を縮めた時に中身が落ちますが、それが減ります。窓は作法 63 のとおり、要の所だけを開いて読めます。
   - 手間：小（頼み書きに一行足すのと、置き場を一つ決めるだけ）
   - 危ない所：
     - 書かれたファイルが溜まります。
     - 秘密を書かない決まりは、そのファイルにも掛かります。

3. **OpenMOSS/claude-codex-handoff**（d-gh-token・b64fcf7d9975）
   - 良くなる事：向きごとに足すだけの（書き換えない）話の列を一本ずつ持ちます。読み手は自分がどこまで読んだかの印を自分で持ち、時刻で起きて、まだ読んでいない物だけをこなして閉じます。一代目と二代目の間で、同じ知らせを二度こなす事や読み落としを防げます。
   - 手間：中
   - 危ない所：
     - setup は CLAUDE.md・AGENTS.md を repo の頭に写します。走らせず、考えだけを取ります。
     - 作業の取り合い（lease）は kakari と重なります。

4. **TheFlow0360/claude-handoff**（d-gh-token・2ad41062eb1f）
   - 良くなる事：引き継ぎの控えを `<git の共通の場所>/handoffs/<枝>.md` に置きます。git に載らず、同じ clone の worktree の間で枝について回り、worktree を消しても残ります。控えを書いた後に枝が進んでいれば「古い」と出します。紙ごとの枝で途中（TOCHUU）になった紙を、同じ機の次の窓が拾う時に使えます。
   - 手間：小〜中
   - 危ない所：
     - 同じ機の中でしか見えません。
     - SessionStart のフックを足すのは本人です。
     - jq が要ります。

5. **shlomi-danieldamri/claude-handoff-win**（d-gh-token・c44a44f580da）
   - 良くなる事：作業の木と index に触らず、git の低い層の命令で `refs/handoff/<枝>` に控えを書きます。二台の機の間で途中の状態を渡せます。秘密の削り、人と分け合う repo では止まる見分けもあります。Windows の Git Bash で動くと書いてあります。
   - 手間：中〜大
   - 危ない所：
     - main 以外の ref へ押すので、「main だけへ push-mine で押す」決まりとぶつかります。考えだけを取ります。
     - `--force-with-lease` で押します。
     - Haiku で要約するので、その分の使用量が掛かります。

6. **prof-a86/claude-skills-stack の CHAIN_INDEX**（d-gh-token・b773dab4dcba）
   - 良くなる事：引き継ぎを一本の鎖として目録にします。一つごとに、渡した時の会話の使用率と、決めた事・駄目だった道の数の累計を一行で持ちます。次の働き手は、前の控えを全部読まずに一読で向きを掴めます。
   - 手間：小（考えだけ）
   - 危ない所：
     - 駄目だった道は tomari と一部重なります。
     - 緑・黄・赤の区切りの値は作者の数えだけです。

7. **aprilvkuo/project-memory-skill**（d-gh-token・83424f8eb97a）
   - 良くなる事：控えや記憶の古さを、日数ではなく「その後に何枠こなしたか」で数え、読む物を絞ります。仕事の記録は新しい 30 件だけ持ち、残りは控えへ移します。引き継ぎの文書が膨らみ続けるのを抑えられます。
   - 手間：小
   - 危ない所：
     - 記憶の整理（/yume）と働きが一部重なります。
     - 書き手の錠は kakari と重なります。

確かめ：git grep -c rssprivacy-commits/handoff-fanout origin/main -- reports/horidashi/okiba/items-0112.jsonl
出るはず：items-0112.jsonl:1
MARK: OWARI
