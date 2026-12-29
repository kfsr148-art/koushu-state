# kekka 1797-oshinaoshi.md

2026-12-29 20:44 / machine: second

済み

# 紙 1797 の返り（二代目）：押し直しの台本を作って試しは全部通ったが、入れ替えと枝への上げはしていない

`push-mine.ps1` の押し直しの台本は作り終え、仮の置き場での試しは全部通りました。ただ、紙の「終わり」の二つはしていません。

- **二代目の `~/.claude/push-mine.ps1` の入れ替え**：この回の決まりでは、書き替えてよいのは koushu-handan の clone か、この紙のために作った置き場だけです。押しの関門そのものも変えないことになっています。
- **枝 nidaime の `w1797-oshi/push-mine.ps1` への上げ**：この回の決まりでは、押してよいのは koushu-handan の main だけです。

なので koushu-handan には commit も push もしていません。`push-mine.ps1` も走らせていないので、版の番号も変わっていません。本物の `push-mine.ps1` の SHA256 は前と同じ `a13476f8…0226a` で、一字も触っていません。

## 作った物（全部 `C:\Users\kokoa\.claude\nidaime-jobs\1797-oshinaoshi\work\` の中）
- `push-mine.new.ps1`：入れ替える一枚。67 行から 196 行になり、23 行を外して 152 行を足しました。頭の BOM と LF の改行は元と同じです。Parser で見て構文の誤りは 0 件でした。
  - **SHA256 `c32870c29bcdd12416ae39cf46c1ff6eecaadc83858783504996a151c689a85a`**
