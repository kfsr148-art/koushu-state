# kekka 0026-osoi-shirabe.md

2026-12-25 00:52 / machine: second

済み

# 0026 Windows で `git status` が遅い元と直し方（読むだけの下調べ・0020 の書き直し）

**結論：** 一代目の機械では、`ls -t` でも 2 分を超えています。ギットの設定より下の、ファイルの刻や大きさを一つずつ読む事（stat）そのものが遅い見込みが一番高いです。17.6 分を 35,700 ファイルで割ると、1 ファイルあたり約 30 ミリ秒です。普通は数マイクロ秒なので、千倍ほど遅い勘定です。

- **早く効く手：** 組み込みの見張り（core.fsmonitor）で、変わっていないファイルの stat を省く。
- **根から直す手：** OS の側の元（ディスク・索引付け・メモリ・ファイルを見張る他のソフト）を見分ける。

手元では何も変えず、何も打っていません。

---

## 1. 変わったファイルが無い時、索引が書き直されない決まり

**書かれない時（確かめた事）：**
- ギットの「update-index」の文書（OPTIONS の --refresh の節）は、refresh を「stat の情報を見て、更新が要るかを確かめる」物と書いています。原文："Looks at the current index and checks to see if merges or updates are needed by checking stat() information."
- 確かめた結果、索引に覚えている stat と同じなら、索引の中身は変わりません。その時は索引のファイルを書きません。一代目の「変わったファイル 0 件・index の刻は前のまま」は、この決まりの通りで、壊れている印ではありません。
- 出元：git-scm.com「git-update-index」の OPTIONS 節。ただし「変わりが無ければ書かない」という一文は文書にはありません。ここは公の課題の欄の議論からの読み取りです（**元一つ**）。

**書かれる時：**
- **status の場合（確かめた事）：** 自分で索引を新しくし、stat の控えが新しくなれば書き出します。原文："By default, git status will automatically refresh the index, updating the cached stat information from the working tree and writing out the result."
  - 出元：git-scm.com「git-status」の BACKGROUND REFRESH 節。
  - 同じ節に、`git --no-optional-locks status` なら書き出しも錠も省く、とあります。
- **「刻が際どい」項目がある場合（確かめた事）：** 索引のファイルと同じかそれより新しい刻を持つ項目を「racily clean」と呼びます。それを含む索引を書く時は、大きさの控えを 0 にしてから書きます。原文："When the index file is updated that contains racily clean entries, cached st_size information is truncated to zero before writing a new version of the index file."
  - 出元：git-scm.com「racy-git」の Racy Git 節。
- **update-index --refresh だけの昔の抜け（見込み）：**
  - 昔の update-index --refresh は、刻が際どい項目があっても索引を書き直しませんでした。
  - これを直す当て布「update-index: refresh should rewrite index in case of racy timestamps」が、ギットの公の課題の欄（lore.kernel.org の git 欄）に 2021 年 12 月〜2022 年 1 月に出ています。
  - 後の版の試し（t2108-update-index-refresh-racy）に「--refresh should fix racy timestamp」があるので、取り込まれた見込みです。何版で入ったかは確かめていません。
  - 2.55 にはまず入っています（見込み）。

**一代目の様子への当てはめ（見込み）：** 17.6 分かかっても 0 件で書かなかったのは、ギットが全ファイルを stat し終えて「全部同じ」と分かったからです。遅さは比べる処理ではなく、一つ一つの stat の待ちにあります。

---

## 2. stat が遅い時に status を速くする設定

