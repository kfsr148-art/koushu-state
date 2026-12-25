# kekka 0083-faster-whisper-japanese-tts.md

2026-12-25 21:24 / machine: second

済み

一番気をつける所：Whisper には、聞いた音より「ありそうな語」を書いてしまう癖があります。わざと読みを一語変えた声でも、元の正しい語が出てくることがあります。この癖について、数で測った論文は見つかりませんでした。なので結果が元の文と合っても、読み違いが無かったとは言えません。

## 1. small・medium の日本語の誤り率（CER）
- 何も学ばせ足していない素の Whisper では、small の CER は CommonVoice 8.0 で 15.26、JSUT で 14.22、ReazonSpeech で 34.29 です。medium は 11.34、9.87、29.56 で、どの組でも medium の方が誤りが少ないです。数は Kotoba-Whisper の説明頁にある表からです（元が一つで、未確かめ）。https://huggingface.co/kotoba-tech/kotoba-whisper-v1.0/blame/main/README.md
- 日本語で学ばせ足した small は CommonVoice 11 で CER 約 8.6 です。こちらは素の small とは比べられません。https://huggingface.co/vumichien/whisper-small-ja
- 同じく学ばせ足した medium は CommonVoice 11 で約 5.6、FLEURS で約 8.0 です。https://huggingface.co/vumichien/whisper-medium-jp
- faster-whisper は中身は同じ Whisper を速く動かす物で、公式の頁には速さの数しか無く、CER の数はありません。int8 にして誤りがどれだけ増えるかの公式の数も見つかりませんでした（未確かめ）。https://github.com/SYSTRAN/faster-whisper
- 合成した声で：読み上げソフトの声を Whisper で文字に戻し、元の文との CER で聞き取りやすさを測るのは、広く使われている確かめ方です。ある論文は Whisper-base で日本語の CER を出しています。https://arxiv.org/pdf/2505.17320v1
- 合成した声で：Whisper-medium で文字に戻し、CER が 0.1 を超えた物を人が全部聞き直した例があります。数や金額は、表記の揃え方の違いで誤りに数えられやすいと書かれています（元が一つで、未確かめ）。https://arxiv.org/pdf/2506.07646v1
- 日本語の CER は「抜け」（書かれずに落ちた字）が多くて高くなりやすい、という報告があります（未確かめ）。https://arxiv.org/pdf/2609.11772
- 合成した声で small の日本語 CER を出した数は見つかりませんでした（未確かめ）。

## 2. 元の文に寄せて「正しく」書いてしまう癖と、弱める設定
- 子どもの英語の学び手の声で、Whisper-large は実際に言った形でなく、言いたかったはずの正しい形を書くことが多い、という報告があります。誤りを残すように学ばせ直した型まで作られています。https://arxiv.org/pdf/2406.03235 ・ https://huggingface.co/Transducens/error-preserving-whisper
- 発音の誤りを見つける用途では、Whisper は誤った音を似た音の正しい語に置き換えがちで、この用途には向かない、という卒業論文があります（元が一つで、未確かめ）。https://home.cltl.labs.vu.nl/static/data/theses/thesis_Furong_Zou_2024.pdf
- 素の Whisper は言いよどみを書かず、「言うつもりだった文」に近い形で書く、という論文があります。https://arxiv.org/html/2506.04076v2
- initial_prompt に語を並べると、その書き方に引っ張られます（OpenAI の公式の手引き）。見分けを確かめたいなら、元の文や珍しい語を initial_prompt に入れないのが筋です。https://developers.openai.com/cookbook/examples/whisper_prompting_guide
- condition_on_previous_text を False にすると、前に書いた字を引きずらなくなります。主に幻の文や繰り返しへの対策として勧められています。https://github.com/openai/whisper/discussions/679
- temperature を 0 だけにすると、うまく行かなかった時に温度を上げてやり直す仕組みが止まります。その分、勝手な語が出にくくなると言われます。https://community.openai.com/t/how-to-avoid-hallucinations-in-whisper-transcriptions/125300
- beam の幅：決まった値は 5 です。幅を広げるほど、言葉としてありそうな並びが選ばれやすくなる、という理屈はあります。ただ、読み違いの見分けで比べた数は見つかりませんでした（未確かめ）。https://raw.githubusercontent.com/SYSTRAN/faster-whisper/master/README.md
- word_timestamps=True にすると、語ごとの時刻と確からしさ（probability）が出ます。変えた語だけ確からしさが低くないかを見る足しにはなります。ただ、それで見分けが強くなるという言い分は見つかりませんでした（未確かめ）。https://github.com/SYSTRAN/faster-whisper
- 文字に戻さずに音そのものの見込み（Whisper の確からしさの数）を併せて使う方が誤りを拾える、という論文があります（元が一つで、未確かめ）。https://aclanthology.org/2026.nlp4call-1.8.pdf

