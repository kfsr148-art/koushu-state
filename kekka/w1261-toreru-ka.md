# kekka w1261-toreru-ka.md

2027-01-01 09:56 / machine: second

済み

紙の中身（直す・試す・二代目に入れる・一代目向けの台本を置く）は済みましたが、**main へ押せていません**。push-mine.ps1 は押す手前で切れ、押さずに終わりました。決まりどおり別の道は試さず、ここで止めます。

## 押せなかった所
- 打った命令：`timeout 55 powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\wt\6"`
- 出た字（最後まで）：
  ```
  錠を待った 4.2秒（常駐の押しが続いていた）
  作業場（C:\Users\kokoa\Desktop\mahjong\wt\6）から押す：fetch してから origin/main を取り込み、HEAD:main へ押す
  押す前の読み（紙 2018）：origin/main とのぶつかり無し（0.17 秒）
  origin/main を取り込んだ（rebase）
  secret-gate: 6 … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
  {"ok":true,"mita":["1261"],"tooru":[{"waku":"1261"}]}
  押します（pre-push の検査は今までどおり走ります）
  ```
- 訳はおそらく、道具の時間切れ（60 秒）に合わせて私が頭に付けた `timeout 55` で、pre-push の検査の最中に切れた事です。
- 後で fetch して見ると、origin/main は `6789dbc03`（紙 1256 の commit）のままで、紙 1261 の commit は入っていません。commit は作業場の枝 `nidaime/ww1261-toreru-ka` に残っていて、書き物は全部 commit 済みです。
- 押す時は、同じ push-mine.ps1 を 55 秒より長く待てる所で走らせてください。

## 変えた事
**1. 取る時に紙の中身を見る**（kakari.js の `toru`・`toru-na`）
- 印を付ける前に `shigoto/` の紙を読み、紙に書かれた家の下の道（`~/…`・`C:/Users/<名>/…`・`%USERPROFILE%\…`・`$HOME/…`）がこの台に在るかを見ます。
- 無い道があれば印を付けずに列に残し、次の枠を見ます（`toru-na` は `{yarenai:[道]}` で断る）。
- 断った台は、項目の `yarenai[台]` に道と刻だけを残します。紙の字と家の名は列に書きません。
- もう一台も同じ道が無いと残していれば、どちらの台にも無い「これから作る物」として取ります。
- 紙が読めない時は取りません（次の回りで見直す）。

**2. 台の名指しを無くした**
- `ichidaiDake`・`dai`・`--ichidai-dake`・`--dai`・紙の頭の「一代目だけ」を、見ない・書かないようにしました。
- 列に前から在るこの印の字は消していません。一代目がまだ前の kakari.js の間、二代目の分を取らないようにするためです。

**二代目の回り（nidaime-shigoto.ps1）**
- `yarenai` と `yomenai` の断りを一行の記録にして、次の紙へ進みます。
- 待ちの数え（Get-NoToru）は `ichidaiDake`・`dai` を見なくなりました。
- 「やれない」と残して 15 分未満の枠は数えないので、空回りしません。15 分を過ぎたら一度見直しに来ます。

**3. 写しの試し**（本物の列と gh は触っていない）
- A（12 人同時を二回・一代目 6・二代目 6）：列は 12 枠。一代目だけに在る台本 4・二代目だけに在る台本 4・両方 2・道なし 1・どちらにも無い 1。
  - 後の字：二回とも 12 枠とも一人だけが取り、片方にしか無い台本の 8 枠はそれが在る台だけが取りました。
  - 前の字：違う台が取りました（二回とも 4 枠の回しと、二回目 3 枠の回しがあった）。
- B：一代目だけの仕事を二代目が 0 分・30 分・1 時間・2 時間に取りに来ても、四回とも取らずに列に残りました。2 時間の後に一代目が取りました。
- C（前から在る印）・D（数えと道の拾い方）・回りの Get-NoToru の 5 枠：全部合格。前の字では Get-NoToru の 2 枠が違いました。

**4. 入れた・置いた**
- 二代目（この台）の `~/.claude/kakari.js` と `nidaime-shigoto.ps1` を入れ替えました。
  - 前の字の SHA256（`26c21e73…`・`d4f9f6c2…`）を確かめてから置き替え、前の字は `*.w1261-mae` に残しました。
  - node --check と構文読みは通り、本物の列を読むだけの `narabi` も新しい字で通りました。
  - まだ押していないので、本物の二代目はもう新しい決めで動いています。
- 一代目に入れる字と台本を `w1261-toreru/` に置きました。
  - 中身：`ato/`・`moto/`・`ireru1261.ps1`・試しの台本と出力・`kazoe1261.js`・README。
  - `ireru1261.ps1` は origin/main から字を取るので、**押した後でないと動きません**。貼る一行は README にあります。

**無駄の数え**：次の日に `kazoe1261.js` で数えます。入れる前（12-31 00:00〜1-1 10:16）は、二代目が取った 11・取ってから返した 2 でした。

**足りない所**：見るのは紙に書かれた道だけです。道を書かない紙（w1256 は `~/.claude` としか書いていない）は、どちらの台も「やれる」と見ます。片方の台にしか無い台本を使う仕事は、紙に `~/.claude/<名>` を書けば、その台だけが取ります。

**版**：本体・パネルとも上げていません。

## 関門
| 関門 | 結果 |
|---|---|
| core.hooksPath | `.githooks` |
| node --check（ato/kakari.js・tameshi1261.js・kazoe1261.js） | 通った |
| parts | 触っていない |
| 台詞 | 触っていない |
| pre-commit | 通った（二つの ok の行） |
| push-mine.ps1 | secret-gate と oseru は通ったが、pre-push の最中に切れて押していない |

残した物（消していない）：`~/.claude/nidaime-jobs/w1261-toreru-ka/dbg.ps1` と `st/`、%TEMP% の `tameshi1261-*`。

確かめ：git grep yarenaiIma HEAD -- w1261-toreru/ato/kakari.js
出るはず：yarenaiIma
MARK: TOCHUU
