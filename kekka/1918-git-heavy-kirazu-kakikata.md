# kekka 1918-git-heavy-kirazu-kakikata.md

2026-12-30 20:57 / machine: second

済み

# 紙 1918：重い git の通し口の書き方の並べと食い違い

食い違いは三つ見つかりました。読むだけで、ファイルの変更・commit・押し・fetch はしていません。三つの台本も走らせていません。読んだのは今の origin/main（`9ce674a27`）の字だけです。

**関所**
- (1) `core.hooksPath` は `.githooks` でした（合格）。
- (2)〜(4) 構文検査・split-build・serifu・commit・push-mine は、変えた物も押す物も無いので回していません。
- 版の番号は上げていません（本体と画面は変えていない）。
- 見張り（block-wait.js）に一度弾かれました。訳は「git ls-tree に timeout の前置きが無い」です。見張りの示しどおり `timeout N` を付けて打ち直し、それからは通りました。

## 1. 拾った文書

| 文書 | 出た数 | 行 |
|---|---|---|
| `.claude/skills/mawashi/SKILL.md` | 3 | 95・98・130 |
| `.claude/skills/koushu-handan-dev/SKILL.md` | 1 | 203 |
| `.claude/rules/panel.md` | 1 | 19 |
| `CLAUDE.md` | 2 | 38・48 |
| `docs/sahou-keii.md` | 5 | 1017・1024・1419・1421・1479 |
| `reports/yarikata.md` | — | **出ない**（0 件） |
| `reports/w*.md` の札 | 33 枚 | 中身は開いていない |

倉の中の写しは次の 12 です。
- `w1805-ireru/moto/push-mine.ps1`
- `w1811-ireru/moto/push-mine.ps1`
- `w1906-michi/ato/push-mine.ps1`
- `w1906-michi/sabun/push-mine.diff`
- `w1907-tameshi/ato/push-mine.ps1`
- `w1907-tameshi/moto/push-mine.ps1`
- `w1909-tomari/ato/git-heavy-run.js`
- `w1909-tomari/ato/git-heavy.sh`
- `w1909-tomari/sabun/git-heavy.sh.diff`
- `w1911-tameshi/ato/push-mine.ps1`
- `w1912-haru/ato/push-mine.ps1`
- `w1912-haru/sabun/push-mine.ps1.diff`

## 2. 並べ（札は除く・字は文書のまま）

| 文書と行 | 通し口 | 何を通すか | 待つ長さ | 前か背後か | 切れた時の決め |
|---|---|---|---|---|---|
| mawashi 130 | git-heavy | 「rebase・merge・abort・pull・switch」 | 「声の大きな取り込みは 3 分の上限の外で」 | 「切り離して走らせる」 | 書いていない（「GIT_ASK_YESNO で y/n に止まらない」とだけある） |
| sahou-keii 1479 | git-heavy | 「rebase・merge・abort・pull・switch」 | 「3 分の上限の外で」 | 「切り離して走らせる」 | 書いていない |
| CLAUDE.md 48 | git-heavy | 「rebase・merge・pull・switch」 | 書いていない | 書いていない | 書いていない |
| CLAUDE.md 38 | local-run.ps1 | 「30秒を超える物と重い計算は雲」「手元でしかできない物だけ」 | 「前面の一手は30秒まで（道具の時間切れは60秒まで・枠 877）」 | 「`run_in_background`・sleep・終わりを繰り返し見るループは使わない」 | 「待つ側には必ず timeout」 |
| mawashi 95 | local-run.ps1 | 「手元でしか出来ない物だけ」 | 「30秒以内の物は前面で」「30秒を超える物は雲」 | 「`run_in_background` で裏に走らせて終わりを待つ形（push・測定・pack-site など）は使わない」。切り離して「kumo-set.ps1 -Workflow local:<終わりの印のファイル> で待ちを登録して手番を閉じる」 | 書いていない |
| sahou-keii 1017 | local-run.ps1 | 「手元でしか出来ない物だけ」 | 「3分以内で済む物は手前で」「前面の命令は3分を超えさせない」 | 「push・測定・pack-site など裏で走らせて終わりを待つ形は使わない」。切り離し、kumo-set で登録して手番を閉じる | 「終わりは見張りが受信箱へ一行入れて窓を起こす」 |
| sahou-keii 1419 | local-run.ps1 | 「手元でしか出来ない物だけ」 | 「3分以内の物は前面で（前面の命令は3分を超えさせない）」 | 1017 と同じ字 | 書いていない |
| mawashi 98 | local-run.ps1 | 「3分を超える重い計算」は雲で回す | 「5分以内の物に限る」 | 「`local-run.ps1` ＋ `kumo-set.ps1 -Workflow local:…`」 | 書いていない |
| sahou-keii 1021（1421 のこと） | local-run.ps1 | 98 と同じ字 | 「5分以内の物に限る」 | 98 と同じ字 | 書いていない |
| sahou-keii 1024 | local-run.ps1 | 「3分を超える重い計算」は必ず雲で回す | 「5分以内の物に限る」 | 98 と同じ字 | 書いていない |
| panel.md 19 | local-run.ps1 | `node panel-check.js --static` | 「手元で 2 分を超えるので」 | 「`local-run.ps1` ＋ `kumo-set.ps1` で切り離して回す」 | 書いていない |
| koushu-handan-dev 203 | local-run.ps1 | panel.md 19 と同じ字 | 「2 分を超えるので」 | panel.md 19 と同じ字 | 書いていない |

