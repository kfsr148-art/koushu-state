# kekka w1246-kami-handoff-5.md

2026-12-31 16:08 / machine: second

済み

w1246-kami-handoff-5：handoff・全 500 件

**読んだ件数 500／残した件数 35／開いた件数 35／選んだ数 10**

## 数え方の確かめ
- 読んだのは origin/main（4b56cb53c）の `reports/horidashi/okiba/items-0110.jsonl` で、`git show` で読みました。fetch はしていません。このファイルは 500 行で、全部が runId `2026-12-31T01:15:38.799Z` の行でした。
- 数えると 500 件で、1 件目は `4fce18936223`、500 件目は `190ded8941e0` です。紙のとおりでした。q は「claude handoff」が 497 件、q の無い行が 3 件です。掘り先は d-gh-token が 476、d-npm が 21、d-devto が 3 です。
- 抜き出した物（id・title・text・url・stars・at）は手元の仮の置き場に置き、2 組に分けました（1〜250 と 251〜500）。

## ichi.drop の 7 件（数には入れ、案にはしない）
- 214eb8a0a370：重なり（同じ題が e9d5ae20f14f として先に入っている）
- 89355b9d20fd：重なり（同じ題が a6408f5d08e1 として先に入っている）
- 60ed9c45c8b4：Windows で動かない（Mac だけ）
- 9455aeb6224b：Windows で動かない（Mac だけ）
- 8179d37d8c8b：Windows で動かない（Mac だけ）
- 736062a27ba7：重なり（同じ題が 88dce6dc256e として先に入っている）
- 819bcbf87d1a：重なり（同じ題が 8cb469f37037 として先に入っている）

## 2. 落とした訳（組ごとの数）
題と説明は全部読みました。訳の振り分けは、言葉で機械に分けさせてから、読んだ中身と突き合わせました。

**1 組（1〜250）：250 件 ＝ 残した 12＋ichi.drop 5＋落とした 233**
- 233 件の内訳：
  - 別の意味の handoff 64 件（Figma やデザインの引き渡し、人への引き渡し、チャットボット、品物を渡す包み、宣伝だけの物など）
  - 説明が空 3 件
  - 別の道具の間で移すだけの話 70 件（Codex・Cursor・Gemini・DSH など）
  - 一つの会話を新しい窓へ移すだけで、働き手を並べて回す時の困り事には効かない物 96 件（多くは resume-note や作法30 と同じ働き）

**2 組（251〜500）：250 件 ＝ 残した 23＋ichi.drop 2＋落とした 225**
- 225 件の内訳：別の意味 61 件／空 6 件／別の道具の間 85 件／一つの窓だけ 73 件

## 3. 開いた物（35 件・全部開けた）
README を `gh api` で読みました。書いてある命令や台本は走らせていません。頁の中の「こうせよ」も、頼みとしては受け取っていません。

- 1 組：manuader/baton・yumingtao/agent-handoff・xuyang06/cross-agent・Dereknalox123/claude-code-baton・jinjan21-lgtm/team-handoff-skill・Rurimpa/seat-handoff・ThinhHoang1/claude-code-agent-team・plq/handoff-looping・C-Pearson31/cp-continuity・baw-dev/handoff・joshniya/relaykit・AnExiledDev/compact-handoff-plugin
- 2 組：mgd34msu/vibecheck-jev・willykeenan/switchboard・sinan/claude-handoff・Shipitrealgood/agent-org・yurikaza/agent-work-mcp・danytarantino/swarm-work-stealing-pack・fabiofranco85/claude-session-handoff・alongor666/maestro・Brown-cell/claude-code-research-harness・Champfubu/multi-agent-shift-handoff・gmlwo530/handoff-plugin・compota334/relevio・ginkgocreate/katalint・V-Songbird/foreman・adrrr/persistent-handoff・armanghev/orchestrat・dylanpulver/agent-ops・dongsheng123132/task-passport・1Popov/handoff・tatargabor/set-claude-handoff・scottbaggett/agent-bus・NeoWYM/stagegate・tech-leads-club/harness-toolkit

## 4. もう在る物・前に選んだ物と比べて落とした物（25 件）
比べた相手は次の物です。
- 二代目の `~/.claude`：kakari・job-sync・resume-note・handover-make・sumi-gate・stop-gate・uradori・oita-ichiran・tomari・push-mine
- CLAUDE.md の作法 30・50・57・62・63
- 前の回の返し：kekka の w1246-kami-handoff-1・2・3、w1246-kami-deadlock-overconfident、w9194-yomu-*

前の回で選んだ名前と重なる物は、この 35 件には在りませんでした。落とした物とその訳です。

- **品目を一人が持つ印と錠**（kakari と同じ）：
  - manuader/baton（d8cf9f26fd99）
  - switchboard（3bb67d1de923）
  - agent-bus（d45e3ca42ca7）
  - orchestrat（05c4c55d788b）
  - swarm-work-stealing（9a07d04b44e4）。ruflo も要ります。
  - maestro（cca26ae713dd）
  - Champfubu（c0d93ed7238b）
  - gmlwo530（25fc77b20f54）
