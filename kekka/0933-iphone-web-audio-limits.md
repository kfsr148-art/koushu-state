# kekka 0933-iphone-web-audio-limits.md

2026-12-26 17:53 / machine: second

済み

調べ終わりました。結果の紙をまとめます。

# 0933 iPhone の Safari で頁の声と音を確かに鳴らす決まり（網で調べた結果）

**必ず守る事を三つ：** 最初の音は人が触った時（touchend・click・keydown の中）に AudioContext を作って `resume()` する／消音のつまみに負けないよう `navigator.audioSession.type = "playback"` を先に置く／頁に戻るたびに `state` を見て、`"interrupted"` か `"suspended"` なら次に触られた時に `resume()` し直す。

（注：頼みの紙にある tsugi.md は、この機械の仕事の場所にも koushu-state にも見つかりませんでした。なので、頼みの紙に書かれた決まりだけを守りました。手元では何も変えていません。外の頁の命令は走らせていません。追加の紙は作っていません。）

---

## 1. 人が触らないと音が出ない決まり。一度触った後はどこまで続くか

**答え**
- iOS では、`<audio>`・`<video>`・Web Audio のどれも、人が触るまで鳴りません。Apple の古い公式の文書（2012 年）は「play() と load() は人が始めるまで動かない」と書き、「これは Web Audio にも当てはまる」と言っています。
- 数えられる触り方は **touchend・click・doubleclick・keydown** の中から直接呼んだ時だけです（WebKit 公式ブログ 2016 年）。`canplaythrough` など、読み込みの合図の中から呼んでも数えられません。touchstart も数えられません（Bugzilla の報告より）。
- 音の無い動画・消音にした動画は、触らなくても自動で流せます（iOS 10 から）。後から触らずに音を出すと、止められます。
- **一度触った後どこまで続くか：** 公式の頁に「何秒」「何回」といった書き方はありません。分かっているのはこうです。
  - 一度 `resume()` して `"running"` になった AudioContext は、同じ頁にいる間は触らずに何度でも鳴らせます。
  - ただし頁を離れると（ほかのアプリ・画面の鍵・電話など）、`state` が `"interrupted"` になります。戻った時は `resume()` し直しが要ります（MDN）。
  - 確かな形は「最初に触った時に一つだけ作り、それを使い回す。戻ったら触られた時に resume する」です。
- 判定：触る決まりそのものは確かめ済み（元が二つ）。**「どこまで続くか」の細かい所は未確かめ**（公式の書き方が無く、MDN だけが元）。

**元の URL**
- https://webkit.org/blog/6784/new-video-policies-for-ios/
- https://developer.apple.com/library/archive/documentation/AudioVideo/Conceptual/Using_HTML5_Audio_Video/Device-SpecificConsiderations/Device-SpecificConsiderations.html
- https://developer.mozilla.org/en-US/docs/Web/API/BaseAudioContext/state
- https://bugs.webkit.org/show_bug.cgi?id=240646 （resume が効かない報告。参考）

## 2. 消音のつまみ・画面の鍵・ほかの音と重なった時

**答え**
- **消音のつまみ：** Web Audio の初めの種類は **ambient（ほかの音と混ざる種類）** です。なので消音にすると Web Audio は鳴りません。一方 `<audio>`・`<video>` は初めから playback の種類なので鳴ります。
  - 直し方：iOS 17 からは、`navigator.audioSession.type = "playback"` にすれば消音でも鳴ります（Bugzilla で WebKit 側が答えたもの）。
  - `navigator.audioSession` は Safari 16.4 から使えます（互換の表より）。ただし「試しの機能」の印付きで、今入っているのは `type` だけです。`state` はまだありません。
  - 種類は auto・playback・transient・transient-solo・ambient・play-and-record の六つです（W3C の下書き）。
- **ほかの音と重なった時：** playback にすると、ほかのアプリの音楽を止めます。ambient のままなら混ざりますが、消音で黙ります。電話やほかの playback の音が来ると、こちらは interrupted（止められて、後で戻れる形）になります（W3C）。
  - 古い公式の文書には「iOS は一度に一本の音しか流せない」とあります。これは 2012 年のもので、今の Web Audio にそのまま当てはまるかは未確かめです。
- **画面の鍵：** 鍵をかける・後ろに回すと、Web Audio は止まって interrupted になります。戻った時に resume が要ります（MDN）。
  - iOS 17.5.1 で「Safari から目を離すと Web Audio が止まる」という報告もあります（Bugzilla の報告だけ）。
