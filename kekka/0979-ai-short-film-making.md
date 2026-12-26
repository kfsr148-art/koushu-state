# kekka 0979-ai-short-film-making.md

2026-12-26 20:04 / machine: second

済み

# 0979 一人で AI の短い映画を作る人の、作り方と道具（網で調べた結果）

**一分の作品に何時間か：公開されている例では約3〜30時間です。よくある値は一分あたり約7〜13時間で、三分の作品なら20〜40時間になります。**（一番少ない例は21分の連続物で65時間、一分あたり約3時間。一番多い例は約8分の受賞作で、1日17時間を約2週間続けて一分あたり約30時間。後者はこちらで計算した概算です。）

前置き：
- 見つかった元の多くは、道具を売る会社の記事でした。数字はその会社の言い分として読んでください。
- 「機械の名」は手元の計算機の名前の意味と受け取り、道具（製品）の名前は書いています。人の名前は省きました。
- tsugi.md は手元で見つからなかったので、紙に書かれた決まりに従いました。手元では何も変えていません。

---

## 1. 作る段の分け方（話・絵・動き・声・つなぎ）

**答え：** どの元も、ほぼ同じ五つの段に分けています。

| 段 | 中身 | よく名前が出る道具 | 三分作品での時間の目安 |
|---|---|---|---|
| 話 | 筋書きを書き、場面ごとに分けて、撮る順の表（ショット表）を作る | Claude など対話型の AI、または自分で書く | 2〜4時間（準備全体で3〜5時間） |
| 絵 | 先に人物の設定画と場所の絵を作り、そのあと場面ごとの絵を作る | GPT Image 2、FLUX、Midjourney、Nano Banana | 6〜10時間 |
| 動き | 絵から動画を作る。一つは3〜8秒ほど。三分で30〜50本 | Seedance 2.0/2.5、Kling、Runway、LTX。ComfyUI で組む人もいる | 4〜15時間 |
| 声・音 | 語り、台詞、効果音、音楽 | ElevenLabs（声・効果音）、Suno・Udio（音楽） | 2〜6時間 |
| つなぎ | 編集、色合わせ、高画質化、字幕 | DaVinci Resolve（無料）、CapCut、Premiere。高画質化は Topaz、字幕は Whisper | 4〜10時間 |

- **大事な点1：** 話と撮る順の表を飛ばすことが、場面がばらばらに見える一番の原因だと書かれています。
- **大事な点2：** 声を先に作ると、台詞の実際の長さに合わせて編集できます。
- **大事な点3：** 長い作品では、生成した物を「見比べて選ぶ」時間と編集の時間が、生成そのものより長くかかります。
- 2026年の受賞作で道具を明かしている例：約8分の大賞作（Grok・Nano Banana・Seedance・音楽は Suno）、ComfyUI と Kling で作った作品、LTX で作った白黒の短編。

元の URL：
- https://www.mindstudio.ai/blog/ai-one-person-short-film-production-seedance-elevenlabs
- https://www.mindstudio.ai/blog/ai-filmmaking-cost-breakdown-2026/
- https://dreamina.capcut.com/resource/how-to-make-ai-short-film
- https://higgsfield.ai/@frank_houbre/blogs/how-much-does-an-ai-animated-episode-cost-real-numbers
- https://blog.designhero.tv/best-ai-short-films-2026/

---

## 2. 同じ登場人物の見た目を最後まで崩さない工夫

**答え：**
1. **動画を作る前に人物の設定画を作って固定する。** 正面・横・斜め・後ろ・顔のアップを一枚に並べ、顔・髪・服・持ち物を決めます。四案ほど作って一つ選び、それ以後は変えません。
2. **見た目が変わる場面ごとに設定画を分ける。** 着替えや怪我などがあるなら、一枚の設定画で通さず場面ごとに作ります。これを怠るのが途中で崩れる一番の原因だそうです。場所も場所ごとに設定画を作ります。
3. **絵の作風を決めた同じ文を、毎回の指示の後ろに付ける。** 光と色の決まりも書いておきます。雰囲気が変わると人物の見え方まで変わるためです。
4. **同じ種（シード）を使い回す。**
5. **声の設定を人物ごとに固定する。**
6. **最後に全部の場面の色をそろえる。**
7. **場面ごとに、どの設定画を使ったかを記録する。** 一人だけのアップは崩れにくく、引きの動きの多い場面は作り直しが増えます。
8. 短い作品なら、人物専用に追加学習（LoRA）をしなくても設定画だけで足りるという意見が多いです。ただしこれは道具を売る会社の例です。
9. 長い作品で人物を保つのは、2026年の初めの時点でもまだ難しく、手で直す必要があるとも書かれています。

