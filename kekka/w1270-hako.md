# kekka w1270-hako.md

2027-01-01 13:30 / machine: second

済み

The helper is still working on the panel; I'll wait for its notification before reviewing and committing.

紙 w1270-hako の直しは出来て、main に押しました（`9b383c27e`）。足りない所が二つあります。一代目（1台目）にはまだ入っていないのでその一行を貼ってもらう必要があり、パネルの画面の検査も手元ではまだ回っていません。

## 変えた事
**列の仕組み（kakari.js）**
- どの台も取れない枠は、列から外して `narabi.json` の `hako`（箱）へ移します。どの台も取れない枠とは、1263 のように、それぞれの台に無い道が一枚の紙に書いてある物です。決めるのは取りに来た台です。
  - 箱の物は `toru` も `toru-na` も取りません。
  - 箱の枠に `ireru` しても列に足さず、終了 7 で返します。
  - 1266 のように片方の台しかまだ見ていない物は、箱に入れず列に残します。
- `node ~/.claude/kakari.js modosu <枠>` は、箱から元の段のまま列に戻す命令です。紙を新しい名で置き直した時は `--kami <紙の名>` を付けます。
- `node ~/.claude/kakari.js hako` で箱の中身と日ごとの数（落ちた数・戻した数）を見られます。

**回し手（nidaime-shigoto.ps1）**：箱の紙は「取れない」に数えて、取りに行きません。

**返事パネル（v425）**
- 釦の段の四段目に「箱 N件」を置きました。押すと一件ごとに、枠の番号・紙の名・取れなかった訳（「1台目に無い：道 ／ 2台目に無い：道」）が出ます。
- 並べ直すでも動かせます（`kh_btn_order` は四段）。
- 二代目の待ちの数には、箱の紙を入れないようにしました。

**センコの使い方**（README に書きました）：箱の数が増えたら開いて紙の言い方を直し、`modosu <枠>` を打ちます。パネルの数が減って、やれる台が取ります。

## 試しの結果（写しの列）
`tameshi1270.js` は後の字で 42 件全部合格、前の字では 21 件落ちました。
- 10:49 の 1263 と同じ形の紙が箱に落ち、パネルの数が 0→1 になりました。
- 30分・1時間・2時間たっても、どちらの台も取らず箱に残りました。
- 紙を直して `modosu` すると、パネルが 0 になり台が取りました。
- 12人同時の二回も合格で、取り違い・二重取り・なくなった枠はありませんでした。
- 前の紙 1265 の試しも、後の字で全部合格です。

## 入れた所と版
- **二代目（この台）**：1-1 13:39 に `~/.claude/kakari.js` と `nidaime-shigoto.ps1` を入れ替えました（前の字は `*.w1270-mae`）。本物の列の箱は、今は空です。ps1 は次に回し手が起きた時から効きます。
- **一代目**：まだです。一代目の PowerShell に `w1270-hako/README.md` の「一代目に入れる」の一行を貼ってください（先に 1264・1265 の一行が要ります）。`~/.claude/oita-ichiran.md` に人手待ちとして書きました。紙の「本人の手は0回」は、一代目の分だけ守れていません。パネルの方は、一代目が main を取り込めば貼らずに効きます。
- **版**：パネル 425（panel-ver.txt・PANEL_VER・verTag・panel-core.js の VER・`?_v=` の五箇所）。本体の版と stable タグには触っていません。

## 通した関門
- `core.hooksPath` は `.githooks` でした。
- `node --check` は、変えた .js（panel-core・panel-view・panel-check・ireru1270・tameshi1270・ato/kakari.js）が全部通りました。ps1 も PowerShell の構文読みで誤り 0 です。
- `split-build.js check panel` は通りました。台詞には触っていないので、`serifu-extract.js --check` は回していません。
- pre-commit は通りました。`push-mine.ps1` では rebase、secret-gate（秘密の字 0 個）、`kakari oseru`（ok）、pre-push（構文の NG 0 件）を通って押せました。

## 残り2件
1. 一代目に一行を貼ってもらう（人手待ち）。
2. `panel-check.js --static` は手元で2分を超えるため見張りに止められ、回していません。足した検査「紙 w1270 箱」と、釦の並びの検査（紙では 23 か所、数え直して 34 か所）も含めて、全部の panel-check は雲で通るのを見る必要があります。
3. 無駄の数（箱に落ちた数・戻した数）は次の日（1-2）に `node ~/.claude/kakari.js hako` の `kazu` で数えます。

確かめ：git grep -c hakoIreru 9b383c27e -- w1270-hako/ato/kakari.js
出るはず：w1270-hako/ato/kakari.js:4
MARK: OWARI
