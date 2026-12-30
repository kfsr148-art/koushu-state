# kekka 1927-daicho-kagi.md

2026-12-30 21:44 / machine: second

済み

# 紙 1927 の返り：鍵が取れない件は今も起きています。訳は台本の側にあり、直した写しを置いて押しました

**一言で：** サインインは切れていません。`kumo-run.ps1` から `kumo-set.ps1` を呼ぶ道でだけ、鍵が取れているのに空として扱われ、台帳に書けずにいました。直した写しは `w1927-daicho/` に置いてあり、本物の `~/.claude` に入れるのは下の一行です。

## 1. 今も起きるか（起きています）
- `kumo-wait.log` で 12-30 14:54 より後の「token が取れない」は **5件**です。刻は 21:45:03・21:45:13・21:45:22・21:45:32・21:45:43。
- この5件は紙 1924 の走り **52752687236**（印 `w1924-1`・voice-m4a.yml）のものです。紙 1924 の返りにも「前面の 50 秒で切れた」とあります。ログに `waiting w1924-1` の行が無く、**台帳には載っていません**。
- `gh auth status` は、ログインあり（keyring）・期限が来ると gh が自分で取り直す鍵（取り直し用の鍵の期限は 2027-06-30）・scopes は repo と workflow を含む、でした。鍵の字は出していません。
- 鍵は、紙と同じ起き方（PowerShell 窓と Bash の器）から `gh auth token` で取ると、どちらも**取れました**。

## 2・3. 訳を一つに絞った：起こす側の環境の違い（台本の側）
- `kumo-run.ps1` の 22 行目で `$ErrorActionPreference = 'Stop'` が立ち、そのまま `kumo-set.ps1` を同じ器から `&` で呼んでいます。
- `kumo-set.ps1` の `Get-MailToken`（18 行目）は `& gh auth token 2>$null` で鍵を取ります。このとき gh は、鍵と一緒に stderr へ「This token will expire…」の一行を出します。
- PowerShell 5.1 は、`2>$null` で捨てた stderr でも Stop の時は止めの誤りにします。そのため catch に落ちて空が返り、「token が取れない」になっていました。
- 裏付けは二つです。
  - 12-30 に「runid が拾えない」となった4件は、全部 `workflow=voice-m4a.yml`、つまり `kumo-run.ps1` から起こした物です。
  - `kumo-set.ps1` を直に呼んだ分（03:05・05:18・06:03 など）は載っています。
- 外した訳：サインインの切れ（取れている）、時間切れが短い（一回の起こしの中で 7 回試して 7 回とも落ちている）、人が多くて返事が遅い（同じ刻に直に呼んだ分は通っている）。
- 直し方は二つ比べました。
  - (a) `Get-MailToken` の中だけ Continue にする。
  - (b) `kumo-run.ps1` の側で Stop を戻す。
  - 選んだのは **(a)** です。一行で済み、ほかに Stop のまま呼ぶ所があってもそこで効くからです。

## 4. 直した写し・試し・差分
- 置いた物：`w1927-daicho/kumo-set.ps1`（直した写し・BOM はそのまま・構文の誤り 0）、`w1927-daicho/tameshi.ps1`（試し・鍵の字は出さず got / none だけ出す）、`w1927-daicho/README.md`。
- 差分は18行目の一行です。`Get-MailToken()` の中で `GH_TOKEN` を見た後に、`$ErrorActionPreference = 'Continue';` を足しました（前に訳の注を一行）。
- 試しの結果：

| 起こし方 | 前（本物） | 後（写し） |
|---|---|---|
| Stop（`kumo-run.ps1` と同じ） | none（落ちる） | got（取れる） |
| Continue | got | got |

- 確かめたのは鍵を取る関数の所までです。台帳への書き込みまで通しては見ていません。紙が本物の `~/.claude` に触ることと、新しい雲の走りを起こすことを禁じているからです。
- **入れる貼る一行**（PowerShell 窓へ。前に写しを取ります）：
  `Copy-Item C:\Users\kokoa\.claude\kumo-set.ps1 C:\Users\kokoa\.claude\kumo-set.ps1.bak-w1927; Copy-Item C:\Users\kokoa\Desktop\mahjong\wt\5\w1927-daicho\kumo-set.ps1 C:\Users\kokoa\.claude\kumo-set.ps1`
- 入れるまでは、`kumo-run.ps1` から起こした走りは台帳に載らないままです。

## commit・版・門
- 押した commit：**26a424d5bcf6c03d115c4af2be842543ba3fb035**（push-mine.ps1 が出した物・main へ）。
- 版：上げていません。本体と画面は変えていません。
- 門（どれも飛ばしていません）：
  1. `core.hooksPath` は `.githooks`。
  2. `.js` と `parts/` には触っておらず、台詞にも触っていないので、`node --check`・`split-build`・`serifu-extract --check` は当てる物がありません。代わりに ps1 二本を PowerShell の構文検査にかけ、誤りは 0 でした。
  3. pre-commit は通りました（部品を繋いだ物と一枚が一字も違わない、が二つ）。
  4. push-mine.ps1 は通りました（kakari oseru ok、secret-gate 0個、pre-push の構文検査 NG 0件、終了コード 0）。
- 見張りに三度止められました。
  - 一度目：読むだけの grep が「待つための命令」として弾かれました。同じ命令は打ち直さず、その先は Read と Grep の道具で一つのファイルずつ読みました。
  - 二度目と三度目：`timeout` の前置きが無いとして弾かれ、見張りが示すとおり前置きを付けて打ち直しました。
- 鍵の字は、どこにも出していませんし、書いていません。

MARK: OWARI
