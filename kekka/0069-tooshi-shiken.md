# kekka 0069-tooshi-shiken.md

2026-12-25 16:42 / machine: second

済み

今の形から変えるなら一番効く物：画面無しの Edge に仕掛けを差して DOM を取る今の形を、Playwright Test（`npx playwright install --with-deps`）に替えることです。`retries: 1` と `trace: 'on-first-retry'` を置き、`actions/upload-artifact` で `playwright-report/` を残せば、落ちた時に押した順・画面・DOM をそのまま開いて見直せます。 https://playwright.dev/docs/trace-viewer

（読んだのは Playwright・Chrome・MDN・GitHub の公式の頁です。元が一つの頁しか無い言い分は「未確かめ」と書きました。外へは何も書かず、何も入れていません。）

## 1. GitHub Actions での勧めの形と、失敗した時に残す物
- 勧めの流れは `actions/checkout` → `actions/setup-node`（`lts/*`）→ `npm ci` → `npx playwright install --with-deps` → `npx playwright test` → `actions/upload-artifact` の順で、走らせる機械は `ubuntu-latest` です。 https://playwright.dev/docs/ci-intro
- ブラウザを入れる手は `npx playwright install --with-deps` か、公式の Docker 像（`mcr.microsoft.com/playwright:vX-noble`、`options: --user 1001`）を `container:` に置くかの二つです。 https://playwright.dev/docs/ci （未確かめ）
- CI では安定のため `workers: process.env.CI ? 1 : undefined` を勧め、もっと並べたい時は shard を使うよう書いてあります。 https://playwright.dev/docs/ci （未確かめ）
- trace・写真・動画は初めは三つとも「切」で、`use: {}` の中に置き、`test-results` に残ります。 https://playwright.dev/docs/test-use-options
- `screenshot` に置ける値は `'off'`・`'on'`・`'only-on-failure'` です。 https://playwright.dev/docs/test-use-options （未確かめ）
- `trace` と `video` に置ける値は `'off'`・`'on'`・`'retain-on-failure'`・`'on-first-retry'` などです（trace には `'retain-on-first-failure'`・`'on-all-retries'` もあります）。 https://playwright.dev/docs/test-use-options ／ https://playwright.dev/docs/videos
- CI の勧めは `retries: 1` と `trace: 'on-first-retry'` で、`'on'` は重いので勧めないと書いてあります。 https://playwright.dev/docs/trace-viewer
- 残し方は `actions/upload-artifact` に `if: ${{ !cancelled() }}`・`path: playwright-report/`・`retention-days: 30` を置く形です。 https://playwright.dev/docs/ci-intro ／ https://playwright.dev/docs/ci
- 取り出す時は、走りの頁の Artifacts から zip を落として解き、`npx playwright show-report <解いた所>` で開きます。HTML を直に開いても動きません。 https://playwright.dev/docs/ci-intro （未確かめ）
- trace は `npx playwright show-trace trace.zip` か https://trace.playwright.dev で開け、後者は外へ送らないと書いてあります。 https://playwright.dev/docs/trace-viewer （未確かめ）
- trace と報告には大事な中身が入り得るので、信用できる置き場にだけ上げるよう書いてあります。 https://playwright.dev/docs/ci-intro （未確かめ）

## 2. 一度の通しが数分かかる時
- 分けて並べるには `--shard=1/4` … `4/4` を matrix（`shardIndex` と `shardTotal`）で走らせます。 https://playwright.dev/docs/test-sharding ／ https://playwright.dev/docs/ci
- shard の時は `reporter: 'blob'` にし、`actions/download-artifact` の `pattern: blob-report-*`・`merge-multiple: true` で集めてから `npx playwright merge-reports --reporter html` でまとめます。 https://playwright.dev/docs/test-sharding （未確かめ）
- `fullyParallel: true` なら試し一つずつで分かれて均されます。無ければ一つのファイル単位でしか分かれないので、一本の長い通しは分けられません。 https://playwright.dev/docs/test-sharding （未確かめ）
- 落ちた物だけもう一度回すには `--last-failed`、自動でやり直すには `retries`（初めは 0）を使います。一度落ちて次に通った物は「flaky」と分けられ、`--fail-on-flaky-tests` で走り全体を落とせます。 https://playwright.dev/docs/test-cli ／ https://playwright.dev/docs/test-retries
- 時間の上限は、一つの試しが初めは 30 秒（`test.setTimeout`、`test.slow()` で三倍）、`expect` が 5 秒、`actionTimeout`／`navigationTimeout` は初めは上限無しです。 https://playwright.dev/docs/test-timeouts （未確かめ）
- 全体の上限は job の `timeout-minutes` ではなく設定の `globalTimeout` に置くよう勧めています。そうすれば打ち切られても報告が残ります。 https://playwright.dev/docs/ci-intro ／ https://playwright.dev/docs/test-timeouts

