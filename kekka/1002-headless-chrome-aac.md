# kekka 1002-headless-chrome-aac.md

2026-12-26 22:25 / machine: second

済み

…雲の検査で m4a（AAC）が鳴らない件を、Playwright・GitHub・MDN・Chromium の公開の頁で調べた結果です（手元では何も変えていません。外の頁の命令は走らせていません。tsugi.md は手元で見つからなかったので、頼みの文の決まりに沿って書きました）。

## 1. 同梱の Chromium が AAC を解けない事の公式の記述

**答え**
- Playwright の公式の頁（Browsers）にこう書いてあります。「Chromium does not have all the codecs that Google Chrome or Microsoft Edge are bundling」。続けて「If your site relies on this kind of codecs (which is rarely the case), you will also want to use the official channel」とあり、こうした codec が要る時は channel（chrome など）を使うよう勧めています。ただしこの頁は AAC・H.264 の名を挙げていません。
- Chromium の公式の頁（audio-video）は、AAC と H.264 を「Proprietary（Limited to Google Chrome）」として並べています。Chromium の開発の場の話では、これは作る時の設定（`proprietary_codecs=true`、`ffmpeg_branding="Chrome"`）で決まり、走らせてから切り替える事はできません。
- 注意（今の版では食い違いがあります）：Playwright は 1.57（2025年11月）から、同梱の物を素の Chromium ではなく **Chrome for Testing** にしたとされています。これは公式の release notes の 1.57 の項にあるとの事ですが、頁が長くて原文の所まで読み切れておらず、第三者の記事でしか確かめていません。
  - headed では `chrome` を使い、headless では `chrome-headless-shell` を使います。
  - Linux arm64 は 1.63 から同じ作りになりました。こちらは release notes の原文で確かめました。
- Chromium の 2023年9月の変更に「Enable proprietary codecs for Google Chrome for Testing」があります。ただ、headless で使う **chrome-headless-shell にも AAC が入っているかは、どこにも書いてありませんでした（未確かめ）**。Browsers の頁は今も「open source Chromium builds」と書いたままで、release notes と合っていません。
- まとめると、「headless の同梱の物で AAC が鳴らない」という今の症状は公式の記述と合っています。ただ、今の版でどこまでがそうなのかは、自分の雲で確かめるしかありません。

**元の URL**
- https://playwright.dev/docs/browsers
- https://www.chromium.org/audio-video/
- https://groups.google.com/a/chromium.org/g/chromium-dev/c/Qh49e3wcyKM
- https://chromium.googlesource.com/chromium/src/+/a242368ef321d4a1974999434084347ffcc085fd
- https://playwright.dev/docs/release-notes（1.63 の項は原文で確認。1.57 の項は読み切れず）
- https://github.com/microsoft/playwright/pull/38267/files

## 2. channel に chrome を選んだ時、GitHub の ubuntu の器に初めから入っているか。版の違いで起きる事

**答え**
- **入っています。** runner-images の Ubuntu 24.04 の一覧（Image Version 20261129.29.1）の「Browsers and Drivers」に、次の三つがあります。
  - Google Chrome 158.0.8127.88
  - ChromeDriver 158.0.8127.88
  - Chromium 158.0.8127.0

  `ubuntu-latest` が 24.04 を指すと書いた元がありますが、一覧には 26.04 もあり、指す先が変わっているかもしれません（未確かめ）。
- 版の違いで起きる事：
  - **器は週ごとに替わります。** README に「We typically deploy weekly updates」とあり、器の中の Chrome の版も、知らない間に週ごとに変わります。
  - **Playwright が受け持つのは Stable と Beta だけです。** 「the current Playwright version will support Stable and Beta channels」とあります。古い Playwright のまま新しい Stable の Chrome を使うと、受け持ちの外になる事があります。そこで何が壊れるかの具体例は見つけていません（未確かめ）。
  - **`npx playwright install` は今の Chrome を上書きします。** 頁には「installed at the default global location ... overriding your current browser installation」とあります。器に初めから入っている Chrome が別の版に置き換わるので、版を固めたいのか、器の物に任せるのかを決めておくと、後で版の違いを追いやすくなります。
  - **headless の作りが違います。** channel が chrome の時は、Chrome の「新しい headless」（headed に近い作り）で動きます。同梱の物の headless は別の物（chromium headless shell）です。つまり channel を替えると、codec だけでなく headless の作りそのものが替わります。
  - その日に実際に使った版は、検査の記録の「Set up job」の所で見られます。これは検索の結果の記述で、元は一つです（未確かめ）。

**元の URL**
- https://github.com/actions/runner-images/blob/main/images/ubuntu/Ubuntu2404-Readme.md
- https://github.com/actions/runner-images/blob/main/README.md
- https://playwright.dev/docs/browsers

