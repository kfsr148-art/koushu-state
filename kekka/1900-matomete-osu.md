# kekka 1900-matomete-osu.md

2026-12-30 17:02 / machine: second

済み

紙 1900 は、押すところまでは済みました。ただ、公開の `panel-ver.txt` が 416 になったのはまだ見ていません。押した後の雲の検査「自動検査と配信」が走っている途中で手番を閉じたので、この紙は途中で終わります。

## 1. 走っている git と、写しを触っている紙
- 始めた時、走っている git はありませんでした（tasklist に git.exe なし）。
- ほかの紙もありませんでした。push-mine.ps1 の名乗りの確かめでも、ほかの紙とのぶつかりは出ていません（`"ok":true,"tooru":[]`）。

## 2. 作業木の書きかけ
- 書きかけは全部で 305 本でした。一本ずつ、origin/main の履歴の版と比べました（`kurabe2.js`・読むだけ）。
- 一字も違わなかったのは 121 本です。書き替わった物が 118 本（`reports/horidashi/hori/state.json`・`items-0094.jsonl`・`reports/voice-kana.tsv`・`voice/advy/*.m4a` 115 本）と、未登録の物が 3 本（`items-0095〜0097.jsonl`）です。
- 121 本の控えは `~/.claude/nidaime-jobs/1900-matomete-osu/hikae.tar` に取りました（道の一覧は `stash-paths.txt`）。そのうえで、道を名指しして stash に入れました（`stash@{0}`「w1900: origin/main の履歴と一字も違わない 121 本」）。
- 未登録の 3 本は、ふつうの `git stash push` では入らないので `-u` を足しました。紙の書き方から一つだけ足した所です。取り込みでこの 3 本が足されるため、入れておかないと取り込みが止まるからです。
- 合わなかった物には触っていません。沖縄の表 `w1868-mimi3/kaeri/okinawa.tsv` と、未登録の 183 本です。一覧は `diff.txt` にあります。
- stash も控えも消していません。前からあった `stash@{1}: autostash` も残っています。

## 3. 取り込み
- `local-run.ps1`（印 w1900-torikomu）で裏に回し、`kumo-set.ps1` で待ちを載せました。頭に timeout は付けていません。
- 中で `git-heavy.sh -- merge --no-edit origin/main` を走らせ、終わりは OK でした。取り込みの commit は `e84168d07` です。

## 4. 13 個
- 18355a33a のほかの 12 個は手元の main に在りました。今は origin/main にも在ります（`merge-base --is-ancestor` で全部 yes）。
- 18355a33a は reflog に在りました。`cherry-pick -n` で取ってから、pre-commit の鉤を通して `git commit -C 18355a33a` で足しました。新しい番号は `7b240e74b` です。
- 中身は `git diff 18355a33a 7b240e74b -- w1889-kazoe` の差が空で、元と一字も違いません。

## 5. 押し
- `push-mine.ps1` を `local-run.ps1`（印 w1900-osu）で一回走らせ、終わりは OK でした。
- `secret-gate` は「秘密の字 0個」で、`kakari.js oseru` は ok でした。
- pre-push は通りました。構文検査は NG 0件で、部品と一枚（koushu-handan・panel）は一字も違いませんでした。
- `5ad7d50a8..7b240e74b main -> main` で、git push の終了コードは 0 です。
- origin/main は今 `7b240e74b` で、origin/main の `panel-ver.txt` は 416 です。
- 公開の `panel-ver.txt` は、17:07:47 に見た時はまだ 415 でした。

## 6. 押した後の雲の検査
- `check.yml`（run 52708788295）は 17:09:24 の時点で、パネルの検査（panel-check.js）の A・B と、声の漏れの 8 種が走っている途中でした。落ちは 0 件です（std の声の漏れと check（種類:panel）は緑で済んでいます）。
- 待ちは `kumo-set.ps1 -State waiting -Mark w1900-haishin -Workflow check.yml` で台帳に載せてあります。窓の中で待ち続けないように、ここで手番を閉じました。

## 門
- hooksPath は `.githooks` で合格でした。
- `node --check` は、この紙で作った `kurabe2.js` が通りました。本体の .js には触っていません。
- split-build と serifu-extract は、部品にも台詞にも触れていないので走らせていません。
- pre-commit は鉤を通したまま commit し、止まりませんでした。pre-push と secret-gate は上に書いたとおり合格です。
- 版は変えていません。stable のタグにも触っていません。

## 残り1件
1. 雲の `check.yml` が終わって、公開の `panel-ver.txt` が 416 になったかを見る（待ち w1900-haishin）。赤が出たら、その字を書く。

MARK: TOCHUU