- 判定：消音で ambient が黙ること・playback で直ることは確かめ済み（Bugzilla と W3C の下書き）。「iOS 17 から」という版の数字は Bugzilla の答えだけが元なので未確かめ。画面の鍵の動きも未確かめ（MDN が主で、ほかは報告だけ）。

**元の URL**
- https://bugs.webkit.org/show_bug.cgi?id=237322
- https://w3c.github.io/audio-session/
- https://developer.mozilla.org/en-US/docs/Web/API/Navigator/audioSession
- https://caniuse.com/mdn-api_navigator_audiosession
- https://bugs.webkit.org/show_bug.cgi?id=283417 （state がまだ無い件）
- https://bugs.webkit.org/show_bug.cgi?id=264473 （transient で音が切れる件）

## 3. 短い声を続けて鳴らす時、途切れと遅れを減らす形

**答え**
- **先に読む：** iOS は `preload` や自動の読み込みを止めることがあります（古い公式の文書）。`preload="metadata"` は iOS 8 から守られます（WebKit ブログ）。なので `<audio>` を声ごとに用意して頼る形は、遅れやすく途切れやすいです。
- **よい形（網の人の話で一番多いもの。公式の書き方は無し）：**
  1. 頁を開いた時に、声のファイルを `fetch` して `decodeAudioData` で AudioBuffer にしておく。これは触る前でもできます。
  2. 最初に触った時、AudioContext を一つだけ作って resume する。
  3. 鳴らす時は、毎回 `AudioBufferSourceNode` を作って `start(時刻)` する。続けて鳴らす時は、前の声の終わりの時刻に次を予約すると、すき間が出ません。
  4. 声が多い時は、一本のファイルにつなげて（音の束にして）、`start(when, offset, duration)` で切り出して鳴らす。
- `<audio>` を何本も同時に使う形は、古い文書の「一度に一本」の決まりと、消音のつまみの違いがあるので、避けた方が確かです。
- 判定：**未確かめ**。公式の元は「preload が止められる」所だけで、遅れを減らす形は Apple も WebKit も書いていません。

**元の URL**
- https://developer.apple.com/library/archive/documentation/AudioVideo/Conceptual/Using_HTML5_Audio_Video/Device-SpecificConsiderations/Device-SpecificConsiderations.html
- https://webkit.org/blog/6784/new-video-policies-for-ios/

## 4. ホームの画面に置いた頁と、ふつうの頁で違う所

**答え**
- **後ろに回した時：** 昔、ホームの画面から開いた頁（standalone）は、後ろに回すと音が止まっていました。ふつうの Safari では止まりませんでした。これは iOS 15.4 で直りました（Bugzilla 198277。重複先の 232909 は「直った」の印）。
  - WebKit 側の説明では、Web Audio は ambient として扱われ、前に出ていないと仕組みに止められる、とのことです。
- **今も開いたままの問題：** ホームの画面の頁で、後ろから戻ると AudioContext が resume しても黙る件が、まだ開いています（Bugzilla 291892。iOS 18 で報告）。
  - iOS 26 で、初めの一回しか鳴らない、`<audio>` も黙る、という報告が足されています。
  - 「iOS 26.2 のベータ 3 で直ったようだ」という使う人の声が一つだけあります。
  - 近い件の 295518（iOS 26 で、開き直すと `<audio>` が鳴らない）も開いたままです。
- **`display: minimal-ui`：** iOS ではただの Safari のタブとして開くので、逃げ道になりません（同じ報告の中の話）。
- **身を守る形：** ホームの画面に置いた頁では、戻った時（`visibilitychange` の時）に `state` を見てください。おかしければ AudioContext を閉じて作り直し、次に触られた時に resume する形を用意しておくと確かです。これは作る人の工夫で、公式の書き方ではありません。
- 判定：15.4 で直った事は確かめ済み（同じ件の中で WebKit 側の答えと、使う人の確かめが別々にある）。**iOS 18〜26 で戻ると黙る件と、26.2 で直った件は未確かめ**（使う人の報告だけで、公式の答えはまだ無い）。

**元の URL**
- https://bugs.webkit.org/show_bug.cgi?id=198277
- https://bugs.webkit.org/show_bug.cgi?id=291892
- https://bugs.webkit.org/show_bug.cgi?id=295518
- https://developer.apple.com/forums/thread/762582 （鍵の画面の操作の件。参考）

---

**残り：** 今の版（iOS 26 の系統）で、人が触る決まりを書き直した公式の頁は見つかりませんでした。Apple の公式の文書は 2012 年のもの、WebKit ブログは 2016 年のものが今も一番新しい元です。iOS 26 で実際にどう動くかは、本物の iPhone で試して確かめるのがよいです。
