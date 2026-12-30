# 紙 1969：この三日で ~/.claude の台本がどう変わったかを一枚にまとめる（読むだけ・印：最後）

読むだけの紙です。何も変えない（台本を走らせない）。書くのは kekka の一枚だけ。GitHub（gh）から読める物だけで見る。

- 置き場：`kfsr148-art/claude-home-backup`（枝 master）。この機の `~/.claude` の写し。

## する事
1. `gh api "repos/kfsr148-art/claude-home-backup/commits?sha=master&since=2026-12-28T00:00:00Z&per_page=100" --paginate` で commit を並べ、刻（日本時間）・印の頭 9 字・題の頭 80 字を表にする。
2. そのうち `.js`・`.ps1`・`.sh` の台本を変えた commit を `gh api repos/kfsr148-art/claude-home-backup/commits/<印>` の files から選び、台本ごとに「変えた回数・足した行・消した行・題に出る枠の番号」を表にする。
3. 一番多く変わった台本 5 つについて、変わった所の要（関数の名前と、何が変わったかを一行）を、最初と最後の commit の差（`gh api repos/kfsr148-art/claude-home-backup/compare/<前>...<後>`）から書く。
4. 同じ台本を一日に 3 回以上変えた日があれば、台本・日・回数を並べる。

## 返す形
- 初めに一行：三日の commit の数・変わった台本の数・一番多く変わった台本。次に 1〜4 の表。
- 元はどの commit かを付ける。命令の中の鍵・メール・会話の番号・話題名・知らせの宛先・合言葉・番地は書かない（差に混ざっていれば伏せる）。直し案は書いてよいが、何も変えない。全部見たら `MARK: OWARI`。