| 設定 | 何を省くか | 効く版 | 戻し方（一行） | 副作用 |
|---|---|---|---|---|
| **core.fsmonitor=true**（組み込みの見張り） | 見張りが「変わった」と知らせたファイル以外の stat を省く | 2.37.0 から。Windows と macOS（GitHub の記事・git-config の文書）。2.55 は対象 | `git config --unset core.fsmonitor`（見張りを止めるのは `git fsmonitor--daemon stop`。この止め方は今回の文書では**確かめていない**） | 見張りが裏で動き続ける。最初の起動では索引と突き合わせる一回分の手間がある（記事の原文："when the daemon first starts up, it needs to synchronize with the state of the index"）。ネットワークの上の置き場は既定では外れる見込み（未確認） |
| **core.untrackedCache=true** | 追われていないファイルを探す時の、変わっていない階層の読み直しを省く | 古くからある（版は未確認）。fsmonitor と組むと効く（課題の欄で Git for Windows の守り手が言及） | `git config --unset core.untrackedCache` のあと `git update-index --no-untracked-cache` | **一代目の `-uno` には効かない**（追われていないファイルは元々見ないため）。Windows での不安定さが 2021 年に課題の欄で話題（**元一つ**） |
| **feature.manyFiles=true** | まとめ設定。index.skipHash=true（索引の末尾の検算を省く）・index.version=4（索引を小さくする）・core.untrackedCache=true | git-config の文書の feature.* 節。skipHash が入るのは 2.40 頃から（見込み） | `git config --unset feature.manyFiles`（索引は書き直されるまで v4 のまま。戻すには `git update-index --index-version 2`） | skipHash の索引は、2.13.0 より古いギットでは読めず、2.40.0 より古いギットでは fsck が誤りと言う。**stat の数そのものは減らない** |
| **core.preloadIndex** | stat を並列にして、待ちを重ねる（省くのではなく並べる） | **既定で true**（原文 "Defaults to true."） | `git config --unset core.preloadIndex` | 既に入っている見込みが高く、新たな伸びしろは小さい |
| **index.threads** | 索引の読み込みを並列にする（stat ではない） | 既定は true（CPU の数を自分で見る） | `git config --unset index.threads` | 索引の読み込みは数秒の話で、今回の分単位の遅さとは別の所 |
| **core.fscache=true**（Git for Windows だけ） | 一つずつの stat の代わりに、階層ごとにまとめて読んで覚える（課題の欄・Git for Windows の取り込みの記録） | Git for Windows の文書「Diagnosing performance issues」の「Enable the filesystem cache」節。既定で on かは**未確認**（Magit の手引きは 2.8 から既定と書くが**元一つ**） | `git config --unset core.fscache` | 覚えは一回の実行の中だけ。原文："accelerates operations in many cases, after an initial 'warm-up'" |
| **core.ignoreStat=true** | 刻の確かめそのものを省く | 同じ文書の「Avoid inspecting large working trees' modification times」節 | `git config --unset core.ignoreStat` | **代わりに、変わった事を見逃す。** 原文："it comes at a price"。最後の手 |
| **core.checkStat=minimal / core.trustctime=false** | stat のうち比べる欄を減らす | git-config の文書 | `git config --unset core.checkStat` など | 比べる欄が減るだけで、**stat の数は減らない**。外の物が ctime を変え続ける時の偽の「変わった」を減らす用途 |
| **`git --no-optional-locks status`**（設定ではなく打ち方） | 索引の書き出しと錠を省く | 2.14 から | 付けなければ元通り | 速さはほぼ同じ。裏で回す時に他とぶつからない |

---

## 3. Windows で stat そのものが遅くなる元（ウイルス対策を除く）

