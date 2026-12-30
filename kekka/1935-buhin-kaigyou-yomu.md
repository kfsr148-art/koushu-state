# kekka 1935-buhin-kaigyou-yomu.md

2026-12-30 23:22 / machine: second

済み

# 紙 1935 の返し：docs/buhin の改行を読んだ結果

`docs/buhin/` の 9 枚のうち、CR が在るのは 2 枚だけです。どちらも 12-30 16:59 に続けて入った、題の形が同じ commit で、main に入った時から CR を持っていました。

読むだけの紙なので、ファイルは変えず、commit も push もしていません。fetch もせず、手元の今の origin/main（clone は `wt/3`）で読みました。版の番号は変わりません。commit 前の検査・pre-commit・push-mine.ps1 は、commit も push もしないので一つも回していません。

## 1. 一枚ずつの CR の数と行の数（origin/main）

| 道 | CR の数 | 行の数（wc -l） |
|---|---|---|
| docs/buhin/honntai-adv-w477.md | **57** | 57 |
| docs/buhin/honntai-techo-style.md | 0 | 64 |
| docs/buhin/panel-head-act.md | 0 | 58 |
| docs/buhin/panel-hop-settle.md | 0 | 36 |
| docs/buhin/panel-ihen-items.md | 0 | 50 |
| docs/buhin/panel-narashi.md | **56** | 56 |
| docs/buhin/panel-okiba.md | 0 | 54 |
| docs/buhin/panel-okurenai-hikae.md | 0 | 63 |
| docs/buhin/serifu-futatsu.md | 0 | 50 |

CR の在る 2 枚は、CR の数と行の数が同じです。どの行も CRLF で終わっています。

## 2. CR の在る枚に入った commit
- **honntai-adv-w477.md**：origin/main での履歴は 1 つだけです。
  - `aab612d1e 2026-12-30 16:59:53 +0900 部品の一枚：honntai-adv-w477（枠 934 の知らせ・直しが三度目）`
  - この commit はこの一枚を新しく足しただけです（57 行を足した・1 ファイル）。親は `f21a748a5` です。
- **panel-narashi.md**：こちらも履歴は 1 つだけです。
  - `f21a748a5 2026-12-30 16:59:49 +0900 部品の一枚：panel-narashi（枠 934 の知らせ・直しが三度目）`
  - こちらもこの一枚を新しく足しただけです（56 行を足した・1 ファイル）。親は `342d5d136` です。
- **CR が入った commit**：2 枚とも、main に入った最初の commit から CR を持っています。origin/main では、その前にこの道の commit は在りません。
- **紙に在る「CR が 0 だった `56ebefbd`」は、この手元では見つかりませんでした。**
  - `git cat-file` で引いても、`wt/3`・koushu-state・koushu-voice のどれにも在りません（`Not a valid object name`）。
  - fetch していないので、手元の origin/main から届かない所に在る物と見ています。
  - なので「その前では 0」は、この手元では確かめられていません。
- CR が 0 の枚の入り方は次のとおりです。どれも題の形が違います。
  - honntai-techo-style は `15e1d55cb`（12-26・「枠 934：部品の一枚 docs/buhin/…」）。
  - panel-okiba は `b7a248f56`（12-30 07:06・「docs/buhin：paintOkiba の部品の一枚…」）。
  - panel-head-act・panel-hop-settle・panel-ihen-items は `7c287df2e`（12-25・枠 1050）。
  - panel-okurenai-hikae・serifu-futatsu は `e186ca835`（12-20・枠 934）。
  - 枠 1076 の `c4c690b2f`（消えた）と `307e595c4`（戻した）を通った枚も、今は CR 0 です。

## 3. .gitattributes
origin/main の倉の頭に `.gitattributes` は在りません（`git ls-tree --name-only origin/main` に出てきません）。なので、`docs/` にも `*.md` にも改行の決めは在りません。

## 4. 書き手に集まっているか
集まっています。CR の在る 2 枚は、どちらも「部品の一枚：<名>（枠 934 の知らせ・直しが三度目）」という同じ形の題の commit で入りました。2 つは 12-30 16:59:49 と 16:59:53 に続けて入った親子（`f21a748a5` → `aab612d1e`）で、ほかの書き手の commit で入った 7 枚はどれも CR 0 です。

MARK: OWARI
