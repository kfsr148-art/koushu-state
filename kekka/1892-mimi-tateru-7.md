# kekka 1892-mimi-tateru-7.md

2026-12-30 15:59 / machine: second

済み

ここで止めます。今回の紙は終わっていません。数え（する事 1）だけを写しの外で済ませ、表の直し・版上げ・commit・push はしていません。

## 止めた訳
- 門の一つ目は通りました（`git -C <写し> config core.hooksPath` が `.githooks`）。
- 写しは別の働き手が始めた rebase の途中で止まっています。
  - 15:48:53 に `rebase (start): checkout origin/main` で始まり、紙 1874 の pick を 1 本済ませた所で止まっています。残りの pick は紙 1883・1880・1881・1878 の 4 本です。
  - HEAD は枝から外れていて、16:00:38 に紙 1889 の commit `18355a33a` がその上に載りました。origin へ出ていない他の紙の commit が 5 本あります。
  - 同じ写しで `claude -p` が 7 本同時に走っています。
- 他人の rebase を続ける・止めるのは、その人の commit を動かすことになるのでしていません。この上に私の commit を足すこともしていません。
- `git-heavy.sh -- pull --ff-only origin main` は 20 秒の時間切れ（rc=124）で終わりました。ただし今の HEAD は声の bot の commit `81a714bab` の上にあるので、127 本の声は手元に入っています。

## する事 1 の結果（読むだけ・写しの外へ書き出し）
走らせた命令：
`node w1853-mimi/tsukiawase.js --sudachi <1870 の置き場> --daihon voice-plan/w1825-add.txt --daihon w1853-mimi/naoshi.txt --kana reports/voice-kana.tsv`（出す先は `--out` と `--wake` で job の置き場へ替えた）

- 全体：台本 1,752 本・声のカナが無い 0・同じ 1,605・違う 147。違う 147 の内わけは、読み違い 0・揺れ 54・まだ分けていない 93 です。
- `w1842-mimi/hazusu.tsv` で外した 110 片：
  - 96 片は違い無し、6 片は揺れ（助詞のハ/ワ）だけでした。
  - 8 片は「まだ分けていない」です。8 本とも声のカナの方が正しく、別の道具（Sudachi）の読みがずれた物でした。
    - `0db14714` おき火：オキビ
    - `0e0708a9` 端っこ：ハジッコ
    - `48047270` 来ぬ：コヌ
    - `6624347e` 一本：イッポン
    - `bdda8003` 一本：イッポン
    - `ab063f3d` 鷹狩り日和：ビヨリ
    - `da73f4b3` 露払い：ツユハライ
    - `f13859fe` 箱から：ハコ
- french・kyoto・エの 3 番の片（`advy-44c56afb`「ダサシまへん」）は、違いの中に入っていません（同じ）。
- 次の手番の推し：
  1. 上の 8 本を揺れ（別の道具の読みのずれ）として分ける。
  2. 外した 110 行を全部表へ戻す。
  3. `ADV_MIMI_ON` を入れて版を 1665 に上げる。
- 書き出した物：`C:\Users\kokoa\.claude\nidaime-jobs\1892-mimi-tateru-7\chigai.tsv`・`wake.tsv`・`hz.txt`

## 変えた物・門
- 変えた物：無し。commit も無いので、版も 1664 のままです。
- 門の二つ目〜四つ目（node --check・split-build・serifu-extract、pre-commit、push-mine.ps1）は、commit をしていないので走らせていません。

## 続けるのに要る事
1. 15:48 の rebase を始めた紙がそれを済ませるか止めて、写しが main の枝へ戻ること。
2. その後に、する事 2〜4 をします：8 本を分けて行を全部戻す、版を origin の次へ上げる、`push-mine.ps1` で押す、公開の `ver.txt` が新しい版になった刻と試しの結果を書く。

MARK: TOCHUU
