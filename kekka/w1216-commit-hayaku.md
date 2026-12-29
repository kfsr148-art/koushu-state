# kekka w1216-commit-hayaku.md

2026-12-30 01:05 / machine: second

済み

# 枠 1216 の結果：commit を速くする git の設定（公式の頁を読んだだけ）

**答え：** 頁に「git commit に効く」と書いてあるのは `index.skipHash` だけでした。`feature.manyFiles` を入れると skipHash も一緒に入るので、この二つが commit に効きます。残りの三つの設定には、commit に効くとはどこにも書いてありません。

**変えた物：** 何もありません（読むだけの枠です）。設定・台本・clone には手を入れていません。commit も push もしていないので、commit の番号も版もありません。

**関所：** (1) `git config core.hooksPath` は `.githooks` で合っていました。(2)〜(4)（node --check・split-build check・serifu-extract --check・commit・push-mine.ps1）は、変えた物が無いので一つも動かしていません。

**読んだ頁：** git-scm の公式の頁、git-config・git-update-index・git-commit・git の四つです。
- git-update-index は全部読みました。git-commit も全部読みました（終わりの方は字を探すためだけに読んでいます）。
- git-config はとても長く（約 46 万字）、一字ずつ読めたのはおよそ 4 割から 7 割の所だけです。**約 4 万〜10 万字目と、約 32 万字目から終わりまでは要約でしか見ていません。**
- GitHub の生の原稿は取りに行くことを許されず、読めていません。

## 1. 五つの設定と commit への効き

| 設定 | 頁の題 | 頁の字の短い引き | commit に効くか |
|---|---|---|---|
| `feature.manyFiles` | git-config | "Enable config options that optimize for repos with many files in the working directory." | **効く**（入れると下の skipHash・version 4・untrackedCache がまとめて入る。commit に効くのはそのうち skipHash の分） |
| `index.version 4` | git-config／git-update-index | "Version 4 performs a simple pathname compression that reduces index size by 30%-50% on large repositories" | **頁に無い**（索引が小さくなるとだけ書いてあり、commit とは書いていない） |
| `core.untrackedCache` | git-config／git-update-index | "This cache is meant to speed up commands that involve determining untracked files such as git status." | **頁に無い**（書いてあるのは git status。木を作る所に効くとは書いていない） |
| `core.fsmonitor` | git-config／git-update-index | "This feature is intended to speed up git operations for repos that have large working directories." | **頁に無い**（git の命令全体の話で、commit とは名指ししていない） |
| `index.skipHash` | git-config | "This accelerates Git commands that manipulate the index, such as git add, git commit, or git status." | **効く**（頁が git commit を名指ししている） |

- **version 4 について：** 新しく作る索引にだけ効くと読めます。`index.version` の頁の字は "Specify the version with which new index files should be initialized." です。
- **skipHash について：** 頁には、古い Git（2.13.0 より前）はこの索引を読めず、2.40.0 より前の Git は `git fsck` で誤りを出す、という但し書きもあります。
- **「索引から木を作る所」について：** これを速くすると書いた設定は、四つの頁のどこにもありませんでした。

## 2. 別の索引（GIT_INDEX_FILE）を使う時にも効くか

**頁に無い。** 効くとも効かないとも書いてありません。
- git の頁にある GIT_INDEX_FILE の説明は、別の索引の置き場所を指すというだけです："This environment variable specifies an alternate index file."
- git の頁の GIT_INDEX_VERSION の説明には "It won't affect existing index files." とあります。版の設定は、すでにある索引ファイルを書き換えないということです。
- git-update-index と git-commit の頁は、GIT_INDEX_FILE に一度も触れていません。
- git-config の頁では、読めた所には GIT_INDEX_FILE がありませんでした。ただし上に書いた未読の所が残っています。

推測ですが、これらの設定は倉の設定なので、別の索引にも効くはずです。ただ頁にそう書いてあるわけではありません。また別の索引を新しく作り直す台本だと、version 4 は「新しく作る索引」の扱いになります。

## 3. Windows の `core.fscache`

**頁に無い。** git-scm の git-config・git-update-index・git-commit のどれにも出てきませんでした（git-config は読めた所と要約の範囲で無し）。
- この機械の Git for Windows（2.56.1.windows.2）に `git help --config` を打つと、名前の一覧に `core.fscache` が在ります。この版に在る設定だということは確かめられました。
- 何に効くかは、それを書いた公式の頁を読めていないので、ここには書けません。Git for Windows 側の説明の原稿は、取りに行くことを許されませんでした。

MARK: OWARI
