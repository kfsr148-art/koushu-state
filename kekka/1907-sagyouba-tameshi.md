# kekka 1907-sagyouba-tameshi.md

2026-12-30 18:48 / machine: second

済み

# 紙 1907 の答え（二台目・一回目）：途中。本物の倉へはまだ押せていません

道具の直しと commit までは出来ました。本物の倉への押しは push-mine.ps1 の中で止まり、main にはまだ入っていません。決まりのとおり、別の道で押し直してはいません。

## 押しで止まった所
打った命令：
```
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\koushu-handan"
```
出た字（日本語の所は cp932 の字化けで出ました。読める所だけ写します）：
```
pre-push: 構文検査 … NG 0件
ok koushu-handan：部品 12 … 一字も違わない
ok panel：部品 10 … 一字も違わない
serifu.txt / serifu-adv.txt は本体と一致
std butler runs 40470 … errs 0 … miss 0
PASS …
fatal: Invalid revision range d578c1902184e50d10c1b84e366b70245c1d33f8..889ab930d79b6257e731fca52fe300c6fd4b2f7f
secret-gate: 見られなかった（Command failed: git -C C:/Users/kokoa/Desktop/mahjong/koushu-handan log -p -U0 … d578c19…..889ab93…）
pre-push: 秘密の見張りが動かなかった（2）。この回は見ずに通す
error: failed to push some refs to 'https://github.com/kfsr148-art/koushu-handan.git'
git push の終了コード 1
```
本物の倉でも、写しで元を突き止めたのと同じ事が起きています。遠くの main の頭 d578c19 が手元に無いので、secret-gate の `git log <遠く>..<手元>` が `fatal:` で落ちます。push-mine はその `fatal:` を「ほかの訳」と見るので、押し直しをせずに止まりました。直すには手元へ取り込んでから押し直す事になりますが、本物の `~/.claude` と push-mine は触らない約束なので、ここで止めています。

## 変えた物（commit `889ab930d`・手元の main に在るだけで、遠くにはまだ無い）
`w1907-tameshi/` を新しく作り、`w1905-sagyouba/` から写しました。元のファイルには書いていません。
- **字化けの直し**：作業場から押すと、secret-gate（node）の UTF-8 の出力を PowerShell 5.1 が cp932 として読んで化けていました。`hito.ps1` で `[Console]::OutputEncoding` を UTF-8 にしました。写しの hitotsu の結果で、secret-gate の行が化けずに出るのを見ました。
- **`Invalid revision range` の元**：もう一台の側（m2）の手元に、先に押された遠くの頭がありませんでした。そのため secret-gate が落ち、push-mine の `(?m)^fatal:` が「ほかの訳」になって押し直しをしませんでした（`ato/push-mine.ps1:55`）。写しでは、押す直前に `fetch` する形に直しました。本物の secret-gate も同じく落ちます（上の押しで出た通りです）。
- **途中の控え**：`hito.ps1` が段ごと（eda／push-mine）の刻を `kekka/<紙>.json` に書きます。切られた紙も、どの命令の所で何秒だったかが残ります。
- **`kakeru.js`**：打ち切りの既定を 600 秒にしました。切る時は `taskkill /T` で子の git ごと止め、切られた紙は `kirareta@<段>` と出します。
- **`kumi.json`**：八つとも塞がった所へ来る 9 枚目 q9 と、同じファイルの別の行を直す 3 枚目 c3 を足しました。
- **`junban.sh`（新しく作った）**：組を一つずつ順に回し、組ごとに打ち切り 600 秒、終わった組から `kekka.md` に足します。済んだ組は飛ばすので、切れても次の回は続きから回ります。
- **`README.md`**：直した事と元を書きました。数はまだ無いと書いてあります。

版：上げていません（本体と画面は変えていないため）。

## 試しの数（今の所）
- `local-run.ps1`（名 w1907-tameshi）で `junban.sh` を裏に回しています。
- 待ちは `kumo-set.ps1` で印 w1907 として立てました。終わりの印は `~/.claude/local-done-w1907-tameshi.txt` です。立てる前に、ほかの待ちが無い事を見ました。
- ここまでに出た数は hitotsu の一組だけです。これは写しの中の数で、押し先は写しの偽の遠く（`~/research/w1907-utsushi/hitotsu-1-185146/toi.git`）です。本物の倉への押しではありません。
  - 一枚、場所 1、枝 `nidaime/wz1`
  - 写しの toi.git の main に 6a50f2d が入った・止まった 0・失った変更 0（8 秒）
- hachi 二回・kiru1・kiru2・butsukaru・mon はまだ走っていて、数はまだ出ていません。結果は `w1907-tameshi/kekka.md` に出ますが、この回では commit していません。

## 門
| 門 | 結果 |
|---|---|
| core.hooksPath | `.githooks` |
| `node --check`（変えた .js は `kakeru.js` だけ） | ok |
| split-build check・serifu-extract --check | 要りませんでした（parts と台詞には触っていません） |
| pre-commit | 走って通りました（部品 12 と 10 が本体・panel と一字も違わない） |
| push-mine.ps1 | 上の通り、本物の倉へ押さずに終わりました（終了コード 1） |

## 残り
1. 本物の倉への押しはまだ通っていません。手元へ取り込んでから押し直す必要があります。
2. `kekka.md` の六組の数を README に表で書く（押せた・止まった・失った変更・止まった枚の命令と秒）。
3. 4 まで全部の数を出し、main に入ったのを見る。

MARK: TOCHUU
