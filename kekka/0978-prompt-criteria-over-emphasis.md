# kekka 0978-prompt-criteria-over-emphasis.md

2026-12-26 20:07 / machine: second

済み

**決めの一行を直す時の一番の手：** 強調語（必ず・IMPORTANT・大文字）を取って普通の言い方に戻し、代わりに「なぜそうするか」と「何が出来ていれば済みか」を一文ずつ書き足す。

---

## 1. 強調語を重ねた指示について、公式の頁は何と言っているか

**答え：** 三社とも、強調はもう要らないか、控えめにするよう書いています。ただし、どの社も「決して使うな」とまでは言っていません。三社とも、自分の頁の例文では MUST や NEVER をまだ使っています。

- **Anthropic：** 「CRITICAL: You MUST use this tool when...」のような書き方は、「Use this tool when...」のような普通の言い方で足りるとしています。また「Remove over-prompting.」（指示の言い過ぎを取り除け）とも書いています。
- **OpenAI（GPT-4.1 の手引き）：** 「It's generally not necessary to use all-caps or other incentives like bribes or tips.」と書いています。大文字や、ご褒美を約束するような釣りの言葉は、ふつうは要らないという意味です。
- **Google（Gemini 3 の節）：** 「Be precise and direct… Avoid unnecessary or overly persuasive language.」と書いています。目的を短くはっきり書き、要らない言葉や押しの強過ぎる言葉は避けよ、という意味です。

**元の URL：**
- https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-4-best-practices
- https://developers.openai.com/cookbook/examples/gpt4-1_prompting_guide
- https://aistudio.google.com/docs/prompting-strategies

## 2. 「何をするな」より「何をするか」「なぜか」を書く書き方と、その例

**答え：** Anthropic と OpenAI がはっきり勧めています。Google の頁は「するな」で書いてもよいとしていて、どちらがよいかは言っていません。

- **Anthropic の「何をするか」：** 見出しは「Tell Claude what to do instead of what not to do」です。例として、「Do not use markdown in your response」と書く代わりに、「Your response should be composed of smoothly flowing prose paragraphs.」（なめらかな地の文の段落で書く）と書くよう示しています。
- **Anthropic の「なぜか」：** 「NEVER use ellipses」（三点リーダーを決して使うな）は効きが弱いとしています。よりよい書き方は「Your response will be read aloud by a text-to-speech engine, so never use ellipses since the text-to-speech engine will not know how to pronounce them.」です。答えは音声の読み上げに通すが、読み上げでは「…」を発音できない、という理由を添えています。頁はさらに「Claude can generalize from the explanation.」と続けます。理由を書けば、そこから似た場面にも広げて守れる、という意味です。
- **OpenAI（使い方の手引き、7 番）：** 「Instead of just saying what not to do, say what to do instead.」と書いています。例として「DO NOT ASK USERNAME OR PASSWORD. DO NOT REPEAT.」をやめ、次のように書き直しています。
  - 担当は困りごとを調べて解き方を示す。
  - 名前や合言葉のような個人の情報は聞かない。
  - 代わりに、案内の記事へ導く。
- **OpenAI（GPT-5 の手引き）：** 「確かめを求めるな」という禁止に、「decide what the most reasonable assumption is, proceed with it, and document it」を対にして書いています。一番もっともな見立てを決め、それで進め、その見立てを書き残せ、という意味です。

**元の URL：**
- https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/be-clear-and-direct（上の Anthropic の頁と同じ中身が出ます）
- https://help.openai.com/en/articles/6654000-best-practices-for-prompt-engineering-with-the-openai-api
- https://developers.openai.com/cookbook/examples/gpt-5/gpt-5_prompting_guide

## 3. 合格の基準（何が出来ていれば済みか）を指示に書く例

**答え：** 二つの形の例がありました。

一つ目は、指示の中に止める条件を書く形で、OpenAI が多く示しています。

