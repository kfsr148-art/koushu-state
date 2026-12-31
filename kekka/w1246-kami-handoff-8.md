# kekka w1246-kami-handoff-8.md

2026-12-31 16:21 / machine: second

済み

w1246-kami-handoff-8：handoff・全 427 件

**読んだのは 427 件、残したのは 42 件、開いたのは 42 件、選んだのは 7 個です。**

この紙は読むだけです。ファイルは変えておらず、commit も push もしていません。本体に触れないので版の番号もありません。

- **門（1）**：`git config core.hooksPath` は `.githooks` でした。
- **門（2）〜（4）**：commit も push もしないので、走らせていません。
- **作業の木**：`git status --short` は空でした。fetch はしていません。読んだのは今の origin/main（4ce9da849b4e）です。
- **掘り出し**：`--plan` も含めて走らせていません。

## 1. 抜き出しと組分け
- `git show origin/main:reports/horidashi/okiba/items-0113.jsonl` を手元の仮の置き場へ写しました。そこから `id・title・text・url・stars・at` だけを抜き出しました。
- 件数は合いました。
  - 同じ runId の行は 427 件でした。
  - 1 件目は 470c05aca649、427 件目は 42db8e15b014 でした。
  - q は「claude handoff」が 406 件、q の無い行が 21 件でした。
  - 掘り先は GitHub が 406 件、dev.to が 21 件でした。
- 組は 2 つです。1 組が #1〜#214、2 組が #215〜#427 です。説明はどれも 300 字以下で、切れていません。題と説明は全部読みました。
- `ichi.drop` の 6 件は読む数に入れ、案にはしていません。外された訳は次のとおりです。
  - #76 07c6d71a9fc6：Windows で動かない：iPhone・iPad だけ
  - #193 feeb8f70294e：重なり：同じ題が先に入っている（fddb7d1ed229）
  - #355 38620f12825a：重なり：同じ題が先に入っている（ab2b022cc13d）
  - #382 92d0d815d943：重なり：同じ題が先に入っている（2edb02005b21）
  - #387 37c5f5852333：重なり：同じ題が先に入っている（2edb02005b21）
  - #424 a12ba7008b97：重なり：同じ題が先に入っている（437a02fd3aac）

## 2. 落とした訳（組ごとの数）
訳の分け方は、題と説明を読んでから字の目印で振り分けた窓の数えです。

**1 組（214 件）＝ 残した 19 ＋ ichi.drop 2 ＋ 落とした 193**
- 一人の会話を残して再開するだけで、もう在る resume-note・前に選んだ compact-handoff などと同じ型：88
- 別の道具の間の話が主（Cursor・ChatGPT・Telegram・Obsidian・VS Code など）：71
- 別の意味（Claude Design から作りへの受け渡し）：20
- 別の意味（患者・営業・税・人への引き渡しなど）：10
- 説明が空：4

**2 組（213 件）＝ 残した 23 ＋ ichi.drop 4 ＋ 落とした 186**
- 一人の会話を残して再開するだけ（同じ型）：103
- 別の道具の間の話が主：59
- 別の意味（人への引き渡し・別の商い）：12
- 別の意味（デザインの受け渡し）：8
- 説明が空：4

## 3. 開いた物（42 件・全部開けた）
- **GitHub の 36 件**：README を `gh api` で読みました。
  - 退いた repo が 2 件あります。wan-huiyan/context-baton（#9）は session-handoff へ移っていて、yangchoi/claude-session-memo（#330）は claude-code-os へ移って archive されています。どちらも README は開けました。
- **dev.to の 6 件**（#408・#410・#413・#418・#420・#421）：頁を読む下請けに読ませ、6 件とも開けたと返ってきました。
  - その下請けの返しは「確かめ：none」で、機械で確かめる行がありませんでした。なので dev.to の中身は下請けの読みのままで、窓は自分で頁を開き直していません。
- 書いてある命令や台本は一つも走らせていません。頁の中の「こうせよ」も頼みとして受けていません。

## 4. もう在る物・前に選んだ物と比べて落とした物（35 件）
比べた相手は次の物です。
- **二代目の `~/.claude`**：kakari・kami-in・kami-matsu・helper-watch・ura-sub（SubagentStart と SubagentStop の控え）・kensan（返りの「確かめ：」を走らせ直す）・resume-note・rewake-limit・tomari・sumi-gate・stop-gate・secret-gate・usage 系、それと settings.json の hooks（PreToolUse・Stop・PostToolUse）
- **CLAUDE.md**：作法 48・50・63
- **前の回の返し**：nidaime-jobs の w1246-kami-handoff-1〜7・deadlock-overconfident・w1194-kami-1／3 の out.txt
  - `kekka/` はこの台には在りませんでした。
  - 名前が前の回とそのまま重なる物はありませんでした。

