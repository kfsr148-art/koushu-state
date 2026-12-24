# kekka 0026-osoi-shirabe.md

- 始めた刻: 2026-12-24 15:28:53 +0900
- 終えた刻: 2026-12-24 15:32:41 +0900
- machine: first（二代目が止まっていた間に一代目で済ませた）
- 手元の置き場と git には何も打っていない。公の文書と git の公の原稿（ソース）を読んだだけ。

## 1. 索引が書き直されない時の決まり

確かめた事
- 文書（git-status「BACKGROUND REFRESH」）:「By default, git status will automatically refresh the index ... and writing out the result」「Writing out the updated index is an optimization that isn't strictly necessary」。元一つ。
- ソース（git 本家 master の read-cache.c、`index_needs_write` / `repo_update_index_if_able`）: 書くのは `cache_changed`（中身が変わった印）か `has_racy_timestamp`（索引の刻と同じか後の刻を持つファイルがある）の時だけ。元一つ。
- ソース（builtin/update-index.c の末尾）: `update-index` も `cache_changed || force_write` の時だけ書く。racy がある時は自分で印を立てる。元一つ。
- ソース（read-cache.c の `refresh_index`、preload-index.c）: 記録した stat とファイルの stat が合えば項目は差し替えない。つまり書く理由ができない。元一つ。
- ソース（builtin/commit.c の `cmd_status`）:「Lock only after collecting (the slow part)」。status は集め終えた後に書く。途中で止めれば何も残らない。`--no-optional-locks` なら書かない（git-status「BACKGROUND REFRESH」と合わせて元二つ）。
- 無条件に書かせる旗は `git update-index --force-write-index`（ソースの options 表「write out the index even if is not flagged as changed」）。元一つ。

見込み
- 一代目の「17.6 分・変わった 0 件・index の刻は前のまま」は、壊れではなく決まり通りと読める。全ファイルの stat が記録と合い、書く理由が無かった。
- もし stat がずれていて中身だけ同じだったなら、項目が差し替わって索引は書かれるはず。書かれていないので、17.6 分は中身の読み直しでなく stat そのものの待ちと読める（35,700 ファイルで割ると 1 件あたり約 30 ミリ秒。割り算は自分で足した物）。
- したがって refresh をもう一度掛けても次が速くなる理由は無い。`git status -uno` も同じ stat を毎回する。

## 2. 設定

| 設定 | 省く物 | 効く版 | 戻し方 | 副作用・注意 |
|---|---|---|---|---|
| `core.fsmonitor=true` | 変わっていないと分かるファイルの lstat、ディレクトリの走査 | 組み込みは 2.37.0 から、Windows と macOS | `git config --unset core.fsmonitor` の後 `git fsmonitor--daemon stop` | 常駐が一つ増える。初回の status は同じか少し遅い。事象を取りこぼすと全走査 |
| `core.untrackedCache=true` | 刻が変わらないディレクトリの未追跡探し | 版は未確認（2.17 より前に不具合の記載） | `git config --unset core.untrackedCache`（索引から抜くなら `false`） | `-uno` では未追跡を探さないので効く所が無い（見込み）。ディレクトリの mtime が正しい事が前提。索引が大きくなる |
| `feature.manyFiles=true` | index.version=4、index.skipHash=true、untrackedCache=true をまとめて入れる。索引の読み書きが軽くなる | 版は未確認（skipHash は古い git が読めない: 2.13.0 未満は拒む・2.40.0 未満は fsck が壊れと言う） | `git config --unset feature.manyFiles`。版 4 の索引を戻すなら `git update-index --index-version 2` | stat の回数は減らない（見込み） |
| `core.preloadIndex`（既定 true） | 省かない。lstat を並列にする。待ちの長い置き場向け | 既定で有効 | `git config --unset core.preloadIndex` | 並列は最大 20 本・1 本あたり 500 件以上（preload-index.c）。新しく足す直しではなく、切れていないかを見る物 |
| `index.threads`（既定 true） | 索引の読み込みを並列に | 版は未確認 | `git config --unset index.threads` | stat には効かない |
| `core.fscache=true`（Git for Windows だけ） | 一件ずつの lstat でなく、ディレクトリ丸ごとをまとめ読みして持つ | 版は未確認。入れる時の画面で選べる | `git config --unset core.fscache`（切るなら `false`） | 2021 年の git の公の ML に、fsmonitor と一緒だと遅くなる・`-uall` で遅くなる元かもという報告がある |
| `core.ignoreStat=true` | 追跡ファイルの lstat をしない（assume-unchanged を立てる） | 古くから | `git config --unset core.ignoreStat`。立った印は `git update-index --no-assume-unchanged` で別に外す | 手で直した変更を git が気付かない。取り込み漏れの危険が大きい |
| `core.checkStat=minimal` / `core.trustctime=false` | 省かない。比べる欄を減らす | - | `git config --unset ...` | 刻や番号の食い違いで毎回中身を読み直す時だけ効く。今回の様子には合わない（見込み） |

