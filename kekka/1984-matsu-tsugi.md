# kekka 1984-matsu-tsugi.md

2026-12-31 10:04 / machine: second

済み

紙 1984 は途中で止めました。作る物・試し・本体の commit は済みましたが、貼る一行を足した二つ目の押しが main に入らず、紙の決め「一行が main に在るのを見た時だけ OWARI」が満たせていません。

## 押せた commit
- main に在るのは `7e2acd9188a48199faf34c63dc62dc7bf36715ad` です（push-mine.ps1 が押した後に出した番号）。
- 版：上げていません（本体・画面・パネルは変えていないので、版の番号を上げる物はありません）。

## 止まった所（二つ目の押し）
- 打った命令：`powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\wt\5"`
- 出た字：
  ```
   ! [remote rejected]     HEAD -> main (cannot lock ref 'refs/heads/main': is at 9d166c975b9c4337352b03bcb1aae7a68eb6bd83 but expected 7e2acd9188a48199faf34c63dc62dc7bf36715ad)
  error: failed to push some refs to 'https://github.com/kfsr148-art/koushu-handan.git'
  git push の終了コード 1
  ```
- main が取り込みと押しの間に先へ進んでいました。決めに従い、別の道では押していません。
- 押せなかったのは、`w1984-matsu/README.md` の 5 節（貼る一行と、それを写しの家で通した結果）を足した commit 一つだけです。作業場の枝に commit 済みで残っており、書きかけはありません。次の回はもう一度 push-mine.ps1 を通すだけで済みます。
- 一つ目の押しのこと：私が外に付けた `timeout 55` が、pre-push の検査の最中に push-mine.ps1 を切りました。main が 107fce234 のままなのを確かめてから、同じ命令を外の時間切れ無しでもう一度だけ走らせ、それで入りました。
- 気を付ける事：貼る一行が指す `7e2acd91` と ireru26.ps1 の字（SHA256 `c651762f…`）は main に在り、写しの家では GitHub から取って通っています。ただ README の 5 節がまだ main に無いので、本人に渡すのは README が入ってからにしてください。

## 変えた物（`w1984-matsu/` を新しく作った）
- **`ato/kami-matsu.js`（新しい）**
  - `- 触：<道>, <道>`：道ごとに一つ印を置きます（koushu-state 枝 nidaime の `narabi/kami-matsu/michi/`）。kami-in と同じ取り方で、同時に見ても書けるのは一人だけです。
  - 数えるのは生きている印だけです（90 分で切れる）。働き手が落ちても、印が切れれば待ちは自然に解けます。
  - 道は名の順に取ります。一つでも人に持たれていれば、その回に取った分を戻して「待ち」にします。なので片方だけ持つ事も、待ち合いの輪もできません。
  - `- 続：<番号>`：`kekka/<番号>-*.md` が全部 `MARK: OWARI` になるまで取りません。TOCHUU で閉じた返りは、その続きの紙が OWARI になれば済みと見ます。
  - TOCHUU のまま・輪（A が B、B が A、自分の番号）・どこにも無い番号は、止まり切りにせず `nidaime-kami-matsu.json` に名を出します。
- **`ato/nidaime-shigoto.ps1`**（08:49 に入った `19e90426` を元に）
  - 紙を取る一か所（Invoke-Claim）の頭に `Invoke-Matsu` を足しました。二つの行が無い紙では js を呼ばないので、今まで通りです。
  - 待ちの紙は見送りとして数えず、列に残します。紙を返した時と kekka を置いた時に、自分の道の印を外します。
  - 出来た字は `7d8a5157`。ASCII・LF です。
- **`ato/nidaime-iki.ps1`**（`2aefa3a7` を元に）：`iki.json` に `kami_matsu` の欄を出します。出来た字は `0a3ff4ce`。
- **`ireru26.ps1`**：ireru23 と同じ作りで、上の三つを入れます。受けるのは ireru23 の後の家だけです。
- 試しの台本・結果と README も同じ所に置きました。

## 試しの結果（全部写しの家と写しの置き場で回し、本物の `~/.claude` は読んだだけ）
- **する事 4**（`tameshi26.js`・29 件 ok）：同じ道の紙 2 枚、違う道 2 枚、続き 3 枚の鎖（途中で TOCHUU を挟む）、途中で落ちる紙、輪、無い番号、行の無い紙。
- **同時**：12 人で二回、16 人（12＋一代目 4）で一回、どれも同じ道の紙が重なって動いた数 0、二重に取った紙 0、24 枚とも一度ずつ済みました。
  - ただし同時の試しは js の関数を直接呼んでいて、実際の働き手の回り（ps1）を 12 人・16 人で走らせてはいません。ps1 の取りの所は次の項で別に確かめました。
- **ps1 の取りの所**（`tameshi26-ps.ps1`・7 件 ok）：本物の shigoto の字から足した関数を抜き出して回しました。
- **入れる一行**（`tameshi26-ireru.sh`・8 件 ok）：入る・もう入っている・置いた後に崩す→戻る・途中で落ちる→戻る・家の指紋違い・替えない物の違い・元の字違い・紙が走っている時は入れない、を通しました。
- **GitHub から取った一行**：写しの家で「入れた」「もう入っている」を見ました。本物の家の字は前と同じままです。
- **無駄**
  - 取りの一回で増える秒：行の無い紙は 0。行の在る紙は手元で約 0.16〜0.27 秒で、本物では gh の読み書きが道ごとに数回増えます。
  - 待たせた分：同時の試しで見送りが 90・110・116 回出ましたが、紙はどれもその回のうちに済みました。
  - 空いた分：働き手が空くのは、列の紙が全部待ちの時だけです。`iki/` の控え（02:30〜08:51）を見ての数え直しは、していません。

## 門（どれも外していません）
- `core.hooksPath` は `.githooks` でした。
- `node --check`：`kami-matsu.js` と `tameshi26.js` が通りました。ps1 三つは構文の誤り 0 です。
- 部品（parts）にも台詞にも触れていないので、split-build と serifu-extract の検査は要りませんでした。
- commit 二つとも pre-commit の検査が通りました。
- 押しは push-mine.ps1 だけで、一回目は secret-gate と pre-push が通って入りました。二回目は上の通り、main が先へ進んでいて入りませんでした。

## 残り
1. README の commit を、push-mine.ps1 でもう一度押す。
2. 押せたら、main に貼る一行が在るのを見る。そこで OWARI にできます。
3. 紙 1982 の `w1982-kensan/ireru24.ps1` も `nidaime-shigoto.ps1` を替えます。先に入った方の後では、もう片方は「家の指紋が前の形でも後の形でもない」で何も変えずに止まります（壊れはしません）。後に入れる方は字を当て直す要があります。README にも書きました。

MARK: TOCHUU
