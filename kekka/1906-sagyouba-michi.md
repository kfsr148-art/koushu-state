# kekka 1906-sagyouba-michi.md

2026-12-30 18:47 / machine: second

済み

# 紙 1906 の返り（二台目）：中身はできたが、押せずに止まった

道の一覧、直した写し、当てる差分、指紋、戻し方は `w1906-michi/` にまとめ、commit `4d0e8fc5d` を作りました。押しは決まりの `push-mine.ps1` が pre-push で止められ、main に載っていません。決まりどおり、別の道では押していません。

## 押せなかった所
打った命令（一回だけ）：
```
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\koushu-handan"
```
出た字（要の所）：
```
錠を待った 33.9秒（常駐の押しが続いていた）
secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
{"ok":true,"mita":["1906","1907"],"tooru":[]}
押します（pre-push の検査は今までどおり走ります）
pre-push: 遠くの commit（d578c19）が手元に無く、消える数を数えられないので止めた（refs/heads/main）。git fetch してから押すこと
pre-push: 大量にファイルが消える押しか、消える数を数えられない押しなので止めた。木が正しいかを確かめること（枠 1090）。
pre-push: 構文検査 … 本体の <script> 7塊 ＋ 直下の .js。NG 0件
fatal: Invalid revision range d578c1902184e50d10c1b84e366b70245c1d33f8..4d0e8fc5db7cc15c2cd03d082019328183f864f8
secret-gate: 見られなかった（Command failed: git -C C:/Users/kokoa/Desktop/mahjong/koushu-handan log -p ... d578c19..4d0e8fc5d）
pre-push: 秘密の見張りが動かなかった（2）。この回は見ずに通す
error: failed to push some refs to 'https://github.com/kfsr148-art/koushu-handan.git'
git push の終了コード 1
exit=1
```
- 訳：錠を待った 34 秒の間に、別の押しで遠くの main が `d578c19` へ進みました。手元にはその commit がまだ無く、pre-push が止めました。
- push-mine が押し直すのは、git に「先を越された」と弾かれた時だけです。今回は pre-push に止められたので、押し直しの道に入らずに終わりました。紙 1905 の m2 と同じ `Invalid revision range` で、その元の一つがこれだと分かりました。
- 手元の main は origin/main より 2 つ先にあります。`889ab930d`（同じ clone で回っている紙 1907 の commit）と `4d0e8fc5d`（私の）です。fetch・取り込み・押し直しは、どれもしていません。

## 変えた物（commit `4d0e8fc5d`・まだ押していない）
- **道の一覧**（README の 1 節）：clone の道を字で書いている所を、二つの台本・push-mine・見張り・kakari・git-heavy.sh・.githooks・紙の決まりから 19 行並べ、一行ずつ「直す／そのままでよい・訳」を付けました。
  - 直す物は 1 行だけです。紙 1905 で直してある物が 3 行、残りは「そのまま」です（引数で道が渡る、ref が共通、既定は使われない、など）。
- **直した所**（`w1906-michi/ato/nidaime-shigoto.ps1` 1900 行・紙の決まりの一行）：
  - 見つけた事：作業場の push-mine は取り込み（rebase）の後に押すので、commit の名が替わります。紙の答えに元の名を書くと、kakari の錠アが「origin/main に無い」と止めます。前の commit は reflog に残って commit と読めてしまうためです。錠アは二回止めると外れたままになります。
  - 直し：紙の決まりを「押した後に出た名だけを書き、前の名は書かない」に替えました。
  - 比べた案は三つです。この決まりの一行、取り込みを merge にする、kakari で patch-id を見る。元に戻せて、本物の kakari も、紙 1905 で通った rebase の道も変えない、この一行を選びました。
- **当てる差分**：`sabun/nidaime-shigoto.diff`（足す 47 行・消す 0 行）、`sabun/push-mine.diff`、`sabun/sagyouba.diff`（新しいファイル）。
  - `ato/` には `w1905-sagyouba` の push-mine.ps1 と sagyouba.ps1 を一字も変えずに写しました。w1905 は commit されていないので、当てる物を main に置くためです。
- **指紋**（SHA256・LF の字）：
  - 前：nidaime-shigoto `1844fac5…`、push-mine `c32870c2…`、nidaime-iki `962854a4…`（当てない）。
  - 後：nidaime-shigoto `536432cc…`、push-mine `79b9a693…`、sagyouba `b80aab68…`。
  - 捨て場の写しに三つの差分を `patch -p1` で当て、三つとも後の指紋になりました。commit した中身の指紋も同じです。
- **読んで分かった事**：
  - w1905 の `moto/` は 1844fac5 と中身が同じで、改行が CRLF なだけでした。
  - 今の家は `ef206a0f…`／`ce41cd69…` で、まだ ireru19 の前の形です。この時は当てないと README に書きました。
- **戻し方**：
  - 一番軽いのは、`~/.claude/sagyouba.txt` の一行目を `off` にする事です。ファイルは替えずに、前と同じ共通の clone の働き方へ戻ります。
  - 字を戻すなら、当てる前に `*.backup-w1906` を取っておき、それを上に写します。
  - 作業場 `wt\1`〜`8` と枝 `nidaime/w*` は消しません。
- 版：本体と画面は変えていないので、上げていません。
- 本物の `~/.claude`・settings・hook・見張り・push-mine は読んだだけです。`w1905-sagyouba/` にも書いていません。試しも回していません（紙 1907 の仕事）。

## 門
| 門 | 結果 |
|---|---|
| `core.hooksPath` | `.githooks`（合っている） |
| `node --check` | 変えた .js が無いので回していない |
| `split-build check` | parts を触っていないので回していない。pre-commit の中では二つとも「一字も違わない」と出た |
| `serifu-extract --check` | 台詞を触っていないので回していない |
| PowerShell の構文 | `ato/` の三つとも誤り 0 |
| pre-commit | 走って通った（commit `4d0e8fc5d`） |
| push-mine.ps1 | 押せなかった。secret-gate 0 個・kakari oseru ok。pre-push が「遠くの commit d578c19 が手元に無い」で止め、git push の終了コードは 1 |

## 残り
1. `4d0e8fc5d` を main に載せる。fetch してから決まりの push-mine で押し直す事になるが、決まりでここでは止めた。
2. 紙 1907 へ：試し（hachi を打ち切り 300 秒以上、kiru1・kiru2・butsukaru・mon、rebase の後の答えが錠アを通るか）。
3. 紙 1907 へ：pre-push に止められた時に、push-mine が fetch して押し直さない所。今回の止まりと m2 の元。
4. 紙 1907 へ：作業場に書き残された物があると、その場所が使われなくなる。八つのうちどれだけ塞がるかを数える。

MARK: TOCHUU
