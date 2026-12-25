# kekka 0115-m4a-aac-safari.md

2026-12-26 05:03 / machine: second

済み

# 0115 m4a（AAC）の声を Safari と Chrome で鳴らす時の決まり：結果

この紙は「読むだけ」なので、網の頁を読んだだけです。ファイルを作る・変える・載せることはしていません。
頁は道具で取って読みました。**FFmpeg の頁は道具の要約でしか読めず、原文のままの字は取れていません。** そのため FFmpeg から書いた所は、どれも原文と言い回しが違うかもしれません。Apple の QTFF 付録 G の頁は名前しか取れなかったので、同じ Apple の TN2258 を読みました。FFmpeg の wiki（trac）は入るのを断られました。

## 1. iPhone の Safari と Windows の Chrome は、m4a（AAC-LC）を `<audio>` と decodeAudioData の両方で読めるか

**答え**
- **Safari（iPhone）の `<audio>`：読める。** Apple の頁に「Safari on iOS supports low-complexity AAC audio, MP3 audio, …」とあります。勧める形は `type="audio/mp4; codecs=mp4a.40.2"`（AAC-LC）です。ただしこの頁は 2012 年の古い物です。同じ頁に次のことも書かれています。
  - preload と autoplay は効かない。`play()` は人が触った時だけ動く。
  - 一度に鳴らせる音は一つだけ。
  - `volume` は JavaScript から変えられない。
  - これは今の版で確かめた事ではありません。
- **Chrome の `<audio>`：読める。** 次の二つに書かれています。
  - MDN：「Chrome supports AAC only in MP4 containers」。ただし同じ所に「only supports AAC's Main Profile」と、下の Chromium の頁と食い違う事も書かれています。
  - Chromium の頁：「AAC (Main, LC, HE profiles only)」。これは Google Chrome だけで、Chromium にはありません。
  - 二つの元で中身が合うので、「AAC-LC を読める」は確かめたと見ます。MDN の「Main だけ」は古い書き方と見ます。
- MDN では、m4a の型は `audio/mp4`（拡張子 `.mp4`・`.m4a`）、MP4 の入れ物は「All browsers」です。
- **decodeAudioData：分からない。** 読んだ MDN・Apple・Chromium の頁のどこにも、decodeAudioData が読める形の一覧も、「`<audio>` と同じ形を読める」という言葉もありませんでした。MDN に書いてあったのは次の二つだけです。
  - 読んだ音は AudioContext の標本の速さに直される（resample）。
  - 一つのファイルの全部を渡した時だけ動き、切れ端は読めない。

**元**
- https://developer.apple.com/library/archive/documentation/AudioVideo/Conceptual/Using_HTML5_Audio_Video/AudioandVideoTagBasics/AudioandVideoTagBasics.html
- https://developer.apple.com/library/archive/documentation/AudioVideo/Conceptual/Using_HTML5_Audio_Video/Device-SpecificConsiderations/Device-SpecificConsiderations.html
- https://developer.mozilla.org/en-US/docs/Web/Media/Guides/Formats/Audio_codecs
- https://developer.mozilla.org/en-US/docs/Web/Media/Guides/Formats/Containers
- https://www.chromium.org/audio-video/
- https://developer.mozilla.org/en-US/docs/Web/API/BaseAudioContext/decodeAudioData

（Safari の所は Apple の古い頁一つだけが元なので「未確かめ」です。）

## 2. 24kHz の AAC を両方とも読めるか。読めない形・音が変わる形が書かれているか

**答え：未確かめ**
- MDN の AAC の表には「Supported sample rates: 8 kHz - 96 kHz」とあるので、24kHz はその中に入ります。
- けれど、Safari か Chrome が 24kHz を読めるとはっきり書いた頁は見つかりませんでした。Apple の頁と Chromium の頁には、標本の速さの事が書かれていません。
- 読めない形・音が変わる形を書いた所も見つかりませんでした。
- 書かれていたのは一つだけです。decodeAudioData では、AudioContext の速さ（ふつう 44.1kHz か 48kHz）に直されます（MDN の decodeAudioData の頁）。

