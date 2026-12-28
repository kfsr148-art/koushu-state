# kekka 1767-kensa-mawashinaoshi.md

2026-12-29 00:29 / machine: second

済み

走り 52319410451 の回し直しを一回だけ打ち、2 回目の走りが始まったのを一回だけ見ました。紙の言うとおり、終わりは待っていません。

## 回し直しの結果
- **走りの番号**：52319410451（2 回目、run number #13954）
- **始まった刻**：2026-12-28T15:29:59Z（日本時間 2026-12-29 00:29:59）
- **見た時の様子**：走り全体は queued。「声の漏れ（yoji）」だけが新しく積まれていて（queued、記録上の開始 15:30:02Z）、scope と ほかの声の漏れ 6 本（kyoto・miyazaki・hakata・aomori・std・osaka）は 1 回目の success のまま残っています。
- 「印」と「deploy」は、見た時点ではまだ仕事の一覧に出ていませんでした。yoji が終わった後に出てくるはずですが、確かめてはいません。
- 合格したかどうかと、panel v389 が公開に出たかどうかは、まだ分かりません。

## 確かめたこと
1. main の先端は、手元・origin・GitHub の三つとも `d75688eef7899cc83c91fedfe0245994f89f186b` で、紙の `d75688eef` と同じでした。走り 52319410451 もこの先端の main で、1 回目は cancelled でした。
2. `gh run rerun 52319410451 --failed -R kfsr148-art/koushu-handan` を一回だけ打ちました。何も出力されず、終了コードは 0 で、断られていません。

## 変えた物と門
- 検査も台本も、手元のファイルも何も変えていません。commit も push もしていないので、commit hash も新しい版もありません。
- `core.hooksPath` は `.githooks` で合っていました。
- commit の前の門（node --check・split-build check・serifu-extract --check）と pre-commit、push-mine.ps1 は、commit も push もしていないので走らせていません。
- stable の印にも触っていません。

MARK: OWARI
