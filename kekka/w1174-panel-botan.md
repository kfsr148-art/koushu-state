# kekka w1174-panel-botan.md

2026-12-29 12:48 / machine: second

済み

# 枠 1174 返事パネルの釦を二つ直す：途中で止まりました

直しは作って commit まで済みましたが、**押せていません**。`push-mine.ps1` の中の pre-push が止めました。公開は今も **391** です（13:0x に `panel-ver.txt` を見て確かめた）。決まりどおり、別の道では押さずにここで止めます。

## 止まった所
命令：
```
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\koushu-handan"
```
出た字：
```
secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
押します（pre-push の検査は今までどおり走ります）
pre-push: 遠くの commit（6b2a924）が手元に無く、消える数を数えられないので止めた（refs/heads/main）。git fetch してから押すこと
pre-push: 大量にファイルが消える押しか、消える数を数えられない押しなので止めた。木が正しいかを確かめること（枠 1090）。
```
- 押す命令は、上の字を書いた後もまだ終わっていませんでした。止めた字はもう出ています。
- 手元の main は `ahead 1` のままです。遠くの main に、手元に無い commit 6b2a924 が入っています。
- 続けるには、本人が 6b2a924 を取り込む（fetch と merge）手を決めてから、`push-mine.ps1` で押し直す必要があります。

## 先に見た事：392 の走り（52441246873）
- 落ちていました。落ちたのは「パネルとウィジェット（B）」の `panel-check.js` の 1 件です。
- 落ちた字：`✗ 枠 912 の並びが違う：[{"no":"909",…}]…`
- 訳：v392（枠 1172）で上の「残り N件」を `remainCount` から出す形に替えたのに、枠 912 の検査は古い字面 `'残り ' + FR.length + '件'` を探していました。並べた作り値の中身は合っていました。
- 393 で直した事：検査の字面を今の形に合わせ、作り値で `remainCount(...).all` と枠の並びの数が同じかも見るようにしました。検査は緩めていません。

## 直した事（v393・commit `3d0c22467`）
1. **「鳴らし直す」を移した**：`#btnNarashi` を一段目の「異変」の右（前の `#halfRowAki` の所）へ移し、六段目の `#narashiRow` を外しました。段は五つです。大きさ・色・押した時の働き・開く箱（`#narashiBox`）は今のままで、ほかの釦は動かしていません。
2. **「試しの知らせが鳴ったら押す」を外した**：`#beatAck` の釦、押した時の送り（`beat-ack <id>`）、出し入れの働き、飾りの CSS（`.beat-ack`）を外し、隙間も残していません。赤い帯の `#beatLine` と、一代目の月一の知らせを送る側は触っていません。
3. **`panel-check.js` を合わせた**：直したのは、段の数（6→5）、一段目の並び（四つ目は `btnNarashi`）、四つ目は見えているか（前は「空きは見えないか」を見ていた）、監視の釦と六段目、鳴らし直すの場所、異変の箱の位置、外した試しの釦が無いか（経緯の注は除いて見る）、の所だけです。
4. **版を 393 にした**：`PANEL_VER`・`verTag`・`panel-core.js?_v=`・`panel-core.js` の VER・`panel-ver.txt` の五箇所です。改行は git の中で LF のままです。

## 画面で見た事
- **幅 390 の写し**：Edge を画面なしで動かし、390px の枠の中に出して撮りました。段は五つで、一段目は「訳す／くわしく／異変 2件／鳴らし直す 5件」の四つが同じ大きさ・同じ色で並びます。試しの釦は出ていません。
- **並べ直しの控え（`kh_btn_order`）**：v392 の並び（`halfRowAki` を含み、くわしくと異変を入れ替えた物）を入れた画面でも、`btnNarashi` は一段目の四つ目に出ました。控えの無い画面も同じでした。
- **実機で見る所**：パネルの一段目の右端に「鳴らし直す（N件）」が出て、押すと前と同じ箱が下に開けば合格です。一番下の段が無くなり、見出しの下に試しの釦が出ない事も見てください。

## 門
| 門 | 結果 |
|---|---|
| `core.hooksPath` | `.githooks`（そのまま） |
| `node --check panel-check.js`・`panel-core.js` | 通った |
| `node tools/split-build.js check panel` | 通った（部品 10 と `panel.html` は一字も違わない） |
| `serifu-extract.js --check` | 台詞は触っていないので回していない |
| pre-commit | 通った（commit `3d0c22467`） |
| `push-mine.ps1` | secret-gate は通った。pre-push で止まった（上のとおり） |
| `node panel-check.js --static`（CLAUDE.md の作法43） | 手元の見張りの仕組みが「前面で長い」と弾きました。回していません。代わりの道（local-run と kumo-set）は使っていません |

- 版：panel v393（手元だけ・公開はまだ 391）
- 残り：1 件（6b2a924 を取り込んでから押し直す。本人の手が要る）

MARK: TOCHUU

# 枠 1174 返事パネルの釦を二つ直す：押せずに止まりました

v393 の直しは作って commit まで済みましたが、**押せていません**。`push-mine.ps1` は終了コード 1 で終わり、GitHub には何も入っていません。公開は今も **391** です（13:0x に `panel-ver.txt` を見て確かめた）。決まりどおり、別の道では押さずにここで止めます。

