# 紙 1972：koushu-state の走りの取り消し 127 本の訳を読む（読むだけ・印：最後）

読むだけの紙です。何も変えない（走らせない・走り直さない・止めない）。書くのは kekka の一枚だけ。GitHub（gh）から読める物だけで見る。

- 分かっている事（紙 1970 の返り）：koushu-state の走りは 12-30 0時（日本時間）から 1651 本、失敗 0・取り消し 127。取り消しが一番多いのは「配信」の走り。

## する事
1. `gh run list -R kfsr148-art/koushu-state --limit 400 --json databaseId,workflowName,createdAt,conclusion,event,headBranch --created ">=2026-12-29T15:00:00Z"` から取り消し（cancelled）の走りを選び、ワークフロー・枝・起こした元ごとに数える。
2. 取り消された走りのワークフローの yml（`.github/workflows/` の中・`gh api repos/kfsr148-art/koushu-state/contents/.github/workflows?ref=main`）で、concurrency の group と cancel-in-progress を行番号付きで示す。
3. 取り消しの多い時間帯を一時間ごとに表にし、その時間に押しが続いた枝（nidaime・main など）を並べる。
4. 取り消しが「新しい押しに追い越された」だけか（後の走りが成功している）、取り消しのせいで配られなかった物があるか（最後の走りが取り消しで終わった時間帯）を書く。

## 返す形
- 初めに一行：取り消しの訳（concurrency の追い越しか、ほかか）と、配られずに残った物の有無。次に 1〜4 の表。
- 元はどの走り・どのファイルの何行目かを付ける。命令の中の鍵・メール・会話の番号・話題名・知らせの宛先は書かない。直し案は書いてよいが、何も変えない。全部見たら `MARK: OWARI`。
