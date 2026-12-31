# kekka 1981-sumi-ireru.md

2026-12-31 08:55 / machine: second

済み

紙 1981 は終わりまで行けていません。直しと試しは揃い commit も一つ作りましたが、push-mine.ps1 が押さずに終わったので、決まりどおり別の道は取らずにここで止めます。貼る一行はまだ main に在りません。

## 押せなかった所
- 打った命令：`powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\wt\5"`
- 出た字：
```
作業場（C:\Users\kokoa\Desktop\mahjong\wt\5）から押す：fetch してから origin/main を取り込み、HEAD:main へ押す
error: Unable to create 'C:/Users/kokoa/Desktop/mahjong/koushu-handan/.git/worktrees/5/index.lock': File exists.
Another git process seems to be running in this repository, or the lock file may be stale
error: could not detach HEAD
取り込みが始まらなかった（1）。押していない
```
- 09:31 に読むだけで見ると、`index.lock` はもう在りませんでした。その時だけ別の git が掴んでいたようです。錠は消していません。
- commit は作業場 wt\5 の自分の枝に一つ在るだけで、origin/main には入っていません。押した後の commit の番号はまだ無いので、書けません。
- 書きかけ（commit していない物）は在りません。exit 5（印を取られた）ではないので、`sute/` の枝は作っていません。

## 変えた物（新しい置き場 `w1981-sumi/` だけ・本体と版は触っていない）
- **`sumi-gate.js`（する事 1）**：前の字（w1861）に同じ試しを掛けて、不具合を二つ起こしてから直しました。
  - 間違って止める：cwd が元の写し koushu-handan など皆で使う木に在ると、手番の後に他人が書いた物を拾って止めた（試し 11a）。
  - 見落とす：cwd が `~/.claude` へ移ると、自分の作業場で Bash で書いた物を見なかった（試し 11c）。
  - 直し：手番の後の変更を拾うのは、一枚の紙だけの作業場（wt\N のように元の写しから切った木）に限りました。見る木は cwd の木と、この手番に Edit した道の木です。皆で使う木では Edit した道だけを見ます。見るだけの `git status` には `--no-optional-locks` を付け、錠を取らないようにしました。
  - 作業場を作り直した時の書き替え（作り直しの `switch -c`・取り込みの `rebase`）は、前の字でも「変えた」と取りませんでした（試し 12）。ここは直していません。
- **settings.json（する事 2・読んだだけ）**：`Stop` には前からの一組（`tome-issho.js`）が在ります。それは消さずに、その後ろへ一組足す形にしました。
- **`settings-tasu.js`**：settings.json に一組を字で差し込む・抜く台本です。足した所の外で前と一字も違わない事を確かめます。写しで「足す→抜く」をすると、元と同じ字（`3b2596a8`）に戻りました。
- **`ireru25.ps1`（する事 4）**：ireru23 と同じ作りです。紙の走りを 60 分まで待ち、写しを二つ取ります。指紋が違えば何も変えず、`-Modosu` で戻します。紙 1980 の ireru24 はこの時 main に無かったので、入れていません。
- 試しの台本：`tameshi/test-sumi-gate.js`・`tameshi/doji12.js`・`tameshi/tameshi25.ps1`。結果は `README.md` に書きました。

## 試しの結果
- **前の 21 項目＋足した 4 項目（する事 3）**：直した字で 25 項目すべて通り、止まり切りは 0 です。
  - 機が混んでいて node 一本の立ち上がりに 2〜3 秒かかったので、試しを段に分け、検査の切りを 10 秒にしました（固まる試しだけ 2 秒のまま）。
  - 試し 7 は、試しの並べ方のせいで書いた刻が手番の始まりより前になり、一度落ちました。並べ方を直してその段だけ流し直したので、締めの行は 26 件と出ています。gate の字は変えていません。
- **12 人同時・二回**：二回とも、間違って止めた 0・止まり切り 0・見落とし 0 です。正しい手番の 6 人は 1 回目で通り、落ちる手番の 6 人は 3 回目に「人へ」で通りました。前の字に同じ試しを掛けると、見落としが 3 でした。
- **一手番で増える秒（混んだ 12 人の時）**：何も変えていない手番で 2.7〜4.1 秒、.js を変えた手番で 6.5〜8.2 秒です。
- **本物の作業場 wt\5**：家に置いた gate を一度手で回すと、4 つの検査が通って止めませんでした。全体で 32.8 秒（検査は 11.4 秒）でした。hook の上限の 60 秒を越えても、Claude が hook を切って通すので止まり切りにはなりません。
- **ireru25 を写しの家で（する事 5）**：入る・二度貼る・戻る・戻るを二度・また入る・指紋違い二つ・途中で落ちる・置いた後に崩れる・紙が走っている間の待ち切り、の 11 回すべて通りました。本物の settings.json は前と同じ字のままです。

## 通した門
- (1) `core.hooksPath` は `.githooks` でした。
- (2) 変えた .js 4 つに `node --check` を掛け、全部通りました。parts と台詞は触っていないので、split-build check と serifu --check は対象外です。
- (3) pre-commit を走らせて commit しました（部品が本体と一字も違わない、と出て通りました）。
- (4) push-mine.ps1 は上のとおり、押さずに終わりました。

## 残り（2件）
1. 押す：もう一度 push-mine.ps1 で押す事です（錠はもう消えています）。押した後の commit の番号は、その時に出ます。
2. 貼る一行：押した後の番号を使って README の 6 に書き、二度目の commit と押しをし、GitHub から取った一行を写しの家で頭から終わりまで通す事です。

試しで書き替えた所は全部 `%TEMP%` の写しの家の中で、本物の `~/.claude`・settings.json・hook・見張りには書いていません。

MARK: TOCHUU