## 止まった所
命令：
```
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\koushu-handan"
```
最後まで出た字：
```
secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
押します（pre-push の検査は今までどおり走ります）
pre-push: 遠くの commit（6b2a924）が手元に無く、消える数を数えられないので止めた（refs/heads/main）。git fetch してから押すこと
pre-push: 大量にファイルが消える押しか、消える数を数えられない押しなので止めた。木が正しいかを確かめること（枠 1090）。
  usage-widget-loader.js … モジュールとして通った
pre-push: 構文検査 … 本体の <script> 7塊 ＋ 直下の .js。NG 0件
ok koushu-handan：部品 12 を繋いだ物は koushu-handan.html と一字も違わない
ok panel：部品 10 を繋いだ物は panel.html と一字も違わない
serifu.txt は本体と一致しています。
serifu-adv.txt は本体と一致しています。
fatal: Invalid revision range 6b2a92461c5e803ac04c7a1b47a4f17d12adbc3b..3d0c2246768f4fd2d5d4b49fafd1a25f29019c1f
secret-gate: 見られなかった（Command failed: git -C C:/Users/kokoa/Desktop/mahjong/koushu-handan log -p -U0 --no-color --no-ext-diff --no-renames --format=%x01C %h 6b2a92461c5e803ac04c7a1b47a4f17d12adbc3b..3d0c2246768f4fd2d5d4b49fafd1a25f29019c1f）
pre-push: 秘密の見張りが動かなかった（2）。この回は見ずに通す
error: failed to push some refs to 'https://github.com/kfsr148-art/koushu-handan.git'
git push の終了コード 1
```
- 訳：遠くの main に、手元に無い commit 6b2a924 が先に入っていました。pre-push はそれを数えられずに止め、git push も断られました。手元の main は `ahead 1` のままです。
- 続けるには：6b2a924 を取り込んでから（重い git なので、作法50 の `git-heavy.sh` で fetch と merge）、`push-mine.ps1` で押し直します。今回の決まりは「止まったら別の道を取らない」なので、取り込みはしていません。

## 先に見た事：392 の走り（52441246873）
- 落ちていました。落ちたのは「パネルとウィジェット（B）」の `panel-check.js` の 1 件です。
- 落ちた字：`✗ 枠 912 の並びが違う：…`
- 訳：v392 で上の「残り N件」を `remainCount` から出す形に替えたのに、枠 912 の検査は古い字面 `'残り ' + FR.length + '件'` を探していました。
- 393 で直した事：検査の字面を今の形に合わせ、作り値で「残りの数と枠の並びの数が同じか」も見るようにしました。検査は緩めていません。

## 直した事（v393・commit `3d0c22467`・手元だけ）
1. **「鳴らし直す」を移した**：`#btnNarashi` を一段目の「異変」の右（前の `#halfRowAki` の所）へ移し、六段目の `#narashiRow` を外しました。段は五つです。大きさ・色・押した時の働き・開く箱（`#narashiBox`）は今のままです。
2. **「試しの知らせが鳴ったら押す」を外した**：`#beatAck` の釦、送り（`beat-ack <id>`）、出し入れの働き、飾りの CSS（`.beat-ack`）を外し、隙間も残していません。赤い帯（`#beatLine`）と、一代目の送る側は触っていません。
3. **`panel-check.js` を合わせた**：直したのは段の数（6→5）、一段目の並び、四つ目は見えているか、監視の釦と段の外し、鳴らし直すの場所、異変の箱の位置、外した釦が無いか（経緯の注は除いて見る）、の所だけです。
4. **版を 393 にした**：`PANEL_VER`・`verTag`・`panel-core.js?_v=`・`panel-core.js` の VER・`panel-ver.txt` の五箇所です。改行は git の中で LF のままです。

## 画面で見た事
- **幅 390 の写し**：Edge を画面なしで動かし、390px の枠に出して撮りました。段は五つで、一段目は「訳す／くわしく／異変 2件／鳴らし直す 5件」の四つが同じ形で並びます。試しの釦は出ていません。
- **並べ直しの控え（`kh_btn_order`）**：v392 の古い並びを入れた画面でも、鳴らし直すは一段目の四つ目に出ました。控えの無い画面も同じでした。
- **実機で見る所**：一段目の右端に「鳴らし直す（N件）」が出て、押すと前と同じ箱が開けば合格です。一番下の段が無くなり、試しの釦が出ない事も見てください。

## 門
| 門 | 結果 |
|---|---|
| `core.hooksPath` | `.githooks`（そのまま） |
| `node --check`（`panel-check.js`・`panel-core.js`） | 通った |
| `split-build.js check panel` | 通った |
| `serifu-extract.js --check` | 台詞は触っていないので回していない |
| pre-commit | 通った |
| `push-mine.ps1` | 押せなかった。pre-push は 6b2a924 で止め、git push は終了コード 1。秘密の見張りも、pre-push の中の回は「動かなかった」と出た |
| `panel-check.js --static`（作法43） | 手元の見張りの仕組みが「前面で長い」と弾いたので、回していません |

- 版：panel v393（手元だけ・公開は 391）
- 残り：1 件（6b2a924 を取り込んでから押し直す。本人の決めが要る）

MARK: TOCHUU
