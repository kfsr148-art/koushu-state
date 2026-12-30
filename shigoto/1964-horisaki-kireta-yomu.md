# 紙 1964：尽きるまでの掘りで「途中で切れた」「断られた」掘り先の訳を読む（読むだけ・印：最後）

読むだけの紙です。何も変えない。掘りを起こさない・走り直さない。書くのは kekka の一枚だけ。GitHub（gh）から読める物だけで見る。

- 分かっている事：koushu-handan の掘り出しで、一言「取り違え misunderstand」の尽きるまでの掘り（走り 52807479550・12-30 17:57Z〜18:26Z・脚 4）の `reports/horidashi/hori/state.json` の `why` は「掘り先 14 のうち尽きた 10・途中で切れた 2・断られた 2」。

## する事
1. origin/main の `reports/horidashi/hori/state.json`（`d1f3f48cf` の時の物）を読み、掘り先ごとの状態（尽きた・途中で切れた・断られた）を表にする。どの欄にあるかも書く。
2. 途中で切れた 2 つと断られた 2 つについて、走り 52807479550 の dig-deep の各本の記録（`gh run view 52807479550 -R kfsr148-art/koushu-handan --log` から掘り先の名で絞って 20 行まで）で、返った字（数・状態の番号・字の頭）を書く。
3. 前の尽きるまでの掘り（12-29〜30 の物・`gh api "repos/kfsr148-art/koushu-handan/commits?path=reports/horidashi/hori/state.json&per_page=30"` で印を拾い、各 commit の state.json の `why`）で、同じ掘り先が毎回切れる・断られるかを表にする。
4. `tools/horidashi-tsukusu.js` で「切れた」「断られた」を決める所を行番号付きで示す。

## 返す形
- 初めに一行：切れる・断られる掘り先の名と、毎回そうなのか今回だけか。次に 1〜4 の表。
- 元はどの commit・どの走り・どのファイルの何行目かを付ける。命令の中の鍵・メール・会話の番号・話題名は書かない。直し案は書いてよいが、何も変えない。全部見たら `MARK: OWARI`。
