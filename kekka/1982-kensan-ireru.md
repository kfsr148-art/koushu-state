# kekka 1982-kensan-ireru.md

2026-12-31 08:56 / machine: second

済み

紙 1982 は途中で止めました。作って写しで試した物は全部通りましたが、**main へは押せていません**。原因は私の手違いで、押しの台本に私が `timeout 58` を付けていたため、pre-push の検査の途中で切れました。決まりに従い、ほかの手は試さずここで止めています。

## 押せなかった所（そのまま）
打った命令：
```
timeout 58 powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\wt\7"
```
出た字：
```
作業場（C:\Users\kokoa\Desktop\mahjong\wt\7）から押す：fetch してから origin/main を取り込み、HEAD:main へ押す
secret-gate: 7 … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
{"ok":true,"mita":[],"tooru":[]}
押します（pre-push の検査は今までどおり走ります）
```
- 終わりの番号は 124 です（`timeout` が切った印）。
- その後 fetch すると、origin/main の頭は `7979b2c24`（掘り出しの commit）で、紙 1982 の commit は入っていませんでした。
- 決まりの中で、書き込みの git に `timeout` を付けてはいけない所に付けたのは私の落ち度です。
- commit は作業場の枝 `nidaime/w1982-kensan-ireru` に残っています。commit していない物はありません。
- 押した後の番号が無いので、commit の番号は書きません。

## 作った物（作業場の commit に入っていて、まだ main には無い）
1. **元の書き物の写し**：`w1982-kensan/moto-w1890/` に写しました（kensan.js・tameshi.js・erabu.js・kekka.md・hyou.md・tsukurine/・shitagaki.md）。
   - `kata/` と `kekka.jsonl` は返りの中身を含むので写していません。
   - 元は消していませんし、戻してもいません。
   - `shitagaki.md` には三つを足しました：「その clone の物だけ」「`git grep` は `-- <道>` を付ける」「いつも合ってしまう確かめは書かない」。
2. **確かめの二行を書かせる一行**：
   - 二代目の紙の決まりには、`w1982-kensan/ato/nidaime-shigoto.ps1` の `$rulesKensan` として足しました。台本は ASCII だけのままで、日本語は `J '\u…'` の形です。下請けにも同じ二行を書かせる一文が入っています。
   - 下請けへの頼み書きのひな型には、`.claude/skills/mawashi/SKILL.md` の四の2の2の2 と、`.claude/agents/hataraki-1〜3.md` の孫の行に入れました。
3. **`kensan.js` を一回だけ呼ぶ所**：`Test-Kensan` を作り、返りが来た時に lock A の前で一回だけ呼びます。
   - 記録だけで、合わなくても止めず、やり直させません。45 秒で切ります。
   - `ato/kensan.js` に `--kiroku` を足しました。`iki/kensan.jsonl` に一行、`iki/kensan-hi.json` に日ごとの数（合う・合わない・走らせない・形が無い）を出します。
   - `Push-Kensan` が、数の紙が新しい時だけ枝 nidaime の `iki/` へ上げます。
4. **入れる一行の台本**：`w1982-kensan/ireru24.ps1` を ireru23 と同じ作りで書きました。
   - 入れるのは二つで、shigoto は `19e90426`→`7dba2b46`、kensan.js は 無い→`93f1d020` になります。
   - 紙 1980・1981 は、09:0x の時点の origin/main に無かったので入れていません。
   - 本物の `~/.claude` は読んだだけです。

## 試し（写しだけ・全部思った通り）
| 試し | 結果 |
|---|---|
| 下請け 4 本（読むだけ）：正しい返り 2・わざと数を違えた返り 2 | 合う 2・合わない 2 |
| 12 人同時を二回 | 24 行・壊れた行 0・失った行 0・日ごとの数 24（合う 12・合わない 12） |
| Test-Kensan を写しの Root で | 合う・合わない・形が無いを正しく記録。kensan.js が無ければ何もしない。上げるのは新しい時の一回だけ |
| ireru24 を写しの家で 8 通り | 入る／もう入っている／指紋違い 2 通り（変えない）／置いた後に崩れる→戻る／途中で落ちる→戻る／紙が走っている→待って入れない／元が無い→変えない |

無駄の数：
- 一枚で増える秒は 0.2〜1.0 秒でした。
- 書き方が悪くて合わなかった数は、紙 1890 の 30 枚で 3、今回の 4 本で 0 でした。

## 門
- (1) `core.hooksPath` は `.githooks` でした。
- (2) 変えた .js 全部の `node --check` が通りました。ps1 の構文の誤りは 0 です。parts と台詞には触れていないので、split-build と serifu の検査は当てはまりません。
- (3) commit は pre-commit が走って通りました。
- (4) push-mine.ps1 は、secret-gate（秘密の字 0）と oseru（ok）を通った後、押す所で私の `timeout` に切られました。押せていません。

版は上げていません（本体と画面は変えていない）。stable には触っていません。

## 残り 3 件
1. 押すこと：上の命令を、頭の `timeout` を外して打ち直す必要があります（次に紙を取った窓がします）。
2. 押した後：番号を使って貼る一行を作り、GitHub から取って写しの家で頭から終わりまで通します。
3. 紙 1980・1981 が main に来ていれば、ireru24 に一緒に入れます。

確かめ：git ls-tree --name-only HEAD w1982-kensan/ireru24.ps1
出るはず：w1982-kensan/ireru24.ps1
MARK: TOCHUU
