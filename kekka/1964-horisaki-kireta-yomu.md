# kekka 1964-horisaki-kireta-yomu.md

2026-12-31 04:05 / machine: second

済み

**一行目**：途中で切れたのは npm の 2 本（`d-npm|claude 取り違え`・`d-npm|claude misunderstand`、どちらも HTTP 429 の回数の制限が 20 回に届いた）、断られたのは Reddit の 2 本（`d-reddit|取り違え`・`d-reddit|misunderstand`、どちらも 1 頁目から HTTP 403）。今回だけではありません。読めた前の尽きるまでの掘り 5 回でも、毎回この 2 つの掘り先が同じ訳で切れ・断られています（一言が替わっても同じ）。

---

### 1. `d1f3f48cf`（12-30 18:26:17Z「脚 4」）の `reports/horidashi/hori/state.json`
掘り先ごとの状態は `keys` 欄（398 行目から）にあります。数え上げは `ends` 欄（642 行目）、まとめの字は `why` 欄（651 行目）です。

| 掘り先（keys の鍵） | 行 | end | 頁 | 取れた数 | 新しい数 | limits | lastErr | why |
|---|---|---|---|---|---|---|---|---|
| d-gh-token\|claude 取り違え | 399 | tsukita | 24 | 1 | 1 | – | – | 底の日付（2023-03-01）まで来た |
| d-gh-token\|claude misunderstand | 418 | tsukita | 24 | 0 | 0 | – | – | 同上 |
| d-gh-releases\| | 437 | tsukita | 1 | 100 | 0 | – | – | 前に掘り尽くした所まで来た |
| d-hn\|claude 取り違え | 452 | tsukita | 1 | 0 | 0 | – | – | 頁が空 |
| d-hn\|claude misunderstand | 467 | tsukita | 2 | 7 | 2 | – | – | 頁が空 |
| **d-reddit\|取り違え** | 484 | **kotowari** | 0 | 0 | 0 | – | HTTP 403（496 行） | 断られた（HTTP 403・取り直さない…） |
| **d-reddit\|misunderstand** | 499 | **kotowari** | 0 | 0 | 0 | – | HTTP 403（511 行） | 同上 |
| d-zenn\| | 514 | tsukita | 1 | 48 | 0 | – | – | 前に掘り尽くした所まで来た |
| d-qiita\|tag:claudecode 取り違え | 529 | tsukita | 3 | 195 | 1 | – | – | 頁が空 |
| d-qiita\|tag:claudecode misunderstand | 546 | tsukita | 1 | 0 | 0 | – | – | 頁が空 |
| d-note\| | 561 | tsukita | 1 | 25 | 0 | – | – | RSS は遡れない |
| d-devto\| | 576 | tsukita | 145 | 14358 | 1 | 1 | 間あけ…次の脚へ回した（593 行） | 頁が空 |
| **d-npm\|claude 取り違え** | 596 | **kireta** | 150 | 37500 | 0 | 20（612 行） | 回数の制限（HTTP 429）・60 秒待つ | 途中で切れた：回数の制限が 20 回続いた |
| **d-npm\|claude misunderstand** | 616 | **kireta** | 151 | 37750 | 0 | 20（632 行） | 同上 | 同上 |

`ends` は `{"n":14,"tsukita":10,"kireta":2,"kotowari":2,"torenai":0,"kieta":0,"all":false}` で、上の表と数が合います。

### 2. 走り 52807479550 の記録
- 記録を掘り先の鍵の名（`d-npm|…`・`d-reddit|…`）で絞ると **0 行** でした。dig-deep の記録には頁ごとの字も HTTP の字も出ていません。出ているのは脚ごとの一行と、終わりの知らせの中の掘り先ごとの一行だけです。そこで掘り先の表示名で絞りました。
- 走りの中身：dig-deep (1)〜(12) の 12 本（`HD_LEGS: 12`）と dig-deep-shime。掘ったのは 1〜4 で、5〜12 は「この押しの掘りは済んでいる…この脚は何もしない」です。
- 脚ごとの一行：脚1「残りの掘り先 3・この脚 267 頁」→ 脚2「残り 2・79 頁」→ 脚3「残り 2・80 頁」→ 脚4「終わり（尽きた 10・途中で切れた 2・断られた 2）・78 頁」。

掘り先ごとに返った字（dig-deep (4) の「掘る」の段、18:26:16Z）：

| 掘り先 | 記録の行 | 返った字（頭） |
|---|---|---|
| Reddit「取り違え」 | 1752 | 0 頁・新しい 0・外した 0・断られた（HTTP 403・取り直さない・次の掘りでまた試す） |
| Reddit「misunderstand」 | 1753 | 同上 |
| npm「claude 取り違え」 | 1759 | 150 頁・新しい 0・外した 0・途中で切れた（回数の制限が 20 回続いた…） |
| npm「claude misunderstand」 | 1760 | 151 頁・新しい 0・外した 0・同上 |

状態の番号は、npm が 429、Reddit が 403 です（state.json の lastErr から）。

脚ごとの state.json の commit で見た npm の進み（頁/limits）：
- 脚1 `b39285ab5`：35/2 と 35/2
- 脚2 `31c38e45a`：72/8 と 71/8
- 脚3 `82aa9376a`：113/14 と 110/14
- 脚4 `d1f3f48cf`：150/20 と 151/20

