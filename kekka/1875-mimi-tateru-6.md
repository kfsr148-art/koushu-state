# kekka 1875-mimi-tateru-6.md

2026-12-30 14:46 / machine: second

済み

紙 1875 の 1〜3 は済みましたが、4・5 は雲の声がまだ入っていないので、この手番はここで止めます。もう一つ、雲待ちの台帳への登録が通りませんでした（下に書きます）。

## 1. 置いてあった声と表を元に戻した
- 作業木で変わっていた声 115 本の名を `nidaime-jobs/1872-mimi-tateru-5/add-voice.txt` と並べて比べ、一つ残らず同じでした。
- その 115 本と `reports/voice-kana.tsv` だけを名指しで `git restore --worktree` で戻しました。ほかの物には触っていません。
- `VOICE_COMMIT_OK=1` は使っていません。

## 2. redo.txt を 127 行に戻して commit し、押した
- `voice-plan/redo.txt`：紙 1872 が頭に付けた「# 済（紙 1872・…）」の印を 125 行から外し、作り直す行を 127 行に戻しました。
  - 紙 1872 の前の版と比べて違うのは、来ね→こね の 1 行だけです。
- 一緒に入れた物：
  - `voice-user-dict.json`：ハズシー を一語で足した。
  - `w1853-mimi/naoshi.txt`：来ね→こね。
  - `w1853-mimi/wake.tsv`：揺れ 8 行。
- commit：`63bdfcb41`（4 つの道を名指しで add・commit）。push-mine.ps1 で `522d1a288..63bdfcb41 main -> main` と押せました。
- 版：v1664 のまま（この段では上げていません）。

## 3. 声の走りを起こした
- `kumo-run.ps1 -Workflow voice-m4a.yml -Mark w1875-redo -Field kind=dial` で一度だけ起こしました。走りは 52689851321 です。
- 終わりに見た時は、make の 10 片のうち 4 片が success、6 片が走っている途中でした。
- **雲待ちの台帳には載っていません。** kumo-run.ps1 は終わりの番号 3 で終わり、出た字は次のとおりです。
  ```
  走りが拾えないので台帳を書かなかった：w1875-redo
  ```
  kumo-wait.log の字：
  ```
  runid が拾えない：w1875-redo（workflow=voice-m4a.yml・repo=・sha=63bdfcb419d3f7a7b83f35e1f0a703d497974bda・元：token が取れない）
  ```
  - 訳：kumo-set.ps1 は鍵を `gh auth token` から取りますが、そこで取れていません。鍵の事なので、別の道で登録し直すことはしませんでした。
  - 走りの題には「（印 w1875-redo）」が入っています。kumo-run.ps1 の説明では、見張りは題の印からこの走りを見つけられます。
- 読みの関門は緩めていません。

## 回した関門
| 関門 | 結果 |
|---|---|
| core.hooksPath | `.githooks` |
| node --check | .js を変えていないので当たらない |
| split-build check | parts に触っていないので当たらない |
| `node serifu-extract.js --check` | 通った（serifu.txt・serifu-adv.txt とも本体と一致） |
| pre-commit | 通った（部品 12・10 とも一枚と一致） |
| push-mine.ps1（secret-gate・pre-push） | 通って押せた（秘密の字 0・構文 NG 0・終わりの番号 0） |

## 続きに要る事
1. 走り 52689851321 の collect が済み、bot が声 127 本と `reports/voice-kana.tsv` を main に押したのを確かめる。
   - 落ちていたら、yomi-gate.tsv の字を読んで前へ直します。関門は緩めません。
2. 声が入ったら、`tsukiawase.js --sudachi … --daihon voice-plan/w1825-add.txt --daihon w1853-mimi/naoshi.txt --kana reports/voice-kana.tsv` で読み違いを数える。
3. 0 だったら、`w1842-mimi/hazusu.tsv`（110 行）の行を表へ戻し、french・kyoto・エの 3 番も同じに直して、origin の版の次の番号（今のままなら v1665）で押す。
4. 公開の `ver.txt` がその版になった刻と、公開の後の試しの結果を書く。
5. 雲待ちの台帳に載らなかった件：kumo-set.ps1 で「token が取れない」が出る訳は、本人に `gh auth token` が通るかを見てもらう必要がありそうです。

- 作業木：自分の書いた物で commit していない物はありません（残っている `??` はほかの紙の物で、触っていません）。

MARK: TOCHUU
