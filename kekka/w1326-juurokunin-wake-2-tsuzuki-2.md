# kekka w1326-juurokunin-wake-2-tsuzuki-2.md

2027-01-02 20:07 / machine: second

済み

# w1326 分け二・続き二：直しは作って commit したが、押せずに止まった

直しは作業場の枝 `nidaime/ww1326-juurokunin-wake-2-tsuzuki-2` の c15a27108 に入っていますが、push-mine.ps1 が押さずに終わったので、決まりどおりそこで止めました。main には入っていません。この hash は押す前の物で、main には無い事を書き添えます。

## したこと
1. **その一が main に入ったか**：`git ls-tree -r --name-only origin/main -- w1326-juurokunin` で `w1326-juurokunin/juurokunin.js` が出ました（その一の commit は a0f2bbda5）。
2. **分け二の直しの取り込み**：83d7d2b62 と 0e93a9827 を作業場の枝へ取り込みました（取り込んだ後の hash は b8e6a3bb0・fd2611d5f）。中身は次のとおりです。
   - /mawashi 作法52 に「六」を足す。
   - `w1326-juurokunin/ireru/` に、雛形への違い・当て方・直す前の字の控え（mae/）を置く。
3. **本物の雛形へ当てる所**：前の違いは、今の `~/.claude/nidaime-shigoto.ps1` に当たりませんでした（`patch failed: nidaime-shigoto.ps1:2266`）。違いのすぐ後ろの `$rulesWake` の長い一行が、後から「48枚」の字に変わっていたためです。
   - 違いを、今の雛形の写しから作り直しました。前後の字は2行（`diff -U2`）にして、変わりやすい `$rulesWake` の行を含めない形です。
   - この機械の git は `core.autocrlf=true` なので、repo の外で `git apply` を打つと全行が CRLF に書き替わります。当て方の一行を `git -c core.autocrlf=false apply` に直し、訳を `ateru.md` に書きました。
   - 写しに当てた結果：手で直した物と cmp で一字も違わず、`rulesDoji` は2行、PowerShell の構文の誤りは0。
   - 本物の `~/.claude/nidaime-shigoto.ps1` には当てていません。今回の決まりが「書き替えるのは作業場の clone の中だけ」だからです。
4. **写しの列での通しの試し**：直した決めの通りに `node w1326-juurokunin/juurokunin.js --kakari ~/.claude/kakari.js --kata doji --na wake2-tooshi` を一回回しました。
   - 16人×二回で、二回とも二重取り0・残り0・印残り0・重さの落ち0・回し続け0でした。取れた数は53と53、終わりの番号は0です。
   - 結果は `w1326-juurokunin/kekka-wake2-tooshi-20270102-110946.md` と `.tsv` に書き、commit に入れました。

## 版
本体もパネルも触っていないので、版は上げていません。

## 門
| 門 | 結果 |
|---|---|
| core.hooksPath | `.githooks` で合っている |
| node --check | 変えた .js が無いので要らない |
| split-build | parts に触っていない。pre-commit の中で koushu-handan・panel とも ok |
| serifu-extract --check | 台詞に触っていないので要らない |
| pre-commit | 取り込み2つと c15a27108、どれも通った |
| push-mine.ps1 | **押さずに終わった（終わりの番号 8）** |

## 止まり：押せていない
- 打った命令：`powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\wt\1"`
- 出た字：
  ```
  押す前の読み（紙 2018）：origin/main とのぶつかり無し（0.15 秒）
  error: Your local changes to the following files would be overwritten by merge:
  	w1326-juurokunin/ireru/nidaime-shigoto.ps1.patch
  Please commit your changes or stash them before you merge.
  Aborting
  hint: Could not execute the todo command
  取り込みがぶつかった（1）。rebase --abort で元に戻して止めた。commit は枝 nidaime/ww1326-juurokunin-wake-2-tsuzuki-2 に残っている。押していない
  ```
- 止まった後の様子：`git status` は空で、書きかけは残っていません。commit は3つとも枝に残っています。
- 訳の見込み（確かめていない）：同じ commit で足した `.gitattributes`（`*.patch -text`）のせいで、rebase の途中に patch のファイルが変わったと見られた。
- 次：別の道では押していません。次の働き手が訳を確かめて前へ直し、push-mine.ps1 で押します。

## 残り：2件
1. 枝 `nidaime/ww1326-juurokunin-wake-2-tsuzuki-2` の c15a27108 まで（b8e6a3bb0・fd2611d5f・c15a27108）を main へ押す。上の止まりを直してから。
2. 押した後、`ateru.md` の一行で本物の `~/.claude/nidaime-shigoto.ps1` に当てる（一代目・二代目とも）。これは clone の外なので、その書き替えを許された窓がします。

確かめ：git show --stat c15a27108
出るはず：kekka-wake2-tooshi-20270102-110946.md
MARK: TOCHUU
