# kekka 1921-horidashi-hitokoto-kiku-tokoro.md

2026-12-30 21:41 / machine: second

済み

掘り出しの一言（`word`）は、`tsukusu` が "1" でない時は取って来た後の絞りと記録にしか効かず、掘る先も取って来る数も変わりません。"1" の時だけ、帳の `url` に `{q}` が在る 7 つの掘り先で叩く URL が変わります。読んだのは今の origin/main（`1ee25dfda`）だけで、`node` は何も走らせていません。ファイルは変えず、commit も push もしていません。

## 1. 一言が届く道

**`.github/workflows/horidashi.yml`**
- 9〜12 行目：`word:` ／ `description: '一言（枠 887・空なら今まで通り）'` ／ `default: ''`
- 13〜16 行目：`tsukusu:` ／ `description: '尽きるまで掘る（枠 997・"1" で入れる・空なら今まで通りの 1 回）'`
- 一度だけ掘る側（`dig`）
  - 24 行目：`if: ${{ github.event.inputs.tsukusu != '1' }}`
  - 37 行目：`HD_WORD: ${{ github.event.inputs.word }}`
  - 38 行目：`run: node tools/horidashi.js`
- 尽きるまで掘る側（`dig-deep`）
  - 65 行目：`if: ${{ github.event.inputs.tsukusu == '1' }}`
  - 84 行目：`HD_WORD: ${{ github.event.inputs.word }}`
  - 85 行目：`HD_TSUKUSU: '1'`
  - 90 行目：`run: node tools/horidashi.js`
- 締め（`dig-deep-shime`）
  - 128 行目：`if: ${{ always() && github.event.inputs.tsukusu == '1' }}`
  - ここには `HD_WORD` を渡していません（140〜141 行目は `HD_PRESS` と `HD_LEGS_RESULT` だけ）。

**`tools/horidashi.js`**
- 139 行目：`const WORD = String(process.env.HD_WORD || '').replace(/[\u0000-\u001f<>"'`$\\]/g, '').trim().slice(0, 20);`
- この行は、制御文字と `< > " ' ` $ \` を落とし、前後の空白を除いて、頭から 20 字で切ります。

## 2. `horidashi.js` で `WORD` が出る行（Grep で全部拾った）

| 行 | 字のまま（80 字まで） | 区分 |
|---|---|---|
| 139 | `const WORD = String(process.env.HD_WORD \|\| '')…slice(0, 20);` | 作るだけ |
| 140 | `function wordHit(it) { if (!WORD) { return true; } const t = TROUBLES.find(x => x.key === WORD…` | ③ |
| 145 | `…expandWord(WORD, TROUBLES); console.log(JSON.stringify({ tsukusu: true, word: WORD, …` | ④（`--plan` で出すだけ） |
| 146 | `return require('./horidashi-tsukusu.js').run({ …, WORD: WORD, TROUBLES: TROUBLES, …` | 尽きる側へ渡す（4 で辿る） |
| 151 | `…naoshi: p.naoshi, word: WORD, axes: AXES.map(x => x.key), …` | ④ |
| 160 | `….filter(it => !seen.has(it.url)).slice(0, WORD ? u.limit * 2 : u.limit).filter(wordHit);` | ③ |
| 162 | `const wt = WORD ? TROUBLES.find(x => x.key === WORD …` ／ `if (!m && WORD && !TROUBLES.some(…` | ③ |
| 173 | `'一言：' + (WORD ? '「' + WORD + '」（この言葉に当たる物だけ拾った）' : …` | ④ |
| 179 | `const note = (WORD ? ['一言「' + WORD + '」で掘った'] : [])… [WORD ? '無し（「' + WORD …` | ④ |

どの行も `s.url`・`p.use`・`limit` の値は変えません。

## 3. 掘る先が決まる所（今の字）

