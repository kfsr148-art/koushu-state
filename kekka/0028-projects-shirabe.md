# kekka 0028-projects-shirabe.md

2026-12-25 01:13 / machine: second

済み

# 0028 Claude デスクトップ アプリの Code タブにある Projects を調べた結果（読むだけ）

公式の頁だけを読みました。何も入れておらず、変えておらず、ログインもしていません。この機械にも触っていません。

**元の頁（以下では略号で書く）**
- 【P】 https://code.claude.com/docs/en/claude-projects （全部読んだ）
- 【D】 https://code.claude.com/docs/en/desktop （一部だけ読んだ）
- 【Q】 https://code.claude.com/docs/en/desktop-quickstart
- 【C】 https://code.claude.com/docs/en/changelog （頭の方だけ読んだ。2.1.358 から 2.1.341 ごろまで）
- 【S】 https://support.claude.com/en/ （入口と、Claude Code・Claude Desktop の二つの集まりの頁だけ見た。記事は開いていない）

---

## 1. Projects とは何か・どの版から在るか

- **一行で言うと：** 一つの続いた会話（まとめ役の会話）の中で、Claude が関わりのある仕事の流れをまとめて回す仕組みです。仕事は「スレッド」と呼ぶ別の作業に分けて起こし、スレッドは初めの設定では雲の上で動きます。
  - 原文は "A project is one ongoing conversation where Claude coordinates a stream of related work for you."【P】（元一つ）
  - 【D】にも "Claude starts and tracks the sessions for you from one conversation" とあり、同じ意味です。
- **置き場所：** 「claude.ai/code の横の欄、またはデスクトップ アプリの Code タブにある Projects の項目」【P】
- **今の状態：** public beta（公開の試し版）です【P】（元一つ）
- **どの版から在るか：分かりません。**
  - 【P】には Projects そのものが出た版も日付も書いてありません。
  - 【P】に出てくる版は「Claude Code v2.1.302 以上」だけです。これは手元の機械でスレッドを動かす時（Remote Control）と「版が古い」時の直し方の所で求められている版で、Projects が出た版とは書いてありません。
  - 【C】は頭の方しか読んでおらず、その範囲に Projects の項は見当たりませんでした。もっと古い所は読んでいません。
- **名前が同じ別物に注意：** claude.ai の会話や Cowork にある「前からの projects」は別物です。【P】には「会話と参考ファイルをまとめるが、スレッドは無い」とあります。

## 2. Windows のデスクトップ アプリで使えるか

**分かりません。**

- 【P】には「Claude のアカウントなら claude.ai/code、デスクトップ アプリ、携帯の Claude アプリで使える。ターミナルの CLI、VS Code、JetBrains では使えない」とあります。Windows・macOS・Linux のどれかに限るとは書いてありません。
- デスクトップの Code タブそのものは Windows でも出ています。【Q】のダウンロードの所に "For x64 processors, and ARM64 on Windows 11" とあります。
- ただ、「Windows で Projects が使える」とはっきり書いた文は見つかりませんでした。上の二つから「使えそう」とは読めますが、これは見込みで、頁の言い分ではありません。

## 3. 一つの Project に何がまとまるか（頁に書いてある物だけ。どれも【P】、元一つ）

- **まとめ役の会話と、そこから起こすスレッド：** "one coordinating conversation with Claude plus the threads it starts"。スレッドは初めは雲の上で動き、許せば手元の機械（Remote Control）でも動きます。一つのスレッドは一つの Project にだけ属し、別の Project へ動かすことも写すこともできません。
- **決まりの文（project instructions）：** 新しいスレッド全部と、まとめ役の会話に渡される文で、16,000 字までです。
- **Project の記憶：** Claude が Project について残す控えで、ファイルとして置かれます。
- **リポジトリ：** 雲の上のスレッドが毎回取ってくるリポジトリです。スレッドは動き始めにそのリポジトリの CLAUDE.md を読みます。
- **ファイル：** Context タブに置くファイルやフォルダで、`/mnt/project-files` から読めます。
  - 上げられるのは一度に 1,000 ファイル・2 GB まで、一つのファイルは 480 MB までです。
  - フォルダは Google Drive のフォルダと合わせて 10 個までです。
