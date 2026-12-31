# kekka w1246-kami-handoff-2.md

2026-12-31 15:11 / machine: second

済み

w1246-kami-handoff-2：handoff・全 500 件

**読んだ件数 500／残した件数 25／開いた件数 25／選んだ数 10**

読むだけの紙なので、ファイルは変えず、commit も push もしていません。版の番号も変わりません。

## 数え方と前の決まりの確かめ
- `git show origin/main:reports/horidashi/okiba/items-0107.jsonl`（origin/main は `5b1ee4230`、fetch はしていない）の中で、runId が `2026-12-31T01:15:38.799Z` の行は **500 件**でした。1 件目は `06317796545e`、500 件目は `0af3ea494595` で、紙と合っています。
- q の内訳は「claude handoff」499 件、q の無い行 1 件です（掘り先の内訳は d-gh-token 355・d-npm 144・d-devto 1）。
- `hori/state.json` の done は true でした。
- 紙の閉じた検査は (1) の `core.hooksPath` だけで、`.githooks` でした。(2)〜(4) は commit も push も無いので回していません。
- 仮の置き場（`~/.claude/nidaime-jobs/w1246-kami-handoff-2/tmp/`、作業の木の外）に `id・title・text・url・stars・at` だけを抜き出しました。1〜250 番を 1 組、251〜500 番を 2 組にしています。

## ichi.drop の 5 件（案にはしない）
- 08df9be5360c：Windows で動かない：Mac だけ
- 4c90fa28a80b：Windows で動かない：Mac だけ
- 63d8b17a5b92：Windows で動かない：Mac だけ
- 29189fccc665：Windows で動かない：Mac だけ
- 7ce340a67224：Windows で動かない：Mac だけ

## 落とした訳と数
題と説明は全部読んで振り分けました。数は、その振り分けを語で数え直した目安です。

| 訳 | 1組（234件） | 2組（236件） |
|---|---|---|
| 道具や口座の乗り換え（Codex⇔Claude、使用の上限で次へ渡すなど、一人の続きの話で、並べて回す困り事に効かない） | 76 | 83 |
| 言葉が別の意味（客を人の窓口へ回す、デザインを開発へ渡す、病棟の申し送りなど） | 59 | 53 |
| 別の道具だけの話（Pi・DSH・OpenCode・Herdr 専用など） | 51 | 51 |
| 要約を HANDOFF.md に書いて次の会話へ渡すだけ（report-latest・job-sync・記憶と同じ働き）／宣伝だけ | 46 | 49 |
| 説明が空 | 2 | 0 |

残した 25 件は全部、元の頁（README）を開きました。shiftgate（e55f4cfe9dfa）だけは README がほぼ空で、中身は読めませんでした。台本は一つも走らせていません。hqkit の頁にある「AI はこうせよ」という字も、頼みとしては受け取っていません。

**手順 4 で落とした 15 件**（もう在る物と働きが同じ）：
- codenix（156ee9ea896c）：同じ失敗が 3 回続いたら止める働きが sumi-gate・tomari に在る。
- cc-session-recover（c8176665e426）：落ちた紙を流し直す働きが nidaime-shigoto に在る。
- donewell（3e7b13bb393e）・elifant-kit（e7e4e7dcf4ca）：sumi-gate・#150・#172 と同じ。
- self-serve（4878c496aa24）：#151 の test-delegation-detector と、作法の「待たない」と同じ。
- tandem-ledger（cdace1e601ca）：持ち主が一人の印は kakari.js oseru と同じ。
- hqkit（b11aa085c7fe）：pre-commit・pre-push・push-mine と同じ。
- handproof（94439e3c0a65）：紙の済みの条件と uradori と同じ。
- handoff-md（cb5540cfd14a）：job-sync と同じ。
- session-decision-ledger（9295edb1588a）：CLAUDE.md を毎手番読む仕組みと控えで足りている。
- handoff-pickup（867cf3952880）：下の 4・5 位と同じ働きで、そちらの方が細かい。
- sctxx（4528fc91f3b9）：紙ごとに新しく起こすので要らない。
- as-agreed（8043ff0ecf2a）：引き継ぎの話ではない。
- makerkit/handoff（06317796545e）：oita-ichiran と同じ。
- shiftgate（e55f4cfe9dfa）：中身が空。

前の回の kekka（koushu-state の origin/nidaime、今の写しで読んだ）を `git grep` で引くと、下の 10 個はどれも出てきませんでした。0022 と 0097 に SubagentStop の話はありますが、「終わったという印」と「渡る欄」の話で、下請けが走らせた命令の受け取りではありません。

## 良い順の 10 個

1. **handoff-receipt**（d-gh-token・14d2a18d2809）
   - 良くなる事：下請け（SubagentStop）が終わる時に、その下請け自身の記録から受け取りを作ります。どこで走ったか、命令ごとの結果（ok・error・denied・承認待ちで走らず）、変えたファイル、断られた所が載ります。「何も走らせていないのに結果を書いた」返しは「見込みであって結果ではない」と出ます。作法63 の「窓が要の所を開いて確かめてから使う」の手間が減ります。今の Stop の見張りは下請けを見ていません。
   - 手間：中（Python・MIT。node へ写すか、python を通す）
   - 危ない所：下請けごとに一回、余計な手番が増えます。settings へ繋ぐのは本人だけです。

