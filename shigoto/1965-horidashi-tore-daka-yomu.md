# 紙 1965：掘り出しの言葉ごとの取れ高と、読んで使えた数を一枚に並べる（読むだけ・印：最後）

読むだけの紙です。何も変えない。掘りを起こさない。書くのは kekka の一枚だけ。GitHub（gh）から読める物だけで見る。

## する事
1. koushu-handan の origin/main の `reports/horidashi/` にある `<YYYYMMDD-HHMM>.md`（一回きりの記録）を 12-29 から全部並べ、言葉・拾った物の数を表にする（3 行目の「一言：」と「## 拾った物（N 件）」から）。
2. 尽きるまでの掘りは `reports/horidashi/hori/state.json` の commit の歴（`gh api "repos/kfsr148-art/koushu-handan/commits?path=reports/horidashi/hori/state.json&per_page=50"`）から、走り（runId）ごとに word・newThisRun・total を一行にする（脚の commit が幾つもある時は、その走りの最後の物）。
3. 二代目の返り（koushu-state の枝 nidaime の `kekka/w9194-yomu-*.md`）を全部読み、紙ごとに「どの掘りの回か・読んだ数・選んだ数・案に入れた数と番号」を表にする。
4. 1〜3 を言葉ごとにまとめ、「一回きり／尽きるまで」「取れた数」「使えた数」を一つの表にする。

## 返す形
- 初めに一行：一回きりと尽きるまでの、取れた数と使えた数の合計（それぞれ）。次に 4 の表、その後に 1〜3。
- 元はどのファイル・どの commit かを付ける。命令の中の鍵・メール・会話の番号・話題名は書かない。直し案は書いてよいが、何も変えない。全部見たら `MARK: OWARI`。
