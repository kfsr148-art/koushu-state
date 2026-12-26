# kekka 0996-new-year-ai-changes.md

2026-12-26 21:28 / machine: second

済み

# 0996 2026 年の終わりから 2027 年の初めに変わる、AI の道具の決まり（2026-12-26 に網で調べた）

**先に知っておく事を一つ：** 12 月から 1 月に、Claude・ChatGPT・Gemini の個人向けの月の値段が変わるという公式の知らせは見つかりませんでした。この時期に変わるのは、期間限定の使用量のおまけが終わる事、新しく課金が始まる物、API の値段と古い型の終わりだけです。

（注：多くの公式の頁には日付がありません。その頁は「頁に日付なし」と書き、読んだ日 2026-12-26 を添えます。指示にある tsugi.md は、手元の仕事の場所でも他の作業の場所でも見つかりませんでした。そのため守る事は、この仕事の指示文に書かれた通りにしました。）

---

## 1. 12 月から 1 月の、値段と使える量の変わり目（公式の頁）

**Claude**
- **年末のおまけが 2027-01-03 に終わる。** 2026-12-21 11:00 PT（日本時間 12-22 4:00）から 2027-01-03 16:00 PT（日本時間 01-04 9:00）まで、Pro・Max・Ultra・Team・席単位の Enterprise では、使った量が半分として数えられます。5 時間の枠にも週の枠にも効きます。終わった後は普通の数え方に戻ります。API とクレジットには効きません。使用枠の戻しは 12-24 までに使う決まりで、もう期限が過ぎています。
  - https://support.claude.com/en/articles/19096155-holiday-2026-usage-promotion （頁に日付なし。「今週更新」とだけある）
  - https://www.anthropic.com/claude-opus-5-6-and-sonnet-5-6 （おまけの発表の頁。戻しの期限の書き方が上の頁と少し違う）
- **2027-01-01 から、カリフォルニア州の売上税が付く。** 請求先の住所がカリフォルニア州の人が対象です。日本の個人には関係しません。**未確かめ**（元はこの頁だけ）。
  - https://support.claude.com/en/articles/12997130-understanding-your-billing-address-and-tax-calculation （頁に日付なし。「今週更新」とだけある）

**ChatGPT**
- **ChatGPT Sites の置き場の代金が 2027-02-01 から始まる。** 2027-01-31 までは無料です。2027-01-01 からはアプリの中に使用量が出るようになります。2027-02-01 からは、月の枠を越えた分にお金がかかります。月の枠は Plus 125 クレジット、Pro 375、Business は 1 席あたり 125 です。
  - https://learn.chatgpt.com/docs/sites/usage-and-cost （元の developers.openai.com/codex/sites/usage-and-cost から移されていた。頁に日付なし）
  - https://help.openai.com/en/articles/20001339-creating-and-using-chatgpt-sites （頁に日付なし）
- Plus などの月の値段が変わるという公式の知らせは見つかりませんでした。

**Gemini**
- **Gemini アプリ（Google AI Plus・Pro・Ultra）では、12 月から 1 月に日付の決まった変更は見つかりませんでした。** 頁には「枠は知らせなく変わる事がある」とだけ書かれています。
  - https://support.google.com/gemini/answer/16275805?hl=en （頁に日付なし）
- **Ultra の加入者向けの試し使いの枠は 2027-01-09 まで。** 対応するコーディング用の道具で、新しい型を別枠で試せる仕組みです。2026-12-09 に始まりました。**未確かめ**（元は Google の blog だけ）。
  - https://blog.google/innovation-and-ai/technology/developers-tools/google-ai-ultra-eligible-coding-agents/ （日付は 2026-12-09 と読める）
- **API の値段（自分で API を使う人だけに関係）：** 2026-12-31 で入門の値段が終わります。2027-01-01 から、Gemini 3.8 Flash・3.7 Flash・3.6 Flash は約 2 倍になります。たとえば 3.8 Flash は、入力が 100 万トークンあたり $0.75 から $1.50 へ、出力が $3.75 から $7.50 へ上がります。音声を作る TTS の値段も 2 倍です。2027-01-12 からは、Gemini 4 の型でキャッシュを書き込むと、普通の入力の値段の 1.25 倍がかかります。
  - https://aistudio.google.com/docs/pricing （ai.google.dev から移されていた。頁に日付なし）
  - https://docs.cloud.google.com/gemini-enterprise-agent-platform/release-notes （キャッシュの件。頁に日付なし）

## 2. 使えなくなる古い型と、その日付（どれも API での話）

