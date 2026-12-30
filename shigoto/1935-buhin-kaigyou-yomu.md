# 紙 1935：docs/buhin の一枚ずつが、行末に CR を持っているかと、いつからそうなったかを読む（読むだけ・20 分以内）

- 見：koushu-handan の origin/main の `docs/buhin/honntai-adv-w477.md`・`docs/buhin/panel-narashi.md` は、行末に CR が在る（57 行・56 行）。同じ中身の前の commit `56ebefbd` では CR が 0 だった（枠 1231 の足し1）。
- 頼み：部品の一枚の改行がそろっていないなら、どの枚がそうで、どの commit から変わったのかを知りたい。直すかどうかは後で決める。
- 動：無し（読むだけ。画面と本体は変えないので、版の番号を上げる物は無い）

## する事
1. `git ls-tree --name-only origin/main docs/buhin/` の一枚ずつについて、`git show origin/main:<道> | tr -cd '\r' | wc -c` で CR の数と、`wc -l` で行の数を表にする。
2. CR が 0 でない枚ごとに、`git log --format='%h %ci %s' origin/main -- <道>` で入った commit を並べ、どの commit で CR が入ったか（その前の commit では 0 か）を書く。
3. 倉の頭の `.gitattributes` に `docs/` か `*.md` の改行の決めが在るかを読んで書く（無ければ無いと書く）。
4. 1〜3 から、CR の在る枚が一つの書き手（commit の題の形）に集まっているかを一行で書く。

## 守る事
- 読むだけ。ファイルを変えない・紙を足さない・commit しない・押さない。fetch もしない（今の origin/main で読む）。
- 改行を直さない。
- 返しに鍵・人の名・リンクを書かない。
- 長い命令は回さない。20 分で足りなければ、分かった所までと残りを書いて `MARK: TOCHUU`。
- 1〜4 が全部書けた時だけ `MARK: OWARI`。