- **142 行目**（掘る先の帳を読む）：`const allSources = readJson(SRC, []), sources = allSources.filter(s => !s.deep);` — `WORD` は無い。
- **72 行目**（`plan` の中）：`use.push({ id: s.id, limit: (s.limit || 20) + (boost ? Math.min(10, st[s.id].hitsAll) : 0), boost: boost });` — `WORD` は無い。
- **74 行目**：`const untried = sources.filter(s => s.reserve && st[s.id].runs.length === 0);` — `WORD` は無い。
- **75 行目**：`if (untried.length) { use.push({ id: untried[0].id, limit: untried[0].limit || 20, …trial: true }); …` — `WORD` は無い。
- **`plan` の呼び方**：149 行目 `const p = plan(sources, hist);` と 58 行目 `function plan(sources, hist) {` のとおり、`WORD` は渡っていません。前の回の記録の `h.word` を、外す数えと先に掘る数えから除く（57・61 行目）だけです。
- **105〜106 行目**（叩く URL を作る）：`const url = s.url.replace(/\{since\}/g, since);` — `WORD` は無い。置き換えるのは `{since}`（今日から 21 日前の日付）一つだけです。
- **一回に取る件数**：
  - 72 行目の `limit` は上のとおりで、`WORD` は無い。
  - 160 行目には `WORD` が在る。ただし順は「158 行目で `fetchSource(s)` が帳の URL のまま返した `items`（件数はこの時点で決まっていて、159 行目で `r.fetched` に入る）→ 新しさと見済みで絞る → `.slice(0, WORD ? u.limit * 2 : u.limit)` → `.filter(wordHit)` → `fresh`」です。
  - つまり変わるのは取って来た後に見る件数だけで、取って来る件数は変わりません。`limit` が `fetchSource` に渡る所はどこにも無いので、一言が無い時でも `limit` は取った後の切りにしか使われていません。

## 4. 尽きるまで掘る側（`tsukusu` が "1"）

- **`horidashi.js` 145〜146 行目**：`--plan` の時は `expandWord(WORD, TROUBLES)` を呼び、そうでない時は `run({ …, WORD: WORD, TROUBLES: TROUBLES, … allSources: allSources, … })` で渡します。
- **`horidashi-tsukusu.js` 42〜55 行目（`expandWord`）**
  - 43 行目：空の一言なら `{ pieces: [], terms: [], query: [] }` を返す。
  - 45 行目：空白や `、,・／/` で切り、英数のかたまりと、それ以外のかたまりに分けて `pieces` にする。
  - 46 行目：英字だけで 3 字未満の物と、よく出る英語の語を除く（強い物が一つでも在る時）。
  - 47 行目：`const terms = pieces.slice(), query = pieces.slice();`
  - 52 行目：日本語の切れには、言い換えの組の英語を一つずつ `query` に足す。
  - 50〜51 行目：言い換えの組と困り事の言葉は `terms` にだけ足す。
  - 54 行目：`return { pieces: pieces, terms: terms, query: query.slice(0, 4) };` で、探し言葉は最大 4 つ。
- **203 行目**：`const qs = s.url.indexOf('{q}') >= 0 ? (W.query.length ? W.query.map(t => ((s.qw != null ? s.qw : s.q || '') + ' ' + t).trim()) : [s.q || '']) : [''];`
  - `{q}` の在る掘り先は、探し言葉一つごとに「`qw`（無ければ `q`）＋空白＋その語」を作る。
  - 一言が無ければ `[s.q]` の一本。`{q}` の無い掘り先は `['']` の一本。
  - 同じ「形 \| URL \| 探し言葉」の物は一つにまとめ、`st.keys` に並べる。
  - 200 行目のとおり、これは新しく掘りを始める時の枝です。204 行目は、前の掘りが終わっていなければ前の一言の続きを掘ると言っており、その時は今の一言は URL に入りません。