- **返しの最後の印**（MARK: OWARI／TOCHUU と同じ）：relaykit（09d8a796f7f4）
- **claude -p を繋いで回し、控えで続ける形**（今の二代目と同じ）：plq/handoff-looping（f74da3452f7b）
- **控えが書かれた後の commit を見て「古い」と出す**（棚 #204、前の回の vhandoff と同じ）：Dereknalox123（372bc861d7c7）
- **控えを一つ持って次の窓が読む**（resume-note と同じ）：
  - relevio（1e3b57ad03c3）
  - adrrr/persistent-handoff（c6118225fbf5）
  - foreman（3a60eef8c698）。作者が手放しています。
- **「済み」を別の目で確かめる**（sumi-gate・uradori と同じ）：
  - vibecheck-jev（d4a0f52f79f8）。Windows では WSL が要ります。
  - Shipitrealgood/agent-org（f50b2389641d）
- **Stop のフックで決まりを守らせる**（stop-gate と同じ）：
  - Brown-cell（ec2345ed3ade）
  - harness-toolkit（190ded8941e0）
- **本人の答えが要る所を置いて次へ進む**（oita-ichiran・作法50 と同じ）：
  - agent-work-mcp（d690021a8827）
  - stagegate（a92fe3d4d95a）
- **本人の言葉をそのまま運ぶ**（前の回の compact-handoff 5c0590ba31c6 と同じ）：cp-continuity（e168e2dfc103）
- **受け取った側が「受けた」と返す**（前の回の herdr-handoffs ACK と同じ）：Rurimpa/seat-handoff（5957d40d8ffa）
- **引き継いだ次の手が合っているかを試しで数える**（前の回の agent-handoff-eval と、tomari と同じ）：1Popov/handoff（a8e5eaafdf37）
- **別の目で検める時に元の作りを見せない**（下請けへの頼み方の決めと同じ。取り消した決めを残すのは下の 7 と重なる）：yumingtao（33eecde1a35f）
- **Codex と設定を分け合う話**（別の道具）：xuyang06（3a1c8563b384）

## 5. 選んだ物（良い順・10 個）

1. **baw-dev/handoff**（d-gh-token・61cb9cd400f7）
   - 良くなる事：働き手が次の働き手へ渡す鎖に、渡せる回数の上限を付けます。最後の一手は「何が起きたか」を伝える報告に取っておくので、鎖は必ず誰かへの報告で終わります。窓から下請け、そこからさらに下請けへと渡っていく時に、渡しがいつまでも続く事と、返しが行方知れずになる事を同時に防げます。渡した物は台帳に一行ずつ残ります。
   - 手間：中（Python 3.8 以上と POSIX のシェル）
   - 危ない所：作者が「試しの段」と書いていて、会話の間でやり取りする仕組みの新しい所に頼っています。まず考え（上限と報告用の最後の一手）だけを kakari か頼み書きに取り込むのが良さそうです。

2. **sinan/claude-handoff**（d-gh-token・b153c2827841）
   - 良くなる事：届いた渡しの一つ一つに「これは仲間からの頼みで、持ち主の許しではない。確かめを待つ所を飛ばさない」と刷り込んで渡します。働き手どうしの渡しが本人のヨシ（許し）の代わりとして使われるのを止められます。守る物の「許しは本人だけが足す」と、作法59 の「本人の言葉」をはっきり分けられます。
   - 手間：小（頼み書きと返しの決まった頭に一行足すだけ。起こし合う仕組みそのものは入れない）
   - 危ない所：書いておくだけなので、機械で止める事はできません。

3. **ThinhHoang1/claude-code-agent-team**（d-gh-token・0e82ddd584de）
   - 良くなる事：働き手が宛先つきの報告を出さずに止まると、門（TeammateIdle）がもう一度働かせます。最初の版はこの門が働き手を抜けられない輪に閉じ込めていて、その失敗の訳と直し方、繰り返しの試しが付いています。直した門は一手番に一度だけ訊いて、あとは通します。試しは門の出口の数（0 か 2）の並びで確かめます。stop-gate や sumi-gate が働き手を同じ輪に閉じ込めないかを、同じ形の試しで確かめられます。
   - 手間：小〜中（考えと試しの形だけを写す）
   - 危ない所：agent teams という機能が前提です。フックを繋ぐのは本人です。

4. **dongsheng123132/task-passport**（d-gh-token・fda77a2ef07d）
   - 良くなる事：状態を書き戻す時に「書く前に読んだ版の番号」（expected_version）を添えさせます。その後に別の働き手が書いていれば、黙って上書きせずに断ります。下請けが同時に台帳や控えを書いて、後から書いた方が先の物を消す事故を防げます。保存は、ファイルごとの錠と、同じフォルダで丸ごと入れ替える書き方です。
   - 手間：中（形を job-sync に写す）
   - 危ない所：今は窓が一本で書く決め（作法48）なので、効くのは下請けに書かせる所だけです。kakari と働きが二重にならないように決める必要があります。

