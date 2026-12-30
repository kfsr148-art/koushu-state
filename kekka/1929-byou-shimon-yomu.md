# kekka 1929-byou-shimon-yomu.md

2026-12-30 22:23 / machine: second

済み

# 紙 1929 返し：w1914-byou の指紋の出どころ（読むだけ）

二つの指紋はどちらも倉に置いた写しの元の字とぴったり合います。`45ea54bea637` は `w1801-mihari/block-wait.js`（12-29 22:24 の版）、`215c4ea5e5e9` は `w1806/153/block-wait.js`（12-29 23:35）と同じ字です。`6d68c1fa7398` になる写しは倉の中に一つもありませんでした。

ファイルは変えていません。commit も push も fetch もしていないので、commit hash と版はありません（本体には触れていないので版も上げていません）。読んだのは今の origin/main です。

## 1. `w1914-byou/` の下のファイルと、指紋の取り方
- **並び（origin/main）：**
  - 説明と指紋の帳：`README.md`・`shimon.json`
  - 台本：`ateru.js`・`tsukuru.js`・`naoshi.js`・`byou-tasu.js`・`wake.js`・`atsume.js`・`kurabe.js`・`kazoe-naoshi.js`
  - 結果：`kurabe-kekka.md`
  - 差分：`block-wait-ichi.diff`・`block-wait-ni.diff`・`kazoe.diff`
  - 当てた後の写し：`ato/ichi/block-wait.js`・`ato/ni/block-wait.js`・`ato/kazoe/kazoe.js`
  - 写しの家の試し：`gokenchi/` の中（`kekka-mae`・`kekka-ichi`・`kekka-ato` の .json と .md、`nagasu-1914.js`）
- **取り方（README の 4 節 1 と `ateru.js` 33 行）：**
  - ファイルの字をバイトのまま sha256 に通し、16 進の頭 12 字を見ます。
  - 改行は揃えません。CRLF の字は違う指紋になるので当てない、と README に書いてあります。
  - LF へ揃えるのは `byou-tasu.js` を写す時だけです（ateru.js 60 行）。

## 2. 写しごとの指紋
| 写し（origin/main） | そのまま | LF に揃えた時 | CRLF にした時 | 合う物 |
|---|---|---|---|---|
| `w1801-mihari/block-wait.js`（blob d66bf1e） | 45ea54bea637 | 45ea54bea637 | f8f11161380b | 45ea54bea637 |
| `w1805-ireru/moto/block-wait.js`（同じ blob） | 45ea54bea637 | 45ea54bea637 | f8f11161380b | 45ea54bea637 |
| `w1806/153/block-wait.js`（blob 558feb8） | 215c4ea5e5e9 | 215c4ea5e5e9 | e31c2cc6906e | 215c4ea5e5e9 |
| `w1811-ireru/moto/block-wait.js`（同じ blob） | 215c4ea5e5e9 | 215c4ea5e5e9 | e31c2cc6906e | 215c4ea5e5e9 |
| `w1914-byou/ato/ichi/block-wait.js`（一代目に当てた後） | 398da1e6726d | 同じ | e2bea4a1885e | どれとも合わない（shimon の dai1.ato） |
| `w1914-byou/ato/ni/block-wait.js`（二代目に当てた後） | d0cf1563e5e6 | 同じ | 6db21f959bb9 | どれとも合わない（shimon の dai2.ato） |
| `w1801-mihari/block-wait.js` の最初の版（712ae5be6・blob 8ccfd64） | 1e0fd6d5a01f | 同じ | bd1225b1e7e1 | どれとも合わない |
| （参考）`w1922-haru/ato/block-wait.js` | d0cf1563e5e6 | 同じ | 6db21f959bb9 | どれとも合わない |
| （参考）`w1926-tomesugi/ato/block-wait.js` | d25228c2e9f9 | 同じ | e6756b9c74fa | どれとも合わない |

