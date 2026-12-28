# kekka 1761-genba-wo-miru.md

2026-12-28 23:11 / machine: second

済み

# 紙 1761 の返り（枠 1166・読むだけ）

この紙は読むだけなので、何も変えていません。commit・push・fetch もしておらず、`tei-soroe.ps1` も走らせていません。だから commit の番号と版はありません。

**真っ先に伝えること：** `koushu-handan` の `core.hooksPath` が空です（`git config core.hooksPath` は何も出さず rc=1）。`.git/hooks` にも sample 以外の台本はありません。今のまま commit や push をすると、`pre-commit` も `pre-push` も一度も走りません。決まり (1) では、こうなっていたら止めて言うことになっています。直す紙では、ここで止まります。私は直していません。

---

### 1. `%USERPROFILE%\.claude` の台本

| 名 | 有無 | 大きさ | 最後に書かれた時刻 |
|---|---|---|---|
| local-run.ps1 | 有り | 2743 | 2026-12-24 00:29:59 |
| kumo-set.ps1 | 有り | 22323 | 2026-12-24 00:29:58 |
| mae-timeout.js | **無し**（`.claude\hooks-w1166\mae-timeout.js` に 7861・12-28 22:49 の物が有る） | – | – |
| heavy-local.js | 有り | 10320 | 2026-12-23 11:15:34（hooks-w1166 にも同じ大きさの物が有る） |
| git-heavy.sh | 有り | 3786 | 2026-12-24 00:29:55 |
| role.ps1 | 有り | 795 | 2026-12-23 18:17:44 |

### 2. local-run.ps1 と kumo-set.ps1

- **local-run.ps1 の頭：**「手元の長い仕事（push・測定・pack-site など 5分を超える物）を、切り離して走らせる」。git-bash で切り離して走らせ、終わると `local-done-<名>.txt` に OK か FAIL を書きます。続けて `kumo-set.ps1 -State waiting … -Workflow local:…` を打ち、見張り（kumo-wait.ps1）が終わりの印を見て窓を起こす作りです。
  `param([Parameter(Mandatory=$true)][string]$Name, [Parameter(Mandatory=$true)][string]$Script, [string]$Dir='C:/Users/kokoa/Desktop/mahjong/koushu-handan', [int]$Minutes=0)`
- **kumo-set.ps1 の頭：**「雲の走り待ちの台帳を書く手」。`ack` / `waiting` / `resumed` / `clear` の四つの状態があり、`waiting` には `-Sha` が要ります。
  `param([Parameter(Mandatory=$true)][ValidateSet('ack','waiting','resumed','clear')][string]$State, [string]$Mark='', [string]$Subj='', [string]$Sha='', [string]$Next='', [string]$Workflow='job.yml', [string]$Eta='', [string]$Repo='')`
- **載せた物の終わりを見る常駐は、二代目では動いていません。** 予定表に kumo-wait や inbox-watch の項目は無く、process にも見当たりません。動いているのは ClaudeNidaime（nidaime-shigoto.ps1・Running・最後 23:11）と ClaudeWatchNotify（watch-notify.ps1・最後 23:11）などです。kumo-set.ps1 に載せても、終わりを見て窓を起こす物がありません。

### 3. 今効いている hook

- `~/.claude/settings.json`
  - PreToolUse・Bash|PowerShell の時 → `hooks-w1166/block-wait.js`（時間切れ 10 秒）
  - PreToolUse・Grep の時 → `hooks-w1166/grep-gate.js`
- `koushu-handan/.claude/settings.json`
  - PreToolUse・Edit|Write|MultiEdit の時 → `naoshi-bag-hook.js`
- `settings.local.json` は有りません。
- block-wait.js は、同じ場所にある mae-timeout.js と heavy-local.js を読みます。今回、私の git status と git log に `timeout` の前置きが無いことで実際に一度弾かれ、前置きを付けて通しました。

### 4. koushu-handan の今

