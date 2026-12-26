# kekka 0908-claude-code-second-machine-share.md

2026-12-26 15:12 / machine: second

済み

二台で同時に回す時に、決まりの上で守るべき事を一つ：**二台とも本人だけが、改造していない Claude Code に自分の契約でサインインして使う。鍵（サインインの印）を写したり、他の道具に渡したり、他の人に使わせたりしない。**

（調べた日：2026-12-26。公式の頁を先に読んだ。Max と Pro の使用量の説明の頁（`support.claude.com/en/articles/11014257…` と `…/8324991…`）は 404 で、読めなかった。）

---

## 1. 同じ人が二台で同時に使う事は認められているか。台数や同時の本数の決まり

- **答え：** 「二台で同時に使ってよい」とはっきり書いた公式の文は見つからなかった。台数や同時の本数の上限を書いた公式の文も見つからなかった。
  - 公式の頁では、サインインしている機械と browser を全部見て、管理できる。複数の機械でサインインする事は前提になっている。
  - 費用の頁は「複数の instance を回す事や自動化」を、使用量が増える理由として挙げている。禁止はしていない。
  - 利用の決まりで禁じているのは、他の人と共有する事（サインインの情報や鍵を他の人に渡す事、契約を他の人に使わせる事）である。本人が自分の機械を二台使う事を禁じた文は無い。
- **台数・本数の決まり：** 分からない（公式の頁に数が書かれていない）。
- 元の URL：
  - https://support.claude.com/en/articles/13124001-managing-your-active-sessions
  - https://code.claude.com/docs/en/costs
  - https://www.anthropic.com/legal/consumer-terms
  - https://code.claude.com/docs/en/legal-and-compliance

## 2. 使用量は二台で分け合うか。5 時間の区切りと週の区切りは一緒に数えるか

- **答え：** 分け合う。上限は契約ごとに一つで、claude.ai・Claude Code・IDE の使用は全部同じ上限に入る（"all activity in both tools counts against the same limits"）。だから二台分の使用は足し合わされる。
  - Pro と Max には、5 時間の上限と週の上限の二つがある。Ultra は週の上限だけで、確かめ済みの Ultra には 5 時間の上限が無い。
  - 二つは別々の上限で、どちらか片方に当たっても止まる。上限に当たって片付けの間に使った分も、週の上限に数える、と書かれている。
  - 同じ使用が両方に数えられるのか、細かい数え方は分からない（公式の頁に説明が無い）。
  - 気を付ける所：`/usage` に出る数はその機械の分だけで、他の機械や claude.ai の分は入らない（"usage from other devices or claude.ai is not included"）。二台の合計は、claude.ai の 設定 → 使用量 の画面で見る。
- 元の URL：
  - https://support.claude.com/en/articles/11145838
  - https://code.claude.com/docs/en/costs

## 3. モデルごとの別の上限。どのモデルと深さが使用量を多く使うか

- **モデルごとの上限：** ある。
  - Max と Ultra には、Fable だけの別の週の上限がある。（**未確かめ**：元が一つだけ）
    - 元の URL：https://support.claude.com/en/articles/11145838
  - Claude Code には「Opus の上限に当たった」「Sonnet の上限に当たった」という知らせがある。`/model` で別の系統に替えると続けられる。（**未確かめ**：元が一つだけ）
    - 元の URL：https://code.claude.com/docs/en/costs
- **多く使う物の公式の目安**（どれも **未確かめ**：元は費用の頁一つだけ。https://code.claude.com/docs/en/costs ）
  - Opus は Sonnet より多く使う。重い仕事は Opus、軽くて範囲の決まった仕事は Sonnet、簡単な下請けは haiku を指定する、と勧めている。
  - 本の窓のモデルを Opus にすると、それを受け継ぐ下請けも Opus になる。
  - 考える分（thinking）は出力として数える。初めの枠は、モデルによっては一回で数万 token になる。`/effort` で下げられる。
  - 計画の形で動く agent teams は、普通の使い方の約 7 倍の token を使う。
  - 長い文脈・cache が効かない時・予定の仕事・背景の確かめ・下請け・圧縮も使用量を使う。窓が休んでいても、予定の仕事は決まった間で文脈を全部送る。

## 4. 二台で同時に回すと、サインインが切れる・片方が追い出される事があるか

- **公式：** 「一つしかサインインできない」という決まりは公式の頁に無い。サインインの印の期限も書かれていない。
  - サインインの管理の画面で一つの session を切ると、その機械は Claude から出される。ただし Claude Code からは出されない、と書かれている。
  - 別の公式の頁は、「全部の session から出る」と Claude Code からも出される、と書いている。二つの頁の書き方が少し違う。
  - 元の URL：
    - https://support.claude.com/en/articles/13124001-managing-your-active-sessions
    - https://support.claude.com/en/articles/10310342-how-do-i-log-out-of-all-active-sessions
- **公に出ている報告：** 不具合の報告はある。どれも 2026 年に閉じられているが、直ったと確かめた文は見つからなかった。
  - 同じ Max の契約で別の機械にサインインすると、もう一方の印が無効になる。
  - 同じ機械で同時に何本も回すと、印の更新がぶつかってサインインが切れる。
  - 二台目でサインインすると、一台目が知らせ無しに出される。
  - 今の版で起きるかどうかは分からない（公式の説明が無く、報告は閉じられた物だけ）。
  - 元の URL：
    - https://github.com/anthropics/claude-code/issues/25185
    - https://claudeissues.com/issue/20310-oauth-token-expires-when-using-claude-code-on-multiple-devices
    - https://claudeissues.com/issue/41507-oauth-token-race-condition-causes-session-logouts-when-running-multiple-concurre
    - https://claudeissues.com/issue/40419-single-active-session-policy-logs-out-other-devices-with-no-warning

## 5. 自動で回し続ける使い方で、決まりの上で気を付ける所

- **答え：**
  - **bot や script での使用：** 利用の決まり 3.7 は、bot・script などで機械に使わせる事を禁じている。例外は、API の鍵で使う時と、Anthropic がはっきり認めた時だけ。Claude Code そのものを使う事は認められた使い方に入ると読めるが、どこまで自動にしてよいかの線は公式に書かれていない。どこまで許されるかは分からない（線を引いた公式の文が無い）。
  - **使用量の前提：** Pro・Max・Ultra の上限は「普通の、一人の使い方」を前提にしている。
  - **サインインの印の使い道：** 契約のサインイン（OAuth）は、Claude Code と Anthropic 自身の app の普通の使い方のための物。他の道具や Agent SDK の自作の物に、その印を使ったり集めたり中継したりしてはいけない。Agent SDK を使う開発は API の鍵を使う。
  - **共有：** サインインの情報や鍵を他の人に渡す事、契約を他の人に使わせる事は禁止。
  - **知らせ無しの措置：** Anthropic は、知らせ無しにこれらの決まりを守らせる措置を取る事がある。
  - **使用量の注意：** 予定の仕事は、窓が休んでいても決まった間で文脈を全部送って使用量を使う。自動で回す時は、間を長めにし、モデルや深さを軽くする。
- 元の URL：
  - https://www.anthropic.com/legal/consumer-terms
  - https://code.claude.com/docs/en/legal-and-compliance
  - https://code.claude.com/docs/en/costs
  - （報道：https://www.theregister.com/2026/02/20/anthropic_clarifies_ban_third_party_claude_access ）

---

紙は追加の file を頼んでいないので、PUT はしなかった。手元では何も変えていない。
