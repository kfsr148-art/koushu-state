# kekka 0124-playwright-actions.md

2026-12-26 07:36 / machine: second

済み

# 0124 GitHub Actions の上で Playwright を回す時の掛かる時間（調べた結果）

この紙は読むだけなので、命令は一つも走らせていません。ファイルも置いていません。公式の頁を開いて読んだだけです。読んだ日は 2026-12-26 です。

## 1. ubuntu-latest で `npx playwright install --with-deps chromium` に掛かる時間と、溜めを勧めているか

- **掛かる時間：分からない。** Playwright の CI の頁（ci・ci-intro）には、この命令が手順の一つとして載っているだけで、何秒・何分という目安は書いてありませんでした。GitHub の溜めの頁にも書いてありません。
- **溜めについて：公式は勧めていない（未確かめ）。** 勧めない理由は、溜めを戻す時間と取り直す時間がほぼ同じだからです。CI の頁の「Caching browsers」の節に "Caching browser binaries is not recommended, since the amount of time it takes to restore the cache is comparable to the time it takes to download the binaries." とあります。
  - 同じ節には、Linux の OS の部品（`--with-deps` で入る物）は溜められない、とも書いてあります。
  - それでも溜めたい時は、Playwright の版から作った鍵で、ブラウザの置き場だけを溜めるように、とあります。
  - これを言っているのは Playwright の CI の頁だけなので「未確かめ」です。GitHub の溜めの頁にはブラウザの話がありません。
  - GitHub の溜めの頁から分かる事：
    - 一つの置き場あたり既定で 10 GB まで。
    - 7 日使われなかった物は消される。
    - 秘密の物は溜めない事。
- 元の URL：
  - https://playwright.dev/docs/ci
  - https://playwright.dev/docs/ci-intro
  - https://docs.github.com/en/actions/reference/workflows-and-actions/dependency-caching

## 2. 公式の容れ物 mcr.microsoft.com/playwright でどれだけ手間が省けるか

- **答え：** ブラウザと、ブラウザが要る OS の部品は最初から入っています（"includes the Playwright browsers and browser system dependencies"）。そのため `npx playwright install --with-deps` の手順はまるごと要らなくなります。
- **省けない物：**
  - Playwright の npm の包みは入っていません（"The Playwright package/dependency is not included in the image and should be installed separately."）。`npm ci` は今まで通り要ります。
  - Node が入っているかは、頁にはっきり書いてありません。CI の頁の例でも `actions/setup-node` を使っています。
- **今の版の札：** `v1.66.0-noble`。ほかに `-jammy`（22.04）と `-resolute`（26.04）があります。
- **GitHub Actions での公式の例：** `container: image: mcr.microsoft.com/playwright:v1.66.0-noble`、`options: --user 1001`。
- **気を付ける事：**
  - 容れ物の版と、手元の Playwright の版を同じにする事。違うとブラウザが見つからない、とあります。
  - Chromium を使う時は `--ipc=host` を勧めています。無いと記憶が足りず落ちる事があるそうです。`--init` も勧めています。
  - Alpine は使えません。
- **時間がどれだけ減るか：分からない。** 公式に数字は書いてありません。
- 元の URL：
  - https://playwright.dev/docs/docker
  - https://playwright.dev/docs/ci

## 3. ubuntu-latest に最初から Chromium か Chrome が入っているか

- **答え：両方入っています。** ただし Playwright とそのブラウザは、一覧のどこにも載っていません。
- **ubuntu-latest の中身が変わりました。** 今の ubuntu-latest は Ubuntu 26.04 です（runner-images の表に「ubuntu-latest or ubuntu-26.04」とあります）。24.04 の頁には「2026 年 11 月に 26.04 へ移る」と予告が載っていました。
- **26.04 の一覧（OS 26.04.1 LTS、一覧の版 20261214.36.1）：**
  - Google Chrome 159.0.8154.58
  - ChromeDriver 159.0.8154.59
  - Chromium 159.0.8154.0
  - Microsoft Edge 159.0.4402.55
  - Firefox 162.0
  - 環境の変数は `CHROMEWEBDRIVER` などがあり、`CHROME_BIN` はありません。
- **参考に 24.04 の一覧（一覧の版 20261129.29.1）：** Chrome 158.0.8127.88、Chromium 158.0.8127.0 が入っています。
- **注意：** この一覧は docs.github.com ではなく、GitHub 公式の runner-images の置き場にあります。版の数字は、頁を読み取った時の値をそのまま写しています。
- 元の URL：
  - https://github.com/actions/runner-images
  - https://github.com/actions/runner-images/blob/main/images/ubuntu/Ubuntu2604-Readme.md
  - https://github.com/actions/runner-images/blob/main/images/ubuntu/Ubuntu2404-Readme.md

## 4. 失敗した時に写しと道筋を残す公式の書き方

- **答え（設定 `use` の中に書く）：**
  - `screenshot: 'only-on-failure'`
  - `trace: 'on-first-retry'`
  - `video: 'on-first-retry'`（公式の例に一緒に載っている物）
- 公式の例では `retries: process.env.CI ? 2 : 0` と組み合わせています。道筋は「失敗した試しの、最初のやり直しの時」に記録されます。
- 選べる値：
  - screenshot：`off` / `on` / `only-on-failure`
  - trace：`off` / `on` / `retain-on-failure` / `retain-on-first-failure` / `retain-on-failure-and-retries` / `on-first-retry` / `on-all-retries`
- **結果を残す公式の手順（ci の頁と ci-intro の頁で同じ）：**
  ```yaml
  - uses: actions/upload-artifact@v5
    if: ${{ !cancelled() }}
    with:
      name: playwright-report
      path: playwright-report/
      retention-days: 30
  ```
- 元の URL：
  - https://playwright.dev/docs/test-use-options
  - https://playwright.dev/docs/trace-viewer-intro
  - https://playwright.dev/docs/ci
  - https://playwright.dev/docs/ci-intro

## まとめ
- 公式の頁に、掛かる時間の数字は一つもありませんでした。
- 1 番の「溜めを勧めていない」は Playwright の頁にしか書いていないので「未確かめ」です。
- 2・3・4 番は、元が二つ以上あります。
