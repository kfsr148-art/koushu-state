# kekka 0977-gate-time-limit.md

2026-12-26 20:02 / machine: second

済み

**一番先に試す手：** 長い検査は `timeout` で包み、前で待たずに裏で走らせます。終わったら「終わった印のファイル」（終了の番号と時刻）を書かせ、印が出るまでは「走り中」の印として時刻を定期的に書き換えさせます。二重に走らないよう `flock -n` で鍵をかけます。

---

## 1. 長い検査を前で待たずに裏で走らせ、結果だけ受け取る形

- **答え：** Claude Code の hook では `"async": true` を付けると、検査が裏で走り、その間も作業が止まりません。ただし裏で走る hook は送り出しを止められません。拒否の返事を出しても何も止まらない、と書かれています。走り出した後は時間の上限も効きません。`asyncRewake` を付けると上限が効き、終了番号 2 で終わった時だけ窓を起こして中身を知らせます。`claude -p`（頭のない形）では、終わる時にまだ走っている裏の hook は切られ、「取り消し」として扱われます。
- **使い方：** 前で短い検査だけを同期で走らせ、送り出しを止める役はそれに任せます。長い検査は async か asyncRewake で裏に回し、悪い結果の時だけ番号 2 で起こしてもらいます。
- **注意：** `asyncRewake` が、裏ではなく前で待つ hook と同じように止まってしまう、という未解決の不具合の報告があります（版 2.1.246）。報告は一件だけなので未確かめです。時間の単位（秒か千分の一秒か）も資料によって違うので、公式の頁で確かめてから使ってください。
- **元：**
  - https://code.claude.com/docs/en/hooks-reference
  - https://www.stanza.dev/courses/claude-code-advanced/claude-code-advanced-hook-handlers/claude-code-advanced-background-and-shells
  - https://flaviocopes.com/ai-glossary/async-hooks/
  - https://claudeissues.com/issue/89960-asyncrewake-blocks-session-startup-instead-of-running-in-background-docs-say-imp （未確かめ）

## 2. 途中で切られた時に、止まったのか続いているのかを見分ける印

- **答え（終了の番号）：** GNU の `timeout` は、時間切れなら 124 を返します（`--preserve-status` を付けた時を除く）。KILL で殺された時は 137（128+9）です。`--kill-after` を使う時は 124 と 137 の両方を見る必要があります。`--foreground` を付けると、KILL でも 124 に見える事がある、という報告もあります。
- **答え（走り中の印）：** 「鼓動の印」を使う形です。検査が一定の間ごとに時刻を書き換えます。
  - 印が無い、または古すぎる → 死んでいる。
  - 時刻は新しいのに中身（進み具合）が変わらない → 止まっている（固まっている）。
  - 見る側の「古すぎる」の基準は、書き換えの間より長く取ります。
- **答え（番号の重なり）：** `flock` は鍵が取れない時、既定で 1 を返します。中で走った物が失敗しても 1 を返す事があり、区別がつきません。`-E` で鍵の失敗に別の番号を付けておくと見分けられます。
- **補足：** 番号の値が取れたかどうか（そもそも終わったか）は、「終わった印のファイル」があるかで分かります。番号だけに頼らないのが安全です。
- **元：**
  - https://www.gnu.org/s/coreutils/manual/html_node/timeout-invocation.html
  - https://debbugs.gnu.org/db/51/51135.html
  - https://webdock.io/en/docs/how-guides/programming-guides/handling-worker-crashes-with-heartbeat-based-leases
  - https://docs.rs/crate/omk/0.5.0/source/src/runtime/watchdog.rs
  - https://kestra.io/blogs/2024-04-22-liveness-heartbeat
  - https://man7.org/linux/man-pages/man1/flock.1.html

## 3. 検査を緩めずに短くした例と、その効き目の数

効き目の数は、公の頁の検索の要約から取った物で、本文は開いていません。