**元**
- https://developer.mozilla.org/en-US/docs/Web/Media/Guides/Formats/Audio_codecs
- https://developer.mozilla.org/en-US/docs/Web/API/BaseAudioContext/decodeAudioData

## 3. AAC の頭と尻の無音（priming）の長さと、短い声を続けて鳴らす時にずれる訳

**答え：未確かめ**（Apple の頁一つだけが元。2009 年の物で、今は更新されていません）
- **頭：** 「the priming value is currently fixed at 2112 samples」とあります。この頭の 2112 標本は、鳴らす側が捨てるべき物です。
- **一つの塊：** 「AAC typically represents 1024 samples in one AAC access unit」とあります。
- **尻：** 長さを 1024 の倍に揃えるために、終わりに余りが足されます。その余りは「always be less than 1024 samples」です。
- **ずれる訳：** 鳴らす側がこの頭と尻を切らないと、そのぶん無音が入って遅れます。頁には「the audio will be 2112 samples behind the video」とあります。
  - 24kHz なら、頭だけで約 88ms です（これは私の計算で、頁の言葉ではありません）。
  - 短い声を続けて鳴らすと、一つごとにこの無音が積み重なり、間が空いたりずれたりします。
- **知らせ方：** MPEG-4 や ADTS について、頁には「there is still no satisfactory and explicit signaling mechanism」とあります。edit list（elst）や iTunSMPB の事は、この頁には書かれていません。
- **ブラウザが切るか：** Safari と Chrome がこの無音を切るかどうかは、分かりません（読んだ頁に書いてありません）。

**元**
- https://developer.apple.com/library/archive/technotes/tn2258/_index.html

## 4. FFmpeg の内蔵の AAC 符号器で、`-movflags +faststart` が何をするか

**答え：未確かめ**（FFmpeg の頁一つだけで、しかも道具の要約からです）
- **faststart：** 書き出しが終わった後にもう一度ファイルを通し、目次（moov atom）をファイルの頭へ移します。要約での言い回しは「Run a second pass moving the index (moov atom) to the beginning of the file」です。
  - こうすると、全部を取り込む前に鳴らし始められます。
  - 細切れにした出力（fragmented output）などでは効きません。
  - 音の中身は変わりません。符号器の働きではなく、入れ物（mp4・m4a）の書き方の決まりです。
- **内蔵の aac 符号器：** FFmpeg が自前で持つ、いつも使われる AAC 符号器です。形の決まり（profile）は、何も言わなければ `aac_low`（AAC-LC）です。
- **edit list：** 書き出しの所には `use_editlist`（いつもは auto）があります。読み込む側は、いつもは時刻を edit list に合わせます。
- **頭の無音の扱い：** faststart が頭の無音（priming）の扱いを変えるかどうかは、分かりません（頁に書いてありません）。

**元**
- https://ffmpeg.org/ffmpeg-formats.html
- https://ffmpeg.org/ffmpeg-codecs.html
- 読めなかった頁：https://trac.ffmpeg.org/wiki/Encode/AAC（入るのを断られました）

## まとめ
- 確かめられたのは、Chrome の `<audio>` が MP4 の中の AAC-LC を読める事だけです（二つの元で合う）。
- Safari の対応、24kHz、頭の 2112 標本、faststart は、元が一つだけなので「未確かめ」です。
- decodeAudioData が m4a を読めるかは「分からない」です（調べた頁に書いてありません）。
- 確かめるなら、次に読むとよい物：
  - Apple の今の頁（QTFF 付録 G の本文）
  - FFmpeg の頁の原文そのもの
  - MDN の decodeAudioData の頁にある、ブラウザごとの対応の表