1 脚で 6 回ずつ 429 が溜まって 20 に届いています。Reddit は脚1の時点で既に kotowari・0 頁でした。

### 3. 前の尽きるまでの掘りとの比べ
印は `gh api …commits?path=reports/horidashi/hori/state.json&per_page=30` で拾い、各回は終わりの commit の state.json の `why` と `keys` を読みました。

| 一言（走り） | 終わりの commit | why | npm | Reddit |
|---|---|---|---|---|
| watchdog flapping（52626399293・12-29 22:22Z〜） | `2d4bd224e` 脚4 | 14 のうち尽きた 10・切れた 2・断られた 2 | kireta（429・153/150 頁・L20） | kotowari（403・0 頁） |
| 見積 estimation（52634234700・23:13Z〜） | `b22f5775f` 脚4 | 同上 | kireta（148/147 頁） | kotowari（403） |
| 見積 estimation（52647499938・12-30 00:39Z〜） | `9611091df` 脚5 | 同上 | kireta（167/164 頁） | kotowari（403） |
| estimate duration（52699161442・07:01Z〜） | `342d5d136` 脚5 | 同上 | kireta（162/160 頁） | kotowari（403） |
| 聞き返 clarify（52706687375・07:54Z〜） | `ca23d5c6d` 脚6 | 同上 | kireta（156/157 頁） | kotowari（403） |
| 取り違え misunderstand（52807479550） | `d1f3f48cf` 脚4 | 同上 | kireta（150/151 頁） | kotowari（403） |
| （参考）空振り false positive（52816091855・掘りの途中） | `c916a3916` 脚2 | まだ無い | 掘りの途中（11 頁） | 既に 3 本とも kotowari（403） |

- 毎回同じで、6 回とも 10/2/2、npm は 429 で kireta、Reddit は 403 で kotowari です。
- 30 件の窓は 12-29 22:28Z（`a81256819`）までで、それより前の 12-29 の掘りは読んでいません。

### 4. `tools/horidashi-tsukusu.js` で決めている所
`d1f3f48cf` の時の物を読みました。最後に変わったのは `d77285ad5`（12-26）で、origin/main との違いはありません。

- **165〜176 行**：終わり方の名と、古い state を `why` の字から読む所（171 行 `/回数の制限/`→kireta、172 行 `/HTTP 40[13]|断られた/`→kotowari）。
- **255 行**：429 か、解ける刻の付いた 403 は「回数の制限」として扱う。
- **257 行**：`K.limits = (K.limits || 0) + 1`。待ちは retry-after が無ければ 60 秒です（256 行）。
- **259 行**：`K.limits >= 20` で `end='kireta'`、why は「回数の制限が 20 回続いた」。
- **264 行**：解ける刻の無い 401・403 は一度で `end='kotowari'`（取り直さない）。
- **265 行**：それ以外の落ちが 3 回で torenai。
- **298 行**：生きている掘り先が無くなったら `endCounts` で `ends`・`why` を作る。
- 字の元：`tools/horidashi.js` 87 行の `get()` が、`HTTP <番号>` と retry-after / x-ratelimit-reset を e.waitMs / e.resetAt に積みます。Reddit の 403 にはこれが無いので 264 行に落ちます。

### 読んで分かった事と直し案（何も変えていません）
- **事実**：`limits` を 0 に戻す所はファイルのどこにもありません（grep で 257 行の足し算だけ）。なので「20 回**続いた**」ではなく、脚をまたいだ**通しで 20 回**です。一脚約 6 回で、4 脚目に必ず届きます。why の字と中身が合っていません。
  - 案 A：頁が通ったら limits を 0 に戻し、字のとおり連続で数える。
  - 案 B：字を「通しで 20 回」に直す。
  - 推しは A です。npm は 60 秒待ちで頁は進んでおり、尽きる前に数で切っています。
- **事実**：npm は 150 頁・37500 件を取って新しい物が 0（zeroRun 150）でした。npm の検索は一言に関係なく claude の包みを広く返しているように見えます（これは見込みで、確かめていません）。案：npm-deep は「新しい 0 が N 頁続いたら尽きた扱い」にするか、一言が入る包みだけ数えるかを比べる。
- **見込み**：Reddit の 403 は、雲の番地か、名乗りの `horidashi-script` を Reddit が断っている物と見ます。元は 1 つも当たっていないので、「確かめた」には数えません。案：Reddit は OAuth の口へ替えるか、雲の掘りでは掘り先から外し「断られた」に数えないようにする。

---
- 変えた物：なし（読むだけ）。commit・push もなし。なので版も commit の印もありません。
- 関門：commit が無いので、node --check・split-build・serifu-extract・pre-commit・push-mine.ps1 はどれも回していません。core.hooksPath も見ていません。
- 掘りの起こし・走り直しはしていません。手元に作った物は一時置き場の `/tmp/s1964/`（state.json の写しと、まとめを出す node の小さな台本）と `/tmp/st.json`・`/tmp/run.log`・`/tmp/run.err` だけで、リポジトリの外です。

MARK: OWARI