push-mine の名は、札を除く作法の文書には一つも出ません（出たのは札と写しだけ）。表の「1421」は、sahou-keii の 1421 行のことです。

## 3. 写しの字

**`w1909-tomari/ato/git-heavy.sh`（写しの字）**
- 2行：「rebase・merge・abort・pull・switch・checkout）を通す包み」
- 10行：「3 分を超えそうな物（声の取り込み）は、この包みを local-run.ps1 の台本の中から呼ぶ（窓の前面で回さない・作法40）」
- 33行：「取り込み・押しの途中は時間で切らない」
- 35〜36行：「git の間は TERM・INT・HUP を受け流し、git の終わりまで待つ」「一手が道具の時間切れを越えた時は道具が背後へ回し、そのまま済む」
- 44行：`FG="${GH_FG_SEC:-0}"`
- 53行：`while [ ! -f "$DONEF" ] && { [ "$FG" -le 0 ] || [ "$i" -lt "$FG" ]; }; do sleep 1; ...`
  - FG が 0 の時は、終わりの印が出るまで限り無く待ちます。
- 56〜59行：「git は ${FG} 秒で終わらず、裏で続いている（切らない…）」「kumo-set.ps1 … で待ちに載せて手番を閉じる」の後、`exit 6`

**`w1909-tomari/ato/git-heavy-run.js`（写しの字）**
- 1行：「使わなかった案…node の detached で切り離すと…子ごと消え」
- 4行：「前面の timeout（rc=124）に切られて跡（rebase-merge・index.lock）が残るのを防ぐ」

**`w1912-haru/ato/push-mine.ps1`（写しの字）**
- 20〜22行：`$WaitSec = 600`・`$MaxRetry = 5`・`$RetryWaitSec = 30`
- 33・39行：錠を `WaitOne($WaitSec * 1000)` で待ちます。取れなければ「押していない。あとで押し直してください」と出して `exit 2`。
- 70〜74行：fetch は「cannot lock ref」の時だけ「5 秒おいて 3 回まで取り直す」。
- 124行：取り込みは `& $bash $heavy --repo $repoF -- rebase -q --autostash origin/main` で、git-heavy を通します。
- 129〜132行：ぶつかった時は git-heavy 越しに `rebase --abort` をしてから `exit 8`。
- 162行：押しは `& git.exe -C $Repo push` を直に打ちます（git-heavy を通らない）。
- 176〜192行：「先を越された」時は `$RetryWaitSec` 秒の Start-Sleep で待ち、最大 5 回押し直します。5 回とも越されたら `exit 6`。

**local-run.ps1 の写し**：倉に**無い**。

## 4. 食い違い（三つ）

1. **通す git の種類の並びが違う**
   - CLAUDE.md 48：「重い git（rebase・merge・pull・switch）」
   - mawashi 130・sahou-keii 1479：「重い git（rebase・merge・abort・pull・switch）」
   - git-heavy.sh 写し 2行：「rebase・merge・abort・pull・switch・checkout」
   - 違い：CLAUDE.md は abort を落としています。写しは文書に無い checkout を足しています。

2. **前面で待つ上限の数が違う**
   - CLAUDE.md 38：「前面の一手は30秒まで」
   - mawashi 95：「30秒以内の物は前面で…30秒を超える物は雲」
   - sahou-keii 1017・1419：「3分以内の物は前面で（前面の命令は3分を超えさせない）」
   - mawashi 130・sahou-keii 1479：「3 分の上限の外で切り離して」
   - git-heavy.sh 写し 10行：「3 分を超えそうな物」
   - 違い：前面の上限が 30 秒の字と 3 分の字が並んでいます。git-heavy に係る二か所（mawashi 130 と写し 10行）も 3 分のままです。

3. **取り込み・押しの途中で時間を切るかと、前か背後かが違う**
   - CLAUDE.md 38：「前面の一手は30秒まで…待つ側には必ず timeout」
   - mawashi 95：「`run_in_background` で裏に走らせて終わりを待つ形（push…）は使わない」
   - git-heavy.sh 写し：
     - 33行：「取り込み・押しの途中は時間で切らない」
     - 44・53行：GH_FG_SEC 既定 0 の時は、終わりまで限り無く待つ
     - 36行：「道具の時間切れを越えた時は道具が背後へ回し、そのまま済む」
   - push-mine.ps1 写し：
     - 124行：git-heavy を GH_FG_SEC を渡さずに呼びます（上限の無い待ちになる）。
     - 162行：押しは git-heavy を通さず `git.exe push` を直に打ちます。
     - 20行：錠の待ちは 600 秒です。
   - 違い：作法の文書は「前面は 30 秒まで・必ず timeout・裏に回さない」と書いています。写しは「時間で切らず、終わりまで待ち、背後へ回ってもよい」の作りです。押しを通し口に通すかも、文書（push の決めが無い）と写し（取り込みだけ通し、押しは直）で揃っていません。

## 5. 直し案

紙のとおり書いていません。ほかの食い違い（たとえば local-run の上限で mawashi 98 が「5分以内」・panel.md 19 が「2 分を超える」）は、同じ事の違う数とまでは言えないので三つに入れていません。札 33 枚の中身は 4 で要らなかったので開いていません。

## 残り
残り0件

MARK: OWARI
