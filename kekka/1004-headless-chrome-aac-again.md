# kekka 1004-headless-chrome-aac-again.md

2026-12-26 22:29 / machine: second

済み

…1004 の答え：Playwright に同梱の Chromium は AAC を解けない作りです。channel に chrome を選べば GitHub の ubuntu の器に初めから入っている Chrome で鳴る見込みです。ただし版は器の更新ごとに変わります。検査は canPlayType だけに頼らず、実際に鳴らして結果を見る形にします。そのうえで「飛ばした」を「合格」と分けて出します。

（はじめに：tsugi.md は手元の仕事の場所にも koushu-state にも見つからず、中を読めていません。頼みの文に書かれた決まりだけを守りました。手元のファイル・設定・リポジトリには何も書いていません。足しのファイルも作っていません。外の頁にある命令は一つも走らせていません。）

---

## 1. 同梱の Chromium が AAC を解けない事の公式の記述

**答え**
- Playwright の公式の頁は「Chromium does not have all the codecs that Google Chrome or Microsoft Edge are bundling」と書き、要る時は「official channel」（chrome / msedge）を使うよう勧めています。ただし AAC・H.264 の名前は出していません。
- 名前まで出しているのは Chromium の公式の頁です。「Proprietary Audio Codecs (Limited to Google Chrome)」の中に「AAC (Main, LC, HE profiles only)」とあります。
- 同じ頁によると、作る時の旗 `proprietary_codecs` の初めの値は false です。この旗は「`<source>` and `canPlayType()` behavior」を変えるとあります。`ffmpeg_branding=Chromium` では「default set of codecs」だけになります。
- 二つを合わせると、「Playwright の Chromium は Chrome の持つ codec を全部は持たない」と「AAC は Google Chrome 限り」の二つが、別々の公式の頁で確かめられます。ただし「Playwright の Chromium が AAC を解けない」と一つの文で書いた公式の記述は見つかりませんでした。この結びつけは二つの頁から引いた答えです。

**元の URL**
- https://playwright.dev/docs/browsers
- https://www.chromium.org/audio-video/

## 2. channel に chrome を選んだ時、GitHub の ubuntu の器に初めから入っているか／版の違いで起きる事

**答え**
- **入っています。** runner-images の Ubuntu 24.04 の説明書（Image Version 20261129）には「Browsers and Drivers」の欄に Google Chrome 158.0.8127.88、ChromeDriver 158.0.8127.88、Chromium 158.0.8127.0 が載っています。
- **版は器の更新ごとに上がります。** runner-images のリリースノートは前と今の版を表にしています。最新の Ubuntu 26.04 の更新（20261214）では Google Chrome が 158.0.8127.88 → 159.0.8154.58 に上がりました。24.04 の更新でも同じ形で上がります（前の調べでは 143.x → 143.y の例がありました）。つまり同じ workflow でも、走る日によって Chrome の版が違います。
- **Playwright 側の決まり**（公式の頁から）
  - Chrome / Edge は「Playwright doesn't install them by default」です。
  - 入れ直す時は OS の標準の場所に入り、「overriding your current browser installation」になります。器の Chrome を上書きする事になります。
  - `PLAYWRIGHT_BROWSERS_PATH` を変えても Chrome / Edge の入る場所は変わりません。
  - Playwright が支えるのは「Stable and Beta channels」です。
  - Chrome / Edge は「new headless mode」で動くので、同梱の headless shell とは動きが違います。
- **版の違いで起きうる事**（以下は上の記述から考えた事で、出典はありません）
  - 器の Chrome が新しくなり、使っている Playwright の版で試されていない組み合わせになる。
  - 日によって結果が変わり、前の日に通った検査が落ちる。
  - 手元と雲の上で版が違う。
- channel 'chrome' が器のどの道筋の Chrome を拾うかは、公式の文では確かめていません（**未確かめ**）。

**元の URL**
- https://raw.githubusercontent.com/actions/runner-images/main/images/ubuntu/Ubuntu2404-Readme.md
- https://github.com/actions/runner-images/releases
- https://playwright.dev/docs/browsers

## 3. 鳴らせるかを頁の中で確かめる方法と、その当てにならない所

