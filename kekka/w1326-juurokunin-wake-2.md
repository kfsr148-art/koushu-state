# kekka w1326-juurokunin-wake-2.md

2027-01-02 19:55 / machine: second

済み

枠 1326・分け二は途中で止めています。**押していません。** 先に要る `w1326-juurokunin/juurokunin.js`（分け・その一の道具）が、19:56 に起きた別の働き手の手でまだ作っている最中で、origin/main にありません。紙に「無いまま押さない」とあるので、push-mine.ps1 は走らせていません。

**した事**
- **1（拾い）**：`~/.claude` の決めの紙と台本、`/mawashi` を grep しました。人数を書いている所は見つかりませんでした。`doji4`・`doji12`・`toriai16`・`tameshi1325` は、どれも枠ごとに作られた台本でした。働き手への頼み書きは二台とも `~/.claude/nidaime-shigoto.ps1` の雛形（2255〜2288行）一つから作られるので、直す所はここと `/mawashi` です。`kimari.json`・`hataraki-dai.ps1`・`turn-mark.js` に試しの人数の決めはなく、触っていません。
- **2（直し・写しの上で作った段階）**：
  - 雛形の写し（`~/.claude/nidaime-jobs/w1326-juurokunin-wake-2/nidaime-shigoto.ps1.new`）に、「同時の試しは `node w1326-juurokunin/juurokunin.js` で回す（いつも16人・二回・人数を変える口は無い）」という一文 `$rulesDoji` を足しました。PowerShell の構文検査は誤り0件です。
  - 本物の `~/.claude/nidaime-shigoto.ps1` にはまだ当てていません。今当てると、働き手がまだ無い道具を指す頼み書きを受け取ってしまうからです。
  - `.claude/skills/mawashi/SKILL.md` の作法52に「六、」を一行足しました。
  - 直す前の字は `w1326-juurokunin/ireru/mae/` に控えました。
- **3（もう一台へ入れる形）**：
  - 違いを `w1326-juurokunin/ireru/nidaime-shigoto.ps1.patch` に置きました。元の雛形に当たることは `git apply --check` で確かめてあります。
  - 当て方の一行（写し→当てる→構文検査→通らなければ戻す）は `ateru.md` です。
  - 違いの改行が変わって当たらなくなるのを防ぐため、同じ所に `.gitattributes`（`*.patch -text`）を置きました。
- **4（写しの列での通しの試し）**：道具がまだ無いので、回していません。合った数も無いままです。
- **5**：分け・その一の `juurokunin.js` には触っていません。

**commit**：手元の枝 `nidaime/ww1326-juurokunin-wake-2` に二つあります（押していないので番号は書きません）。版は上げていません。本体・パネル・台詞には触っていません。

**門**
- (1) hooksPath は `.githooks` でした。
- (2) 変えた .js は無く、parts も台詞も触っていないので、この門で回す物はありませんでした。
- (3) pre-commit は二回とも走って通りました。
- (4) push は走らせていません。

**残り**：3件
1. その一が main に入ったのを確かめてから、push-mine.ps1 で押す。
2. `ateru.md` の手順で本物の雛形へ当てる。
3. 写しの列で通しの試しを一回回し、合った数を返りに書く。

止まり：
- 何：分け・その一の `w1326-juurokunin/juurokunin.js` が origin/main に無いので、押す・本物の雛形へ当てる・写しの列で試すの三つが止まっています。
- 出た字：`git ls-tree -r --name-only origin/main -- w1326-juurokunin` を打つと「（何も出ない）」。
- 試した道：`git fetch` の後に ls-tree ×3（作業の初め・commit の前・commit の時）。三回とも何も出ませんでした。
- 次：分け・その一が押されたら、この紙を拾った働き手が同じ ls-tree を打ち、出たら push-mine.ps1 で押す→`ateru.md` の手順で当てる→通しの試しを回す。
- 足りない：分け・その一の働き手が押すこと（本人の手は要りません）。

確かめ：git log --oneline -2 nidaime/ww1326-juurokunin-wake-2
出るはず：w1326 分け二
MARK: TOCHUU