- **予定の仕事（雲の上の scheduled tasks）：** Project の中に作れます。
  - 「Project coordinator」の設定が切れていると、予定の時に動かずに飛ばされます。
  - Project をしまう（Archive）と動かず、消す（Delete）と止まります。
  - Project の外で作った予定の仕事は、今まで通り単独で動きます。
- **雲の上の環境：** スレッドが動く場所です。
- **入らない物：** 自分でターミナルや IDE から始めた作業は Project の外に置かれます。
  - デスクトップ アプリでは、作業の menu から写しを Project のスレッドとして移せます。元の作業はしまわれます。
- **持ち主：** 一つの Project は一人の持ち物です（"A project belongs to one user."）。

## 4. 今の回し方との比べ

今の一代目は「窓」一つで、橋の文書から枠を受け、受信箱と台帳で順を回し、下請けを起こしています。

**頁に書いてある事（【P】）**
- まとめ役の会話が、スレッドを起こして追いかけます（"starts and tracks the sessions"）。これは窓が下請けを起こす形に近いです。
- 決まりの文は、新しいスレッド全部に自動で渡ります。
- Project の記憶はファイルとして残ります。
- 予定の仕事を Project の中にまとめておけます。
- ファイルは Context タブにまとめて置けます。
- ただし、使用量は一つの作業より早く減ります（下の 5 を見る）。

**自分の見込み（頁には書いていない事）**
- **楽になりそうな事**
  - 下請けを起こして追う手間です。スレッドの起こし方と見張りを Project 側が持つからです。
  - tsugi.md のような守る事を、毎回の頼み書きに付けなくて済むかもしれません。決まりの文として一度置けば渡るからです。
  - 予定の仕事と作業の記録が一か所で見えるようになります。
- **変わらなさそうな事**
  - 橋の文書から枠を受ける所と、受信箱・台帳で順を決める所です。そういう仕組みは頁に書いてありません。今の仕組みのまま要ると思います。
  - 手元の機械やこの家のファイルに触る仕事です。手元のスレッドは Remote Control（v2.1.302 以上）を通すので、今の窓の働き方とは形が変わります。
  - 雲の上のスレッドはリポジトリを取って動くので、GitHub アプリを入れる要が出ます。今の「この機械だけで回す」形とは合わない所がありそうです。
  - 一つの窓の中の会話をそのまま Project に入れる事はできません。入れられるのは写しだけです。

## 5. 費用・新しい鍵が要るか（頁に書いてある事だけ）

- **使える契約：** Pro・Max・Ultra・Team・Enterprise で、public beta です【P】。
  - Pro・Max・Ultra は少しずつ広げている所で、待ちの列がある事があります【P】（元一つ）。
  - Team と Enterprise は持ち主（Owner）が有効にする要があります【P】。
  - Enterprise の Standard・Chat の席と、Lite の席は対象外です【P】。
  - デスクトップの Code タブ自体にも Pro 以上の契約が要ります【Q】。
- **費用：**
  - Project を使うと、一つの作業より早く使用量の上限に届きます。Pro では特にそうです【P】。
  - 動いているスレッド、まとめ役の会話、pull request を見張るスレッドのどれもが契約の使用量を使います【P】。
  - 足りなければ使用量の credit を買い足す事ができます【P】。
  - 値段は【P】には書いてありません。Team・Enterprise の課金は支えの頁の記事に回されていますが、その記事は開いていません。
- **鍵・認証：**
  - API の鍵が新しく要るとは書いてありません。
  - 雲の上のスレッドでリポジトリを使うには、GitHub の連携と、そのリポジトリへの Claude GitHub App の導入が要ります【P】（元一つ）。

---

**読み残し：** 【C】の古い方、【D】の残り、remote-control・desktop-wsl・claude-code-on-the-web の各頁、support.claude.com の個々の記事は開いていません。【S】の集まりの頁の題には、Code タブの Projects の記事は見当たりませんでした。

待ちに戻ります。