落とした物と訳：
- **compact-handoff と同じ働き**（圧縮や `/clear` の前後に控えを入れ直す）：
  - REMvisual/claude-handoff（#31）
  - joeblackwaslike/anti-compact（#34）
  - ddaanet/handoff（#14）
  - kylesnowschwartz/claude-handoff（#398）
  - zxyyang/claude-auto-handoff（#360）
  - Continuous-Claude-v3（#305）
- **resume-note と同じ働き**（起こし直す時に控えを入れる・前と変わった所を見せる）：
  - 392fyc/claude-handoff（#163）
  - micahchoo/ccairn-handoff（#130）
  - PresentJay/autopilot-skills（#21）
  - quantsquirrel/claude-handoff-baton（#322）
  - shiplog（#392）
  - jalyper（#209）
- **kakari・kami-matsu（触）と同じ働き**（持ち主は一人だけ・錠）：
  - mclaude（#115）
  - opencue/colony（#27）
  - mundabra/consult-cli（#206）
  - mnw/A2AChannel（#57）。受ける・断る・期限切れの形は前の回の alexlin519 と同じで、Mac のアプリでもあります。
- **helper-watch と同じ働き**：dev.to 「pull-based JSON handoff ledger」（#420）。黙っている時間が来たら知らせるのは helper-watch の「落ちた見分け」と同じです。
- **uradori・kensan と同じ働き**（作り手が書いていない確かめで「済み」を決める）：
  - claw-orchestrator（#308）
  - choughton/llm-handoff（#36）
  - dev.to 「Long-Running Agents」（#421）
- **MARK の OWARI・TOCHUU と同じ働き**：malphas-gh/ralph（#373）。STOP ファイルに DONE か BLOCKED を書き、途中の物は `.progress.md` に残る作りです。
- **作法 48 と同じ**（書き手と commit する人を分ける）：escapables/template（#345）
- **前の回の cacawaca と同じ**（会話の記録から模型を通さずに作り直す）：fvhreimert（#207）
- **前の回の aprilvkuo と同じ**（溜まる量を抑える）：WeirdSky924（#66）
- **前の回の OpenMOSS と同じ**（足すだけの列）：TUNC-AI/tunc-clm（#120）。作者自身の測りでも、一度に読み取るなら普通の文章が勝つとしています。
- **sumi-gate・stop-gate と同じ**（Stop で止めて書かせる）：denis-sle（#385）
- **許しの決まりに触る**（本人だけが足す物）：jknoll/multihost-utils（#376）。permission-share が許しを別の所へ写すためです。
- **Mac・Linux だけ、または入れる時に指示のファイルを書き換える**：IEZhu/Agents（#303）
- **Docker と別の DB が要って重い**：dev.to 「parallel sessions know why」（#413）
- **頼み書きの決まり（段の種・確かめ）と同じ**：dev.to 「More context will not fix」（#410）。Owner・Evidence など六つの問いです。有料の物への誘いもあります。
- **選んだ 1 番と同じで、それより弱い**：overwatch（#240）
- **選んだ 2 番の考えと同じ**：SuperInstance/Claude_Baton（#339）、dev.to 「Context Rollovers」（#418）。使用率の区切りごとに一度だけ警告する所は 2 番に含めました。
- **もう退いた・移った**：wan-huiyan/context-baton（#9）、yangchoi（#330）
- **中身が説明より狭い**：agent-bus の event log の本体（#11）。本体は kakari・job-sync と同じです。reconciler の所だけを 7 番に採りました。

## 5. 選んだ物（良い順・7 個）
どれも、入れるかは本人が決めます。二台には入れていません。

**1. t3chn/agent-governance**（GitHub・b95cb5c054db・#364）
- **良くなる事**：
  - 下請けの定めに `contract:`（出す物の印）を書き、SubagentStart でその期待を下請けに入れます。SubagentStop では返しの中身を印と照らし、足りなければ警告します。
  - 今の ura-sub.js は SubagentStop で控えを書くだけで、中身は見ていません。kensan は紙の返りの「確かめ：」を見る物で、窓の中の下請け一本ずつの返しは見ていません。
  - これを使うと、「下請けが確かめの二行や元の場所を付けずに返した」のを、窓が使う前に機械で拾えます（作法 63 の「元の場所付きで返させる」）。
- **手間**：中（考えだけを node で ura-sub.js の stop の側へ写す）
- **危ない所**：
  - 元は Python で、setup.sh は settings.json を書き換えます。走らせず、hooks を変えるのは本人です。
  - 印の照らし方は字の当て合わせで、意味までは見ません。

**2. dev.to 「Claude Code context limit: a handoff hook」**（dev.to・1a55d430bbb8・#408）
- **良くなる事**：
  - PreToolUse の鉤が会話の記録から今の使用量を足し合わせます。決めた量を超えると、Write と Edit 以外の道具を断り、引き継ぎの控えを書かせます。下請けの記録（subagents/agent-<id>.jsonl）にも、別の上限を掛けられます。
  - 今の二代目が使用量で止まるのは、使用の上限（rewake-limit・idle-wake）の時だけです。会話の窓が膨らんだ時に、壊れる前に引き継ぎを書かせる門はありません。
  - #418 の「75・85・92% の区切りごとに一度だけ警告する」形も足せます。
