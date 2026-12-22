# YouTube の要点を束ねた一枚（枠 941・棚 #98・#99）

組んだ刻：2026-12-22 09:38（窓が senko/yoten.md の 486 本から組んだ）
元の一枚：senko/yoten.md（一本ずつの要点と見分け・新しい順）
動画の番号は下の各行の（ ）の中。yoten.md の「動画：」の行で引ける。

## 数

- 全部 486 本（再生リスト 2 本ぶん＋一本ずつ送った分。重なりは一本に数えた）
- 見分けの内わけ（yoten.md の見出しの数）：新しく使える 66／もう入っている 172／合わない 220／分からない 28
- 「分からない」28 本は、見分けが無いのではなく、雲の答えが見分けの行を要点の中に混ぜて書いたため読み取れなかった物。中の字で読み直すと：新しく使える 4／もう入っている 18／合わない 5／字幕が取れず要点が空 1（1HtCq2wP05I）
- なので、使える物は 70 本。下はその 70 本を同じ事ごとに束ね、今の困り事（使用量・枠の遅さ・見張りの穴）に効く順に並べた

## 窓の側（Claude Code の作り・作法に足す物）

### 1 確かめ役を、作った会話と別の文脈に置く（8 本）
作った AI に自分で確かめさせず、真っさらな別の会話・別のモデルに「済みの条件」だけ渡して合否を出させる。直す→確かめるを機械が繰り返し、3 回通らなければ人へ。
- 動画：-rzMXKpgAOY・foWME8jFoT8・P3P97U5CWqs（/goal：完了条件を別モデルが yes/no で採点）・mSCpmPVPEWI（通しで動かす確かめ役を別セッションに）・hdzRc2Gecdo・3_3Ra4Xw4Fw（合否のチェックを作らせ結果だけ見る）・GqPRR7R86SI・KRIUJ5cE_S8
- 今あるもの：裏取り係 uradori（枠 942）。足りない所：札の前に一度読むだけで、「直す→確かめる」の輪にはなっていない。本体の確かめ（雲の check-fast）とつなげば輪になる

### 2 使用量を減らす：考える深さを仕事ごとに下げる・下請けの数に上限（8 本）
effort を仕事ごとに決める（読むだけは低く）。下請けは大きく独立した仕事だけ、使う本数の上限を決める。作業の実況は最初と結論だけ。点検は全部でなく抜き取り。
- 動画：J7oAm3x7w2w・tlmdPJfU1WY・pd26leSzJsk・sp7gNLljsZk・yc7E7J-_0BM（抜き取り点検）・mW-iJyt7Pq0（指示を短く）・QNw-W-S7wyo（キャッシュは 5 分保存 25% 増し・1 時間は 2 倍。選び誤ると損）・_5KHZfbuFjQ（安いモデルで走り、要所だけ上位モデルに助言を求める形）
- 今あるもの：作法 63（拾い集め＝Sonnet）・caveman。足りない所：effort を段の種ごとに決める決めが無い

### 3 指示書（CLAUDE.md）を削る（5 本）
今のモデル向けに一行ずつ点検し、理由の書けない行・当たり前の行を削る。200 行前後を目安に、詳しい事は別の文書へ逃がし、3〜6 か月で見直す。強い言葉の念押しは要らない。
- 動画：GqPRR7R86SI・foWME8jFoT8・y6wAIuXtfRI・SNDiWyNpx14（公式が自分のシステムプロンプトを 80% 削った話）・MzMpdadAA5s（大事な指示は条件付きの塊で囲む）
- 今あるもの：CLAUDE.md は作法 63 個・経緯は docs/sahou-keii.md へ移した。足りない所：「理由の書けない行を削る」点検はまだ一度もしていない

### 4 決まった作業は AI に考えさせずスクリプトで回す（3 本）
答えが決まっている作業は台本で直に回し、同じ失敗はフックや検査で機械的に止める。
- 動画：cC9Z77VGXOk（Skillification）・yc7E7J-_0BM・-rzMXKpgAOY
- 今あるもの：job-sync・bridge-card など多数。新しい手というより、今の向きで合っている裏付け

