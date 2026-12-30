# 紙 1956：一回きりの掘りが続けて 0 件の訳を数える（読むだけ・印：最後）

読むだけの紙です。何も変えない。掘りを起こさない（horidashi.yml を走らせない）。書くのは kekka の一枚だけ。この機の `~/.claude` ではなく GitHub（gh）から読める物だけで見る。

- 分かっている事：12-30 09:23Z からの一回きりの掘り（tsukusu なし）は、言葉を替えても「拾った物 0 件」が続いている（ambiguity・misunderstood・stale・leftover・stuck・deadlock・expiry・refresh・balancing・idle・race・premature・retry・secret leak）。記録は koushu-handan の main の `reports/horidashi/<刻>.md`・`.json`。

## する事
1. `gh api "repos/kfsr148-art/koushu-handan/contents/reports/horidashi?ref=main" --jq '.[].name'` で 20261230-0900 より後の記録を並べ、一本ずつ `.md` の「掘り方」の節を読む。掘り先ごとに「取れた・新しい・当たり」の数を表にする。
2. 「新しい」が 0 なのが掘り先の側（取れた物が前と同じ）か、言葉の側（言葉に当たる物が無い）かを、1 の数から分ける。掘り先ごとに、取れた数が毎回同じか（同じ 30 件を毎回取っているか）も見る。
3. 一本の走りにかかった分を `gh run list -R kfsr148-art/koushu-handan --workflow horidashi.yml --limit 40 --json databaseId,createdAt,updatedAt,conclusion` で出し、0 件の走りの分の合計を書く。

## 返す形
- 初めに一行：0 件が続く訳（掘り先の側か言葉の側か）と、0 件の走りの合計の分。次に 1 の表と 3 の数。
- 元はどの記録の何行目か・どの走りかを付ける。直し案は書いてよい（例：掘り先を替える・尽きるまでに戻す）が、何も変えない。命令の中の鍵・メール・会話の番号・話題名は書かない。全部見たら `MARK: OWARI`。
