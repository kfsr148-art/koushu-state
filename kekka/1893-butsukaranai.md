# kekka 1893-butsukaranai.md

2026-12-30 16:00 / machine: second

済み

紙 1893 は途中で止めました。試しは全部回して commit しましたが、押せていません。`push-mine.ps1` が、1874 と同じ exit 7（ほかの手の書きかけ）で押さずに終わったので、決まりどおり別の道は試さずここで止めます。

## 押せなかった所
打った命令：
```
timeout 52 powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\koushu-handan"
```
出た字（終わりの方・終わりの番号 7）：
```
secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 0）
 ! [rejected]            main -> main (non-fast-forward)
git push の終了コード 1
先を越された。30 秒待ってから取り込む
作りかけの変更が先に入った commit と同じファイルに在る（reports/horidashi/hori/state.json・reports/horidashi/okiba/items-0094.jsonl・reports/voice-kana.tsv・voice/advy/0/advy-0394c8db.m4a・voice/advy/0/advy-07186423.m4a）。取り込まずに止めた。押していない
```
- 番号は 5 ではありません。なので sute 枝は作らず、`switch` もしていません。
- commit **ec78a3e1f** は手元の main にだけあります。
- 作業木にある書きかけ（声・掘り出し・`voice-kana.tsv` など）は私の物ではないので触っていません。

## 1 元
- 見本は wshallwshall/claude-multisession の commit `2df6a64d8a5ae57a1a38c68e6e4a3206fecede82` です。倉の外の `~/research/w1893-moto/` に取りました。
  - `docs/WORKTREES.md` と、`docs/COORDINATION.md` の Overlap・Claims・Locks の節を読みました。台本は走らせていません。
  - 要る所は四つです。手ごとに worktree を分ける。`worktree add` は `.git/config.lock` を取り合うので錠で一つずつ通す（錠は奪わない）。土台は取り直した `origin/main` にする。名乗りは「忘れる手は名乗らない」。
- 1874 の返りは koushu-state 枝 nidaime の `00c38a54c` で読みました。
- koushu-handan main は、始めた時が `18355a33a`、写しを作った時が `ebbefb271` でした。

## 2 この 3 日のぶつかり
数えたのは 12-28 00:00〜12-30 16:00 の返り 241 本です。字で 38 本を拾い、一本ずつ前後を読みました。元は返りの字の一つだけなので、どれも「返りにそう書いてある」までで、確かめた数ではありません。

| 種類 | 止まった | 待った・やり直して通った | 分 |
|---|---|---|---|
| 同じファイルの書きかけ | 3（1874・1890・1758） | 0（ほかに 9 本は、書きかけを見て避けた） | 返りに書いていない |
| 索引の錠（押しの錠も入れる） | 5（1877・1888・1880・1884：残った index.lock で止まった／1878：押しの錠を 46.1 秒待って切れた） | 2（1829・w1215） | 一つの錠は 29 分以上、もう一つは 8 分以上残った。その間この木では誰も commit できなかった |
| 先を越された押し | 1（1806） | 2（1863・1874） | 1874 で 30 秒 |
| 取り込みの重なり | 0 | 9（どれもぶつからなかった） | 返りに書いていない |

一番重いのは、切られた git が残した index.lock で、一つの木の 4 枚がまとめて止まった形です。

## 3 ア（worktree）の大きさと秒
本物の倉は読むだけにしました。そこから hardlink の写しを作り、その中で測りました。本物の倉に worktree の記録や枝は足していません。

| 測った物 | 秒 | 大きさ | ファイル |
|---|---|---|---|
| hardlink の写しを作る | 9.0 | 空きの減りは 1MB | — |
| sparse 最小（root・parts・tools） | **2.8** | 約 97MB | 359 |
| sparse（声の置き場三つを外す） | **25.7** | 296MB | 3,887 |
| 全部を出す | 測り切れず。見込み約 9 分 | 2,234MB | 68,385 |

- 全部の見込みは実測ではありません。声のファイルは 20.7 秒に 2,607 本（約 126 本/秒）出たので、そこから出しました。
- 全部を出す試しは 30 秒で切れ、その worktree の中にだけ `index.lock` が残りました。そのあいだも隣の worktree の `git status` は通りました。つまり ア では、落ちた時に止まるのはその紙一枚だけです。
- 私の手違いで、写しの worktree が一つ `C:\c\Users\kokoa\research\w1893-utsushi\wt-162003\wt-sparse1` にできてしまいました。git bash の道の書き替えのためです。中は指し札だけで 1MB 未満です。消していません。

## 4 同時 8 枚の比べ（うち 3 枚が `reports/voice-kana.tsv` に触る）
偽のもう一台が、途中で同じファイルと別のファイルを押します。

| 形 | 終わるまで | 押せた紙 | 止まった | 待った・やり直した | 巻き込み | 失った変更 |
|---|---|---|---|---|---|---|
| 今の形（2 回目） | 0.26 分 | 2/8 | 6（錠 4・書きかけ 1・autostash の落ち 1） | 29 | 2 | **0**（4 件は木に残ったまま） |
| 今の形（1 回目） | 0.34 分 | 7/8 | 2 | 18 | 数える前 | **0** |
| ア | 0.63 分 | 7/8 | 1（隣の行がぶつかった。変更は枝に残る） | 2 | 0 | **0** |
| イ | 0.42 分 | **8/8** | **0** | 4 | 0 | **0** |