## 3. 鳴らせるかを頁の中で確かめる方法と、その当てにならない所

**答え**

調べる方法は次の四つです。
- **`audio.canPlayType('audio/mp4; codecs="mp4a.40.2"')`**
  - 返る値は三つです。`""`（鳴らせない）、`"maybe"`（実際に鳴らすまで分からない）、`"probably"`（たぶん鳴らせる）。
  - codecs を付けないと、たいてい `"maybe"` しか返りません。MDN の例でも `canPlayType("video/mp4")` は "maybe" です。
- **`navigator.mediaCapabilities.decodingInfo({type:'file', audio:{contentType:'audio/mp4; codecs="mp4a.40.2"'}})`**
  - MDN は、canPlayType に代わる、より詳しい方法として挙げています。返った結果の `supported` を見ます。
- **実際に解いてみる。** m4a を fetch して `AudioContext.decodeAudioData()` が通るかを見るか、`<audio>` に読ませて `error`（MEDIA_ERR_SRC_NOT_SUPPORTED）が出るか、`loadedmetadata` まで行くかを見ます。この方法は公式の頁で確かめた物ではなく、私の知識による勧めです（未確かめ）。

当てにならない所は次の通りです。
- `"maybe"` も `"probably"` も、鳴る事の約束ではありません（MDN の定義のとおりです）。
- canPlayType と decodingInfo の答えが食い違った例があります。canPlayType が "probably" を返したのに decodingInfo は false を返した、という Chromium の開発の場の報告です。逆に、実際には鳴るのに canPlayType が空の文字を返した、という WebKit の不具合の報告もあります。
- 次の二つは私の知識で、元で確かめていません（未確かめ）。
  - headless には音を出す先がありません。そのため「解けた・時間が進んだ」は確かめられても、「本当に音が出た」は頁の中からは分かりません。
  - 自動で鳴らす事を止める決まり（autoplay の決まり）があるので、`play()` が NotAllowedError で断られる事があります。これは codec が無いせいではないので、分けて見る必要があります。

**元の URL**
- https://developer.mozilla.org/en-US/docs/Web/API/HTMLMediaElement/canPlayType
- https://developer.mozilla.org/en-US/docs/Web/API/MediaCapabilities_API
- https://developer.mozilla.org/docs/Web/API/MediaCapabilities/decodingInfo
- https://groups.google.com/a/chromium.org/d/msg/blink-dev/aXYvQ01tMhw/my-groups
- https://bugs.webkit.org/show_bug.cgi?id=229799

## 4. 音の検査で「飛ばした」と「合格」を分けて出す、よく使われる形

**答え**
- **Playwright Test：`test.skip(条件, '理由')`**
  - 条件が真の時だけ飛ばします。条件には fixture（たとえば browserName）も使えます。
  - 飛ばした検査は中身が走らず、結果は passed ではなく **skipped** として数えられます（class-testrun の頁にある記述です）。
  - 理由は annotation（type と description）として残り、reporter から読めます。HTML の報告にも出ます。
  - 1.65 からは、`test.skip()` などに渡せるのは description だけで、それが annotation に記録されます。
  - 使い方としては、頁の中で 3 の確かめを先に行い、AAC が使えない時は `test.skip(true, 'AAC not supported in this browser')` で飛ばします。そうすれば「鳴らなかったのに合格」にはなりません。
- **TAP の決まり：`ok N - # SKIP 理由`**
  - 飛ばした数として数え、失敗とはしません。決まりの原文に「the test is counted as a skipped test」とあります。
  - TAP の外の物でも、「合格・失敗・飛ばし」の三つを分けるのは同じ考え方です。
- **JUnit の XML：`<testcase>` の中に `<skipped/>` を置く**
  - 広く使われている形ですが、Playwright の JUnit 出力がこの形で出すか、理由まで書くかは公式の頁に書いてありませんでした（未確かめ）。
- **よく見る組み合わせ（私の勧めで、決まった元はありません。未確かめ）**
  - 同梱の物の検査では AAC の所を「理由付きの skipped」にします。
  - channel が chrome の検査では、同じ所を飛ばさずに必ず走らせます。そちらで飛ばしが出たら失敗として扱います（たとえば環境変数で「飛ばし禁止」にします）。
  - こうすると、飛ばしたまま誰も気づかない事を防げます。

**元の URL**
- https://playwright.dev/docs/test-annotations
- https://playwright.dev/docs/api/class-testrun
- https://playwright.dev/docs/release-notes（1.65 の項）
- https://playwright.dev/docs/test-reporters（JUnit で飛ばしをどう出すかは書いていない）
- https://testanything.org/tap-version-14-specification.html