2. **handoff-verify**（d-gh-token・969c45f4de3e）
   - 良くなる事：返しの中の `path:line` を本当に読んだか、読んだ範囲に入っているか、読んだ後に書き換えていないかを見ます。写した字が読んだ物に在るか、「ほかに呼ぶ所は無い」と言う前に切れていない検索をしたかも見ます。LLM は使わず、決まった手順だけで記録と突き合わせます。#150 にある「した事の証」は使わず、この三つの見張りだけを取ります。
   - 手間：中（Python 3.11 の標準だけ・Windows 可・MIT）
   - 危ない所：日本語の返しで言い分をどこまで拾えるかは分かりません。誤って止めるのが増えるおそれがあります。

3. **carry-on**（d-gh-token・396db0cb4266）
   - 良くなる事：手を離す前に、読むだけで残りを数えます。どの worktree にも書きかけが残っていないか、stash、main に無い枝が本当に遠くに在るか（`ls-remote` で見る）、走っている検査を数え、それぞれが台帳か計画に書かれているかを確かめます。wt/N の作業場を何本も並べる今の回し方と、sute 枝の取り残しに効きます。
   - 手間：中（Python・Apache-2.0）
   - 危ない所：作者は「Windows は試していない」と書いています。lsof・shasum に頼る所があるので写し直しが要ります。

4. **vhandoff**（d-gh-token・4aefee066a6d）
   - 良くなる事：引き継ぎの「この直しをした」を、今の repo と突き合わせます。直しがまだ在るか、後から入った commit が無いか、落ちた命令は信じず RE-RUN の印を付けるか、を見ます。要約を縮める前（PreCompact）と起きた時（SessionStart）に回ります。
   - 手間：中（Python・MIT）
   - 危ない所：`vhandoff install` は `~/.claude/settings.json` を自分で書き換えます。窓に走らせず、本人が足す形にします。

5. **check-your-notes**（d-gh-token・503ee323548f）
   - 良くなる事：控えの類（HANDOFF・STATE・MEMORY など、決まりは正規表現で変えられる）を読んだ時に PostToolUse で、縮めた後か起き直した後に SessionStart で、「これは記録。値は元のファイルで確かめてから使う」と一行だけ差し込みます。work-note・report-latest・記憶の古い値を信じてしまう困り事に効きます。
   - 手間：小（MIT）
   - 危ない所：一言足すだけで、確かめを強いる事はできません。

6. **Project Sentinel の記事**（d-devto・f18abdca22d0）
   - 良くなる事：引き継いだ後に、新しい会話が控えを本当に読んで続きに掛かったかを、本人の言葉ではなく道具を使った跡から数える、という考えです。済んだ段ごとに、どのファイルとどの commit に立っていたかを持たせ、後でそのファイルが変われば「古い」と言わせる、という所も使えます。
   - 手間：中（考えだけを取り込んで自前で作る）
   - 危ない所：開いたのは記事だけで、元の道具の repo は開いていません。

7. **herdr-handoffs**（d-gh-token・5bad4f3811aa）
   - 良くなる事：渡す時に「試しの印」を付け、働き手の返しの一行目に `ACK <印>` を書かせます。済んだかどうかは画面ではなく記録から決めます。頼み書きは中身ではなく hash を帳に残します。返しが別の紙への答えだった、という取り違えに効きます。今の MARK を、頭と終わりの二つの印にするだけで真似できます。
   - 手間：小（考えだけ。道具は Herdr 専用なので入れない）
   - 危ない所：ACK を書いたから読んだ、という証にはなりません。

8. **executor-queue**（d-gh-token・74f6ed9f9e50）
   - 良くなる事：「検めた」を一つの commit に縛ります。検めた後に commit が増えていれば「検めた」として取り込ませません。rebase で hash が変わる push-mine と、uradori の「済み」を同じ commit に結び付けられます。
   - 手間：中（Python・MIT）
   - 危ない所：帳を一冊増やす事になり、kakari.js と二重になります。

9. **open-scaffold**（d-npm・96f3bba4eb81）
   - 良くなる事：検査を通した受け取りを、中身の指紋と控えの指紋の二つで持ちます。控えだけ変えても「通った」は消えず、中身が一行でも変われば消えます。「雲の検査を通した版」と言う時の古さを見分けられます。
   - 手間：中（TypeScript・MIT）
   - 危ない所：作法18 の雲の検査の結果とどう合わせるかを決める必要があります。

10. **agent-harness**（d-gh-token・5000c1a4c8c9）
    - 良くなる事：働き手ごとに持ち主を取り、待ちの種類（人・刻・CI）を付けて休ませ、一つ目の待ちが満ちたら起こします。引き継いだ先へ知らせを配り直す時は、二度配ってはいけない物を断ります。oita-ichiran と待ちの登録を、機械で起こせる形にする手本になります。
    - 手間：大（Python・macOS と Linux だけ）
    - 危ない所：作者の置き場や Slack の承認アプリに強く結び付いていて、そのまま入れると承認の流れを窓が回り込む形になりかねません。

どれを使うか、二台に入れるかは本人が決めます。こちらでは入れていません。

確かめ：git grep -c 2026-12-31T01:15:38.799Z origin/main -- reports/horidashi/okiba/items-0107.jsonl
出るはず：500
MARK: OWARI
