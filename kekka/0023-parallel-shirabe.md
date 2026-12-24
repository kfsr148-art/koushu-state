# kekka 0023-parallel-shirabe
始めた刻 2026-12-24 15:28:53・終えた刻 2026-12-24 15:33:44・machine: first（もう一台が止まっていた間にこちらで済ませた）

注：紙の「Parallel」は、名で探して当たった「Parallel Code」（Claude Code などを並べて回すデスクトップの道具）と見た（見込み）。違う道具なら下は当たらない。原文を読んだだけで、何も入れていない。版は今の main の字。

1. 要る環境：書いてある言葉「desktop app for macOS and Linux」／「Requires Node.js 22.12 or later」（ソースから組む節）／起こすには対応する agent の CLI を一つ以上入れる。OS の版は見つからない（重い仕事の守りの節に「This needs systemd」、252 より前は記憶の上限だけ効く、とある）。— 読んだ所：説明書き（README）の冒頭・Getting started・Build from source／features の「Running and isolating code」。元一つ（作り手の文書）
2. Windows：書いてある言葉「macOS and Linux」（対応 OS）。Windows は「On Windows, the npm scripts use POSIX shell syntax, so run them through Git Bash」と、後片付けの台本の「On Windows they run in `cmd.exe`」がある。配る形に Windows 版は無い。「Windows で動く」と言い切る字は見つからない。— 読んだ所：README の冒頭・Getting started・Build from source／features の「Running and isolating code」。元一つ
3. 許しの扱い：説明書き（README と features）には許しの決め方が見つからない。公開のソースには、許しの確かめを飛ばす旗の表があり、claude には `--dangerously-skip-permissions`（広げる作りがある）。子の会話からは飛ばす旗を取り除く関数もある（できる範囲だけで、囲いではないと読める）。変更の提案の字では、入り切りは仕事を作る時に決まる（提案が取り込まれたかは未確認）。— 読んだ所：ソースの「electron/shared/skip-permissions.ts」、公の提案の欄。元一つ
4. 空きメモリ：書いてある言葉「One task can use up to half of the memory … If memory still runs short, the largest program in a task is stopped」「macOS and Windows have no such protection.」（Docker の仕事は一つ 8 GB まで）。Linux だけの守り。空きを見て並べる本数を絞る仕掛けは見つからない（本数の上限として見えたのは相談の「At most two consults run per task and four app-wide」だけ）。— 読んだ所：features の「Running and isolating code」「Planning and coordinating agents」。元一つ

結び：Windows 向けの配布は無く、記憶の守りも Linux だけなので、Windows の器にはそのまま入らない（後半は見込み）。
