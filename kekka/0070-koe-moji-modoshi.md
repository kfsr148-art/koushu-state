# kekka 0070-koe-moji-modoshi.md

2026-12-25 16:56 / machine: second

済み

推す一つと訳：faster-whisper の small を CPU・int8 で動かし、言語は ja に決め打ちにするのを推す。訳は四つある。CPU で int8 が使えると公式に書いてある。m4a を ffmpeg なしで読める。型は Hugging Face から自動で落ちるので、キャッシュに入れやすい。日本語の確かさを上げたい時は、同じ書き方のまま kotoba-whisper の faster-whisper 版に差し替えられる。

## 1. 候補三つ

### whisper.cpp
- CPU だけで動かす事ができると、README の機能一覧に書いてある。 https://github.com/ggml-org/whisper.cpp
- 型の大きさは tiny 75 MiB、base 142 MiB、small 466 MiB。tiny・base・small には量子化版（q5_0）が表に無い。 https://github.com/ggml-org/whisper.cpp/tree/master/models
- 動かす時のメモリの目安は tiny 約 273 MB、base 約 388 MB、small 約 852 MB。 https://github.com/ggml-org/whisper.cpp
- 例の道具（whisper-cli）は 16bit の WAV しか読めない。m4a は先に `ffmpeg -i in.m4a -ar 16000 -ac 1 -c:a pcm_s16le out.wav` で直す。 https://github.com/ggml-org/whisper.cpp
- 言語の決め打ち（-l）と前置きの文（--prompt）は、README からは確かめられなかった。未確かめ（`whisper-cli -h` で見る）。 https://github.com/ggml-org/whisper.cpp
- 日本語の短い声での確かさは、頁に書かれていない。未確かめ。 https://github.com/ggml-org/whisper.cpp

### faster-whisper
- `WhisperModel(size, device="cpu", compute_type="int8")` と書けば CPU で動く。8bit の量子化は CPU と GPU の両方で効く。 https://github.com/SYSTRAN/faster-whisper
- 速さの例：small 型を CPU（8 スレッド）で、約 13 分の声に掛けた場合。
  - int8 は 1分42秒、メモリ 1477MB。
  - fp32 は 2分37秒。
  - 同じ表で whisper.cpp の fp32 は 2分05秒、本家の whisper は 6分58秒。

  ここから、1〜5 秒の声なら一本あたりの文字起こしは数秒以内と見込める。ただし型を読み込む時間は別で、これは見込みにすぎない。 https://github.com/SYSTRAN/faster-whisper
- 声は PyAV で読むので、機械に FFmpeg を入れなくてよい。Python は 3.9 以上が要る。 https://github.com/SYSTRAN/faster-whisper
- 型は Hugging Face Hub から自動で落ちる。どこに溜まるかは README に書かれていない。未確かめ。 https://github.com/SYSTRAN/faster-whisper
- 日本語の短い声での確かさは、頁に書かれていない。未確かめ。 https://github.com/SYSTRAN/faster-whisper

### kotoba-whisper v2.0（日本語に強いと書かれた物）
- large-v3 を元に、日本語向けに軽く作り直した型。大きさは 756M（約 0.8B）で、large-v3 より 6.3 倍速いと書いてある。 https://huggingface.co/kotoba-tech/kotoba-whisper-v2.0
- 文字の誤り率（CER）を、三つの試しの組で比べた結果（少ないほど良い）。

  | 試しの組 | kotoba-whisper v2.0 | large-v3 |
  |---|---|---|
  | CommonVoice8 | 9.2 | 8.5 |
  | JSUT | 8.4 | 7.1 |
  | ReazonSpeech | 11.6 | 14.9 |

  CommonVoice と JSUT では large-v3 の方が良い。 https://huggingface.co/kotoba-tech/kotoba-whisper-v2.0
- 使ってよい条件は apache-2.0。CPU 向けの書き方（GPU が無ければ cpu を使う）は例にあるが、CPU での速さは書かれていない。 https://huggingface.co/kotoba-tech/kotoba-whisper-v2.0
- faster-whisper 用の型と whisper.cpp 用の型があると書いてある。その二つの頁は開いていないので、未確かめ。 https://huggingface.co/kotoba-tech/kotoba-whisper-v2.0
- 型が大きく、small 型より重い。何秒掛かるかは書かれていない。未確かめ。

### 参考：ReazonSpeech
- k2 版は 159M で、sherpa-onnx を使う。「速くて確か」と書いてあるが、数字は無い。CPU で動くかも書いていない。未確かめ。 https://github.com/reazon-research/ReazonSpeech

### 参考：本家の whisper
- 大きさは tiny 39M、base 74M、small 244M、turbo 809M。速さの比べは英語の声で測った物。 https://github.com/openai/whisper
- 「言語によって確かさが大きく違う」と書いてある。日本語の数字は図の中にあり、本文には無い。 https://github.com/openai/whisper

## 2. 単語ひとつの短い声での聞き違いと避け方

