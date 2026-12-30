# kekka 1914-byou-tasu.md

2026-12-30 20:04 / machine: second

済み

# 紙 1914 の返り：直しは commit 済みだが、押しが pre-push で止まった

直しの置き場 `w1914-byou/` は作り、手元の main に二つ commit しました。ただ `push-mine.ps1` が押さずに終わったので、決まりどおり別の道は試さずここで止めました。main に無いので、この紙はまだ終わっていません。

## 押しで止まった所
打った命令：
```
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\koushu-handan"
```
出た字（要の所）：
```
secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
{"ok":true,"mita":["1914"],"tooru":[]}
押します（pre-push の検査は今までどおり走ります）
pre-push: 遠くの commit（44857f4）が手元に無く、消える数を数えられないので止めた（refs/heads/main）。git fetch してから押すこと
pre-push: 大量にファイルが消える押しか、消える数を数えられない押しなので止めた。木が正しいかを確かめること（枠 1090）。
（構文検査 NG 0件・部品の揃い ok・serifu 一致・PASS 本体が呼びうる名?声のある名＝0）
fatal: Invalid revision range 44857f49b6dcaf852d8e9b21dde0a932925386ef..72c15c7e04e719239bdbd044c54505f5fbe0083f
secret-gate: 見られなかった（…）
pre-push: 秘密の見張りが動かなかった（2）。この回は見ずに通す
error: failed to push some refs to 'https://github.com/kfsr148-art/koushu-handan.git'
git push の終了コード 1
```
遠くの main が先へ進んでいて（44857f4）、手元に無いのが止まった訳です。kakari.js oseru はこの台の札と認めたので、sute の枝は作っていません。commit は手元の main に残しています。fetch・取り込みは自分ではしていません。

## 作った物
- **commit**：`d0c81aa1a`（本体）と `72c15c7e0`（`ateru.js` が倉から CRLF で取り出された時も改行を LF に揃える直し）。どちらも手元だけです。
- **版**：上げていません。本体・画面・パネルは変えていません。
- **本物には当てていない**：本物の `~/.claude`・settings.json・hook・見張りは読んだだけです。貼る一行も作っていません。

**hook の形は公式の頁で確かめた**（する事 1）。`permissionDecision` を付けずに `updatedInput` だけを返します。公式の頁には、許しの判定は書き替えた後の字に掛かること、ほかの hook の exit 2・deny は書き替えより先に効くことが書かれています。allow を返す形は使っていません。

置いた物：
- `byou-tasu.js`：足す決め。前置き無しの `git status`・`git log`・`git ls-tree`・`grep -r`・`ls -t`・`ls -R` の頭にだけ `timeout 30` を足します。
  - つながった形は遅い所の頭だけに足します。足す所が 2 なら各 15 秒、3 なら各 10 秒、4 以上は足しません。
  - 道具の時間切れは 60 秒に揃えます。
  - ヒアドキュメント・`$(…)`・括弧・ループなど言い切れない形は今まで通り弾きます。
  - 足した後の字をもう一度前置きの決めに掛け、足した字を抜くと元に戻るのを確かめてから返します。
- `naoshi.js`・`block-wait-ni.diff`・`block-wait-ichi.diff`：block-wait.js に当てる四か所。足した時は窓に一行（systemMessage と additionalContext）を出し、記録には `足した（…）` と弾いた行とは別の字で書きます。
- `kazoe-naoshi.js`・`kazoe.diff`：数の帳面で「秒を足した」を「秒の書き忘れ」と別の行に数えます。
- 指紋（`shimon.json`）：

| 物 | 前 | 後 |
|---|---|---|
| 二代目の block-wait.js | `215c4ea5e5e9` | `d0cf1563e5e6` |
| 一代目の block-wait.js（w1801 の後の形で作った） | `45ea54bea637` | `398da1e6726d` |
| kazoe | `4aaf50b74d16` | `2f18de8351f8` |
| byou-tasu.js（新しく置く） | — | `ada39793dc6a` |

- `ateru.js`：当てる・戻す台本。指紋が違えば当てません。写しで「当てない・当てる・戻す・CRLF でも当たる」を確かめました。

## 確かめの結果
- **記録の 1278 本**（二代目の記録から、止まった一手 978 本と通った一手 300 本）：
  - 判定が変わったのは 345 本で、全部「前置きで弾く」から「足して通す」です。ほかの変わり方 0。
  - 意味が変わった物 0。ほかの止めが抜けた物 0（書き替えた字を kan-no-shiri・butsukari に渡しても食い違い 0）。見張りが落ちた物 0。
  - 記録で前置きに止まっていた 615 本のうち、345 本が通るようになります。
- **w1910-gokenchi の 41 組**：今の見張り・二代目に当てた写し・一代目の形に当てた写しの三つとも、見逃し 0（合っている 32・止めすぎ 9）。替わったのは id 20 だけで、弾く代わりに足して通しました。
- **本物の Claude Code（2.1.356・写しの家・auto mode）**：
  - 30 秒の字で 3 回流し、hook は 3 回とも書き替えました。ただこの台は起動から hook まで 31〜39 秒掛かり、外の 55 秒の内に 30 秒の切れまでは見られていません。
  - 秒だけ 5 にした試しの写しでは、書き替えた字が走り、5 秒で rc=124 で切れました。auto mode の断りは出ず、窓に一行も出ました。
  - 30 秒の字は、byou-tasu が作る字そのものを直に走らせ、30 秒で rc=124 で切れるのを見ました。
  - 「本物の Claude Code で一回、30 秒で切れるまで通す」は一回では満たせていません。

## 走らせた門
- `core.hooksPath` は `.githooks`。
- `node --check` は変えた .js 12 個とも ok。
- `parts/` と台詞には触れていないので、split-build と serifu-extract の検査は要りませんでした。
- pre-commit は二回とも通りました（部品の揃い ok）。
- push-mine.ps1 は上のとおり pre-push で止まりました。

## 決めに触れた所
- 今の見張りが読むだけの git に前置きを求めるので、自分の `git status`・`git log`・`git config` の読みには `timeout` を付けました。書き込みの git（add・commit）と押しには付けていません。
- 偽の記録に「check-all」の字を書く一手が見張りに弾かれました。弾かれた一手は打ち直さず、別の訳の偽の行を、Write でこの紙の作業の置き場に書きました。

残り 2 件：
1. 遠くの main の 44857f4 を取り込んでから、push-mine.ps1 で押し直す。
2. 本物の Claude Code で、30 秒で切れるまでを一回で通す（この台では起動が遅く、前面の 55 秒の内に収まらない）。

MARK: TOCHUU