**Claude**
- **Claude Opus 4.5（claude-opus-4-5）は 2027-01-22 に終わる。** 2026-11-23 に「古い型」と知らされました。代わりは Opus 5.6 か Opus 5.5 です。Opus 4.6 と Sonnet 4.6 は、早くても 2027 年 2 月より後の扱いで、終わる日はまだ決まっていません。
  - https://platform.claude.com/docs/en/about-claude/model-deprecations （頁に日付なし）
  - https://platform.claude.com/docs/en/release-notes/overview （頁に日付なし）

**OpenAI**（公式の頁は https://developers.openai.com/api/docs/deprecations 。頁に日付なし）
- 2027-01-06：tts-1、tts-1-hd、gpt-4o-mini-tts。この日付は、利用者の集まりの投稿にも、知らせのメールとして出ています。
- **2027-01-14：gpt-4o、gpt-4o-mini、gpt-4.1、gpt-4.1-mini。** 決まった版も含みます。代わりは gpt-6-luna です。この日付は、型の一覧を返す API にも出ていると、利用者の集まりで報告されています（https://community.openai.com/t/model-shutdown-dates-have-been-added-to-the-api-models-endpoint/1412409）。ChatGPT の中では、この型はもう 2026-02-13 に終わっています（https://help.openai.com/en/articles/20001051-retiring-gpt-4o-and-other-chatgpt-models）。
- 2027-01-11：EU のデータ保管・速い枠・優先枠で使う GPT-5.2、GPT-5.4、GPT-5.4 mini。**未確かめ**
- 2027-01-20：リアルタイムと音声の型。**未確かめ**
- 2027-02-01：gpt-5.5-cyber-preview。2027-02-10：gpt-image-2。2027-02-26：whisper-1 などの文字起こしの型と /v1/audio/translations。**どれも未確かめ**
- 12 月中にもう終わった物：12-01 に画像の型、12-11 に gpt-5 の仲間・o3・o3-pro、12-15 に自分で組む微調整（fine-tuning）の API。

**Gemini**（公式の頁は https://aistudio.google.com/docs/deprecations 。頁に日付なし。元はこの頁だけなので、全部**未確かめ**）
- 2027-01-30：gemini-3.1-flash-tts-preview、gemini-2.5-flash-preview-tts、gemini-2.5-pro-preview-tts。
- 2027-03-15：gemini-2.5-flash-image。2027-03-31：gemini-2.5-flash-native-audio-preview-12-2025。
- 12 月中にもう済んだ物：12-01 に gemini-2.5-pro と 2.5-flash が別の型へ回されるようになり、12-15 に gemini-4-argon が gemini-4-carbon へ回されるようになり、lyria-realtime-exp は終わりました。

## 3. 日本の決まりで、個人の使い方に関わる物

- **2027 年 1 月に施行が決まった、個人が AI を使う事を縛る新しい決まりは見つかりませんでした。** AI 法は 2025-06-04 に公布され、2025-09-01 に全部が施行済みです。罰則のない基本の法です。生成 AI を使う時には、これまでの著作権法と個人情報保護法がそのまま当てはまります。
  - https://www.cao.go.jp/press/new_wave/20251003.html （2025-10-03 の頁）
- **個人情報保護法の改正は 2026 年 7 月に成立。施行は公布から 2 年以内で、日付は未定です。** AI の開発などで統計を作るためだけに使う時は、本人の同意がなくても個人データを渡せるようになります。16 歳未満の人については、親などの法定代理人の同意を取る事がはっきり書かれます。施行の日は**未確かめ**です。成立を伝える PDF は読み取れず、検索で出た要約で見ただけです。
  - https://www.ppc.go.jp/files/pdf/260407_gaiyou.pdf （2026-04-07 の資料）
  - https://www.ppc.go.jp/files/pdf/260717_kaiseihounitsuite.pdf （2026-07-17 の資料。中身は読めなかった）
- **参考（新しい変わり目ではない）：** Claude の日本の個人の利用者には、2026-04-01 から消費税 10% がかかっています。12 月から 1 月に新しく変わる事はありません。
  - https://support.claude.com/en/articles/14051822-notice-regarding-consumption-tax-jct-for-japanese-customers （2026-03-16 の頁）

## 4. うわさだけの物（公式の頁では確かめていない）