元の URL：
- https://invideo.io/faq/how-do-you-create-a-character-reference-sheet-for-ai/
- https://invideo.io/faq/what-is-the-per-beat-character-sheet-method-for-ai/
- https://hackernoon.com/how-to-keep-an-ai-characters-face-consistent-across-different-scenes
- https://www.mindstudio.ai/blog/ai-one-person-short-film-production-seedance-elevenlabs
- https://higgsfield.ai/@frank_houbre/blogs/how-much-does-an-ai-animated-episode-cost-real-numbers
- https://www.capcut.com/create/ai-character-consistency-long-form-video-early-2026

---

## 3. 掛かった時間とお金を公開している例

**答え：**

**(a) 21分のアニメ連続物の一話（一人で制作）：65時間、1,852ドル**
- 一分あたり約3時間、約88ドルです。使わなかった生成分も含みます。
- 6〜8秒の場面が約180。普通の場面は3〜5回作り直し、8秒の動画1回で約2.5〜5.8ドル。
- 一番時間を取ったのは、生成した物を見て選ぶ作業と編集でした。
- **未確かめ**（元は作った本人の記事一つだけです）

**(b) 三分の物語の短編（目安としての例）：20〜40時間、約75〜175ドル**
- 現実的な所は80〜130ドルで、一番大きい出費は動画の生成（48〜120ドル）です。
- お金を抑えるには、一つの場面の作り直しを3回までにすると良いと書かれています。
- 同じ会社の二つの記事で数字はそろっていますが、別の会社の元はないので **未確かめ** です。

**(c) 約8分の受賞作（2026年の AI 映画祭の大賞）：時間だけ公開**
- 俳優も裏方もなしの一人で、約2週間。一日17時間ほど働いたと報じられています。
- お金は公開されていません。
- 約2週間という点は二つの報道で一致しています。17時間という点は一つの報道だけです。

**(d) 道具を売る会社がまとめた実例：総額750〜5,000ドル、一分あたり315〜750ドル**
- 70秒の作品が2日で750ドル、三分のアニメが二人で2日など。
- 生成した物のうち実際に使えるのは約25%、と見込んでおくよう勧めています。
- 宣伝の記事一つだけなので **未確かめ** です。

元の URL：
- (a) https://higgsfield.ai/@frank_houbre/blogs/how-much-does-an-ai-animated-episode-cost-real-numbers
- (b) https://www.mindstudio.ai/blog/ai-filmmaking-cost-breakdown-2026/
- (b) https://www.mindstudio.ai/blog/ai-one-person-short-film-production-seedance-elevenlabs
- (c) https://www.hollywoodreporter.com/movies/movie-features/ai-films-face-mother-love-robert-gaudette-runway-1236624039/
- (c) https://letsdatascience.com/news/runway-showcases-ai-generated-shorts-to-packed-audience-3825c8ad
- (d) https://invideo.io/faq/how-long-does-it-take-to-make-an-ai-short-film/
- (d) https://invideo.io/blogs/ai-film-production-cost/

---

## 4. 簡単な絵と声だけでも評判が良かった作品の例

**答え：** はっきり「絵は簡単なのに評判が良かった」と書いた元は少なく、**全体として未確かめ** です。近い例は次のとおりです。

- **ほぼ止まった絵だけで作った、暗い未来の SF 短編：** AI らしい質感を隠さず、それを活かした手本として紹介されています。同じ紹介では、語り・音楽・見やすい字幕が感情の大部分を運ぶ、と勧めています。
  - **未確かめ**（元は一つだけ）。
  - https://scriptlyai.app/blog/best-ai-short-films-to-watch
- **中国の26分の AI 短編（昔の妖怪の話を人の話に置き換えたもの）：** 初めは見た目で話題になりましたが、見る人の関心は次第に話の中身へ移りました。感想では「祖父母や子ども時代を思い出した」という声が多かったそうです。絵が簡単な作品ではありません。
  - **未確かめ**（元は一つだけ）。
  - https://www.globaltimes.cn/page/202608/1369011.shtml
- **反対の傾向（評判を落とす側）：** 映画祭の審査員は、声が機械っぽかったり音の混ぜ方が悪かったりすると見る人が冷める、と書いています。つまり簡単な絵で作るなら、声と音の出来が評判を分けます。
  - **未確かめ**（元は一つだけ）。
  - https://www.indiewire.com/features/commentary/what-i-learned-watching-6-hours-gen-ai-short-films-reply-ai-1235206110/
- **AI の映画祭を見に行った人の報告：** 疑っていたが、客席は気に入っていた、という内容です。
  - **未確かめ**（元は一つだけ）。
  - https://goodfest.westfield.com/2026/06/i-went-to-an-ai-film-festival-i-was-skeptical-but-the-crowd-loved-it/

この番号は元が薄いので、続きを調べるなら作品名を決めて、作った人自身の制作記録を探すのがよいと思います。
