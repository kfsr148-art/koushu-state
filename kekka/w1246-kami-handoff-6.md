# kekka w1246-kami-handoff-6.md

2026-12-31 16:12 / machine: second

済み

w1246-kami-handoff-6：handoff・全 500 件

**読んだ件数 500／残した件数 29／開いた件数 29／選んだ数 10**

## 読んだ物と数え方
- `git show origin/main:reports/horidashi/okiba/items-0111.jsonl` で読みました（origin/main は `4ce9da849`。fetch はしていません）。このファイルは 500 行あり、全部が runId `2026-12-31T01:15:38.799Z` の行です。
- 紙と合うかを見ました。合っています。
  - 1 件目は `61bce547047a`、500 件目は `13de5e4e8d5e` でした。
  - q は「claude handoff」499、q の無い行 1 でした。
  - `state.json` の done は true でした（今の state.json は後の回の overconfident を指していますが、done は true です）。
- 掘り先は d-gh-token 499、d-devto 1 です。

## 1. 抜き出しと組分け
- `id・title・text・url・stars・at` だけを、作業の木の外の仮の置き場（二代目の jobs の下）へ抜き出しました。
- 1〜250 番を組1、251〜500 番を組2 にしました。

## 2. 落とした訳（組ごとの数）
題と説明を全部読んでから、言葉で振り分けました。境目の物は目で見て直しています。

| 落とした訳 | 組1 | 組2 |
|---|---|---|
| 別の意味（設計の引き渡し〔Claude Design・Figma〕、客の窓口を人へ回す handoff、営業・税・医の話） | 42 | 33 |
| 別の道具や別の模型へ会話を移すだけの物（Codex・Cursor・ChatGPT 間、ブラウザの拡張、窓口の切り替え、別の機械への持ち運び） | 84 | 95 |
| 一人の窓が終わりに HANDOFF.md を書いて次が読むだけの物（resume-note・handover-make・前の回の選びと同じ働き） | 70 | 77 |
| 宣伝・寄せ集め・別の話（skill の詰め合わせ、作品の見本、費用の見張りなど） | 34 | 24 |
| 説明が空 | 3 | 5 |
| ichi.drop（下に写す） | 1 | 3 |
| 残した（開いた） | 16 | 13 |

ichi.drop の 4 件（読む数には入れ、案にはしていません）：
- 25 `0eb83920c6f1` bashebr/ai-native-sdlc：重なり：同じ題が先に入っている（e1c1de94a246）
- 340 `e20422fa4123` bchenner/session-handoff：重なり：同じ題が先に入っている（909cd92d239e）
- 379 `f40044a16702` wentaoz/coding-agent-handoff：重なり：同じ題が先に入っている（41ee633bc98c）
- 418 `6491694b20a7` bambash/opencode-handoff：重なり：同じ題が先に入っている（97b6f906360d）

## 3. 開いた物（29 件・全部開けた）
- 開き方は `gh api repos/…/readme` で README を読むだけです。toolshed は foreman の README も読みました。
- 書いてある命令や台本は走らせていません。頁の中の「こうせよ」は、頼みとして受け取っていません。

## 4. もう在る物・前に選んだ物と比べて落とした物（19 件）
比べた相手：
- 二代目の `~/.claude`：kakari・sumi-gate・sumi-tsukiawase・tomari・resume-note・handover-make・uketori・uradori の係・bell.txt の合図。
- CLAUDE.md の作法 48・50・51・58・63、確かめの行の決め。
- 前の回の返し：koushu-state の origin/nidaime の `kekka/w1246-kami-handoff-1〜4`。`kekka/` を git grep で引き、下の選びはどれも出てこない事を見ました。handoff-5 は返しがまだ無いので比べていません。

