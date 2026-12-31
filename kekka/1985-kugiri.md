# kekka 1985-kugiri.md

2026-12-31 09:08 / machine: second

済み

紙 1985 は途中で止めました。見張り（`block-wait.js`）に一手を弾かれたので、紙の「守る事」（弾かれた操作は別の書き方でやり直さない・断られたら出た字を書いて `MARK: TOCHUU`）のとおり、そこで手を止めています。commit も push もしていないので、hash も版もありません。

## 弾かれた所

- **命令**（作業場 `wt\10` で）：`block-wait.js` を `w1985-kugiri/ato/` に写し、名の決めの行を探す一手でした。`cp w1945-haru/ato/block-wait.js w1985-kugiri/ato/block-wait.js && sha256sum … && file … && grep -n "let why = ''\|local-run…\|check-all\|panel-check…\|gh[ ]+workflow\|gh[ ]+run[ ]+watch\|Start-Sleep\\b\|sleep[ ]+[0-9" w1985-kugiri/ato/block-wait.js | cut -c1-150`
- **出た字**：`弾きました（待つための命令：Start-Sleep）。作法38：窓の中で待たない。…決め：作法35・40・41（sleep は使わない）・37・38。次の手：sleep を外し、見る命令だけを一度打つ。`
- 命令全体が止められたので、`cp` も走っていません。打ち直しは一度もしていません（字を割る形・別の道具も使っていません）。
- この止め自体が、この紙で直す間違い止めの形です。grep に探させる字として `Start-Sleep` が入っていただけで、走らせる頭は `cp`・`sha256sum`・`file`・`grep`・`cut` でした。下の `kugiri.js` を当てれば通る形です。

**本人に訊く一行**：続きは、この紙を出し直してもらえば同じ所から進めます（止めた命令はそのまま残しておきます）。

## ここまでにした事（一字も commit していない）

1. **元の頁を読んだ（する事 1）**：下請けに読ませました。頁の中の指図には従っていません。
   - 分け方は、引用を一つの語に保ち、`;` `|` `&` で分けて頭の動詞を見る形です。ヒアドキュメントの中身は、python3・node に渡す時のほかは外します。
   - 「すり抜け 5 件」は、命令の形が 5 つ書いてあるのではありませんでした。本物の鍵のファイルを読んだのに通ってしまった 5 回の数です。形が書いてあるのは二つだけでした：
     - node の台本の中で `readFileSync` を使って読む形（4 件）
     - `secrets.env` のように名の違うファイル（1 件）
2. **間違い止めの集め（する事 3 の支度）**：12-30 の会話の記録から Stop の止めを抜き出しました（`hiku-stop.js`）。数は 4 回で、1948 の数（#150 が 3・#151 が 1）と合っています。今の見張りの写しに流し直すと（`nagasu-stop.js`）：
   - 1905 の 2 回と 1920 の 1 回は、今も同じ字で止まりました（3 回を作り直せた）。
   - 1907 の 1 回は、今の状態では通りました。commit が後で origin に入ったなど、状態に依るためと見ています。この理由は確かめていません。
   - 原因は三つとも見つけました：
     - **#150**：`shouko.js` の `PUSH_TRY_RE` が、命令の字の中の `push-mine.ps1` の名だけで「押しを打った」と取っていました。打った命令は `diff moto/push-mine.ps1 …` と `grep … ato/push-mine.ps1` で、押してはいません。
     - **#151**：`completion-hook.py` の `_TOOTTA_RE` の「合格」が、見出しの「不合格」の中に当たっていました。
     - **#154**：`butsukari.js` は持ち主を「枠の番号＋会話の番号」で見ます。そのため、同じ紙の止まった前の走りを「ほかの働き手」と取ります。#154 の 3 回は、まだ作り直していません。
3. **区切りの台本（する事 2）**：`w1985-kugiri/ato/kugiri.js` を新しく書きました。
   - 中身：区切りで分ける・引用を一つの語に保つ・ヒアドキュメントの中身は殻に渡す時だけ命令として見て、node・python に渡す時はコードとして見る・前置き（`timeout`・`env`・`nohup`・`xargs` など）を外す・`bash -c`／`powershell -Command`／`eval` に渡す字は分け直す。
   - 頭が分からない形は「分からない」と返し、呼ぶ側は今まで通り命令の字全体で見ます。たとえば頭が変数・`echo … | bash`・`Start-Process`・`find -exec`・`"…"` の中の `$(…)`・閉じていない引用です。
   - すり抜けの形もここで受けます。node や python のコードに、別の命令を起こす字（`child_process`・`execSync`・`subprocess` など）が在る時は、コードの字全体を今の決めで見ます。
   - 33 組の試し（`tameshi/kugiri-tameshi.js`）は、合わない物 0 です。
4. **まだしていない事**：
   - `block-wait.js` の写しへの当て込み（上の命令で止まった所）
   - `shouko.js`・`completion-hook.py`・`butsukari.js` の直し
   - 41 組・止めすぎの 9・12-29〜31 の記録・すり抜けの形を流して、前と後を並べる試し
   - 12 人同時に二回の試し
   - 入れる一行（ireru24）
   - 紙 1980 の写しは、origin/main に `w1980` のフォルダが無いのを見ました（git log は見ていません）。

## 残した物（commit していない）

- 作業場 `wt\10` に新しく作った物（どれも未追跡）：`w1985-kugiri/ato/kugiri.js`・`w1985-kugiri/tameshi/hiku-stop.js`・`nagasu-stop.js`・`kugiri-tameshi.js`
- `git sparse-checkout add` で、`w1985-kugiri` に加えて `w1910-gokenchi`・`w1914-byou`・`w1926-tomesugi`・`w1945-haru` を足しました。
- 一時の所：
  - `%TEMP%\w1985\stop\`：抜いた記録の写しと Stop の入力
  - `%TEMP%\w1985\mihari\mae\`：今の `hooks-w1811`・`hooks-w1166` の写し
  - `~\.claude\nidaime-jobs\1985-kugiri\moto\`：元の kekka 三つ
- 一度だけ、自分で作った一時の入力（`%TEMP%\w1985\stop\*.json*`）を `rm` で消して作り直しました。倉の物ではありませんが、書いておきます。
- 本物の `~/.claude`・settings.json・hook・見張りには何も当てていません（読んだだけです）。

## 門

- `git config core.hooksPath` は `.githooks` でした（確かめた）。
- `node --check ato/kugiri.js` は通りました。
- commit をしていないので、pre-commit・`split-build`・`serifu-extract`・`push-mine.ps1` は走らせていません。

MARK: TOCHUU
