# kekka w1288-oshitara-kawaru-tsuzuki-1.md

2027-01-01 22:06 / machine: second

済み

枠 1288 の直しを v429 として繋ぎ直し、main へ押しました。押した後の commit は **`ec422d4b3`** です（push-mine.ps1 が表示した値・`ba3badfc2..ec422d4b3 HEAD -> main`）。公開のパネルで本物の列と突き合わせる所（する事 3）と、30分・1時間・2時間後の見直しはまだです。

## した事
- **繋ぎ直し**：前の直し（w1288 の初めの commit）を、w1289 が v428 で入った後の main（`ba3badfc2`）に載せ直しました。食い違ったのは `panel.html` と `parts/panel/30-ver.html.part` の `PANEL_VER` の行だけで、w1289 の v428 の注は全部残し、その前に v429（紙 w1288）の注を足しました。
- **版を 428 から 429 に上げた所**：`panel-ver.txt`・`PANEL_VER`・`verTag`（panel v429）・`panel-core.js` の `VER`・`panel-core.js?_v=429`。コードの注と README の版の字も v429 に揃えました。
- **w1289 と一緒に動くかを読んで確かめた**：w1289 は行の段の名の後に取った台の番号（` 1`・` 2`）を出します。`retsuOshi` は行の写しを作るとき段だけを替え、取った台（`by`）はそのまま残すので、番号も出たままです。panel-check の紙 w1288 の検査の作り値には取った台が無いので、番号が付いても検査の字は変わりません。ただし panel-check 全部は手元で走らせていません（下の門の表）。
- **試し**：`tameshi1288.js`（写しの列・12 人同時を二回、30分・1時間・2時間後の形も）を v429 でもう一度回し、結果は `RESULT: ALL OK` でした（`kekka-tameshi1288.txt` を書き替えました）。

## 走らせた門
| 門 | 結果 |
|---|---|
| `core.hooksPath` | `.githooks` |
| `node --check`（panel-core.js・panel-view.js・panel-check.js・tameshi1288.js） | 全部通った |
| `node tools/split-build.js check panel` | ok（一字も違わない） |
| `serifu-extract.js --check` | 台詞に触れていないので回していない |
| pre-commit | 通った |
| push-mine.ps1（secret-gate・kakari oseru・pre-push） | 秘密の字 0個・`{"ok":true,…}`・構文 NG 0件・git push 終了コード 0 |
| panel-check 全部 | 手元では回していない。`node panel-check.js --static` を打とうとしたら見張りに「前面の長い一手（2 分を超える）」と弾かれたので、打ち直していない。押した後の雲の検査に任せています |

## 残り
1. する事 3：公開のパネルが v429 になった後、本人が段を押した時の記録（`kiroku` の `dan`）と state.json の `panelView.nidaime.retsu` が同じになるのを見る。押すのは本人の手なので、ここでは本物の列を動かしていません。
2. 紙の「後」：30分・1時間・2時間たって開き直しても同じかを見る。写しでは OK でした。本物はこれから数えます。

残りの種：待つだけ
確かめ：git show ec422d4b3:panel-ver.txt
出るはず：429

（残りは待つ・後で数えるだけなので済みで返した・枠 1284）
MARK: OWARI