### 5 会話同士で伝言する・常駐の差し込み（5 本）
Claude Code のセッション同士がテキストを直接送り合える（会話・ファイル・権限は渡らない）。公式の Telegram・Discord の受け口。Claude Mods（実験版）は常駐して入力・道具の結果を書き替えられる。
- 動画：jLasAn9XCOE・zFqO0YLGreA・t9Nx7L6StZE・l-Ivg0wOOqM・MzMpdadAA5s
- 今あるもの：SendMessage・ListAgents が窓で使える（今の環境に出ている）。受信箱 inbox.txt と鈴で回している所の一部を置き換えられるかもしれない。動画の一つは macOS/Linux 向けと言っている（Windows は未確認）

### 6 記憶の整理（2 本）
間を空けて記憶を整理する：重なり・古い物・食い違いをまとめ、相対の日付を絶対の日付に直し、MEMORY.md を短くする。
- 動画：hsJZOpxYrOc（Auto Dream）・sKqgofZLoPw
- 今あるもの：MEMORY.md は 90 行を超え、古い申し送り（v1438 など）が残っている。手で一度やれば効く

### 7 調べを Claude の外に出す（2 本）
長い資料の読みは NotebookLM に任せ、Claude Code は考える役にして使用量を守る。
- 動画：RZLAP2CLUM8・vofuYsPWvmA

### 8 安い・別のモデルへ回す（5 本）
司令塔 Fable・実装 Opus・読み Sonnet の使い分け（もう運用中）。実装を安い外のモデルへ、動画・音声の確かめを Gemini 系へ、という案。
- 動画：gVQtUC0av0s・hTrJKw3_MPU・NPGo-OxWfqk・zhDfC0hmaug・NuqyxE3bJ2k
- 外の物を入れる話なので、使用量の困りが続く時の候補

### 9 安全の設定（3 本）
作業フォルダの外への書き込みを止める設定（Claude Code 2.1.314）／GitHub の押しの保護・秘密の走査・依存のお知らせ／Windows 向けの隔離。
- 動画：r1igUdtTDqc・AKAWAFux2-w・xjxSoBmdX9c
- koushu-state と koushu-handan は公開なので、GitHub の押しの保護と秘密の走査は手間が小さく効く

### 10 定期の仕事・スキルの回し方（3 本）
前回の文脈を持つ定期の仕事／スキルを子の会話に分けて回す（context fork）／下請けを 5 段まで重ねられる。
- 動画：MapTy9VNe2o・BDbtGWcLYuw・Ju9lhxZj9Ow

## センコの側（チャットでの相談・本体の画面に使う物）

### 11 本体の画面・デザイン（5 本）
作る前に禁止事項と代わりの案を付けたデザインの決めを渡す／会話で画面案を作り、Claude Code に渡して実装する（Claude Design・/design）／1 枚の HTML で認識のずれを減らす（html-plan）。
- 動画：K2AmT65QJkE・dvZQppTsLeI・_H2Ip7sw5Yo・3bLrrkA1nlQ・G-uJBmtvplg

### 12 メモの置き方（4 本）
番号と入口・出口で並べる／タグでつなぐ／Obsidian に議事録を溜める。
- 動画：TAYZky3EBpI・M_68OsQ63C0・ujSoFFQPV0c・kN9Yw3ZWXEg

### 13 参考止まり（残り）
新しく使えると出たが、今の作りに足す手が薄い物：DKJhOw6GGSg・TYnUPQUEkGo・D5-vlsOvw_o・ARN4XDHPofc・E9u0ALkIWHA・a2fMXaVJ2MM・bBXIH9fUi5k・V9SZnVixD90・BHc031Z_Apo・_DfHQHpppYw・APepA83a3H4・lC5jxpYmatE・RNgFdrcT93A・rWCwc60pXW4・qWLEVB6yi3I・NMeg0BwTvS4・Ko5HNu1_N7g・8zbJbKmUI4U・YaaPCLMhnZ4・k77BjpOv_M4・sJlPJwy-_T8・9nJEtYf-0ik

## 窓の推し（効く順の上から三つ）

1. 束 2：段の種ごとに effort を決め、下請けの本数に上限を置く（使用量に一番直に効く・作法 63 の続き）
2. 束 3：CLAUDE.md を「理由の書けない行を削る」で一度点検する（毎回読む量が減る）
3. 束 1：裏取り係を「直す→確かめる」の輪にする

（この一枚は相談の元。本人が「要点を見て」と言えば、センコがここと senko/yoten.md を写しなしで読む）
