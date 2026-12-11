# 枠 667：小窓にならなかった時の受け口の記録（19:55 以降・声の大きさの行だけ除いた全部）

写した刻：2026-12-11 20:07（VAIO の時計）。受け口にも本体にも手を付けていない。番地・鍵・合言葉・題・貼る字は書いていない（記録にも出ていない）。

```
2026-12-11 20:03:54 小窓の釦が効かなかった：例外 NotSupportedError・rs=4・ns=2・err=0・動・display-mode=standalone・Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHT
2026-12-11 20:03:55 小窓の釦が効かなかった：例外 NotSupportedError・rs=4・ns=2・err=0・動・display-mode=standalone・Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHT
2026-12-11 20:03:58 小窓の釦が効かなかった：例外 NotAllowedError・rs=4・ns=2・err=0・動・display-mode=standalone・Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHT
2026-12-11 20:04:00 小窓の釦が効かなかった：例外 NotAllowedError・rs=4・ns=2・err=0・動・display-mode=standalone・Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHT
2026-12-11 20:04:02 小窓の釦が効かなかった：例外 NotSupportedError・rs=4・ns=2・err=0・動・display-mode=standalone・Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHT
2026-12-11 20:04:04 小窓の釦が効かなかった：例外 NotSupportedError・rs=4・ns=2・err=0・動・display-mode=standalone・Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHT
2026-12-11 20:04:08 小窓の釦が効かなかった：例外 NotAllowedError・rs=4・ns=2・err=0・動・display-mode=standalone・Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHT
2026-12-11 20:04:17 小窓の釦が効かなかった：例外 NotAllowedError・rs=4・ns=2・err=0・動・display-mode=standalone・Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHT
2026-12-11 20:04:18 道の違う頼み（GET・外）
2026-12-11 20:04:29 小窓の釦が効かなかった：例外 NotSupportedError・rs=4・ns=2・err=0・動・display-mode=standalone・Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHT
2026-12-11 20:04:31 小窓の釦が効かなかった：例外 NotAllowedError・rs=4・ns=2・err=0・動・display-mode=standalone・Mozilla/5.0 (iPhone; CPU iPhone OS 18_7 like Mac OS X) AppleWebKit/605.1.15 (KHT
```

## 読み添え（記録の字から分かる事だけ）

- 11 行。うち 10 行が「小窓の釦が効かなかった」（20:03:54〜20:04:31）。例外は NotSupportedError 6 回・NotAllowedError 4 回。
- どの行も rs=4（絵は読めて再生できる所まで来ている）・ns=2・err=0・動（再生中）。665 の「絵が読めていない（rs=0）」形ではない。
- どの行も display-mode=standalone（ホーム画面の本体の中で開いた頁）。iOS 18.7 の Safari の UA。
- 「頁の絵：小窓が出た」の行は 0。「頁の絵：8秒たっても絵が読めない」の行も 0。
- 20:04:18 の「道の違う頼み（GET・外）」は頁を開いた時の favicon の取得と同じ形（枠 665 の雲の Safari で同じ行が出た）。
- 見当（記録からの推し・実機では確かめていない）：絵は動いているのに、ホーム画面の本体の中（standalone）では小窓の口が「対応していない／許されていない」で断られている。枠 666 で standalone の「マスコット」を Safari へ飛ばさず本体の中で開く形にした後の押し。
