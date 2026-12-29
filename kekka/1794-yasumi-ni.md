# kekka 1794-yasumi-ni.md

2026-12-29 19:47 / machine: second

済み

# 1794 の結果：休みの合図・見た刻（MARK: TOCHUU）

直すところは三つの台本ともでき、仮の Root での試しも全部見込みどおりでした。紙の最後にある「本物の次の回りで、紙を取ったのと、枝の iki.json に mita が出たのを見る」だけがまだです。この紙は今の回り（pool）の中で動いていて、その回りが終わるまで次の回りは始まりません。このため、ここでは見られませんでした。それで終わりの印は TOCHUU にします。違う結果は一つも出ていないので、写しには戻さず、直した物をそのまま動かしています。

## 写し（する事 1）
`~/.claude/` に次の三つを置きました。
- `nidaime-shigoto.ps1.backup-w1794`
- `nidaime-iki.ps1.backup-w1794`
- `nidaime-jibun-saiki.ps1.backup-w1794`

## 変えた所（前 → 後）

**nidaime-shigoto.ps1**（61 行足し、1 行直し）
- **合図を読む所を足した**
  - 前：休みの合図は読んでいませんでした。
  - 後：`Read-Yasumi` と `Get-YasumiKept` を足しました。枝 nidaime の `iki/yasumi-ni.json` を読むだけで、合図を書くことはしません。
  - 読んだ様子は `~/.claude/nidaime-yasumi.json`（`{on, at, seen, how}`）に残します。
  - ファイルが無い（404）時は起きている扱いです。読めない時や中身が分からない時は、前に読めた様子のままにします。
- **pool の流れ**
  - 前：一覧を取ったら、そのまま紙を取っていました。
  - 後：一覧を取った後、iki.json を書く前に合図を読みます。on なら `pool: yasumi ... none taken this run` と記録に残し、紙を一枚も取りません。一覧・iki.json・枝への出し（Push-Iki）は今まで通り続けます。
- **働き手を出す直前**
  - 前：合図を見ずに働き手を出していました。
  - 後：出す直前にもう一度合図を読みます（30 秒以内に読んだばかりなら、残した様子を使います）。on ならこの回りではもう出しません。走っている紙は止めず、終わりまで仕上げて返します。
- **働き手の側**
  - 前：働き手は合図を見ずに紙を選んでいました。
  - 後：選ぶ前に残した様子を見て、on なら取らずに終わります（ここでは gh を呼びません）。結果は `yasumi` と書き、pool の「この回りはもう出さない」の一覧にも `yasumi` を足しました。
- 試しのためだけの差し替え口として、環境変数 `NIDAIME_FAKE_YASUMI_SEC` を足しました。

**nidaime-iki.ps1**（59 行足し、1 行直し）
- **`"yasumi"`**
  - 後：`nidaime-yasumi.json` の on を写します。無い時は false です。ほかの欄は変えていません。
- **`"mita": {"ichi", "san"}`**
  - 後：gh で `main:state.json` を読み、ichi に `.at`、san に `.panelView.sandaime.iki.at` を入れます。
  - 10 秒を超えたら gh を止め（Kill）、前の値を使います。
  - 読めた値は `iki/iki-mita.json` に残します。一度も読めていなければ、この欄は書きません。
  - 止まっていても、知らせも再起動もしません。
  - 一覧の前に呼ばれる回（head）では読まず、残した値を使います。すぐ後に一覧の後の回（list）がまた書くので、gh を二度呼ばないためです。
- 試しのためだけの差し替え口として、`-MitaSec`、`-MitaGh`、環境変数 `NIDAIME_FAKE_MITA_GH` を足しました。

**nidaime-jibun-saiki.ps1**（6 行足し）
- 前：iki.json の matsu が 1 以上なら「仕事が残っている」と数えていました。
- 後：60 分以内に書かれた iki.json に `"yasumi": true` があれば、matsu を仕事と数えません。手元の紙の数え方は変えていません。

## 試しの結果（仮の Root。本物の合図は書かず、再起動もさせていない）

| 試し | 結果 |
|---|---|
| on・待ち 3 枚 | 取らない ✔（iki.json の yasumi=True、枝役のフォルダにも yasumi=True） |
| 走っている紙がある時に on | 0001 は終わりまで行って sumi。0002・0003 は取らない ✔ |
| on の次の回りで off | 3 枚とも取る ✔（`sign off: papers are taken again`） |
| 合図のファイルが無い | 3 枚とも取る ✔ |
| 読めない（前が on） | 取らない ✔ |
| 読めない（前が off） | 取る ✔ |
| 休みで 31 分止まり | 再起動しない（shigoto-nashi）✔ |
| 休みでも手元の紙が 31 分止まり | 再起動する側（karauchi-saiki）✔ |
| 休みでない・待ちあり・31 分 | 今まで通り再起動する側 ✔ |
| 一度も読めず、読み失敗 | mita の欄なし、iki.json は書けた ✔ |
| state.json が読める | mita が二つとも出る ✔ |
| 読み失敗 | 前の値のまま ✔ |
| 30 秒かかる読み | 10 秒で切って前の値、iki.json は 11 秒で書けた ✔ |

本物の gh も、読むだけで試しました。書いた先は仮のフォルダだけです。
- state.json：2 秒で `mita={"ichi":1798541791,"san":1798540207}` が取れました。
- 枝の合図：今はファイルが無く（404）、起きている扱いになりました。

**仕上げの確かめ**
- 構文の誤り：三つとも 0（PowerShell の Parser.ParseFile で確認）。
- 字：三つとも BOM 無し、改行は LF のまま、ASCII だけで、前と同じです。

## 門と commit
- この紙で変えたのは `~/.claude` の三つの台本だけで、koushu-handan は変えていません。このため commit・push・版は無く、commit hash もありません。
- 門 (1)：`core.hooksPath` は `.githooks` でした ✔。
- 門 (2)〜(4)：commit が無いので走らせていません。
- koushu-handan の clone には、私が変えていない変更（panel-check.js・panel-core.js・panel-ver.txt）があります。同じ時に走っている働き手（w1201）の物と見て、触っていません。

## 残り（次の回りでする事）
1. この pool が終わった後の、本物の次の回りを見ます。`nidaime-shigoto.log` で、休みの記録なしに今まで通り `take` が出ていることを確かめます。
2. 枝 nidaime の `iki/iki.json` に `"mita"` と `"yasumi": false` が出ていることを見ます。
3. 違う結果が出たら、三つとも `.backup-w1794` に戻します。

MARK: TOCHUU