- 黙っている所や短い切れ端から、言っていない文（字幕を作った人の名を出す決まり文句など）が出る事がある。 https://github.com/openai/whisper/discussions/1606
- 前置きの文で「言葉を作るな」と頼んでも、止まらなかったという報告がある。 https://github.com/openai/whisper/discussions/1606
- 避け方として、声のある所だけを残す仕組み（VAD、faster-whisper なら `vad_filter=True`）を先に掛ける案が出ている。良くはなるが、必ず効くわけではない。 https://github.com/openai/whisper/discussions/1606
- faster-whisper の VAD は、初めの設定では 2 秒より長い無音だけを切る。`vad_parameters` で変えられる。 https://github.com/SYSTRAN/faster-whisper
- ほかに出ている案は三つ。`condition_on_previous_text=False` にする。`no_speech_prob` が高い所や `avg_logprob` が低い所は捨てる（例 0.6 と -1.0。どこでも使える値ではない）。黙っている所を扱う時は前置きの文を外す。一人の書き込みだけなので、未確かめ。 https://github.com/openai/whisper/discussions/1606
- 前置きの文は 224 トークンまで。超えると後ろの 224 だけが使われる。短い前置きは効き方が不安定。綴りや書き方の癖を寄せる事はできるが、音の聞き取りそのものは変わらない。 https://developers.openai.com/cookbook/examples/whisper_prompting_guide
- 言語を日本語に決め打ちする書き方（`--language Japanese`）は公式の例にある。ただ、短い声で言語の取り違えを防げるという記述は、読んだ頁には無い。未確かめ。 https://github.com/openai/whisper
- この用途での案（元の頁ではない）：作った声は無音が少ないので、VAD は切り過ぎに気を付ける。元の文がわかっているので、前置きにその文を入れれば合いやすくはなる。しかし、それでは「聞き違いを見つける」という試しの目的が弱まる。前置きは、言葉を足さない短い句読点つきの文に留めるのがよい。

## 3. かなに揃えて比べる道具と注意

- pykakasi は `kks.convert(text)` の結果の `hira`（ひらがな）と `kana`（カタカナ）で読みが取れる。 https://pykakasi.readthedocs.io/en/latest/api.html
- pykakasi の使ってよい条件は GPL v3 以上。辞書は SKK の辞書から作られている。最後の版は v2.2.0（2021 年）。古い書き方（`setMode`・`getConverter`・`do`）は使わなくなる予定。 https://pykakasi.readthedocs.io/en/latest/
- pykakasi で、一つの漢字に読みが幾つもある時の扱いや確かさは、頁に書かれていない。未確かめ。 https://pykakasi.readthedocs.io/en/latest/
- fugashi は MeCab を Python で使うための物。入れ方は `pip install 'fugashi[unidic-lite]'`。品詞などの情報は `word.feature` に入る。 https://github.com/polm/fugashi
- 読みがどの欄（kana か pron か）に入るかは、README に書かれていない。未確かめ（動かして欄の名を確かめる）。 https://github.com/polm/fugashi
- 辞書の大きさは、unidic-lite（2013 年の UniDic 2.1.2）が入れた後で約 250MB。新しい UniDic 3.1.0 は 770MB で、別に落とす手間が要る。本気の処理には unidic を勧めている。 https://github.com/polm/fugashi ・ https://github.com/polm/unidic-lite
- unidic-lite は、一文字だけの数字や英字の語が消されている。数字の入った文は読みがずれうる。 https://github.com/polm/unidic-lite
- 使ってよい条件は、fugashi が MIT、unidic-lite が MIT か WTFPL、辞書は BSD。pykakasi の GPL より緩い。 https://github.com/polm/fugashi ・ https://github.com/polm/unidic-lite
- 比べ方の案（元の頁ではない）：元の文も文字起こしも、同じ道具でカタカナにする。長音・句読点・空白を消してから比べる。辞書の読みと声の読み（例「日本」をにほん／にっぽん）が違う所は、許す読みの一覧で吸収する。

## 4. GitHub Actions で型を毎回落とさない手（キャッシュ）

- 今の版は `actions/cache@v6`。`path:` に型を置く場所を、`key:` に `${{ runner.os }}-…` のような鍵を書く。`cache-hit` が `'true'` でない時だけ型を落とす書き方が公式の例にある。 https://github.com/actions/cache
- 「戻す」と「しまう」を分けて書く事もできる（`actions/cache/restore@v6` と `actions/cache/save@v6`。しまう時の鍵は `outputs.cache-primary-key`）。 https://github.com/actions/cache
- 置き場一つあたり初めは 10GB まで。7 日使わないと消える。超えると、使った日の古い物から消える。 https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/caching-dependencies-to-speed-up-workflows
- 一度しまった中身は書き替えられない。型を変えたら鍵も変える（例：鍵に型の名を入れる）。 https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/caching-dependencies-to-speed-up-workflows
- キャッシュは鍵と枝ごとに分かれる。初めの枝のキャッシュは、ほかの枝からも使える。初めの枝のキャッシュを作れるのは push・workflow_dispatch・schedule の時。 https://docs.github.com/en/actions/writing-workflows/choosing-what-your-workflow-does/caching-dependencies-to-speed-up-workflows
- 公式の例の版は頁によって違う（説明の頁は v4、README は v6）。 https://github.com/actions/cache
- 標準の Linux 機は、公開の置き場で 4 CPU・16GB、非公開の置き場で 2 CPU・8GB。どちらも SSD は 14GB。small 型の int8 なら収まる。 https://docs.github.com/en/actions/reference/runners/github-hosted-runners
- faster-whisper の型をしまう場所は Hugging Face の溜め場所。その場所が `~/.cache/huggingface` だという事は、読んだ頁では確かめていない。未確かめ。`WhisperModel(..., download_root=...)` で場所を決めて `path:` に書く手もあるが、これも README では確かめていない。未確かめ。

---
- 開いた頁は 14 枚（上の URL の物）。
- 開いていない物：kotoba-whisper の faster-whisper 版と whisper.cpp 版の頁、whisper の討論 #928・#397・#1452、ReazonSpeech の研究の頁。
- 自分で足した案は、「この用途での案」「比べ方の案」と書いた所だけ。手元の物は何も書き替えていない。何も入れていない。