**答え**
- **canPlayType**：`audio.canPlayType('audio/mp4; codecs="mp4a.40.2"')` のように聞きます。返る値は三つです。
  - `""`：鳴らせない（「cannot be played」）
  - `"maybe"`：実際に鳴らすまで分からない
  - `"probably"`：たぶん鳴らせる
  - MDN の例では、codecs を付けずに `"video/mp4"` と聞くと `"maybe"` が返ります。
- **当てにならない所**
  1. 「maybe」「probably」はあくまで見込みです。「maybe」は MDN 自身が、鳴らすまで分からないと書いています。
  2. Chromium は `proprietary_codecs` の旗で canPlayType の答えそのものを変えます。そのため「どの作りのブラウザで走っているか」を映しているだけで、音が実際に出る保証にはなりません。
  3. 新しい `navigator.mediaCapabilities.decodingInfo()` は canPlayType より細かい情報（滑らかさなど）を返す、と MDN は書いています。ただ Chromium の掲示板には、canPlayType が「probably」なのに decodingInfo が false を返したという報告があります。答えがはっきり出ないまま終わっており、両者が食い違う事があります。
  4. 自動再生の決まりで、人の操作なしに `play()` を呼ぶと Promise が `NotAllowedError` で拒まれる事があります。その時は、codec が解けても「鳴らない」ように見えます。Chrome の公式の頁は「always look at the Promise returned by the play function」と書いています。試験のための起動の旗（`--autoplay-policy=no-user-gesture-required`）もそこに載っています。ただし手元でも雲でも走らせていません。
- **確かめ方の形**：canPlayType は「下見」に使い、決め手には `play()` の Promise の結果を使います。加えて、要素の `error` 事件（MediaError）と `timeupdate` で時間が進んだかを見ます。
  - この「実際に鳴らして確かめる」形の、元の文による裏付けは自動再生の頁だけです。MDN の「media support issues」の頁は本文を取り出せませんでした（**未確かめ**）。

**元の URL**
- https://developer.mozilla.org/en-US/docs/Web/API/HTMLMediaElement/canPlayType
- https://developer.mozilla.org/en-US/docs/Web/API/MediaCapabilities_API
- https://groups.google.com/a/chromium.org/d/msg/blink-dev/aXYvQ01tMhw/SqA09gD7AgAJ
- https://www.chromium.org/audio-video/
- https://developer.chrome.com/blog/autoplay

## 4. 「飛ばした」と「合格」を分けて出す、よく使われる形

**答え**
- **Playwright**：`test.skip(条件, 理由)` を使います。
  - 公式の頁は「Test is marked as "skipped" when the condition is `true`」と書いています。
  - 理由の文は「reflected in a test report」です。
  - 走っている途中で呼ぶと「abort it immediately after the `test.skip` call」となり、そこで止まります。
  - 直すつもりの物には `test.fixme()` が勧められています。
  - dot reporter は飛ばした物を `°` で別に表します。
  - 例：`canPlayType` が `""` なら「AAC 不可のため飛ばした」と理由を付けて skip します。そうすれば合格の数には混ざりません。
- **JUnit XML**（CI の画面でよく読まれる形）：
  - 一つの testcase の下に `<skipped message="..."/>` があれば「not executed」の扱いになります。
  - 何も下に無ければ合格です。
  - testsuite の `skipped` 属性は、飛ばした数の合計です。
- **気を付ける所**：飛ばした数が 0 より多い時に、CI を「合格」と見せないための手当ては別に要ります。
  - たとえば「AAC の検査は必ず走ること」と決めた channel 'chrome' の project では、skip を失敗として扱う、といった手当てです。
  - Playwright の JUnit reporter が skip を `<skipped/>` で書き出すかは、公式の頁に例がありません（**未確かめ**）。

**元の URL**
- https://playwright.dev/docs/api/class-test
- https://playwright.dev/docs/test-reporters
- https://github.com/testmoapp/junitxml （今は sembi-oss/junitxml に移ったとみられる）

---

**読んだ物**：上に挙げた頁はすべて中を読みました。ただし MDN の「media support issues」の頁は本文が取れず、見出ししか読めていません。Ubuntu 24.04 の説明書は最新の写し（20261129）を読みました。今日の器もこれと同じかどうかは確かめていません。

**読めなかった物**：tsugi.md（見つかりませんでした）、1002 の前の答え（手元にありませんでした）。
