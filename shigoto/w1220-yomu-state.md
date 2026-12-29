<!-- yomu-dake -->
# 公開の state.json に今日足した欄が出ているかを見る（読むだけ・印：最後）

ファイルは変えない。commit も押しもしない。ほかの紙が待っていれば、そちらが先。15 分で切り上げる。

## 読む物
koushu-state の main の `state.json`（`gh api -H "Accept: application/vnd.github.raw" "repos/kfsr148-art/koushu-state/contents/state.json?ref=main"`）。一度読み、10 分あけてもう一度読む（二回）。

## 見る欄（panelView の下）
- `nidaime.chokuN`（数）・`nidaime.iki.hatarakiAt`（秒）・`nidaime.iki.mita`（{ichi, san} 秒）・`nidaime.yasumi`（{on, at}・無ければ出ない）
- `ihen.gamen`（配列・無ければ空か無い）
- `shelf.hikaeList`（配列・今は空の見込み）・`shelf.ideas`（数）
- `sandaime.mita1`・`sandaime.mita2`（三代目の組 9 が入るまでは出ない見込み）
- `red`（数と、一つずつの k と字の頭 40 字）

## 返す形
欄ごとに一行「二回とも出た・値・刻を日本時間に直した物／出ない」。二回で値が動いた欄には「動いた」。`red` が 1 件以上なら、その k と字の頭。おかしいと思う所があれば一行（直さない）。
