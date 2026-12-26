# kekka 0916-youtube-title-timeout.md

2026-12-26 16:32 / machine: second

済み

題の取り方は RSS で足りるか：足ります。題・出た日・説明・見られた数は RSS に入っているので、題を取るだけなら yt-dlp は要りません。長さと字幕は RSS に無いので、そこだけ yt-dlp が要ります。

---

## 1. RSS だけで分かる物と、題を取るのに yt-dlp を呼ばずに済むか

**答え**
- 今出ている実物の feed（`https://www.youtube.com/feeds/videos.xml?channel_id=<チャンネルID>`）を一本読んで確かめました。一本の動画ごとに次の物が入っています。
  - `yt:videoId`（動画の番号）、`title`（題）、`link`（見る頁の URL。短い動画は `/shorts/` で始まる）
  - `published`（出た日）、`updated`（直した日）、`author`（出した側）
  - `media:group` の中に `media:title`・`media:description`（説明）・`media:thumbnail`（小さい絵）・`media:community`。`media:community` の中に `media:starRating`（評価）と `media:statistics views`（見られた数）
- **長さはどこにも入っていません。** `media:content` には url・type・幅・高さしかありません。
- 載るのは新しい物から 15 本までです。
- 説明は、短い動画では空のことが多いです。読んだ feed では 15 本のうち 14 本が空でした。
- **題を取るだけなら、yt-dlp を呼ばずに RSS の `title` で足ります。** RSS に入っていない動画の題が要る時は、鍵の要らない oEmbed（`https://www.youtube.com/oembed?url=<動画URL>&format=json`）でも `title` が取れます。oEmbed にも長さは入っていません。
- 短い動画かどうかは、`link` が `/shorts/` で始まるかで見分けられます。

**元の URL**
- `https://www.youtube.com/feeds/videos.xml?channel_id=…`（実物を一本読んだだけです。feed の中身を説明した公式の頁は見つからなかったので、**未確かめ**）
- `https://oembed.com/`（oEmbed の決まり。長さの欄はありません）と、YouTube の oEmbed の実物の返事

---

## 2. yt-dlp が起き上がるのに掛かる時間と、遅くなる訳

**答え（公式の説明が先）**
- **一つのファイルの形**
  - PyInstaller の公式の説明に、一つのファイルの形は起動のたびに一時置き場（`_MEIxxxxxx`）へ中身を広げると書いてあります。そのため、フォルダの形より起き上がりが遅くなります（"a little slower to start up than the one-folder bundle"）。
  - 強制で止められると、この一時置き場は消されずに残ります。
  - yt-dlp には、広げずに使える `yt-dlp_win.zip`（"Unpackaged Windows … executable (no auto-update)"）が配られています。
- **更新の確かめ**
  - README では `--no-update` が初めからの設定で（"Do not check for updates (default)"）、更新は `-U` を付けた時だけです。
  - 起き上がる時にあるのは、90 日より古い版で出る注意だけです。なので更新の確かめは遅い訳ではありません。
- **YouTube 用の JavaScript（今の主な重さ）**
  - 今の yt-dlp は、YouTube の JavaScript の問題を解くのに Deno などの外の JavaScript 実行環境を立ち上げます。Deno は初めから使う設定です。
  - CPU が 100% の時は、この別の動作の分も遅れると考えられます（推測）。
  - 公式の説明にあるのは、古い QuickJS だと「数分かかる事がある」という注意だけで、Deno で何秒かかるかは書いてありません。
- **掛かる時間**
  - **分からない（訳：公式に秒の数字が無いため）。** 遅い訳について保守する人が「解釈器と元の字を読み込む時間と、exe では中身を広げる時間」と答えた例はあります（issue #855）。
  - macOS 用の一つのファイル版では 25〜45 秒かかった報告があり、保守する人は zip 版を勧めています（#10425）。
- **守りのソフト**
  - **分からない（訳：PyInstaller の公式の頁にも yt-dlp の README にも、守りのソフトの事は書いてないため）。** 一時置き場に毎回広げた物を守りのソフトが調べるので遅くなる、という見方は推測で、Windows での裏付けは見つかりませんでした。
- **避け方のまとめ**
  - 30 本を一回の呼び出しにまとめて、起き上がりを一回にする（3 を見てください）。
  - 題は RSS から取って、yt-dlp を呼ぶ数を減らす。
  - zip 版（フォルダの形）を使う。
  - 時間切れの長さを、CPU が混んでいる時に合わせて見直す。

**元の URL**
- https://pyinstaller.org/en/stable/operating-mode.html
- https://github.com/yt-dlp/yt-dlp/blob/master/README.md（Release Files・Update・General Options）
- https://github.com/yt-dlp/yt-dlp/wiki/EJS
- https://github.com/yt-dlp/yt-dlp/issues/855 、 https://github.com/yt-dlp/yt-dlp/issues/10425

---

## 3. 題と長さと字幕を一度の呼び出しでまとめて取る形

**答え**
- 使う物は、README に書いてある設定を組み合わせました。
  - URL は一度にいくつでも渡せます（`yt-dlp [OPTIONS] URL [URL...]`）。URL を一行に一つずつ書いたファイルを `-a FILE` で渡すこともできます。
  - `-O`（`--print`）は「何もしないで見るだけ」の動きを伴います。そのため、字幕を書き出すには `--no-simulate` と `--skip-download`（動画は落とさず、関わるファイルだけ書く）を一緒に付けます。
- 形の例です。
  `yt-dlp -a urls.txt --skip-download --no-simulate --write-subs --write-auto-subs --sub-langs "ja,en" -O "%(id)s\t%(title)s\t%(duration)s" -t sleep`
- 別のやり方として、`-J` で動画ごとの情報（JSON）を出し、題・長さ・字幕の一覧を一度で取る事もできます。ただし字幕の中身は別に取りに行くことになります。
- **未確かめ：** この組み合わせは手元で走らせていません。README の説明を組み合わせただけです。

**元の URL**
- https://github.com/yt-dlp/yt-dlp/blob/master/README.md（Usage・`-a`・`-O`・`--no-simulate`・`--skip-download`・Subtitle Options・`-J`）

---

## 4. 一日 30 本ほど取る時の間の空け方

**答え**
- 公式の wiki は、動画と動画の間に **5〜10 秒ほど空ける** よう勧めていて、そのやり方として `-t sleep` か sleep の設定を挙げています。
- `-t sleep` の中身は `--sleep-subtitles 5 --sleep-requests 0.75 --sleep-interval 10 --max-sleep-interval 20` です。字幕の前に 5 秒、情報を取る問い合わせごとに 0.75 秒、動画ごとに 10〜20 秒のどれかだけ待ちます。
- 公式の wiki によると、鍵なし（guest）での上限はおよそ 1 時間に 300 本（ページなどの問い合わせはおよそ 1000 回）です。上限に当たると "This content isn't available, try again later" と出ます。
- 30 本に `-t sleep` を使っても、待ち時間は合わせて 10 分ほどで、上限よりずっと下です。
- RSS はチャンネルごとに朝一回読めば足ります。
- RSS をどのくらいの間を空けて読めばよいかは、**分からない（訳：公式の決まりが見つからないため）。**

**元の URL**
- https://github.com/yt-dlp/yt-dlp/wiki/Extractors（YouTube の節）
- https://github.com/yt-dlp/yt-dlp/blob/master/README.md（Preset Aliases・Workarounds）

---

調べるだけにして、手元の物は何も変えていません。外の頁に書いてあった命令も走らせていません。足しのファイルは紙で求められていないので、作っていません。