## 3. かなに揃える道具の、珍しい語の読みの当たり外れ
- pykakasi は KAKASI の辞書が元で、UniDic から名詞と形容詞を足しています。公式の頁に、読みの当たり率の数はありません。https://pypi.org/project/pykakasi
- SudachiPy の辞書は UniDic と NEologd が元です。人や物の名の読みもよく当たる、という使った人の声はありますが、測った数はありません（未確かめ）。https://dev.to/seaturt1e/kanjiconv-a-python-conversion-library-for-converting-kanji-to-kanaromanized-text-supporting-eem
- UniDic は合わさった語や名の多くをわざと載せていません。MeCab と UniDic で読みを外す語の例も挙がっています。https://arxiv.org/pdf/2009.09679.pdf
- MeCab と UniDic で話し言葉の記録を区切った研究では、新しい版ほど誤りは減りました。それでも名や代名詞では誤りが多く残っています。https://core.ac.uk/download/490660017.pdf
- Open JTalk 系（pyopenjtalk）は、辞書に無い語を間（ポーズ）として扱ってしまうことがあります（未確かめ）。https://docs.rs/crate/haqumei/0.8.0
- 三つの道具を珍しい語で並べて比べた数は見つかりませんでした。麻雀の用語のような語は、どの道具も外す前提で、読みの表を自分で持つ方が安全です（推し量りで、未確かめ）。https://aclanthology.org/2025.paclic-1.44.pdf

## 4. 短い声で頭や終わりが切れる・無音を足すと良くなるか
- Whisper は声をいつも 30 秒の枠に揃えてから聞きます（足りない分は無音で埋めます）。2〜10 秒の声でも、この形のまま扱われます。https://github.com/huggingface/transformers/issues/30740
- 0.7 秒くらいより短い声では、幻の文を書きやすい、という論文があります。https://arxiv.org/html/2501.11378v1
- faster-whisper の vad_filter（無音を切る仕組み）は、決まりでは切りです。入れても、2 秒より長い無音しか取らない控えめな設定です。https://raw.githubusercontent.com/SYSTRAN/faster-whisper/master/README.md
- 無音を切る仕組みで、語が途中で欠けたという声があります。短い声では vad_filter を切っておく方が無難です（未確かめ）。https://github.com/snakers4/silero-vad/discussions/441
- 終わりに無音が無いと最後の数語が落ちる、という報告があります。ただしこれは Whisper ではない別の物の話です（未確かめ）。https://discuss.ai.google.dev/t/gemini-3-5-transcribe-drops-the-last-2-3-words-when-audio-ends-without-trailing-silence/197164.md
- 頭の語の時刻がずれるのを減らすために、各区切りの前に詰め物を足す設定を持つ道具があります（stable-ts の gap_padding）。https://www.huggingface.co/rpayanm/stable-ts
- 頭や終わりに無音を足すと faster-whisper で良くなる、と確かめた公式の頁や論文は見つかりませんでした。頭と終わりに 0.3〜0.5 秒くらいの無音を足す試しは安上がりですが、それで良くなるという裏付けはありません（未確かめ）。

この紙は読むだけなので、手元の物は何も変えず、何も入れていません。足しの紙も作っていません。