## 3. 押す順を残して、同じ順をもう一度回す
- 一つのファイルの中の試しは、書いた順に同じ働き手で回ります。順を決めたいなら `--workers=1` にし、その時ファイルは名の順に回ります。 https://playwright.dev/docs/test-parallel （未確かめ）
- 順に依る通しは `test.describe.configure({ mode: 'serial' })` で縛れます。一つ落ちると後ろは飛ばされ、やり直しは組ごとまとめてです。ただし serial は勧めないと書いてあります。 https://playwright.dev/docs/test-parallel ／ https://playwright.dev/docs/test-retries
- `--shuffle [seed]` は回した seed を出すので、同じ seed を渡せば同じ順を再び回せます。 https://playwright.dev/docs/test-cli （未確かめ）
- 何度も回して揺れを炙り出すには `--repeat-each <N>`、最初の失敗で止めるには `-x`／`--max-failures` を使います。 https://playwright.dev/docs/test-cli （未確かめ）
- 押した一手ごとの記録と DOM の写しは trace に残り、落ちた所を一手ずつ見直せます。 https://playwright.dev/docs/trace-viewer （未確かめ）
- 遊びの中の乱数の種を固めて順を残す手は、公式の頁には見当たりませんでした（頁に無いので、作る側で用意する事になります）。

## 4. 音を出す頁を画面の無いブラウザで確かめる時
- 人が押す前に作った AudioContext は `suspended` のままで、押した後に `resume()` が要ります。Chrome 71 からの決まりです。 https://developer.chrome.com/blog/autoplay ／ https://developer.mozilla.org/en-US/docs/Web/Media/Guides/Autoplay
- 鳴らせるかどうかは `AudioContext.state` が `running` かで見て、`statechange` で移りを拾えます。 https://developer.chrome.com/blog/autoplay ／ https://developer.mozilla.org/en-US/docs/Web/API/AudioContext/state
- `navigator.getAutoplayPolicy("audiocontext")` は `allowed`／`allowed-muted`／`disallowed` を返します。 https://developer.mozilla.org/en-US/docs/Web/Media/Guides/Autoplay （未確かめ）
- 確かめの間だけ決まりを外す手として `--autoplay-policy=no-user-gesture-required` が書いてあります。 https://developer.chrome.com/blog/autoplay （未確かめ。非公式の旗の一覧では読み切れず、見つけられませんでした）
- Playwright は `launch({ args })` で旗を足せ、`ignoreDefaultArgs: ['--mute-audio']` の例があります。ここから、初めは音を消して起こすと読めます。 https://playwright.dev/docs/api/class-browsertype （未確かめ。直には書いていません）
- 試しの中で `page.click()` で押せば人の操作として扱われるので、旗に頼らず「押してから鳴る」流れのまま確かめる方が本番に近くなります。（読んだ頁から引き出した事で、直に書いた頁はありません。未確かめ）
- 音が本当に出たか（`currentTime` が進むか・AnalyserNode で波を見る）を勧める公式の頁は、今回読んだ中にありませんでした。

## 5. GitHub Actions の無料の分
- 公開の倉では、決まった型の GitHub の機械は無料です。自前の機械も無料です。 https://docs.github.com/en/billing/concepts/product-billing/github-actions （未確かめ）
- 非公開の倉では、Free の組に月 12 ドル分が付きます。Linux 2 コアは 1 分 0.006 ドルなので、約 2,000 分です（分への直しはこちらの計算）。 https://docs.github.com/en/billing/concepts/product-billing/github-actions （未確かめ）
- 1 分の値は Windows が 0.010 ドル（Linux の約 1.67 倍）、macOS が 0.062 ドル（約 10 倍）です。 https://docs.github.com/en/billing/concepts/product-billing/github-actions （未確かめ）
- 成果物の置き場は Free で 500 MB（Packages と共用）、cache は倉ごとに 10 GB です。払いの手を登録していなければ、使い切った所で止まります。 https://docs.github.com/en/billing/concepts/product-billing/github-actions （未確かめ）
- 一つの job は GitHub の機械で 6 時間まで、自前の機械で 5 日までです。 https://docs.github.com/en/actions/reference/limits （未確かめ）
- 一つの走り（workflow run）は待ちを含めて 35 日までです。 https://docs.github.com/en/actions/reference/limits （未確かめ）
- 同時に回せる job は Free で 20、matrix は一回の走りで 256 job までです。 https://docs.github.com/en/actions/reference/limits （未確かめ）
- 成果物を初めに何日残すか（90 日と言われる物）は、読んだ二つの頁には無く、確かめられませんでした。