- `push-mine.ps1.backup-1797`：今の一枚の控え。中身は元と一字も違いません（SHA256 `a13476f8aeedc29757ba5854992a8d1a50645d5954906fec8a7d196164d0226a`）。
- `body-1797.ps1`・`build.js`（組み立て）と `test\`（試しの台本と置き場）。

## 変わった行
1. param に `-MaxRetry 5`（押し直しの上限）と `-RetryWaitSec 30`（取り込む前に待つ秒）を足しました。頭の書き付けには、終わりの番号の説明を 2 行足しました。
2. 元の `try {}`（secret-gate → kakari oseru → `git push`）を `while` の回しの中へ移しました。押すたびに secret-gate・kakari oseru・pre-push を全部もう一度通します。錠は一度取ったまま持ち続けます。
3. 置き場が koushu-handan の時だけ、次の順で回します。
   - 押す → 出た字を分ける（`Get-PushReason`）
   - 追い越しなら `Start-Sleep 30` → fetch → origin/main に手元に無い commit が本当に在るかを見る
   - ファイルの重なりを見る → `git-heavy.sh -- rebase -q --autostash origin/main`
   - 「押し直し n/5・先に入った物 <短い番号>」を一行出して、すぐ押し直す
4. 追い越しの見分け方：`遠くの commit（…）が手元に無く`・`fetch first`・`non-fast-forward` のどれかがあり、ほかの訳の字が一つも無い時だけです。ほかの訳の字は `NG `・`NG n件`・`ファイルが消える（`・`台詞の二冊`・`秘密の字か形`・`構文が壊れている`・`列の印`・`remote rejected`・`declined`・`fatal:` などです。
5. 紙に無い足しが二つあります。
   - **作りかけのファイルも、先に入った commit と重なれば取り込まずに止めます（番号 7）。**
   - **取り込みや `rebase --abort` の後に改行だけ変わったファイルは、控えておいた元の字に戻します。** 試しで、この機械の git は `core.autocrlf=true` なので、autostash を戻す時に改行が CRLF に揃い、作りかけの字が変わるのを見ました。紙の「一字も変わらず残る」を守るために足しました。
6. ほかの置き場は、今のまま `git push` を一度だけ呼びます。
7. 台本の中に `--force`・`reset --hard`・`checkout -f`・`clean` はありません。10 行目に、前からある書き付け「`--no-verify` は付けない」が残っているだけです。

## 終わりの番号

| 番号 | 意味 |
|---|---|
| 0 | 押せた |
| 2・3・5 | 今と同じ（錠が取れない・秘密の字・列の印） |
| git の番号 | 追い越し以外で弾かれた／fetch しても新しい commit が無い（押し直さない） |
| 6 | 5 回とも先を越された。押していない（一代目だけ `ntfy-say.ps1` で一通） |
| 7 | 先に入った commit と、自分の commit か作りかけが同じファイル。取り込まずに止めた |
| 8 | 取り込みがぶつかって `rebase --abort` で戻した／autostash が戻せなかった／作りかけの字が変わった |

## 試しの結果（仮の置き場：裸の置き場一つと写し二つ・台本の写しで・待ちは 1 秒に縮めた）
試しの写しだけ錠の名前を `-test1797` に変えたので、本物の押しを止めてはいません。

| 場合 | 結果 |
|---|---|
| 追い越し無し | 1 回で通った（0） |
| 1 回追い越し（本物の git-heavy.sh） | 押し直し 1/5 で通った |
| 4 回追い越し | 押し直し 4/5 で通った・待ち 4 回 |
| 毎回追い越し | 押し直し 5/5 の後に 6・待ち 5 回・知らせの写しが 1 通 |
| 二代目の形（role＝second・onaji＝on） | 6 で止まり、知らせは鳴らなかった |
| 待ちの順番・長さ | どの回も待ちの字が取り込みの前に、押し直しの数だけ出た。30 秒のままの回は全部で 42 秒かかった |
| 同じファイル（commit・作りかけ） | 取り込まずに 7 |
| ぶつかり（ファイルとフォルダの衝突） | `rebase --abort` で HEAD が元に戻って 8 |
| autostash が戻らない（作り値） | 8・stash に残った |
| pre-push の別の訳（構文 NG と追い越しの字が両方出る） | 押し直さずに 1 |
| 追い越しの字だけで、新しい commit が無い | 押し直さずに 1 |
| git 自身の `fetch first` | 押し直し 1 で通った |
| koushu-handan 以外の置き場 | 一度だけ押して 1 |

作りかけの変更があった場合は、試しの後も全部一字も変わらず残りました（stash 0・rebase の途中で止まった物 0）。最終の一枚では、ぶつかり・別の訳・ほかの置き場・二代目の形・同じファイル・4 回・毎回・1 回（本物の git-heavy.sh）・30 秒の待ちを、もう一度通しました。

試しの中で一つ置き換えをしています。git-heavy.sh の掴み見（handle64）は 1 回 22 秒かかり、前面の 60 秒に収まりません。そこで 4 回・毎回などの回は、handle64 だけを外した写し（同じ引数の解き方・同じ `git -C <repo> rebase …`）で回しました。本物の git-heavy.sh は 1 回追い越しの回で 2 度通しています。

## 本物で使う時に知っておく事
- 押し直し 1 回あたり、待ち 30 秒と handle64 の約 22 秒がかかります。`rebase --abort` の時は、もう一度 22 秒かかります。
- koushu-handan の時は git の字を受けてから出すので、出る字が全部同じ文字コードになります（前は git の字だけ UTF-8 のまま混ざっていました）。
- autostash を戻すと、git の決まりで、commit 前に `git add` してあった変更は「add 前」に戻ります。ファイルの中身は変わりません。

## 関門の結果
- (1) `git -C …koushu-handan config core.hooksPath` は `.githooks` でした（見た）。
- (2)〜(4) koushu-handan では何も書き替えず、commit もしていないので、node --check・split-build・serifu-extract・pre-commit・`push-mine.ps1` は、どれも走らせていません。

## 残っている事
入れ替えて上げるには、それを許された回が要ります。
1. 二代目の `~/.claude/push-mine.ps1` を `push-mine.new.ps1`（SHA256 `c32870c2…a85a`）に入れ替える。紙のとおり、同じフォルダに別名で書いてから一度に入れ替えます（例：`[System.IO.File]::Replace(<別名>, <本物>, <控え>)`）。
2. 同じ一枚を、枝 nidaime の `w1797-oshi/push-mine.ps1` に上げる。

MARK: TOCHUU
