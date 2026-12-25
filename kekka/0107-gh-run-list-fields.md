# kekka 0107-gh-run-list-fields.md

2026-12-26 03:36 / machine: second

済み

# 0107 GitHub Actions の走りの状態と結びの字の意味（結果）

調べた日は 2026-12-26 です。公式の頁を網で読み、手元の gh（版 2.108.0）の手引きも読みました。手元では読むだけの命令しか走らせていません。書き込み・PUT・push はしていません。

## 1. `status` と `conclusion` の一つずつの意味

**答え：** 取りうる字の一覧は公式の頁で確かめました。一つずつの意味は、読んだ頁には書いてありませんでした。

- REST の「Workflow runs」の頁にある絞り込みの `status` は、次の中から一つを選ぶと書いてあります。
  - `completed`, `action_required`, `cancelled`, `failure`, `neutral`, `skipped`, `stale`, `success`, `timed_out`, `in_progress`, `queued`, `requested`, `waiting`, `pending`
  - 状態の字と結びの字が、同じ一つの欄に混ざっています。
  - 頁には「`waiting`・`pending`・`requested` は GitHub Actions だけが付けられる」とあります。
- 同じ頁の走りの形では、`status` も `conclusion` も「字か null」とだけ書いてあり、取りうる字の一覧はありませんでした。
- Checks の「runs」の頁にある字の一覧は次の通りです。
  - `status`：`queued`, `in_progress`, `completed`, `waiting`, `requested`, `pending`
  - `conclusion`：`success`, `failure`, `neutral`, `cancelled`, `skipped`, `timed_out`, `action_required`, `stale`, `null`
- `startup_failure` は、REST のどちらの一覧にもありませんでした。出てくるのは gh run list の `--status` の選び肢だけです。
- **分からない（訳）：** 一つずつの意味は、どの頁にも説明がありませんでした。字の形から意味の見当はつきますが、元の頁で確かめられないので書きません。

元の URL：
- https://docs.github.com/en/rest/actions/workflow-runs
- https://docs.github.com/en/rest/checks/runs
- https://cli.github.com/manual/gh_run_list

## 2. completed にならないまま残る形と、その時の字

**答え：**
- **同時実行の組（concurrency）で待たされた時：** 頁には「同じ組の別の走りが動いている間、後から来た走りは `pending` になる」とあります。
- **承認待ち（環境の保護の決まり）の時：** 走りの `status` がどの字になるかは、頁にはっきり書いてありませんでした。
  - 近い書き方は二つだけです。一つは、`status` の一覧に `waiting` があること。もう一つは、承認待ちの環境を返す別の窓口があり、その説明が「保護の決まりが通るのを待っている環境」となっていることです。
  - 承認待ちの時の走りの字は「`waiting` らしいが確かめていない」とします。
- 上限で取り消されるまで残る長さも書いてありました。
  - 環境の承認は、最長 30 日まで待てます。
  - 自前の機械では、ジョブは列に 24 時間まで並べます。それを過ぎると自動で取り消されます。

元の URL：
- https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/control-the-concurrency-of-workflows-and-jobs
- https://docs.github.com/en/rest/actions/workflow-runs
- https://docs.github.com/en/actions/reference/limits

## 3. `cancel-in-progress` を付けない時の待ち方

**答え：**
- 今動いている走りは取り消されません。
- 後から来た走りは `pending` になって待ちます。
- 前から同じ組で `pending` だった走りは、**取り消されます**。新しく来た走りが、その場所に入ります。
  - 頁の文：「By default, any existing `pending` job or workflow in the same concurrency group will be canceled and the new queued job or workflow will take its place.」
  - `queue` の欄の既定は `single` です。この時、組の中で `pending` になれるのは一つだけで、新しいものが来ると古い `pending` は取り消されて入れ替わります。
- 「動いている走りも取り消す」という例も頁にありますが、それは `cancel-in-progress: true` を付けた時の例です。上の既定の動きとは食い違いません。

元の URL（一つだけなので **未確かめ**）：
- https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/control-the-concurrency-of-workflows-and-jobs

## 4. 時間の上限と、上限に達した時の `conclusion`

**答え：**

| 上限の種類 | 長さ | 上限に達した時（頁の書き方） |
|---|---|---|
| ジョブの `timeout-minutes` の既定 | 360 分 | GitHub が自動でジョブを取り消す |
| GitHub の機械でのジョブの実行時間 | 6 時間 | ジョブは止められ、失敗になる（fails） |
| 自前の機械でのジョブの実行時間 | 5 日 | ジョブは止められ、失敗になる（fails） |
| 走り全体の時間 | 35 日 | 走りは取り消される。待ちと承認の時間もこの 35 日に入る |

- ジョブの既定 360 分は、網の読み手が頁を要約した字から取りました。頁の文そのものは見ていないので、この数は **未確かめ** です。
- 上限の頁には「特に書いていなければ、上限に達した時は取り消される」ともあります。
- **分からない（訳）：** どの上限でも、`conclusion` が `timed_out`・`failure`・`cancelled` のどれになるかは、頁に書いてありませんでした。上限と `timed_out` を結びつける文は見つかりませんでした。

元の URL：
- https://docs.github.com/en/actions/reference/limits
- https://docs.github.com/en/actions/writing-workflows/workflow-syntax-for-github-actions

## 5. `gh run list` の `--json` の欄と `--limit` の既定

**答え：**
- `--limit` の既定は **20** です。手引きの文は「`-L, --limit int  Maximum number of runs to fetch (default 20)`」です。
- `--json` で選べる欄は 16 あります。
  - `attempt`, `conclusion`, `createdAt`, `databaseId`, `displayTitle`, `event`, `headBranch`, `headSha`, `name`, `number`, `startedAt`, `status`, `updatedAt`, `url`, `workflowDatabaseId`, `workflowName`
- 網の頁と、手元の gh（版 2.108.0）の手引き・欄の一覧は同じでした。
- 参考：`gh run view --json` では、上の 16 の欄に `jobs` が足されます。

元の URL：
- https://cli.github.com/manual/gh_run_list
- https://cli.github.com/manual/gh_run_view
