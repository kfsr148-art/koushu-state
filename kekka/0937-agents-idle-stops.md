# kekka 0937-agents-idle-stops.md

2026-12-26 18:14 / machine: second

済み

# 0937 答え待ちで全部が止まるのを防ぐ作り（網で調べた結果）

**最初に入れるべき印を一つ：** 「最後に仕事が一つ終わってからの時間」を見ます。仕事が走っているのに、決めた時間（たとえば 10 分）を過ぎても一つも終わらなければ、「止まっている」と見ます。

- これは「進んでいるか」を見る印です。窓が返事をしているかどうかは見ません。
- 同じ考え方を、公式の仕組みが二つ使っています。Kubernetes の progressDeadlineSeconds（既定 600 秒）と、Temporal の心拍の期限です。

---

## 1. 答え待ちの仕事だけを脇へ置き、ほかを続ける形

**答え：** どの公式の仕組みも、作りはほぼ同じです。
1. 待つ仕事は、中身を保存して「待ち」の状態にします。
2. その仕事が使っていた手（働き手の枠）を手放します。
3. 答えが来たら、保存した所から起こし直します。

例：
- **Airflow の「後回しにできる仕事」**
  - 待つ間は働き手の枠を手放し、待つ役は別の軽い仕組みが受け持ちます。
  - 待っている仕事は、既定では共有の枠を数えません。
  - 起き直す時は新しく作り直されるので、手元の変数は残りません。続きに要る物は、外へ保存しておく必要があります。
  - 元：https://airflow.apache.org/docs/apache-airflow/3.4.1/authoring-and-scheduling/deferring.html
- **LangGraph の interrupt**
  - その場所で止めて、状態を保存します（保存の仕組みが必ず要ります）。後から答えを渡して続けます。
  - 起き直す時は、止めた区切りの頭からやり直しになります。なので、副作用のある処理は別の小さな仕事に包むように、と書かれています。
  - 既定では、答えが来るまでいつまでも待ちます。
  - 元：https://docs.langchain.com/oss/python/langgraph/interrupts 、https://docs.langchain.com/oss/python/langgraph/durable-execution.md
- **Temporal の承認の形**
  - 流れは、期限付きで知らせを待ちます。待つ間、ほかの流れは別々に動き続けます。
  - 元：https://docs.temporal.io/design-patterns/approval 、https://docs.temporal.io/ai/cookbook/human-in-the-loop-python
- **AWS Step Functions の waitForTaskToken**
  - 札（トークン）を外へ渡して止まり、その札が返ってきたら続きます。
  - 元：https://docs.aws.amazon.com/step-functions/latest/dg/state-task.html
- **Claude Code での実際の困りごと（不具合の報告）**
  - 裏で走る仕事は、許しの問いや人への問いで止まることがあります。止まっても表には「作業中」と出て、「答え待ち」と出ないという報告があります。
  - 逆に、人のいない走らせ方では、問いが空の答えのまま先へ進んでしまう、という報告もあります。
  - どれも報告の段階なので、今の動きは**未確かめ**です。
  - 元：https://claudeissues.com/issue/77804-bug-background-sessions-waiting-on-askuserquestion-show-as-working-not-needs-inp 、https://claudeissues.com/issue/36042-background-sub-agents-silently-blocked-by-permission-prompts 、https://claudeissues.com/issue/50728-askuserquestion-auto-resolves-with-empty-answers-in-headless-no-tty-mode-python
  - 公式の、人へ問う時の受け口：https://code.claude.com/docs/en/agent-sdk/user-input

## 2. 「止まっているが、窓は返事をしている」形を見つける印

**答え：** 「生きているか」を見る印では、この形は見つかりません。「進んでいるか」を見る印が要ります。

- Kubernetes の公式の頁は、「動いているが進めない」状態（固まり）を、生きているかの印の役目として書いています。同時に、その印は「本当に直らない時」だけを示すよう慎重に作れ、とも書いています。
  - 元：https://kubernetes.io/docs/concepts/workloads/pods/probes/
- 三つの印の選び方：
  1. **終わった仕事の数（いちばん良い）**
     - 一定の時間、増えなければ止まりと見ます。
     - Kubernetes の progressDeadlineSeconds は、この形です（既定 600 秒で「進んでいない」と印を付けます）。期限を過ぎても自分では戻さず、どうするかは人や外の道具が決めます。
     - 元：https://kubernetes.io/docs/tasks/run-application/update-deployment-rolling/
  2. **待ちの列**
     - 長さだけでなく、「いちばん古い物が何分待っているか」を見ます。
     - SRE の四つの印のうち「混み具合」に当たります。四つの印そのものは公式の本にありますが、「列の長さや待ち時間が早い知らせになる」という言い方は、二つ目の解説記事の物で**未確かめ**です。
     - 元：https://sre.google/sre-book/monitoring-distributed-systems/ （本の章）、https://www.dash0.com/knowledge/what-are-the-four-golden-signals.md
  3. **走っている手の数**
     - これだけでは、止まっているのか働いているのかの区別がつきません。
     - 「手は埋まっている」のに「終わった数が増えない」という組み合わせを、止まりの印にします。
