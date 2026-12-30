# kekka 1861-hori-sumi.md

2026-12-30 14:08 / machine: second

済み

# 紙 1861 の返り：Stop の hook の写し（sumi-gate.js）

写しで試し終え、commit して押しました。7 日分の記録で数えると、この仕組みが在ったら止めた「済み」は **0 件**、間違って止めた数も **0 件** でした。費用は一手番で 2 秒ほどなので、推しは「入れる」です。二代目の `settings.json` と hooks は触っておらず、入れる一行は下書きだけにしてあります。

## 変えた物
置き場 `w1861-sumi/` を新しく作りました。本体・画面・声・パネルは触っていません。
- `sumi-gate.js`：Stop の hook の写しです。この手番に変えたファイルに当たる検査だけを回します（`.js` は `node --check`、`parts/<名>` は `split-build check <名>`、本体・二冊・serifu-extract.js・parts は `serifu-extract --check`）。
  - 落ちたら終わらせません。同じ失敗が三回続いたら終わらせて「人へ」と書きます（systemMessage と `~/.claude/sumi-gate/sumi-gate.log`）。
  - 検査が固まった時は、一つ 20 秒・全部で 40 秒で切って通します。止めるのは一手番で 5 回までです。最後の行が `MARK: TOCHUU` の時と、裏の走りが残る時は止めません。
  - 状態を書けない時・入力が壊れた時・hook 自身が壊れた時は、止めずに exit 0 で通します。
  - 元と違えた所が二つあります。元は `stop_hook_active` が真なら即通しますが、それだと「三回」に届かないので使っていません。また、hook が止めた時に会話へ戻る字を、手番の始まりに数えないようにしました（数えると数えが毎回戻って止まり切りになります）。
- `test-sumi-gate.js`：仮の家で試す台本です。
- `replay-7d.js`：7 日分の記録で数える台本です。会話の中身は出さず、数とファイルの名だけを出します。
- `README.md`：比べ・試し・数え・推しの全文です。
- `NOTICE` と `LICENSE-getactuallydone.txt`：Apache-2.0 の断りと全文です。
- `hooks-stop-shitagaki.json`：本人が貼る一行の下書きです。

## 1. 元
- 元の commit は `3e9548f37e595b49cbd00900fc26d9d2f4ba8e9f`（2026-10-20・Apache-2.0）です。
- Stop の hook に関わる所は全部読みました：cli.py・fast.py・state.py・changes.py・hookio.py・config.py・hooks.json・stop.sh・DECISIONS.md・README。
- 元の CLAUDE.md・AGENTS.md の指示は読む物として扱い、従っていません。
- 元の Python のコードは写さず、働きだけを node で一から書きました。

## 2. 今在る物との重なり
- 写さなかった物（重なる・当たらない）：
  - push の見張り（push-mine.ps1・pre-push・secret-gate と重なる）
  - 雲の全部の検査（雲の check-all・check.yml と重なる）
  - 畳んだ後に決まりを読み直す仕組み・起きた時の確かめ
  - pytest のテストの書き替えの見張り（この家には当たる物が無い）
- まだ誰も見ていない所は四つです：
  1. commit せずに終えた手番の変更
  2. 直下でない `.js`（pre-push の node --check は直下だけ）
  3. `~/.claude` の台本と紙の置き場（git の hook がそもそも無い）
  4. 窓の手番（紙の MARK と lock A は二代目の紙だけ）
- 「同じ失敗が三回で人へ」に当たる物は、今は在りません。

## 3〜4. 仮の家で試した
- 21 項目すべて通り、止まり切りは **0 件** でした。
  - 通る時・落ちる時・三回続く時（三回目は「人へ」）
  - 検査が固まる時（2 秒で切って通す・2.5 秒）
  - 変えた物が無い時（何もしない・0.2 秒）
  - TOCHUU の時と裏の走りが残る時（止めない）
  - 同時に 4 本（2 本落ち・2 本通り。それぞれ 3 回目・1 回目で終わる）
  - ほかに：毎回違う失敗でも 6 回目で人へ・壊れた入力・状態を書けない時・Bash で書いたファイルも拾う
- 本物の koushu-handan でも一度回しました。三つの検査が通り、全体で 1.9 秒でした。

## 5. 7 日分（12-23〜12-30）で数えた
- 読んだのは記録 1,255 本・手番 1,502 です。そのうち検査に当たるファイルを変えた手番は 61 でした（OWARI 23・TOCHUU 30・MARK 無し 8）。
- 手番の終わりの中身で node --check を 155 回回しました。手番の終わりの中身が分からなかったファイルが 7 つあります。
- 止めた「済み」は 0 件、間違って止めた数も 0 件です。
- 一回で増える秒：
  - node --check 1 本で中央 0.09 秒（最大 0.27 秒）
  - split-build check 0.26〜0.41 秒、serifu --check 0.74 秒
  - koushu-handan で回す時の git status 約 1 秒
  - 合わせて一手番 2 秒まで（上限 40 秒）
- 数えの限り：
  - Bash で書いたファイルは記録から拾えないので、数えに入っていません。
  - split-build と serifu は手番の終わりの木を作り直せないので、手番の中で回された検査の返りで数えました。

## 推し
間違って止めた数が 0 件なので、「入れない方が良い」には当たりません。ただ 7 日で止めた「済み」も 0 件なので、効くのは上の「まだ誰も見ていない所」1〜4 を安く塞ぐ所です。

**推し：入れる。** 入れるのは本人の手で、二つです：
1. `w1861-sumi/sumi-gate.js` を `~/.claude/hooks-w1166/sumi-gate.js` へ写す。
2. `~/.claude/settings.json` の hooks に次の一行を足す。

```
"Stop": [{"hooks": [{"type": "command", "command": "node", "args": ["C:/Users/kokoa/.claude/hooks-w1166/sumi-gate.js"], "timeout": 60, "statusMessage": "sumi gate"}]}]
```

外す時は、この一組を消すだけです。

## commit・版・関門
- commit `32aac2411` を push-mine.ps1 で押しました（`61dc0e4de..32aac2411 main -> main`）。origin/main に在るのも確かめました。
- 版は **v1664 のまま** です（ver.txt を含め、版の番号は触っていません）。stable の札も触っていません。
- 関門の結果：
  1. `core.hooksPath` は `.githooks` でした。
  2. `node --check` は変えた .js 三つ（sumi-gate.js・test-sumi-gate.js・replay-7d.js）すべて通りました。parts と台詞には触れていないので、split-build check と serifu --check は当たりません。
  3. pre-commit が走って通りました（koushu-handan・panel とも部品を繋いだ物が一字も違わない）。
  4. push-mine.ps1 は次のとおり通りました：secret-gate（秘密の字 0 個）、kakari oseru（`ok:true`）、pre-push（構文検査 NG 0 件・split-build ok・secret-gate）、push の終了コード 0。
- 木には前から、ほかの手の書きかけ（声の m4a・reports/voice-kana.tsv など）が commit されずに残っていました。触らず、commit にも入れていません。
- 元の写し（`src/gad`）と数えの途中の物（`replay/`）は、紙の置き場 `nidaime-jobs/1861-hori-sumi/` に置いたままです（リポジトリの外）。

MARK: OWARI
