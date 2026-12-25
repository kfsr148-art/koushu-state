# kekka 0078-claude-rules-paths.md

2026-12-25 20:22 / machine: second

済み

置いた決まりが効いているかを一番早く見る手：InstructionsLoaded の hook（決まりが読まれた時に動く仕掛け）を使うと、どのファイルが・いつ・どんな訳（`session_start` / `path_glob_match` など）で読まれたかを記録できる。ただしこの紙は読むだけなので、仕掛けは置いていない。手元の物を何も変えずに見るなら、新しい回で `/context all` を開き、「Memory files」の並びを見る。 https://code.claude.com/docs/en/memory ／ https://code.claude.com/docs/en/hooks

## 1. paths の無い決まりと paths 付きの決まりの違い
- paths の無い決まりは、回の始めに `.claude/CLAUDE.md` と同じ重さで読まれる。 https://code.claude.com/docs/en/memory
- paths 付きの決まりは、Claude が Read・Write・Edit で合うファイルを扱った時に読まれる。`cat` や `head` のように中身を見るだけのシェルの命令でも読まれる。 https://code.claude.com/docs/en/memory
- `sed -i` のようなシェルの命令で合うファイルを書き替えても、paths 付きの決まりは読まれない。 https://code.claude.com/docs/en/memory
- 下の階の `.claude/rules/` は、その階の CLAUDE.md と同じく、要る時になってから読まれる。 https://code.claude.com/docs/en/memory
- InstructionsLoaded は、回の始めと、回の途中で後から読まれた時の両方で起きる。読まれた訳の値は `session_start`、`nested_traversal`、`path_glob_match`、`include`、`compact`。 https://code.claude.com/docs/en/hooks
- 別の階に置いた決まりは、Read で間に合わないファイルに触れても読まれ直すことがある、という報告がある。元はこの一つだけなので未確かめ。 https://github.com/anthropics/claude-code/issues/76118

## 2. 家の側（~/.claude/rules）の paths はどこを基点に合わせるか
- 公式の頁によると、作業場の決まりは「`.claude` を持つ場所」を基点にし、家の側の決まりは「回の主な作業場所」を基点にする。ファイルの道そのものではない。 https://code.claude.com/docs/en/memory
- 作業場所を幾つも足した時にどうなるかは、頁に書かれていない。未確かめ。 https://code.claude.com/docs/en/memory
- 家の側の決まりは作業場の決まりより先に読まれる。そのため、作業場の決まりの方が後ろに並ぶ。 https://code.claude.com/docs/en/memory
- 前には「家の側の paths 付きの決まりは全く読まれない」という報告があった（2.1.25 と 2.1.116 の時）。どちらも閉じられているが、直した版は書かれていない。 https://github.com/anthropics/claude-code/issues/21858 ／ https://github.com/anthropics/claude-code/issues/57722
- paths を YAML の並び（`- "**/*.tf"`）で書くと読まれず、カンマで区切った一つの文字列なら読まれた、という書き込みがある。元はこれ一つなので未確かめ。 https://github.com/anthropics/claude-code/issues/21858
- 作業場の下の階から始めると、paths が作業場の根ではなく始めた場所を基点に合わされた、という報告がある（閉じられている）。今の公式の頁は「`.claude` を持つ場所が基点」と書いているので、古い版の不具合と見える。 https://github.com/anthropics/claude-code/issues/65257

## 3. 回の途中で決まりを足した時と、/memory で見える物
- 回の途中で足した決まりのファイルが同じ回で読まれるかは、公式の頁にも報告にも書かれていない。未確かめ。
- 公式の頁が読んだ事を確かめる手として挙げているのは「新しい回で `/context all` を開く」事で、これも回の途中では確かめられない書き方になっている。 https://code.claude.com/docs/en/memory
- 回の途中で paths 付きの決まりが読まれると、中身は道具の結果に付いて入る。それでも同じ回の `/context` には並ばなかった、という報告がある（手入れされず閉じられた）。 https://github.com/anthropics/claude-code/issues/93094
- `/memory` には CLAUDE.md などの記憶の置き場が並ぶ。決まりのファイルの事ははっきり書かれていない。 https://code.claude.com/docs/en/memory
- 家の側の paths 付きの決まりは `/memory` の読まれた並びに出ず、自動の詰め直しの後も出なかった、という報告がある。元はこれ一つなので未確かめ。 https://github.com/anthropics/claude-code/issues/21858

## 4. 下請け（subagent）と claude -p の回
- 下請け、仲間の回、skill から分けた回では paths 付きの決まりが読まれず、paths の無い決まりだけが見える、という報告がある。手入れされず閉じられ、公式の答えは無い。 https://github.com/anthropics/claude-code/issues/32906
- Agent で出した下請けには、paths の無い決まりも渡らなかった、という報告がある。#29423 と重なるとして閉じられた。報告どうしで中身が食い違うので未確かめ。 https://github.com/anthropics/claude-code/issues/61467
- 公式の memory の頁には、下請けで決まりが読まれるかの言葉が無い。 https://code.claude.com/docs/en/memory
- `claude -p` で paths 付きの決まりが読まれるかは、どの元にも書かれていない。未確かめ。
- 公式の頁によると、`--setting-sources` から `project` を外すと作業場の決まりは読まれない。2.1.211 より前は、外しても後から読む決まりは読まれていた。 https://code.claude.com/docs/en/memory
- `--add-dir` で足した場所の `.claude/rules/*.md` は `CLAUDE_CODE_ADDITIONAL_DIRECTORIES_CLAUDE_MD` を付けると読まれるが、paths 付きの物は除かれる。 https://code.claude.com/docs/en/memory

## 調べの範囲
- 公式の頁は二つ読んだ。memory の頁は約 55k 字のうち約 40k 字を原文で読み、残りは要約で見た。hooks の頁は InstructionsLoaded の表を原文で読み、欄の名などは要約で見た。
- 報告は GitHub の 7 件を読んだ。#21858 は頁と書き込みを、#32906・#61467・#93094・#57722・#65257 は gh の読むだけの命令で本文と閉じた訳を、#76118 は調べの結果の題と要約だけを見た。
- 写しの場（claudeissues.com）は繋がらなかった。
- 手元では何も書き替えておらず、何も置いていない。