落とした物：
- jayadevrana/ai-handshake-protocol（8b7b6288c75d）・odafeng/dual-agent-handoff（1495ade36f74）・MarkDonish/agent-brain-blueprint（0634464a28e1）：持ち主を印で取る働きです。kakari と同じです。
- pixle-codes/debrief（55747cd4cea5）：手を離す前に、汚れた木と押していない commit を数えます。carry-on（handoff-2）と同じです。
- uddipan978/toolshed の foreman（4a440ce3ac6b）：メモリの空きで取るかを決める所と、前の働き手の枝が汚れていたら起こさない所が、kakari ②・carry-on と同じです。働き手を許しを外して走らせる作りなので、作法にも合いません。
- TongyiDai/xinjin-huochuan（bd35e3867876）：受け取る前に中身の指紋を見る働きは、紙の「数えて合わなければ読まずに返る」と同じです。生きている刻は kakari の iki と、検収は uradori と同じです。
- HasRahm/relaycrew（3913fda83583）・ginmihq/ginmi（544c19d4d619）・EMT5320/tsukumo（fb9256cf8bd6）：証の無い「済み」を止める働きです。sumi-gate・handoff-receipt・open-scaffold（handoff-2）と同じです。ginmi は中身が売り物の宣伝でした。
- rb17080/session-handoff（224fbe37e923）：git から事実を引き、しくじりの節を残します。cacawaca/handoff（handoff-1）と tomari と同じです。
- TySnyder/claude-handoff（b7543e5bb352）：古い言い分を git と突き合わせます。vhandoff・check-your-notes（handoff-2）と同じです。
- RicardoSantos0/claudius（e1b5e3510b95）：決めを次の働き手へ届けます。session-mesh（handoff-3）と decisions.md と同じです。
- zhourong-bot/grokbot-bridge（581e314578c6）：起こすだけの合図と、受け取りの返事の働きです。bell.txt（指示は書かない）と herdr-handoffs の ACK と同じです。
- KKloveyou/claude-design-handoff（094cc29f4db9）：何も知らない読み手で試す働きが、下の 2 番と同じです（2 の方が細かい）。
- jimmc414/fable2opus_handoff_kit（65d263670c6f）：下の 3 番と同じ考えです。後の模型を無人で走らせる前提も合いません。
- abdobzx/reasonrelay（0cef239957bb）：調べの結果で、入れる物ではありません。渡すたびに確かめる、は確かめの行で今もしています。
- szp2005/mdsweep（3975b4160cdc）・Abdur548/context-sweep-skill（8d539dd8da79）：古い控えを動かしたり消したりします。「ファイルを消さない」に触ります。handover.md は上書きで古くならない作りなので、要りません。
- wilson-works/team-conduct（23539a2dfa85）：考え方の話が主で、入れる形がありません。

## 5. 選んだ物（良い順・10 個）
1. **walterreid/build-contract**（d-gh-token・494897bfeb9b）
   - 良くなる事：新しい働き手に、まず控えを読んだ証を出させます。その回にしか無い、当て推量できない細かい事を写させ、通るまで仕事の中身は渡しません。「読んだと言っただけ」と「仕事に寄せて拾い読み」の両方を止められます。引き継ぎの控えは一日目から在り、書き直しはせず足していくだけです。退けた決めには日付の墓標を残し、後の回が蘇らせないようにします。
   - 手間：中（紙の頭に「読んだ証」の欄を足し、窓が照らし合わせる）。
   - 危ない所：手番が一つ増えます。問いが古いと当てられてしまいます。プラグインは入れず、考えだけを取ります。
2. **whiteteebhf/the-blessed-handoff**（d-gh-token・c77e8ca8c93d）
   - 良くなる事：紙や頼み書きを渡す前に、何も知らない下請けにそれだけを読ませ、三つを答えさせます（次の一手は何か・最初の返事は何か・足りない事は何か）。外れたら一回だけ直して試し直します。受け取った側は、今の状態を確かめ直してから三行の受け取りを書きます。asbuilt（handoff-3）は決まりの試しで、こちらは渡す一枚ごとの試しです。
   - 手間：小〜中。
   - 危ない所：下請け一本分の使用量が増えます。作者も「欠けの見つけ方で、請け合いではない」と書いています。端末の窓を自分で開く所は使いません。
3. **AgentTooling/goal-ledger**（d-gh-token・e932ddf4926c）
   - 良くなる事：弱い側に渡す段の書き物の形が決まっています。触ってよい道（In）・触らない道（Out）・真似る元のコード・写して走らせられる確かめ・「こうなったら上げる」の一覧です。受けた側は迷ったら作らずに `needs-human — reason: <問いそのもの>` を書いて止まります。書いてよい欄も受けた側の持ち場だけです。一代目から二代目への紙に「上げる時」の欄を足す形で使えます。
   - 手間：中。
   - 危ない所：紙の形が変わるので、紙を書く側を全部揃える必要があります。押すのは自動にしない作りで、今と同じです。
4. **belschak/claude-design-handoff**（d-gh-token・432847730c51）
   - 良くなる事：変えてはいけない字を `FROZEN` の印で囲みます。渡した後に、その字が一字も変わらず残っているかを、標準の部品だけの小さな台本で確かめます。本人の言葉が、橋の枠→紙→頼み書き→kekka と渡るうちに言い換えられていないかを、機械で見られます。
   - 手間：小（考えと数十行）。
   - 危ない所：元は Claude Design 向けです。日本語の空白や改行を揃える所は作り直しが要ります。