- **差分の元：**
  - `block-wait-ichi.diff` の元は `index d66bf1e..321ed4e` です。元が 45ea54bea637 の字で、後が `ato/ichi` です。
  - `block-wait-ni.diff` の元は `558feb8..a9561cf` です。元が 215c4ea5e5e9 の字で、後が `ato/ni` です。
- **改行：** 倉の写しは全部 LF です。どれを CRLF にしても、三つの指紋のどれとも合いません。

## 3. 写しと README が入った commit と刻
- **w1914-byou の commit：**
  - 43f8b6900（12-30 21:20:55）紙 1914：差分・指紋・byou-tasu.js・ato の写しを入れた
  - 7e34e55d2（12-30 21:20:55）紙 1914：ateru.js が byou-tasu.js を LF へ揃えるように直した
  - 1ee25dfda（12-30 21:23:34）紙 1921：README に当てる手順を書いた
- **元になった写しの commit：**
  - `45ea54bea637` は 12-29 の写しから取られています。
    - 712ae5be6（12-29 22:01）w1801-mihari が最初に入れた（その時の指紋は 1e0fd6d5a01f）
    - a8f2729f5（12-29 22:24）w1804-kotowari が断りの字を直して、この字になった
    - 71b6eb2b2（12-29 23:41）w1805-ireru の moto に同じ字が入った
    - README の「一代目の元はこの台から読めないので w1801-mihari の後の形で作った」と合います。
  - `215c4ea5e5e9` は次の二つと同じ字です。
    - b75176243（12-29 23:35）w1806/153
    - d52705298（12-30 01:38）w1811-ireru/moto
  - shimon.json の dai2 は「~/.claude/hooks-w1166/block-wait.js（二代目・12-30 に読んだ字）」と書いています。12-30 に読んだ本物の字は、この倉の写しと同じ物でした。
  - 言い換えると、二つの指紋はどちらも 12-29 夜〜12-30 未明の写しの字です。

## 4. `6d68c1fa7398` は倉に在るか
- **見つかりませんでした。** 確かめたのは次の三つです。
  - origin/main の歴史で `*block-wait*.js` に入った blob は全部で 6 つあり、どれも 6d68c1 ではありません（CRLF にしても違います）。
  - `git grep 6d68c1` も `git log -S6d68c1fa7398` も何も返しませんでした。
  - 見張りの字を含む .js（`mae-timeout` などで引いた 25 本）も見ましたが、block-wait.js という名で、上の表にない字の物はありませんでした。
- 12-29 07:54 より後に替わった手元の物（6d68c1）は倉に入っていません。
- **気づいた事（この機）：** この二台目の機の `~/.claude/hooks-w1166/block-wait.js` は、読むだけで指紋を取ると `215c4ea5e5e9`（LF・更新は 12-30 14:26 JST）でした。紙が言う「手元の 6d68c1fa7398」は一台目の機の物と読めます。この機の字は倉の二代目の写しと同じです。

## 5. 作り直す時に元にする物
倉の中に元にできる写しはありません。一台目の `~/.claude/hooks-w1166/block-wait.js`（6d68c1fa7398・LF）を倉へ写して足し、それを元に naoshi.js を当てて、後の字と指紋を作り直す要があります。倉の 45ea54bea637（w1801-mihari の字）と 215c4ea5e5e9（w1806/153 の字）はどちらもその元より古いので、元には使えません。

## 門
- `core.hooksPath` は `.githooks` でした（通過）。
- commit しない紙なので、`node --check`・split-build・serifu・pre-commit・push-mine.ps1 は走らせていません。
- 途中で見張りに 2 回止められました（timeout の前置きが無い・timeout の和が道具の時間を越える）。どちらも前置きを付けて打ち直しました。
- 指紋を取るため、仕事の置き場（`~/.claude/nidaime-jobs/1929-byou-shimon-yomu/h.js`）に読むだけの小さな台本を一つ書きました。倉には何も足していません。

残り0件

MARK: OWARI