元
- fsmonitor: git-config「core.fsmonitor」、git-fsmonitor--daemon「Remarks」、GitHub の公式ブログ「Improve Git monorepo performance with a file system monitor」
- untrackedCache: git-update-index「UNTRACKED CACHE」、git-status「UNTRACKED FILES AND PERFORMANCE」
- manyFiles / index.threads / preloadIndex / checkStat / trustctime / ignoreStat: git-config の各節（元一つ。ignoreStat は Git for Windows「How to diagnose when Git for Windows is slow」と合わせて元二つ）
- fscache: Git for Windows の Documentation/config/core（「bulk-read and cache lstat data of entire directories」）と同「How to diagnose ...」
- fsmonitor と fscache の相性: git の公の ML（2021 年の題「core.useBuiltinFSMonitor without core.untrackedcache - performance hazard?」）。検索の要約で読んだだけで原文は開いていない。元一つ

## 3. Windows で stat が遅くなる元（ウイルス対策を除く）

| 元 | 見分け方（一行） | 元の確かさ |
|---|---|---|
| 回るディスク・応答の遅いディスク | リソース モニターのディスクの応答時間を見る。15〜25 ミリ秒より長いのが続けば調べる値 | Microsoft の保存ブログと Q&A。値は元ごとに違う |
| 冷えた状態（ディスクキャッシュに無い） | 同じ命令を続けて二度測り、二度目だけ速ければこれ | git の公の ML の報告。元一つ |
| 空きメモリ不足（キャッシュが追い出される） | タスク マネージャーで空きと、ページングでディスクが埋まっていないかを見る | stat との結び付きは見込み。公の文書は見つけていない |
| 索引付け（Windows Search） | タスク マネージャーで SearchIndexer のディスク使用を見る。設定の索引の状態も見る | Microsoft Learn「Troubleshoot Windows Search performance」（高負荷の元になる、まで）。stat を遅くするとは書かれていない。元一つ |
| 同期の置き場（OneDrive の雲だけのファイル） | 作業の木の道が OneDrive の下かを見る | Cygwin の ML の報告（stat で取り寄せが起きる）。元一つ |
| ディスクやファイルの仕組みの傷み | イベント ビューアーのディスク・Ntfs の警告を見る | Microsoft Q&A の一般の助言。stat との結び付きは見込み |

## 4. 一代目の様子に合う直し（合う順に三つ）

1. 先に機械の側を見る（ディスクの応答時間・空きメモリ・SearchIndexer・置き場が同期の下か）。ls -t まで 2 分超なら git の設定だけでは足りない見込み。
   - 確かめた事: git の status は追跡ファイルを lstat する（git-update-index「assume unchanged」の節と read-cache.c、元二つ）。
   - 見込み: 元は stat の待ち。ディスクかメモリか索引付けかは今の材料では分けられない。
2. `core.fsmonitor=true` を入れ、初回の `git status -uno` を一度だけ最後まで走らせる。2 回目からは変わっていないファイルの lstat を省ける。
   - 確かめた事: 組み込みは Windows で使え、lstat の全件を避ける（git-update-index「FILE SYSTEM MONITOR」と GitHub の公式ブログ、元二つ）。
   - 見込み: 初回は 17 分前後かかり得る。印は索引に書かれて初めて次に効くので、途中で止めない。`index.lock` が残っていれば書けないので、先にあるかを見る。再起動の後は常駐が合わせ直すので一度遅くなり得る。
3. `core.fscache` が true かを読み、外れていれば true にする（Git for Windows の lstat のまとめ読み）。
   - 確かめた事: ディレクトリ丸ごとの lstat をまとめて読む仕組み（Git for Windows の core の文書と診断の手引き、元二つ）。
   - 見込み: もう true なら得は無い。2 と一緒で遅くなる報告が一つある（元一つ）ので、片方ずつ測る。

三つに入れなかった物: untrackedCache（`-uno` には効かない見込み）、manyFiles（stat を減らさない）、ignoreStat（変更を見落とす）。

## 読めていない所
- git-config の頁は HTML を素の字にして該当の節だけ読んだ。
- fsmonitor--daemon の頁の道具の要約は Windows の記載が無いと返した。Windows 対応は git-config の節で確かめた。
- git-for-windows の課題の欄で、今回と同じ症状の起票は見つけていない（検索二回まで）。
- ソースは本家の master。2.55 の版そのものとの差は確かめていない。
