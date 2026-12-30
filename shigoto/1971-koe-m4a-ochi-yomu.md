# 紙 1971：「声をm4aで作る」が続けて落ちている訳を読む（読むだけ・印：最後）

読むだけの紙です。何も変えない（走らせない・走り直さない・止めない）。書くのは kekka の一枚だけ。GitHub（gh）から読める物だけで見る。

- 分かっている事（紙 1970 の返り）：koushu-handan のワークフロー「声をm4aで作る」が 12-30 0時（日本時間）から 9 本落ち、いまも 6 本続けて落ちている。

## する事
1. `gh run list -R kfsr148-art/koushu-handan --workflow "声をm4aで作る" --limit 30 --json databaseId,createdAt,conclusion,event,headSha,displayTitle` で並べ、最後に通った走りと、その後に落ちた走りを表にする（起こした元＝event、headSha の頭 9 字も）。
2. 落ちた走りを一本ずつ `gh run view <番号> -R kfsr148-art/koushu-handan --log-failed` の頭 40 行から、どの段のどの字で落ちたかを一行で書く（同じ訳が続く物はまとめる）。
3. 最後に通った走りと最初に落ちた走りの間で、そのワークフローの yml と、それが呼ぶ台本（yml の run: に出る道）が変わったか（`gh api "repos/kfsr148-art/koushu-handan/commits?path=<道>&since=<刻>"`）を書く。
4. 落ちた走りを起こしたのが何か（push・workflow_dispatch・schedule・ほかのワークフロー）と、起こしが続いている訳を書く。

## 返す形
- 初めに一行：落ちている訳（どの段のどの字か）と、いつから・何が変わってからか。次に 1〜4 の表。
- 元はどの走り・どの commit・どのファイルの何行目かを付ける。命令の中の鍵・メール・会話の番号・話題名・知らせの宛先は書かない（記録に混ざっていれば伏せる）。直し案は書いてよいが、何も変えない。全部見たら `MARK: OWARI`。
