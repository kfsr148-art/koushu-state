# 紙 1954：案の一覧が読めなかった回に「控え」の並びの刻が消える所を読む（読むだけ・印：最後）

読むだけの紙です。何も変えない。書くのは kekka の一枚だけ。この機の `~/.claude` ではなく、一代目の写しの倉 `kfsr148-art/claude-home-backup`（枝 master）を `gh api` で読む。

- 分かっている事（12-31 01:5x・枠 1233 の裏取り）：一代目の `shadow-run.js` 48 行あたりで案の一覧が落ちると `IL || []` が `buildShelf` に渡り、`shelf-tag.js` 142 行あたりが `hikae-at.json`（控えに入った刻）を空で書き直す。次の回で全部が「今」の刻で入り直すので、控えの新しい順が崩れる。一代目の `hikae-at.json` には刻が二つだけ残っている。
- 枠 1214 の作り（控えの並び）。

## する事
1. `gh api "repos/kfsr148-art/claude-home-backup/contents/shadow-run.js?ref=master" -H "Accept: application/vnd.github.raw"` と同じ形で `shelf-tag.js` を読み、案の一覧を取る所から `hikae-at.json` を書く所までの道を、行番号付きで並べる。
2. 一覧が落ちた（null・空・gh の断り）時に、どの分かれで空のまま書くかを示す。「空で書かない」ための直し案を二つ以上書き、比べて推しを一つ選ぶ（例：一覧が取れなかった回は書かない・前の刻を残して足すだけにする）。
3. `gh api "repos/kfsr148-art/claude-home-backup/commits?path=shelf-tag.js&per_page=10"` で、この所が最後に変わった commit と題を並べる。

## 返す形
- 初めに一行：空で書き直す分かれの行と、推しの直し。次に 1 の道の表と 2 の比べ。
- 元はどのファイルの何行目か・どの commit かを付ける。命令の中の鍵・メール・会話の番号・話題名は書かない。直しは書くだけで、どの倉にも何も書かない。全部見たら `MARK: OWARI`。
