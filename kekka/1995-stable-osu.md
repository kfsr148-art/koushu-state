# kekka 1995-stable-osu.md

2026-12-31 10:24 / machine: second

済み

紙 1995 は終わりました。紙 1990 の commit を main に押し、`stable-tsuki1.yml` を `dry=1` で一回走らせ、出た先が 918b50dce で `stable` が動いていないのを見ました。

**1. cherry-pick**
- 紙 1990 の commit `b1f7c24f3` は main にまだ無かったので、自分の枝 `nidaime/w1995-stable-osu` に cherry-pick しました。ぶつかりは無く、変わったのは5つの書き物です（`.github/workflows/stable-tsuki1.yml` が新しく入り、`CLAUDE.md`・`docs/sahou-keii.md`・skills の koushu-handan-dev と mawashi の SKILL.md）。
- 先に `git sparse-checkout add docs` を打ちましたが、止まりました。出た字：`fatal: Unable to create '.../.git/worktrees/1/info/sparse-checkout.lock': File exists.`（その錠は 06:09 から残っている物）。錠は消していません。cherry-pick はそのまま通ったので、docs を足さずに進めました。
- 元の枝 `nidaime/w1990-stable-tsuki1` は変えていません。

**2. 押し**
- `push-mine.ps1` を `local-run.ps1` の切り離し（名 `w1995-push`）で走らせ、同じ命令の中で `kumo-set.ps1` に待ち（印 `w1995`）を登録しました。
- 終わりの印は `OK`、git push の終わりの番号は 0 です。
- 押した後の commit：**28b4e7be0dbc958a378af21e6e58b43aaf453a6a**（main へ）

**3. 空で一回回す**
- 走り 52878545652 を `--ref main -f dry=1` で起こし、雲の台帳に待ち（印 `w1995-dry`）を載せました。走りは緑で終わりました（`completed success`・頭の commit は 28b4e7be0）。
- 走りが読んだ印：
  - check-pass：`918b50dce`、ver.txt・data-ver・verTag の三箇所とも 1667
  - stable：`c53acc71e`、三箇所とも 1516
- 出た先：`918b50dcec3a…`（v1667）。検査を全部通った走りは 52850428759 で、check.yml のその走りが success なのも別に確かめました。ログの最後は「dry=1：動かさない」でした。
- 走りの後に `stable` を読み直すと `c53acc71e` のままで、動いていません。`check-pass` にも触れていません。

**門**
- core.hooksPath は `.githooks` でした。
- 変えた .js・parts・台詞は無いので、`node --check`・split-build・`serifu-extract --check` は当たる物がありません。
- 紙の「する事」の 1 どおり commit は cherry-pick で作ったので、pre-commit の門はこの commit では走っていません。
- 押しの門は全部走りました：kakari.js oseru が通り（`{"ok":true,...}`）、secret-gate は秘密の字 0個、pre-push の門も走って push は 0 で終わりました。
- 版の番号は上げていません（画面と本体は変えていないため）。

**残り0件**

MARK: OWARI