- 三つの形とも、失った変更は 0 でした。紙 11 件ともう一台 2 件の 13 件を、遠く・木・枝・stash の順に探して、どこにも無い物が 0 です。
- 「巻き込み」は、ある紙の変更がほかの紙の commit に混ざって入った数です。失いではありませんが、名前の違う commit に入ります。
- 今の形の 2 回目の「書きかけ 1」は、1874 と同じ exit 7 です。
- どの形も一回ずつの数です。特に今の形は、回すたびに大きく揺れました（止まり 2 と 6）。

## 5 入れ方の下書き（推しは ア・sparse 最小）
推しの訳：
- この 3 日で一番重い止まりは、残った index.lock で一つの木の全員が止まる形でした。イ は一つの木と一つの index のままなので、これを防げません。
- イ は、名乗らない書き手（声の作り・パネル・本人の手）の書きかけも見えません。
- ア は木も index も紙ごとなので、錠・書きかけ・巻き込みが、落ちた紙一枚の中で止まります。

足す物（どれもまだ入れていません）：
1. `nidaime-shigoto.ps1` で、紙を始める前に錠の中で worktree を作る。
   - `worktree add -b nidaime/w<紙> … origin/main` のあと、`sparse-checkout set --cone .githooks parts tools w<紙>` で要る所だけを出す。
   - `.githooks` は名指しが要ります。最小の sparse には入らないのを写しで見ました。無いと hook が走りません。
2. `push-mine.ps1` で、worktree を受けて、錠の中で `rebase origin/main` → `push HEAD:main` を 5 回まで試す。ぶつかったら枝に残して番号 8 で終わる。
3. 見張りと kakari の道の決め打ちを見直す。

途中で落ちた時に残る物：
- worktree の置き場と、枝 `nidaime/w<紙>`（commit は枝に残るので失いません）。
- `.git/worktrees/w<紙>/` の中の `index.lock`（止まるのはその紙だけ）。
- `worktree add` の途中で切られた時の `config.lock`。

戻し方：
- 二つの台本を入れる前の写しへ戻せば、紙は今の一つの木へ戻ります。
- 残った worktree と枝を消すのは本人の手です。消すまで置いておいても、ほかの紙は止まりません。

詳しくは `w1893-butsukari/README.md` に書きました。

## 見張りに断られた事と、私の手違い
- **写しへの `git push`**：写しの倉で `git push origin HEAD:main` を打つと、見張り（錠オ「push-mine.ps1 を通らない git push」）に断られました。打ち直しはしていません。
  - その前に回した最初の bash の試しでは、台本の中から写しの bare（`~/research/w1893-utsushi/ima-160825/toi.git`）へ `git push` が走っていました。外の遠くには何も送っていません。
  - その後は `git push` を使うのをやめ、偽の遠くを写しの倉の中の ref `refs/toi/main` で真似ました。
- **local-run.ps1**：見張りに「kumo-set と同じ命令で」と断られました。本物の台帳に待ちを書くのは紙の「写しまで」に外れるので、その道は取らず、測りは一手ずつ前面で打ちました。
- **裏へ回った一手**：sparse の数え（find・du）が道具の時間を越えて裏へ回されました。二本目は走らせず、結果は読みました。

## 変えた物
- `w1893-butsukari/` に足した物：
  - `README.md`：上の全部。
  - `kazoe.js`・`kazoe-out.json`：2 の数え。
  - `sim.js`：4 で使った試し。
  - `kekka-sim-ima.txt`・`kekka-sim-ima-1.txt`・`kekka-sim-a.txt`・`kekka-sim-i.txt`：4 の出力。
  - `sim.sh`・`mawasu.sh`・`wt-hakaru.sh`：使わなかった物の記録。
- 本物の `~/.claude`・settings・hooks・`nidaime-shigoto.ps1`・`push-mine.ps1` は変えていません。
- 本体と画面には触っていないので、版の番号はありません。

## 門
- (1) `core.hooksPath` は `.githooks` でした。
- (2) `node --check` を `kazoe.js` と `sim.js` に通し、どちらも通りました。`parts/` と台詞には触っていないので、`split-build check` と `serifu-extract --check` は走らせる物がありませんでした。
- (3) pre-commit が走って、commit ec78a3e1f が通りました。
- (4) push-mine.ps1 は番号 7 で、押さずに終わりました（上のとおり）。secret-gate と pre-push は通っています。

## 続きに要る事
1. 作業木の書きかけ（`reports/voice-kana.tsv`・`reports/horidashi/…`・`voice/advy/…` など、ほかの手の物）を本人に片付けてもらう。そのあと push-mine.ps1 で ec78a3e1f を押す。この止まり方そのものが、4 の「今の形」で写しに出たのと同じ形です。
2. 押せたら、入れるかどうかを README の表を見て本人が決める。

MARK: TOCHUU