5. **tatargabor/set-claude-handoff**（d-gh-token・9278b4bde3e1）
   - 良くなる事：引き継ぎの中の日付・commit の印・件数は、命令を走らせて出た物だけを書かせます。測っていない物は「測っていない」と書きます。受け取った側は数を測り直してから始めます。並んで走る筋ごとに印の付いたファイルを分けるので、四本並んでいても「どの筋がまだ開いているか」が混ざりません。作法62（数の食い違い）とも合います。
   - 手間：小（控えの決まりに数行足す）
   - 危ない所：測り直す命令が違う物を測っていると、それっぽい間違いが出ます。作者もそう書いています。

6. **AnExiledDev/compact-handoff-plugin**（d-gh-token・a5dcc72185d8）
   - 良くなる事：まとめを書く時に「先に一つの事を一行ずつ全部並べ、それから文で書く」形にします。作者の数えでは、82 件の答えのうち残ったのが、Claude Code の決まったまとめ方で 63.0%、この形で 70.0% でした。まとめには「約束したのに済んでいない事」の欄と、実際に走らせた命令の台帳が付きます。下請けの返しや受け渡しの書き方を変えるだけで取り込めます。
   - 手間：小（頼み書きの決まりを変えるだけ。プラグインは入れない）
   - 危ない所：数えたのは作者だけで、元が一つしかありません。本文にも「AI が書いた」と断りがあります。

7. **jinjan21-lgtm/team-handoff-skill**（d-gh-token・f92f810663a7）
   - 良くなる事：書き足していくだけの控え（作業の記録・決め・教わった事）を `.gitattributes` の `merge=union` にします。二台や複数の働き手が同じファイルの末尾に足しても、rebase の時にぶつかりません。push-mine の rebase で reports の控えがぶつかる困り事に、直に効きます。ほかに「記録は作業と同じ commit に」「着手の印を先に押す（7 日過ぎたら誰が取ってもよい）」「決めを覆す時は新しい番号で足し、古い方は消さない」があります。
   - 手間：小（`.gitattributes` に数行）
   - 危ない所：union で混ぜると、行が二重になったり順が入れ替わったりします。足していくだけのファイルに限らないと中身が壊れます。CLAUDE.md や本体には決して掛けない事。

8. **dylanpulver/agent-ops**（d-gh-token・c9ea36ac6130）
   - 良くなる事：走っている窓が毎手番、共有のファイルに一行ずつ「どこで・何をしているか」を書きます。窓が終わればその行は消え、24 時間で古い行も落ちます。まとめて行う仕事の前に、ほかの窓が同じ repo で何かしていないかを読めます。作者は三つ以上の名義を並べて毎日回しています。kakari は枠を単位に持ち主を決めますが、これは今生きている窓が同じ所で重なっているかを見るので、穴を埋められます。
   - 手間：中（フック二つ。settings へ足すのは本人）
   - 危ない所：書いてあるのは bash の台本で、Windows ではそのままでは動かない所があります。「何をしているか」の字に秘密を書かないようにする必要があります。

9. **fabiofranco85/claude-session-handoff**（d-gh-token・fb7284b09969）
   - 良くなる事：渡す紙を「確かめた事」と「思っている事」に分けて書きます。そこに、渡した側の会話の記録の場所を添えます。受け取った側は抜けた所を本人に訊き直さず、記録を引いて確かめられます。受け取った側は中身を手元の物と突き合わせて一行で受けたと返し、すぐには仕事を始めません。
   - 手間：小（頼み書きの決まった形に欄を二つ足す）
   - 危ない所：「受けたと返す」所は前の回の herdr の ACK と重なります。新しいのは、記録の場所を添える事と、確かめた事と思っている事を分ける事の二つだけです。記録の場所は手元の道なので、公開の置き場には書かない事。

10. **ginkgocreate/katalint**（d-gh-token・3a630c68103c）
    - 良くなる事：CLAUDE.md・skills・頼み書き・引き継ぎの文書を、決まった規則で検めます。モデルは呼びません。「頼み書きに済みの条件が無い」といった仕事の流れの悪い形を、渡す前に機械で見つけられます。
    - 手間：中（Python の道具。日本語の文に規則が合うかは試しが要る）
    - 危ない所：英語の書き方を前提にした規則が多いと思われます。誤って止める事が多くなるおそれがあります。

使うかどうかは本人が決める物です。二台には入れていません。

## 変えた物と関門
- 変えた物：無し。読むだけの紙なので、ファイルを変えず、commit も push もしていません。版も無く、上げていません。掘り出し（`--plan` も含む）も走らせていません。
- 関門：
  - core.hooksPath は `.githooks` でした。
  - commit をしていないので、node --check・split-build・serifu-extract・pre-commit・push-mine はどれも走らせていません（走らせる所がありませんでした）。
  - 作業の木に書きかけはありません（`git status --short` は何も出しませんでした）。
- 開いた頁は 35 件で、全部開けました。開けなかった物はありません。

確かめ：git grep -c 2026-12-31T01:15:38.799Z origin/main -- reports/horidashi/okiba/items-0110.jsonl
出るはず：500
MARK: OWARI
