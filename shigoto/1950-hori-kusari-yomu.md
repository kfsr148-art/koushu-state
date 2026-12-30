# 紙 1950：掘り出しの鎖が、残りの言葉（空振り・取り違え）までいつ届くかを見る（読むだけ・印：最後）

読むだけの紙です。何も変えない。掘りを起こさない（horidashi.yml を走らせない・押さない）。書くのは kekka の一枚だけ。

- 本人の頼み（枠 1192・1194）：掘り出しを三つの一言で尽きるまで回し、二代目が読んで選ぶ。三つのうち「見込み」は掘れた。「空振り」「取り違え」はまだ。
- 分かっている事：koushu-handan の origin/main の `reports/horidashi/hori/state.json`（12-31 01:3x に見た）に、「空振り」「取り違え」の字は無い。「守らない」の掘り直しも待ち（枠 1192 の①）。掘りは枠 1236 の鎖が一本ずつ起こす。

## する事
1. koushu-handan の origin/main を `git fetch` の後に `git show` で読む（作業の木は触らない）。`reports/horidashi/hori/state.json` の `word`・`terms`・`done`・`total`・`legs` の数・`legAt`・`ends`・`why`・`updatedAt` を書き出す。`reports/horidashi/hori/stop.json` も中身を一行で。
2. `git log --format="%h %ad %s" --date=iso -30 -- reports/horidashi/hori/` で、12-29 からの書き替えの刻と題を並べる。どの言葉の掘りが、いつ始まりいつ終わったかの表にする。
3. `gh run list --workflow horidashi.yml --limit 30 --json databaseId,status,conclusion,createdAt,updatedAt,event` で走りの一覧を読む（読むだけ・起こさない）。2 の表と突き合わせ、一本の掘りにかかった分・間の空いた分を出す。
4. 鎖の決め（次の言葉へ進む条件）を、`tools/horidashi.js` と `.github/workflows/horidashi.yml` の作りから読む（`node tools/horidashi.js --plan` は走らせてよい。ほかの起こし方はしない）。今のままで「守らない」「空振り」「取り違え」が回る順と、届く刻の見込みを書く。止まっていて届かないなら、どこで止まっているかを、行番号付きで。

## 返す形
- 初めに一行：今掘っている言葉・残りの言葉・届く見込みの刻（届かないなら「届かない」と止まっている所）。次に 2・3 の表。
- 数の元は、どのファイルの何行目か、どの commit か、どの走りかを付ける。食い違いは片方を選ばず、両方を並べる。
- 命令の中の鍵・メール・会話の番号・話題名は書かない。直し案は書いてよいが、台本も作りも変えない。全部見たら `MARK: OWARI`。