| 手 | 種類 | 効き目の数 | 元 |
|---|---|---|---|
| 送り出しの前は形の検査だけ、重い試しは pre-push へ移す | 分ける | 平均 約 2 分（悪い時 約 3.5 分）の待ちが、主に試し全部を走らせていたせいと分かった例。別の例では 約 17 秒 → 約 2 秒（一件だけ・未確かめ） | https://medium.com/@byeduardoac/analysing-slowness-pre-commit-setup-4b2b07de6569 |
| 変えたファイルだけを検査する（lint-staged） | 範囲を絞る | 数は無し | https://www.npmjs.com/lint-staged |
| 試しを並べて走らせる（pytest-xdist） | 分ける | 4 分 18 秒 → 1 分 52 秒（−78%）。別の例では、xdist だけで −67%（全体は −81%） | https://github.com/zupo/awesome-pytest-speedup 、 https://blog.trailofbits.com/2025/05/01/making-pypis-test-suite-81-faster/ |
| 前に落ちた試しを先に走らせる（`--ff`） | 順を変える | 全部は走るので緩みません。早く落ちて早く分かるだけで、数は無し | https://docs.pytest.org/en/stable/cache.html |
| 前の結果を使う（Turborepo の遠くの溜め） | 前の結果を使う | 公開の手順の時間 −80%、CI 全体 −65%。どちらも売る側の公表 | https://vercel.com/blog/turborepo-remote-cache-nextjs-publish-times-80-percent 、 https://vercel.com/blog/how-makeswift-improved-ci-speed-by-65-with-turborepo |
| 前の結果を使う（ファイルごとの検査結果を溜める案） | 前の結果を使う | 提案だけで、数は無し（未確かめ） | https://github.com/xojs/xo/issues/630 |

**注意：** 元から速い検査では、溜めの効き目は小さく、溜め側の立ち上がり（約 10 秒）が逆に重くなった、という正直な報告があります。
https://engineering.mercari.com/en/blog/entry/20260216-turborepo-remote-cache-accelerating-ci-to-move-fast/

## 4. 同じ検査が二重に走るのを防ぐ形

- **手元：** 鍵をかけて走らせます。
  - `flock -n 鍵のファイル 命令` は、鍵が取られていればすぐ終わります（二つ目は走りません）。
  - `-w 秒` を付けると、決めた秒だけ待ってから諦めます。
  - 台本の頭で、自分を `flock -en "$0"` で走らせ直す決まった書き方もあります。
  - 鍵はファイルを開いている間だけ持たれ、走り手が死ねば自然に外れます。
- **GitHub Actions：** `concurrency` の組に同じ名前を付けます（作業の流れの名と枝の名を合わせるのが普通）。
  - 一つの組には、走り中が一つと待ちが一つまでです。
  - 新しく来た物が古い待ちを入れ替えます。
  - `cancel-in-progress: true` なら、走り中の物も取り消します。
- **鼓動の印との組み合わせ：** 鍵を持つ者が鼓動を書き換え続け、期限が切れた時だけ他が引き取ります。引き取りは「条件つきの書き換え」で一者だけが勝つようにします。
- **元：**
  - https://man7.org/linux/man-pages/man1/flock.1.html
  - https://www.baeldung.com/linux/bash-ensure-instance-running
  - https://docs.github.com/en/actions/how-tos/write-workflows/choose-when-workflows-run/control-workflow-concurrency
  - https://webdock.io/en/docs/how-guides/programming-guides/handling-worker-crashes-with-heartbeat-based-leases

---

**断り書き：**
- 手元で何も変えていません。外の頁の命令も走らせていません。足しの札も置いていません。
- tsugi.md は、手元の `.claude` と koushu-state の中を探しても見つからず、読めていません。
- 上の中身は網の検索の要約に頼っていて、どの頁も本文を開いていません。確かめのしるしは、元の数を数えた物です。
