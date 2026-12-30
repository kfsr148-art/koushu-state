# kekka 1911-sagyouba-tameshi-3.md

2026-12-30 19:32 / machine: second

済み

これで止めます。二回の試しはまだ裏で走っていて、終わりまで待つのは作法38で窓の中ではできません（見張りにも止められました）。なので今回は**途中**です。

**1. w1907 の裏の試し（六組の数）**
終わりの印 `local-done-w1907-tameshi.txt` は `OK` で、七つの走りが全部済んでいました。二つ目は回していません。

| 組 | 押せた | 止まった | 場所が無く取らなかった | 失った変更 | 止まった訳 |
|---|---|---|---|---|---|
| hitotsu | 1 | 0 | 0 | 0 | — |
| hachi-a | 9 | 1 | 0 | 0 | p4：押す直前の fetch が `cannot lock ref` で落ちた（commit は枝 `nidaime/wp4` に残った） |
| hachi-b | 10 | 0 | 0 | 0 | — |
| kiru1 | 0 | 2 | 0 | 0 | 試しの通りに切った二枚（`index.lock` と書きかけが場所に残った） |
| kiru2 | 8 | 0 | 1 | **1** | q9 は八つとも塞がっていて場所を取らず、q9 の字はどこにも残っていない |
| butsukaru | 2 | 1 | 0 | 0 | c2：取り込みがぶつかり、`rebase --abort` して枝に残した |
| mon | 1 | 2 | 0 | 0 | 門が断った二枚（pre-commit が m4a を断った・pre-push の構文検査が NG） |

合わせると、押せた 31・止まった 6・場所が無く取らなかった 1・失った変更 1（kiru2 の q9）です。

**2. 取り合いの元と直し（`w1911-tameshi/` の写しだけ）**
- **元**：作業場は倉の worktree なので、`refs/remotes/origin/main` は八つの場所で一つです。それを書く fetch が三か所あり、錠が揃っていませんでした。
  - `sagyouba.ps1` の場所を作る所と枝を切る所は、作業場の錠の中だった。
  - push-mine の fetch だけが押しの錠の中だった。
- **直し**：
  - `sagyouba.ps1` に `Invoke-SgbFetchLocked` を足し、二か所の fetch を押しの錠の中に入れました。
  - 枝を切る所は、作業場の錠を取る前に fetch します。押しの錠を待つ間、ほかの紙が場所を取れなくならないためです。
  - 錠を取る順はいつも「作業場の錠 → 押しの錠」なので、互いに待ち合って止まる形はありません。
  - 写しの `push-mine.ps1` には `Invoke-FetchRetry` を足しました。字に `cannot lock ref` が在る時だけ、5 秒おいて 3 回まで取り直します。
  - `tsukuru.sh` は錠の名を両方のファイルで `w1911-tameshi-*` に替えます。本物の錠の名が残っていれば、写しを作らずに止まります。
  - `hito.ps1` は、押しの錠を待った秒と取り直しを紙の json に書きます。`junban.sh` は hachi を二回、打ち切り 900 秒で回します。
- 本物の `~/.claude`・push-mine・settings・hook には触っていません。本体とパネルにも触っていないので、版は変わりません。

**3. 八枚同時の二回（まだ走っている途中）**
- 19:36 に `local-run.ps1 -Name w1911-tameshi` で裏に起こし、`kumo-set.ps1`（印 w1911・見込み 19:56）で待ちを立てました。
- 19:38 の時点の一回目（hachi-1）：八枚とも場所を取り、押しの錠の中で fetch できました（待ったのは 0〜2.6 秒）。押せたのは m1・m2・p1・p3・p5 で、p2・p4・p6・p7・p8 はまだ押しの段の途中です。`cannot lock ref` で落ちた紙はまだありません。
- 二回の数はまだ出ていないので、README の 3 の表は空です。次の回で `w1911-tameshi/kekka.md` を読み、表を書いて押してください。

**commit と門**
- commit `e2c01ff49`「w1911 作業場の試し：六組の数と、fetch を押しの錠の中へ入れる直し」。`w1911-tameshi/` の 10 ファイルと、六組の数の元の `w1907-tameshi/kekka.md` を入れました。
- 門の結果：
  - `core.hooksPath` は `.githooks`。
  - `node --check w1911-tameshi/tameshi/kakeru.js` は通った（ほかに .js は変えていない）。`.ps1` 三本も PowerShell の構文検査で誤り 0 件。
  - 部品（parts）と台詞には触っていないので、split-build と serifu の確かめは要りません。
  - pre-commit は走って通った。
  - push-mine.ps1 で押した：secret-gate 通過、kakari は ok、pre-push の構文検査は NG 0 件、`36afc53a3..e2c01ff49 main -> main`、終わりの番号 0。

**残り 2 件**
1. 裏の hachi-1・hachi-2 の数を読み、README の 3 に表で書いて push-mine で押す。
2. 二回とも止まった 0・失った変更 0 かを見て、OWARI にできるか決める。

MARK: TOCHUU
