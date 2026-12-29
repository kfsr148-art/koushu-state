# kekka w1175-kara-kotae.md

2026-12-29 15:38 / machine: second

済み

# 枠 1175 の答え：Close-Waku に空の答えが来た時（読むだけ）

**まとめ：本当に落ちます（PowerShell 5.1 で試して確かめました）。ただし、紙の読みとは一点違います。** 落ちるのは 247 行の `$last.Trim()` です。そのあと `$cmd` が空のまま kakari が呼ばれることはありません。kakari は一度も呼ばれず、列の印は取ったまま残ります。

## 1. 落ちるかどうか（行を追って）

- **154 行**：`$ErrorActionPreference = 'Continue'` です。Set-StrictMode はありません。
- **1686〜1689 行**：落ちた道（exit が 0 でない／答えが空／時間切れ）では `$script:outcome = 'ochita'` になります。
- **1696 行**：kekka が置けた時に `Close-Waku $pick $(if ($script:outcome -eq 'sumi') { $ans } else { '' })` を呼びます。落ちた道では答えが `''` で渡ります。
- **243 行**：引数は `[string]$answer` で、`''` のまま入ります。
- **246 行**：`'' -split ...` は `@('')` です。Where-Object で全部外れ、`Select-Object -Last 1` は何も出しません。それを `[string](...)` に通すと、**''（空の字）ではなく $null になります**。
  - 試した結果：`[string]$null` は ''（$null ではない）。`[string](@() | Select-Object -Last 1)` は $null。
- **247 行**：`$last.Trim()` で `You cannot call a method on a null-valued expression.` が出ます（RuntimeException / InvokeMethodOnNull）。
- **紙の読みと違う点**：1696 行は **1270 行の `try {` の中**にあり、1697 行は catch のない `finally` です。try の中では、この誤りは関数の外まで飛びます。
  - 試した結果：同じ形の try/finally の中で Close-Waku の形を呼ぶと、247 行で抜けました。あとの行も Invoke-Kakari も通らず、finally だけが走り、スクリプトは exit 0 で続きました。
  - そのため **248 行の Invoke-Kakari も、249 行の Log も走りません**。誤りの字は worker の標準エラーに出るだけで、Log には残りません。
  - 「`$cmd` が空のまま kakari が呼ばれる」のは try の外で呼んだ時だけです（試すと `$cmd` は $null でした）。仮にその形で呼ばれても kakari.js の振り分けは最後の `else`（`使い方は頭の注釈`、exit 2）に落ちるので、どちらにしても kaesu にはなりません。
- 答えが空白と改行だけの時も同じく $null になり、落ちます（試しました）。
- **ほかの呼び手**：
  - 1490 行（out.txt から拾う道）は、1485 行の `$o6.Trim()` が真の時だけ呼ぶので落ちません。
  - 1696 行の sumi の道も、1686 行で `$ans.Trim()` が真なので落ちません。
  - 落ちるのは **1696 行の ochita の道だけ**です。
- **同じ形の穴**：Test-JouA の 261〜262 行も同じ書き方です。今は呼び手（1485 行と 1691 行の前）が空の答えを渡さないので、表には出ません。

## 2. 落ちた時の列の印

- `kaesu` を呼ぶのは 247 行の一か所だけです（grep で確かめました）。そこへ届かないので、**印は二代目が取ったまま残ります**。finally の `Remove-MyMark`（1704 行）は手元の印札で、列（narabi）の印ではありません。
- kakari.js の `kaesu`（332〜337 行）は、自分の取りかけでなければ `dame` を返し、呼ばれれば `taken = null` で列に戻します。今回はそもそも呼ばれません。
- 残った印が外れる道は、w1173 の規則 3（二代目の生きている印が 30 分より古い時に一代目が外す）だけです。二代目が動いている間は ima・toru-na・nobasu（1118 行）がその印を新しくし続けるので、**実際には外れずに残り続けます**。
- その間、一代目の toru-na は `hoka` になってその枠を取れません。kekka はもう置かれている（Add-KeptKekka）ので、二代目もその紙を取り直しません。**枠が誰も持たないまま止まります。**

## 3. 直しの案（どこも書き替えていません）

| 案 | 変える行 | 効き目 | 弱み |
|---|---|---|---|
| **A：関数の中で $null を '' にする** | 246 行の後に `if ($null -eq $last) { $last = '' }`（または 247 行を `"$last".Trim()`）。同じ形の 261〜262 行も同じく | 空なら '' になり、MARK: OWARI ではないので **kaesu に回ります**。呼び手がどう渡しても落ちません | 一行の直しを 2 か所 |
| B：呼び手が空の代わりに `'MARK: TOCHUU'` を渡す | 1696 行の `else { '' }` を `else { 'MARK: TOCHUU' }` | MARK: TOCHUU と同じ扱いで kaesu | 直すのは 1696 行だけで、Close-Waku 自体の弱さは残ります。今後空を渡す呼び手が増えればまた落ちます |
| C：Close-Waku の中身を try/catch で包み、catch でも kaesu する | 245〜249 行 | どんな誤りでも印は返ります | 大きく、ほかの誤りまで黙らせます |

**推しは A です**：穴は Close-Waku（と同じ形の Test-JouA）の中にあるので、そこで一度直せばどの呼び手から空が来ても kaesu に回るからです。

## 変えた物・コミット・門

- 紙が「読むだけ」なので、どこも書き替えていません。コミット・版・push もありません。
- 門のうち走らせたのは (1) だけです。`git -C koushu-handan config core.hooksPath` は `.githooks` で、合っています。(2)〜(4) は変えた物がないので走らせていません。
- ついでに見えた事：その clone に未追跡の物（`.claude/settings.local.json.vaio`）が一つあります。触っていません。
- 試しに使った一時ファイル（%TEMP% の w1175t.ps1）は消しました。

MARK: OWARI