- HEAD は `a79072730375`（2026-12-24 00:00）、枝は main で、上流は origin/main です。
- `git count-objects -vH`：count 0 / in-pack 238816 / packs 1 / size-pack 3.90 GiB / prune-packable 0 / garbage 0
- `git status --porcelain` は 463ms で、出たのは 1 行です（`?? .claude/settings.local.json.vaio`。中身は開いていません）。
- `index.lock`・MERGE_HEAD・rebase などの途中の印は残っていません。
- C: の空きは 830G（使用 8%）です。

### 5. ls-remote

- 通りました（rc=0・1.3 秒）。返った頭 12 字は `0cd08e6abfc3` です。
- この commit は手元に無く、手元の origin/main は `a79072730375` のままです。手元は公開より遅れています（fetch はしていません）。

### 6. 公開に出す時に要る物

- `node --version` は v26.15.1 です。
- `gh auth status` は通りました。
- `push-mine.ps1` は有ります（3857・12-28 22:49）。
  - 22 行：二代目の止め。`onaji.txt` の一行目が `on` なので通り越します。
  - 17 行：`-Repo` の既定の道がこの機械に無い道です。`-Repo` を渡せば問題ありません。
  - **29 行：** 錠の WaitOne で、最大 `$WaitSec`（既定 600 秒）待ちます。ここが一番の待つ所で、60 秒を超ええます。
  - 45 行：`secret-gate.js --unpushed` で待ちます。
  - **51 行：** `git push` で待ちます。通信と pre-push の構文検査があり、pack が 3.9GiB なので 60 秒を超えるおそれがあります。

### 7. .githooks

- `pre-commit` と `pre-push` は、どちらも今の HEAD に有ります。
- pre-commit が呼ぶ物：`node`（有り）、`tools/split-build.js`（有り）。
- pre-push が呼ぶ物：`node`（有り）、`tools/split-build.js`（有り）、`$HOME/.claude/secret-gate.js`（有り。替えの道は無い道ですが、使われません）。
- 二代目に無い物は呼んでいません。**ただし、1 番目に書いたとおり hooksPath が空なので、どちらも走りません。**

### 8. 今のままだと止まる所（揃える → 直す → 検査 → 押す）

1. **揃える：** 手元は公開より遅れていて、fetch が要ります。3.9GiB の写しなので、前面の 60 秒（block-wait の 30 秒の決まり）を超ええます。
   - 通る道は local-run.ps1 と kumo-set.ps1 を同じ命令で使う形です。
   - ただし終わりを見る常駐が二代目に無いので、窓は起こされません。終わりの印（`local-done-*.txt`）は、次の手番で読むだけの命令で見に行く形になります。
2. **直す：** Edit や Write の度に naoshi-bag-hook.js が走ります。今回は走らせておらず、何に断られるかは見ていません。
3. **検査（決まり 1）：** `core.hooksPath` が `.githooks` ではありません。決まりでは「止めて言う・自分で変えない」なので、**決まりの中で通る道はありません。** 本人が設定するまで、直す紙はここで止まります。
4. **検査（決まり 2・3）：** `node --check`・`split-build.js check`・`serifu-extract.js --check` は、道具がそろっていて走れます。ただし、遅くなりうる命令には `timeout N` の前置きが要ります。
   - hooksPath が空のまま commit すると、pre-commit が走らずに通ってしまい、決まり (3) を満たせません。
5. **押す：** push-mine.ps1 は 29 行の錠と 51 行の push で、60 秒を超ええます。
   - 前面で道具の時間切れを 60 秒より長くすると、block-wait に弾かれます。60 秒以内なら切れるおそれがあります。
   - 通る道は local-run.ps1 と kumo-set.ps1 で切り離す形です。ただし、決まりにある「push は push-mine.ps1 の一行だけで」と合うかは、本人の判断が要ります。
   - hooksPath が空のままだと、pre-push が走らず、決まり (4) を満たせません。
6. **その他：** 写しに `settings.local.json.vaio` が追跡されずに残っています。`git add -A` のような雑な add で入ると、secret-gate に止められるおそれがあります。

**使った検査：** 読むだけの紙なので、commit の検査も push の検査も使っていません。

MARK: OWARI