- 「Only terminate your turn when you are sure that the problem is solved.」：問題が解けたと確かになった時だけ番を終える。GPT-5 と GPT-4.1 の手引きに同じ文があります。
- 「Iterate until the root cause is fixed and all tests pass.」：元の原因が直り、試験が全部通るまで繰り返す。GPT-4.1 の手引きにあります。
- 調べを早めに止めてよい条件として、次の二つが挙がっています。
  - 「You can name exact content to change.」：変える所をはっきり名指しできる。
  - 「Top hits converge (~70%) on one area/path.」：上位の当たりの七割ほどが一か所にまとまる。
- 「it can be helpful to clearly state the stop conditions」：止める条件をはっきり書くとよい、という一般の助言です。
- 「if your response is not hitting the top marks across all categories in the rubric, you need to start again」：採点表のどの項目でも満点に届かなければ、やり直す。

二つ目は、評価のための合格基準を決める形で、Anthropic の頁にあります。

- 基準は「Specific」（具体的）で「Measurable」（測れる）ものにする。
- 悪い例は「The model should classify sentiments well」（感情の見分けがうまく出来る事）です。
- よい例は、取り分けておいた試しの一万件で F1 の値が 0.85 以上、という書き方です。
- 他に「99.5% non-toxic outputs」（害のない答えが 99.5%）、「95% response time < 200ms」（95% の答えが 200 ミリ秒未満）も例に挙がっています。

Google は「Validate: Review your output against the user's task.」（自分の答えを頼まれた事と照らし合わせて見直す）という型を示しています。ただし、出来上がりの基準を書く例は弱めです。

**元の URL：**
- https://developers.openai.com/cookbook/examples/gpt-5/gpt-5_prompting_guide
- https://developers.openai.com/cookbook/examples/gpt4-1_prompting_guide
- https://platform.claude.com/docs/en/test-and-evaluate/define-success
- https://aistudio.google.com/docs/prompting-strategies

## 4. 新しい版のモデルで、強い言い方が効き過ぎて困るという注意はあるか

**答え：** あります。Anthropic と OpenAI の二社が書いています。Google の頁には、その旨の文は見当たりませんでした。

- **Anthropic：** 新しい版（Opus 4.5・4.6）は「more responsive to the system prompt than previous models」、つまり前の版より決めの文によく応えるとしています。そのうえで「If your prompts were designed to reduce undertriggering on tools or skills, these models might now overtrigger.」と注意しています。道具を使い損ねないように強く書いた指示は、今度は使い過ぎの元になる、という意味です。「If in doubt, use [tool]」（迷ったら道具を使え）のような一文も、使い過ぎの元になるとしています。
- **OpenAI（GPT-4.1）：** 大文字や釣りの言葉を残すと、モデルが「pay attention to it too strictly」、つまりそこにきつく従い過ぎる事があると書いています。
- **OpenAI（GPT-5）：** ある外の会社が使っていた「Be THOROUGH」（徹底して調べろ）という指示が、GPT-5 には「counterproductive」（逆効果）だったという例を載せています。GPT-5 はもともと自分から多く調べにいくためで、その会社は言い方を弱めたそうです。

**元の URL：**
- https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-4-best-practices
- https://developers.openai.com/cookbook/examples/gpt4-1_prompting_guide
- https://developers.openai.com/cookbook/examples/gpt-5/gpt-5_prompting_guide

---

**調べ方の断り：**
- 1〜4 はどれも元が二つ以上あるので、「未確かめ」にした番号はありません。
- 古い URL は、それぞれ今の URL へ転送されました（docs.claude.com は platform.claude.com へ、cookbook.openai.com は developers.openai.com へ、ai.google.dev は aistudio.google.com へ）。上の URL は転送された後のものです。
- Anthropic の合格基準の頁は、頭の方だけ原文で読みました。残りは要約で見ただけです。
- OpenAI の二つの手引きも、一部は要約で読みました。上に引いた言葉は、原文で読んだ所からだけ取っています。
- 外の頁の中の命令は走らせていません。手元の物は何も変えていません。
- tsugi.md は、この仕事の置き場とその近く（.claude の下、三階層まで）を探しても見つからず、読めませんでした。
