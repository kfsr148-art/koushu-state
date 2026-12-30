# 紙 1962：公開の配信の版と main の版が揃っているかを見る（読むだけ・印：最後）

読むだけの紙です。何も変えない。書くのは kekka の一枚だけ。GitHub（gh）と公開のページを読むだけで見る。

## する事
1. koushu-handan の main の `ver.txt`・`panel-ver.txt` の中身と、それぞれを最後に変えた commit（`gh api "repos/kfsr148-art/koushu-handan/commits?path=ver.txt&per_page=1"`）の刻と題を書く。
2. 公開のページ（kfsr148-art.github.io/koushu-handan/ の `ver.txt` と `panel-ver.txt`、末尾に `?_=<乱数>` を付けて）を読み、1 と同じかを書く。
3. `gh api repos/kfsr148-art/koushu-handan/pages/builds?per_page=5` で直近の配信の状態（built・errored）と刻を表にする。
4. main の `koushu-handan.html` の `data-ver` と `verTag` の値を grep で一行ずつ出し、`ver.txt` と三つが同じかを書く。

## 返す形
- 初めに一行：公開の版と main の版が揃っているか（本体・パネルそれぞれ）。次に 1〜4 の表。
- 元はどの commit・どのファイルの何行目かを付ける。命令の中の鍵・メール・会話の番号・話題名は書かない。直し案は書いてよいが、何も変えない。全部見たら `MARK: OWARI`。