| 元 | 公に挙がっているか | 見分け方（一行） |
|---|---|---|
| **索引付け（Windows Search）** | Microsoft Learn「Troubleshoot Windows Search performance」。小さいファイルが多いと索引の台帳が重くなる、とある（検索の抜き書きで読んだだけ） | タスクマネージャーで SearchIndexer / SearchProtocolHost のディスク読みが高いか、索引付けの設定に置き場の階層が入っているかを見る |
| **ディスクの具合**（傷み・古いハードディスク・USB・ネットワークの上） | 公の文書は今回**見つけられず**（Microsoft の答えの欄の一件だけ＝**元一つ**） | イベントビューアーの System 記録で disk / Ntfs の警告を見る。リソースモニターのディスクの欄で、待ちの列と応答の刻（ms）が大きいかを見る |
| **空きメモリ不足** | 今回の調べでは**公の元なし**（見込み） | タスクマネージャーのメモリが 90% 前後か、リソースモニターの「ハード フォールト/秒」が高いかを見る |
| **ファイルを見張る他のソフト**（同期・バックアップ・暗号化など、ウイルス対策以外） | 公の元は今回**未確認**（見込み） | 管理者の権限で `fltmc filters` を見て、見慣れない物が挟まっていないか確かめる（読むだけの命令） |
| **雲の同期の階層**（OneDrive などの「必要な時に落とす」ファイル） | 公の元は今回**未確認**（見込み） | 置き場の階層の場所が OneDrive の下かどうか、エクスプローラーの状態の欄に雲の印が出るかを見る |

---

## 4. 一代目の様子に合う直し（合う順に三つ）

### ① OS の側の遅さの元を突き止める（3 の表を上から順に見る）
- **確かめた事：** ギットの外の `ls -t` でも 2 分を超えている（一代目の様子）。
- **見込み：**
  - 1 ファイル約 30 ミリ秒は、ディスクの待ちか、ファイルを見張る他のソフトの重さに近い値です。
  - ここが直れば、ギットの設定はほぼ要らなくなります。
  - Windows Search を疑うのは Microsoft Learn の一件だけです（**元一つ**）。ディスク・メモリ・見張るソフトを疑うのは、公の元の無い見込みです。

### ② core.fsmonitor=true（core.untrackedCache=true と一緒に）
- **確かめた事：** 2.37 から Windows に組み込まれていて、2.55 は対象です（GitHub の記事・git-config の文書）。大きな作業の木の為の物です（update-index の文書の FILE SYSTEM MONITOR 節）。
- **見込み：**
  - 一度索引と突き合わせた後の status は、変わったファイルだけを stat するので、35,700 回の stat を省けます。
  - ただし最初の一回（と見張りを起動し直した後）は、今と同じ遅さを一度通る見込みです。
  - stat が遅い元が残るので、根からの直しにはなりません。

### ③ core.fscache が on かを確かめる（off なら on にする）
- **確かめた事：** Git for Windows の文書が最初に勧める手です（「Enable the filesystem cache」節）。
- **見込み：**
  - 一つずつ尋ねる代わりに階層ごとにまとめて読むので、一回ずつの待ちが重い元（見張るソフトなど）だと大きく効く見込みです。
  - 既に on なら伸びしろはありません。既定で on かどうかは**元一つ**（Magit の手引き）で、確かめていません。

**外したもの：** feature.manyFiles と index.threads は、stat の数を減らしません。core.ignoreStat は見逃しの代償があります。どれも一代目の遅さには合いにくいので、三つに入れませんでした。core.untrackedCache も、`-uno` で使うだけなら効きません。

---

### 読んだ物と読んでいない物
- **一部しか読めていない物：**
  - 公の文書（git-scm.com の git-config / git-status / git-update-index / racy-git、Git for Windows の「Diagnosing performance issues」、GitHub の記事「Improve Git monorepo performance with a file system monitor」）は、下請けに取ってこさせた抜き書きで読みました。git-config の文書は長く、core.fsmonitor・core.untrackedCache・core.checkStat・core.trustctime・index.threads・index.skipHash の引用は、下請けの要約からの物で原文そのままではありません。そのままの原文で確かめたのは core.preloadIndex と feature.manyFiles の所だけです。
  - 下請けは git-config の文書の後ろ約 4 分の 1 を読めておらず、core.fscache はそこにも書かれていない見込みです。
  - Microsoft Learn の Windows Search の頁は、検索の抜き書きで読んだだけです。
- **読んでいない物：** 2.35 の公表の記録、git-fsmonitor--daemon の文書。