- 心拍で見る形：
  - Temporal は、長い仕事に心拍を送らせます。期限の間に心拍が来なければ、時間切れとして起こし直しの決まりへ回します。
  - 「止まったことを本体は自分で気づけないので、期限に頼る」と、はっきり書かれています。
  - 元：https://docs.temporal.io/encyclopedia/detecting-activity-failures.md 、https://docs.temporal.io/develop/python/activities/timeouts
  - systemd の見張り（WatchdogSec と WATCHDOG=1）も同じ形です。元：https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html
- 気を付ける点：
  - 心拍は、作業の場所ではなく「仕事が一つ進んだ所」で送ります。そうしないと、固まっていても心拍だけが出続けます。
  - これは上の資料からの推しはかりで、**未確かめ**です。

## 3. 起こし直しを繰り返して悪くしないための、間と回数

**答え：** 間は倍々に伸ばし、天井を決め、揺らぎ（ジッター）を混ぜます。回数にも上限を置きます。

- **倍々の間と揺らぎ**
  - 揺らぎを入れないと、皆が同じ時に打ち直してしまいます。揺らぎを入れると、試しでは呼ぶ回数が半分以下に減りました。
  - 元：https://aws.amazon.com/blogs/architecture/exponential-backoff-and-jitter/ 、https://aws.amazon.com/builders-library/timeouts-retries-and-backoff-with-jitter 、https://docs.aws.amazon.com/wellarchitected/latest/framework/rel_mitigate_interaction_failure_limit_retries.html
- **具体の数の例**
  - Kubernetes の起こし直し：10 秒から倍々で、天井は 5 分。
    - 元：https://kubernetes.io/docs/concepts/workloads/pods/probes/ （数は解説記事から。公式の頁での確かめは未）
  - systemd：「何秒に何回まで」と決め（古い既定は 10 秒に 5 回）、超えたら失敗のまま止めます。
    - 新しい版には、間を少しずつ伸ばす設定があります（例：10、20、40、80、160 秒）。
    - 既定の間が 0.1 秒と短いので、5 秒以上にしないとすぐ回数の上限に当たる、という解説もあります（**未確かめ**）。
    - 元：https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html
  - Temporal：打ち直しの決まりで回数の上限を置きます（例は 5 回。0 は上限なし）。期限は一回ごとに数え直します。
    - 元：https://docs.temporal.io/evaluate/features/timeouts-and-retries
  - SRE 本：一つの頼みは 3 回まで、打ち直しは全体の 1 割まで。
    - この数は読者の抜き書きと解説記事で見ただけで、本文では**未確かめ**です。
    - 元：https://sre.google/sre-book/handling-overload/
- 決め方のまとめ（上の資料からの組み立て）：
  - 1 回目は待ちを短く、そこから倍々に伸ばし、天井は 5 分ほど、揺らぎを入れます。
  - 同じ仕事は 3〜5 回まで。超えたら起こし直しをやめ、「失敗」として人への知らせへ回します。
  - 一度に起こし直す数にも上限を置きます。

## 4. 人へ訊く時のまとめ方と期限、答えが無い時の既定

**答え：** 訊くことはまとめて一回にします。必ず期限を付け、期限が来たら「安全な側」（やらない・断る・上へ回す）へ倒します。

- **期限を付けるのが前提**
  - Temporal の承認の形は、期限付きで待ちます。期限が来れば別の道へ進み、ふつうは「断る」か「上へ回す」です。どの道具にも共通の既定の期限は無く、自分で決めます。
    - 元：https://docs.temporal.io/design-patterns/approval
  - Step Functions は、札を返してもらうのを待つ形に既定の期限がありません。期限を書かないと、流れ全体の時間の上限まで待ち続けます。
    - 元：https://docs.aws.amazon.com/step-functions/latest/dg/state-task.html
  - GitHub Actions は、承認を 30 日待って来なければ打ち切ります。失敗扱いか取り消しかは、版によって書き方が違います。今の github.com での動きは**未確かめ**です。
    - 元：https://docs.github.com/en/enterprise-server@3.5/actions/managing-workflow-runs/reviewing-deployments
- **知らせの出し方**
  - Claude Code の hooks には、知らせの種類として「許し待ち」（約 6 秒待つと出る）と「手が空いている」（約 60 秒で出る）があります。訊くことをまとめて人へ届ける入口に使えます。
  - 数は検索結果の抜き書きから取ったもので、頁そのものは開いていません。
  - 元：https://code.claude.com/docs/en/hooks 、https://code.claude.com/docs/en/hooks-guide
- 決め方のまとめ（上の資料からの組み立て）：
  - **まとめ方**：訊くことは一つの札にまとめ、選べる答えを並べ、「答えが無ければこうする」を先に書いておきます。
  - **待つ間**：その仕事は 1 の形で脇へ置き、ほかの仕事は続けます。
  - **答えが無い時の既定**：
    - 戻せない仕事（消す・外へ出す・お金）は「やらない」にします。
    - 戻せる仕事は「書いておいた既定の答えで進め、そのことを報告に残す」にします。
    - 期限を何度も延ばし続けることはしません。

---

これは網で調べただけの報告で、手元のファイル・設定・repo には何も触れていません。

- 外の頁の命令は走らせていません。
- 足しのファイルは作っていません。
- 指定の tsugi.md は手元で見つけられませんでした。なので、守る事はこの依頼に書かれた決まりに合わせました。
- いくつかの頁は検索結果の抜き書きで見ただけで、頁を開いて読んではいません。