- **99 行目（`buildUrl`）**：`s.url.replace(/\{q\}/g, () => encodeURIComponent(q))` のあと `{page}`・`{from}`・`{after}`・`{before}` を置き換える。
- **104 行目**（`gh-search-deep` の形）：`{q}` を `encodeURIComponent(q).replace(/%20/g, '+')` に、ほかに `{created}`・`{page}` を置き換える。
- **帳の数**：掘り先は 21 で、`deep` が 11、`deep` でない物が 10。
  - `{q}` の在る物は 7 つで、全部 `deep` です：`d-gh-token`・`d-gh-verify`・`d-gh-claudecode`・`d-hn`・`d-reddit`・`d-qiita`・`d-npm`。
  - `{q}` の無い `deep` は 4 つです：`d-gh-releases`・`d-zenn`・`d-note`・`d-devto`。
  - `deep` でない 10 には `{q}` は一つも在りません（`{since}` が在るのは `gh-` の 4 つ）。
  - 一言で叩く URL が変わると言えるのは、上の 7 つだけです。

## 5. 答え

**`tsukusu` が "1" でない時**
- ① 掘る先：無い（142・149・72〜75・106 行目に `WORD` が入っていない）
- ② 取って来る数：無い（`fetchSource` は 158 行目で URL のまま取る）
- ③ 取った後の絞り：在る（160 行目で見る件数を倍にして `wordHit` で絞る・162 行目で困り事に当て直す）
- ④ 記録と知らせ：在る（151・173・179 行目）

**`tsukusu` が "1" の時**
- ① 掘る先の並び（どの掘り先を使うか）：無い。どの掘り先を使うかを決めているのは 203 行目の `sources` で、その定義は読む範囲の外なので見ていません。
- ① 叩く URL：在る。203 行目で探し言葉が変わり、99・104 行目で `{q}` に入るのは、上の 7 つの掘り先だけです。
- ② 取って来る数：一本ずつの件数を決める字は、読んだ範囲には在りません。ただし 203 行目で、一つの掘り先が探し言葉の数だけ（最大 4 本）の掘りになり、掘る本数が増えます。
- ③ 取った後の絞り：`terms` は作られますが、使う所は読む範囲の外なので見ていません。
- ④ 記録：在る（200 行目 `word: h.WORD, terms: W.terms, query: W.query`・145 行目）

**一言ごとに掘る先を変える作りに要る所のうち、今 `WORD` が入っていない行**
- 142 行目：`sources = allSources.filter(s => !s.deep);`
- 72 行目：`use.push({ id: s.id, limit: (s.limit || 20) + (boost ? … : 0), boost: boost });`
- 74 行目：`const untried = sources.filter(s => s.reserve && st[s.id].runs.length === 0);`
- 75 行目：`use.push({ id: untried[0].id, limit: untried[0].limit || 20, …trial: true });`
- 149 行目：`const p = plan(sources, hist);`
- 106 行目：`const url = s.url.replace(/\{since\}/g, since);`
- 158 行目：`const items = (await fetchSource(s)).filter(it => it.title && it.url);`
- 99 行目（`buildUrl`）と 104 行目は `WORD` の名を直には持たず、引数の `q` を通して受けます。

**頭の注と作りの字が合わない所**
- 8 行目の注は `当たった掘り先は先に掘り、上限の数も一つ広げる。` ですが、72 行目は `+ (boost ? Math.min(10, st[s.id].hitsAll) : 0)` で、前の当たりの数だけ（10 まで）広げます。
- 7 行目の注は `控えの掘り先を毎回一つ試す。` ですが、74 行目は `s.reserve && st[s.id].runs.length === 0` で、まだ一度も試していない控えに限ります。試し終われば試しは無くなります。
- 8 行目の「上限の数」は、作りでは 160 行目の取った後の切りにしか使われず、取る数の上限にはなっていません（3 のとおり）。
- 138 行目の注と 140・162・151・177 行目は合っています。

## 関門
- 読むだけの紙なので、版は上げていません。ファイルを変えず、commit も push もしていません。
- そのため commit の時の関門（`node --check`・`split-build.js check`・`serifu-extract.js --check`・pre-commit フック）と `push-mine.ps1` は、どれも回していません。
- `core.hooksPath` も今回は見ていません。
- `{q}` と `deep` の数を数えるため、帳を手元の一時フォルダに書き出して grep で数えました。URL は写していません。

MARK: OWARI
