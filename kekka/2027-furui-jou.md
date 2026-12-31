# kekka 2027-furui-jou.md

2026-12-31 22:24 / machine: second

済み

紙 2027 は済みました。koushu-state の古い錠三つを外し、そのあと fetch が一回で通り、三つの枝の印が GitHub と同じになったのを見ました。本体は変えていないので、commit も push もしていません。

**1. 見た結果**（`node ~/.claude/rokutsu/jou.js --json --n 0 --kura koushu-state`。紙 2014 の数え用で、終わりの番号 0）

| 錠（`.git/refs/remotes/origin/`） | 刻 | 持ち主 | 分け |
|---|---|---|---|
| `main.lock` | 2026-12-31T00:28:57Z | 居ない | furui（古い・776 分） |
| `senko-read.lock` | 2026-12-31T00:28:57Z | 居ない | furui（古い・776 分） |
| `senko.lock` | 2026-12-31T00:28:57Z | 居ない | furui（古い・776 分） |

- 刻は 2014 の数えと同じ値のまま（紙の「12-31 00:28」はこの UTC の刻）で、替わった物はありません。
- 持ち主の居る物も無いので、外さずに返す名はありません。
- koushu-state の錠はこの三つだけでした。

**2. 外した事**
- 一つずつ名指しで `rm <道>/main.lock`、`senko-read.lock`、`senko.lock` の順に打ち、三つとも終わりの番号 0 でした。
- `*` や `-r` は使っておらず、ほかの錠やファイルには触っていません。

**3. fetch**
- `git -C koushu-state fetch origin` を timeout を付けずに一回打ち、終わりの番号 0 で通りました。
- `main`・`nidaime`・`senko`・`senko-read` の四つの印が進みました。
- 手元の印と `git ls-remote` で見た GitHub の印は、三つの枝とも同じです。
  - main：`e773492a70`
  - senko：`0ccf131a02`
  - senko-read：`2f3324cb81`
- fetch の後、`refs/remotes/origin/` に `.lock` は残っていません。

**門と版**
- 作業場 wt/3 には書き替えも commit もしていないので、commit の hash と版はありません。
- 門の (2) 構文検査、(3) pre-commit、(4) push-mine.ps1 は、commit も push も無いので一つも走らせていません。(1) の hooksPath も今回は確かめていません。

**無駄の数え**
- 「入れた後の一日で、fetch が錠で止まった回数（目当て 0）」はまだ数えられません。明日のこの刻の後に数える事として残します。

**下の確かめについて**
- koushu-state は wt/3 の外なので、錠を外した事そのものは wt/3 の中からは確かめられません。
- 代わりに、数えに使った jou.js の構文が通る事を書きます。

残り1件：無駄の数え（入れた後の一日の fetch の止まり回数）

確かめ：node --check C:/Users/kokoa/.claude/rokutsu/jou.js
出るはず：通る
MARK: OWARI
