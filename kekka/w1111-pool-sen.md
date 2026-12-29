# kekka w1111-pool-sen.md

2026-12-29 14:09 / machine: second

済み

# 枠 1111 kekka：回し手が働き手を立てる線を、働き手に渡す残りと揃える

一行を直した回し手の写しが Parser の読み（errors 0）を通りました。作り値の試しも一回回し、回の尻に no-time は出ませんでした。入っている回し手は入れ替えていません。目録と合わなくなるので、入れるのは一代目の窓が目録を直してからです。

## 差（一行と注）
直した写しは `C:\Users\kokoa\.claude\nidaime-jobs\w1111-pool-sen\fix\nidaime-shigoto.ps1` です。

```diff
@@ 1140 @@
-    $canStart = (-not $stop) -and (-not $squeeze) -and ($left -ge ($MinLeftSec * 1000 + 30000))
+    # w1111: a worker gets -RunMaxSec (left - 60 s) below, so the line is MinLeftSec + 60 s + 30 s; at + 30 s alone a worker started just above it falls under MinLeftSec and ends no-time (keep both 60000 the same)
+    $canStart = (-not $stop) -and (-not $squeeze) -and ($left -ge ($MinLeftSec * 1000 + 60000 + 30000))
```

- `'-RunMaxSec', [Math]::Max(1, [int](($left - 60000) / 1000))` の行は変えていません（直した写しでは 1171 行目）。
- 元のファイルは BOM 無しの ASCII だったので、注も ASCII の英語にしました。日本語を入れると PowerShell 5.1 で字が壊れるためです。

## SHA256
| 物 | SHA256 |
|---|---|
| 入っている回し手 `~/.claude/nidaime-shigoto.ps1`（w1168-jou、触っていない） | `e0df9272ab7e4d1dc6fc46a979b464932e76506a860029a556854ac120566bc5` |
| 写し `fix\nidaime-shigoto.ps1.bak-w1111`（直す前、上と同じ） | `e0df9272ab7e4d1dc6fc46a979b464932e76506a860029a556854ac120566bc5` |
| **直した写し** `fix\nidaime-shigoto.ps1`（120277 バイト） | **`cd8e4cc538ec19b13d42879c8985230e512447feb007069cef0ddff5afa846e5`** |

入っている物は `jou-ireru-kekka.txt` の目録の値（E0DF9272AB7E4D1D…）と合っています。

## 順と結果
1. **始める前の数：**
   - 回し手の写しは、取った時点で入っている物との差が 0 でした。写しは `.bak-w1111` で取ってあります。
   - koushu-handan の写しは、追われているファイルの変わりが 0 です。ただし自分の物でない未追跡のファイルが一つあります（`.claude/settings.local.json.vaio`）。触らずに残しました。
2. **構文の読み：** `[System.Management.Automation.Language.Parser]::ParseFile` で errors 0 でした。
3. **作り値の通しの試し（一回、16 秒で終わり、3 分の内）：**
   - 仮の物だけで回しました：
     - Root と枝（30 枚）は `%TEMP%\w1111-proof-fix-141237`
     - claude はすぐ答えて `MARK: OWARI` を返す仮の物
     - 空きは 8000 MB と書いたファイル
     - process 一覧は空（実の process は止めません）
     - gh・kakari は仮の物、mutex も試し用の別名
   - 引数は `-RunMaxSec 100 -MinLeftSec 1`、同時 2 です。実の ~/.claude・gh・kakari・枝には触れていません。
   - 結果：
     - 立った働き手 3 人が 3 人とも `sumi`、kekka は 3 枚、`no time` の行は 0 でした。
     - 回し手は残りが線（1 + 60 + 30 = 91 s）を割った所で新しい働き手を立てるのを止め、最後の働き手が終わった所で `pool: done, 3 worker(s), 3 good, 0 bad` で閉じました。
   - 試しの道具は `nidaime-jobs\w1111-pool-sen\shiken\` にあります（`run-proof.ps1` `fake-claude.ps1` `fake-empty.ps1`）。
   - 直す前の物での比べ（no-time が出る方）は回していません。前面の一手は 50 秒までなので、古い線では回し手が 60 秒より長く回り、収まらないためです。
   - 最初は仮の claude に待ち（Start-Sleep）を入れて 150 秒回す形にしましたが、鉤（block-wait.js）に弾かれたので、待ち無しの短い形に組み直しました。
4. **入れ替え：** していません。直した物の場所と、新しい SHA256 `cd8e4cc5…a846e5` は上の通りです。

## 書いた所・commit・押し
- 書いたのは、この紙のために作った置き場 `C:\Users\kokoa\.claude\nidaime-jobs\w1111-pool-sen\fix`（`git init` しただけで、commit は無し）と、`shiken\`、それに `%TEMP%` の試しのフォルダだけです。
- koushu-handan の写しには何も書いていません。紙が頼んでいるのは写しの直しを返す事で、押す直しではありません。
- そのため、門のうち働いたのは次の二つだけです：
  - 門 (1)：`core.hooksPath` は `.githooks` で通り。
  - Parser の読み：errors 0。
- 門 (2) の node --check・split-build・serifu-extract は、該当の物が無いので回していません（.js も parts も台詞も触っていない）。
- commit が無いので、門 (3) の pre-commit と門 (4) の push-mine.ps1 も回していません。押していないので、版も commit の hash もありません。
- `settings.json`・hooks・予定表・stable の札には触っていません。

MARK: OWARI
