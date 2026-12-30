# 紙 1959：本体の雲の検査がこの二日でどう回っているかを数える（読むだけ・印：最後）

読むだけの紙です。何も変えない（検査を起こさない・走り直さない）。書くのは kekka の一枚だけ。GitHub（gh）から読める物だけで見る。

- 分かっている事：本体（koushu-handan）を押すと雲が速い版の検査を回し、`reports/cloud-check-fast-*.md` に返す。check.yml が落ちると配信が止まる（前に v249 で止まった）。

## する事
1. `gh api "repos/kfsr148-art/koushu-handan/contents/reports?ref=main" --jq '.[].name'` で `cloud-check-fast-` の 12-29 からの物を並べ、一本ずつ頭の結果（通った・落ちた・落ちた項目）を表にする。
2. `gh run list -R kfsr148-art/koushu-handan --workflow check.yml --limit 30 --json databaseId,createdAt,conclusion,headSha,displayTitle` で 12-29 からの走りを並べ、1 と突き合わせる。落ちた走りは `gh run view <番号> --log-failed` の頭 30 行で訳を一行。
3. 今の配信の版（koushu-handan の main の `ver.txt`）と、最後に通った検査の版が同じかを書く。

## 返す形
- 初めに一行：12-29 からの検査の通った数・落ちた数と、今の配信が止まっていないか。次に 1・2 の表。
- 元はどの記録・どの走りかを付ける。命令の中の鍵・メール・会話の番号・話題名は書かない。直し案は書いてよいが、何も変えない。全部見たら `MARK: OWARI`。