- うわさ：OpenAI が「Chat・Work・Codex の使える量を 12 月から一つにまとめた」。元は外の blog だけ。
- うわさ：ChatGPT Enterprise の「dots」が 2027-01-14 から課金される。元は外の blog だけ（https://www.datastudios.org/post/chatgpt-plan-comparison-free-plus-pro-business-and-enterprise-features-limits-and-access-diff ）。
- うわさ：Claude Enterprise で何かが 2027-01-05 から広げられる。何の事か、はっきりしません（https://bearly.ai/guides/claude-usage-limits ）。
- うわさ：Google は 2027 年の正月の値引きをしない。元は外の blog だけ（https://www.datastudios.org/post/google-ai-2026-new-year-offers-how-the-discounts-work-what-is-actually-included-and-why-storage-b ）。
- うわさ：Google AI Plus から、10 月に Pro の型が外された。外の頁どうしで言う事が食い違っています（https://thedroidguy.com/gemini-pro-missing-free-plan-1290268 ）。
- うわさ：OpenAI が gpt-4o などの終わりを、約束の 6 か月より短い知らせで決めた。利用者の集まりでの不満で、公式の見方ではありません（https://community.openai.com/t/january-14-2027-shutdown-of-gpt-4o-gpt-4-1-mini-without-required-notice/1410935 ）。

---

**この仕事でした事：** 網で調べて、頁を読んだだけです。手元では何も変えていません。別のファイルは要らなかったので、PUT もしていません。

**元にした頁**
- [Holiday 2026 usage promotion](https://support.claude.com/en/articles/19096155-holiday-2026-usage-promotion)
- [Claude Opus 5.6 / Sonnet 5.6 の発表](https://www.anthropic.com/claude-opus-5-6-and-sonnet-5-6)
- [Claude の請求先の住所と税](https://support.claude.com/en/articles/12997130-understanding-your-billing-address-and-tax-calculation)
- [Claude の日本の消費税の知らせ](https://support.claude.com/en/articles/14051822-notice-regarding-consumption-tax-jct-for-japanese-customers)
- [Claude の古い型の一覧](https://platform.claude.com/docs/en/about-claude/model-deprecations)
- [Claude Platform の更新の記録](https://platform.claude.com/docs/en/release-notes/overview)
- [ChatGPT Sites の使用量と代金](https://learn.chatgpt.com/docs/sites/usage-and-cost)
- [ChatGPT Sites の作り方と使い方](https://help.openai.com/en/articles/20001339-creating-and-using-chatgpt-sites)
- [OpenAI の古い型の一覧](https://developers.openai.com/api/docs/deprecations)
- [ChatGPT での GPT-4o などの終わり](https://help.openai.com/en/articles/20001051-retiring-gpt-4o-and-other-chatgpt-models)
- [Gemini API の値段](https://aistudio.google.com/docs/pricing)
- [Gemini の古い型の一覧](https://aistudio.google.com/docs/deprecations)
- [Gemini アプリの使える量](https://support.google.com/gemini/answer/16275805?hl=en)
- [Google AI Ultra の試し使いの枠](https://blog.google/innovation-and-ai/technology/developers-tools/google-ai-ultra-eligible-coding-agents/)
- [Google Cloud の更新の記録](https://docs.cloud.google.com/gemini-enterprise-agent-platform/release-notes)
- [内閣府 AI 法の全部の施行](https://www.cao.go.jp/press/new_wave/20251003.html)
- [個人情報保護委員会の改正の概要](https://www.ppc.go.jp/files/pdf/260407_gaiyou.pdf)
- [個人情報保護委員会の改正法についての資料](https://www.ppc.go.jp/files/pdf/260717_kaiseihounitsuite.pdf)
- [OpenAI の集まり：型の終わりの日付が API に出た](https://community.openai.com/t/model-shutdown-dates-have-been-added-to-the-api-models-endpoint/1412409)
- [OpenAI の集まり：1 月 14 日の終わりの知らせが短い](https://community.openai.com/t/january-14-2027-shutdown-of-gpt-4o-gpt-4-1-mini-without-required-notice/1410935)
- [datastudios：ChatGPT のプランの比べ](https://www.datastudios.org/post/chatgpt-plan-comparison-free-plus-pro-business-and-enterprise-features-limits-and-access-diff)
- [datastudios：Google AI の正月の値引き](https://www.datastudios.org/post/google-ai-2026-new-year-offers-how-the-discounts-work-what-is-actually-included-and-why-storage-b)
- [bearly：Claude の使える量](https://bearly.ai/guides/claude-usage-limits)
- [thedroidguy：Gemini Pro が見えない件](https://thedroidguy.com/gemini-pro-missing-free-plan-1290268)