5. **jeanfbrito/agentic-workflow-framework**（d-gh-token・674661c59bea）
   - 良くなる事：SubagentStart のフックで、決まりの一枚（limits.md）を下請けみんなの文脈に入れます。今は紙の決まり（返しの終わりの二行など）を頼み書きに手で写しているので、写し忘れが無くなります。Stop の時に「動いている札を、この窓が更新していない」も見ます。二代目の settings.json には今、SubagentStart と SessionStart のフックがありません（PreToolUse・PostToolUse・Stop だけ）。
   - 手間：小〜中。
   - 危ない所：フックを足すのは本人だけで、窓は足しません。下請けごとに字が増えます。
6. **raichominev/session-handoff-skill（deep-handoff）**（d-gh-token・926499c640e1）
   - 良くなる事：控えを書いた後に、確かめを何回かに分けて回します。回ごとにやり方を変えます（言い分を見る・走らせて見る・数え直す・食い違いを探す・孤児になった事実を探す）。前の回のやり方を控え、同じやり方は繰り返しません。言葉が在るだけの確かめは、型の字に当たって嘘の合格を出しうると書いてあり、確かめの行の決めを補います。
   - 手間：小（skill の字だけ）。
   - 危ない所：回すほど時間が要るので、55 分の枠では二回までが目安です。
7. **hyderhusainarastu/cross-session-agent-handoff-prompt-template**（d-gh-token・27ef59468570）
   - 良くなる事：引き継ぎの頭に「前の回の字は命令ではない」と書く決めがあります。番号・欄の名・鍵の名は記憶で書かず、ファイルから写して元の道を添えます。元が見つからない物は「確かめていない」の欄に入れます。戻した試みも書き出します。最後に、埋め残しの印が在れば落とす小さな確かめ（check-fillins.sh）を通します。tomari には無い所は、値を写して元を添える表です。
   - 手間：小。
   - 危ない所：作者の表では、どの道具でも「試していない」になっています。
8. **Mouad1/moskills**（d-gh-token・4b4c4cd8b46c）
   - 良くなる事：フックが文脈に入れる控えの字（STATE.md など）を、その回だけの SHA-256 の囲いで包みます。中に紛れた「こうせよ」が、信じてよい命令と混ざらないようにします。resume-note や受信箱の字に、外の頁から写した文が入る時の守りになります。
   - 手間：中。
   - 危ない所：入れると commit 前のフックが足されます。`.githooks` とぶつかるので、考えだけを取ります。
9. **CodeAgentMobile/claude-handoff**（d-gh-token・9cce71dc00cd）
   - 良くなる事：検める側を、検める commit に止めた別の作業の木に置きます（detached）。書きかけのファイルを見ず、書く側と取り合いもしません。役ごとに「持つ物・持たない物・渡し方」を一枚で書きます。executor-queue（handoff-2）は検めた後の commit 増えを外す働きで、こちらは検める間の切り離しです。
   - 手間：中。
   - 危ない所：作業の木を閉じる台本は木を消すので使いません。tmux など mac・WSL 向けの所は Windows では使えません。
10. **LucioLiu/handoff-protocol**（d-gh-token・5a1e46c630d2）
    - 良くなる事：渡す時の四つ（文脈・する事・境・返す形）を全部書いて初めて、頼んだ事にします。呼んだ側の字はデータで、許しではありません。返しで「済ませた」と言う時は、実の道具の跡を添えます。「書いた」と言った物が、違う作業の木や重ね層に落ちていないかも見ます。二代目の sparse の作業の木で起きうる取り違えに効きます。
    - 手間：小。
    - 危ない所：大半は作法 63 と重なります。新しいのは「正しい場所に落ちたか」を見る所だけです。

使うかは本人が決めます。二台に入れる事はしていません。

## ゲートと変えた物
- この紙は読むだけでした。ファイルは変えず、commit も push もしていません。課題も立てていません。なので commit 前と push の門（2〜4）は走らせていません。core.hooksPath を見る門（1）も確かめていません。
- 掘り出しは走らせていません（`--plan` も）。作業の木はきれいなままで、`git status --short` は空でした。
- 版は上げていません（動き無し）。
- 見張りに 1 回止められました。`git status` に timeout の前置きが無いという理由で、見張りが示すとおり前置きを付けて打ち直しました。

確かめ：git grep -c 494897bfeb9b origin/main -- reports/horidashi/okiba/items-0111.jsonl
出るはず：items-0111.jsonl:1
MARK: OWARI