- **手間**：中
- **危ない所**：
  - 元は bash・python3・jq で、Windows のことは書かれていません。
  - 記録が一手遅れるので、最初の一手はすり抜けます。
  - 道具を断る鉤は、今の PreToolUse の見張り（block-wait など）とぶつかるおそれがあります。足すのは本人です。

**3. b7069484/Cleave-for-Claude のループ検出**（GitHub・b398890e58d1・#357）
- **良くなる事**：
  - 続けて出た引き継ぎの控え（NEXT_PROMPT）が、行の 85% を超えて同じなら警告します。3 回続けば止めます。
  - TOCHUU で列に戻った紙が、毎回同じ所で止まって取り直され続けるのを、「同じ物をそのまま試し直さない」（作法 58）の機械の見張りにできます。
  - 今の tomari は控えを書く道具で、似た TOCHUU が続くことは数えていません。
- **手間**：小〜中（前の返しと今の返しの「残り」を行で比べるだけ）
- **危ない所**：
  - 似ているかの区切り（85%・3 回）は作者の数えだけです。
  - 本当に人手待ちで止まっている物まで止めないよう、oita-ichiran に載った物は外す必要があります。

**4. lionglan624-blip/claude-handoff**（GitHub・afc817a2853c・#375）
- **良くなる事**：
  - Windows で `claude -p` を起こす時の、二つの見分け方です。
    - stream-json の流れに AskUserQuestion か (y/n) が出たかを見ます。
    - 終わりの番号が 0 でも、最後の字が問いで終わっていないかを見ます（endsWithQuestion）。
  - 働き手が「済み」の形で終わりながら、実は問いを残して止まっていた物を拾えます。拾った物は TOCHUU か「人手待ち」の一覧に回せます。
  - Windows に向けて作られていて、この台に合います。
- **手間**：小（見分けの関数の考えだけ）
- **危ない所**：
  - 拾った後に窓を殺して Windows Terminal で開き直す所は取らないでください。人の手を待つ作り（「守る物」の一行目）とぶつかります。
  - 問いの字の目印は英語が主なので、日本語の問いの形を足す必要があります。

**5. tiensi/search-drill-iterate**（GitHub・e6009f7fa0a7・#198）
- **良くなる事**：
  - 調べの下請けを何代も続ける時、渡す物を一枚の文書だけにします。その文書は次の 4 つの節を持ちます。
    - 分かった事
    - 調べた道（何を調べ、どうだったか）
    - 決めた事と訳
    - 開いている問い（行き止まりは `UNFILLABLE: 訳`）
  - 次の下請けは「調べた道」を見てから探すので、同じ調べのやり直しが減ります。
  - `/imozuru` で下請けを並べたり継いだりする時の頼み書きに、そのまま使えます。tomari は止まった物の控えで、調べの道の控えではありません。
- **手間**：小（頼み書きの型を一つ足すだけ）
- **危ない所**：
  - 文書が膨らみます。
  - 秘密を書かない決まりは、その文書にも掛かります。

**6. AlirezaYegane/pilot の傷みの印**（GitHub・54f95b648799・#65）
- **良くなる事**：
  - 長く回る窓の傷みを、8 つの印で数えます。たとえば「同じ道具を同じ中身で繰り返し呼ぶ」「人の返しの無いまま同じファイルを何度も直す」などです。
  - 数えた点に、境目で行ったり来たりしない仕組み（ヒステリシス）を掛けてから、警告と引き継ぎを出します。
  - 今の見張りは、使用量と「止まり」を見ています。一つの窓の中の空回りを、引き継ぎに切り替える合図はありません。
- **手間**：中
- **危ない所**：
  - まだ alpha で、作者自身が試している段です。
  - 鉤を 7 つ足す作りなので、そのままは入れず、印の考えだけを取ります。

**7. TadMSTR/agent-bus の reconciler**（GitHub・4acd6dee26c1・#11）
- **良くなる事**：
  - 置き場のファイル（引き継ぎ・頼み・済みの控え）のうち、記録の側に対応する行の無い物を、5 分ごとに拾います（artifact.untracked）。
  - 例えば、働き手が kekka や控えを書いたのに job-sync や台帳に行が無い、という食い違いです。その逆向き（台帳だけ在って物が無い）も、同じ形で拾えます。
- **手間**：小〜中（node で置き場と台帳を突き合わせるだけ）
- **危ない所**：
  - 元は Python・NATS・cron です。考えだけを取ります。
  - 外す印（.reconcile-ignore）は誰でも置けるので、見張りの境にはなりません（作者もそう書いています）。

## 残り
残り0件

確かめ：git grep -c t3chn/agent-governance origin/main -- reports/horidashi/okiba/items-0113.jsonl
出るはず：items-0113.jsonl:1
MARK: OWARI
