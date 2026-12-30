# 紙 1960：尽きるまでの掘り（dig-deep の 12 本）の一本ごとの時間を数える（読むだけ・印：最後）

読むだけの紙です。何も変えない。掘りを起こさない・走り直さない・止めない。書くのは kekka の一枚だけ。GitHub（gh）から読める物だけで見る。

- 分かっている事：koushu-handan の掘り出し（horidashi.yml）は tsukusu=1 の時、dig の後に dig-deep (1)〜(12) の 12 本を回す。同時に走るのは一部だけで、残りは queued で待つ。

## する事
1. `gh run list -R kfsr148-art/koushu-handan --workflow horidashi.yml --limit 40 --json databaseId,createdAt,updatedAt,conclusion,displayTitle` から、dig-deep を持つ走り（12-29 からの物）を選ぶ。
2. その走りごとに `gh api repos/kfsr148-art/koushu-handan/actions/runs/<番号>/jobs` で dig-deep の各本の started_at・completed_at を取り、一本の分・同時に走った本数の最大・走り全体の分を表にする。
3. koushu-handan の main の `.github/workflows/horidashi.yml` で、dig-deep の strategy（max-parallel・matrix）と concurrency を行番号付きで示す。
4. 今走っている 52807479550 があれば、その今の進み（済んだ本数）と、2 の平均から見た終わりの見込みの刻（UTC）を書く。

## 返す形
- 初めに一行：一回の尽きるまでの掘りの分（中央値）と、同時に走る本数の上限。次に 2 の表と 3 の行。
- 元はどの走り・どのファイルの何行目かを付ける。命令の中の鍵・メール・会話の番号・話題名は書かない。直し案は書いてよいが、何も変えない。全部見たら `MARK: OWARI`。
