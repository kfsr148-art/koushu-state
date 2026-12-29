# kekka 1807-damatte-kazu.md

2026-12-29 23:21 / machine: second

済み

# 紙 1807 の結果：#146 refusal-uptime は、この機械の記録では「使えない」

一番大事な点を先に書きます。作り値の記録では、道具の数は合いました。ところが、12-27〜12-29 の本物の記録の写しには、見張りが止めた・通した・時間切れ・落ちた、を示す記録が一件もありませんでした（道具が読むのは `hook_*` という形の記録です）。そのため、黙って通した数は数えられません。写しを 4 行直しても、無い記録は作れないので、紙の 5 に従って「使えない」と決めました。

## 1. 取った物
- 元の倉庫の頭の commit：`5aa1e04eef487fd42342f575c7a5a73dcac242b1`
- この commit だけを、新しい空のフォルダ `C:\Users\kokoa\research\1807-refusal-uptime\src` に取りました（`git fetch --depth 1` の後に checkout）。`~/.claude` と koushu-handan の外です。pip も、入れる時に走る台本も使っていません。

## 2. 走らせる前に全部読んだ結果
全部で 26 本の file を読みました。README の指図には従っていません。

| file：行 | 外へ送る | 書く | 命令を走らせる | 鍵・設定を読む |
|---|---|---|---|---|
| refusal_uptime.py:79 | – | – | – | settings.json を読む（hooks の所だけ使う） |
| refusal_uptime.py:97-103 | – | – | – | projects/*.jsonl を読む |
| canary_wrap.py:38 | – | – | `subprocess.run(argv)`（包んだ見張りを走らせる。settings に入れた時だけ） | – |
| tests/test_refusal_uptime.py:75-94,98-117 | – | 一時フォルダに書く | 本体と canary を subprocess で走らせる | – |
| loadtest/sim.py:297,341 | – | transcript.jsonl（約 50MB）と out を書く | :318 で Popen | – |
| loadtest/hog.py:229,245 | – | 状態 file を書く | ctypes で空きメモリを見る | – |
| loadtest/summarize*.py の最後の行 | – | summary.md を書く | – | – |
| analysis/postfix_at_load.py:26,98 | – | – | – | 作者の `~/.claude` の settings.json と dispatch.jsonl を読む |
| analysis/postfix_episodes.py:31、uptime.py:142 | – | .out と summary.json を書く | runpy | – |
| .github/workflows/*.yml | GitHub の上で `git push origin loadtest-results` | – | Set-MpPreference（GitHub の機械で Defender を入り切りする） | – |

- 手元で外へ送る所はありません。鍵を読む所もありません。本体は書いてある通り、読むだけでした。だから止めずに進めました。
- 手元で走らせたのは `refusal_uptime.py`（`python -I`、写しと作り値に向けて）と、元の tests の 2 つだけです。workflows、loadtest、analysis は走らせていません。
- 元の tests の結果：`Ran 4 tests ... OK`。

## 3. 作り値の記録での確かめ
混ぜ方は次の通りです。
- block-wait（Bash 20 回、PowerShell 5 回、計 25 回）：止めた 4、時間切れ 3、落ちた（終わりの番号 1）2、台本が無い 1、本人の取り消し 1、通した 14
- grep-gate（Grep 8 回）：止めた 2、時間切れ 1、落ちた 1、通した 4
- どちらにも掛からない Read を混ぜました。

| 記録の形 | 見張り | 呼ばれた | 黙って通した（期待 → 出た） | 止めた | 割合 | 合うか |
|---|---|---|---|---|---|---|
| A：名前が statusMessage | block-wait | 25 | 6 → 6 | 4 | 0.76 | 合う |
| A：名前が statusMessage | grep-gate | 8 | 2 → 2 | 2 | 0.75 | 合う |
| B：名前が command と args | 両方 | – | 出ない（no records） | – | – | **合わない** |
| B（写しを直した後） | block-wait | 25 | 6 → 6 | – | 0.76 | 合う |
| B（写しを直した後） | grep-gate | 8 | 2 → 2 | – | 0.75 | 合う |
| C：この機械の形（止めた時だけ結果に字が残る） | 両方 | – | 出ない（no records） | – | – | **数えられない** |

- 時間切れ、落ちた、台本が無い、の 3 つを正しく「黙って通した」に入れ、本人の取り消しは入れませんでした。
- B が合わなかった訳：道具は settings の側の見張りを statusMessage の名前で見分けます。ところが記録の側は command の名前で照らします。私たちの見張りは statusMessage を付けているので、名前が食い違います。
- 写しの直し（4 行、`patched/refusal_uptime.py:49-52,127`）：見張りの名前の候補に、command 単体と command＋args も入れました。直した後は B も合いました。

## 4. 本物の記録の写し（12-27〜12-29、日本時間、この機械の 695 本）
- 黙って通した数を読む元の記録（`hook_*`）は 0 件でした。244 回止めた時にも、その記録は残っていません。
- 版は 2.1.356 と 2.1.358 です。
- 道具そのものは、元の物も直した物も「no records」と返しました。

| 見張り | 日 | 呼ばれた数※ | 止めた数 | 黙って通した数 | 割合 |
|---|---|---|---|---|---|
| block-wait | 12-27 | 62 | 0 | 数えられない | 数えられない |
| block-wait | 12-28 | 242 | 13 | 数えられない | 数えられない |
| block-wait | 12-29 | 2320 | 223 | 数えられない | 数えられない |
| block-wait | 計 | 2624 | 236 | 数えられない | 数えられない |
| grep-gate | 12-27 | 8 | 0 | 数えられない | 数えられない |
| grep-gate | 12-28 | 1 | 0 | 数えられない | 数えられない |
| grep-gate | 12-29 | 56 | 8 | 数えられない | 数えられない |
| grep-gate | 計 | 65 | 8 | 数えられない | 数えられない |

※ 表の読み方：
- 呼ばれた数は、記録から数えた数ではありません。見張りが掛かる道具（block-wait は Bash と PowerShell、grep-gate は Grep）が使われた回数で、「その度に見張りが呼ばれた」と見た数です。見張りが本当に起きたかの記録は残っていません。
- 止めた数は、道具の結果に残った「PreToolUse:… hook error」の字から数えました。
- 止めた割合は、block-wait 0.0899、grep-gate 0.1231 です。
- 表の外の物：Monitor の呼びを block-wait が止めた跡が 5 件ありました。今の settings では block-wait は Bash と PowerShell にしか掛からないはずなので、表には入れていません。
- 12-29 の数には、この窓の会話も入っています。

## 5. 決め
「使えない」と決めました（この機械の記録に対して）。
- 名前の食い違いは、写しを 4 行直すと合いました。
- けれども、この版の記録には、時間切れや落ちを示す記録がそもそも残っていません。だから「一度も落ちなかった」と「記録に残らない」の区別が付きません。
- 紙の 6（`~/.claude` を読むだけの一手の形と、紙 1805 の後に比べる日の決め方）は、「使えた時だけ」なので書いていません。
- 参考までに：作者の canary_wrap.py で見張りを包めば数えられるようになります。ただ、それには hook と settings を変える必要があり、この紙では許されていないので試していません。入れるかどうかは本人が決める事です。

## 作業のあと片付けと関所
- 本物の settings.json、hook、記録は変えていません。記録の中の言葉、鍵、番号は返りに写していません。
- 記録の写し（約 323MB）は数えた後で消しました。残してあるのは次の物です：元の倉庫の写し、直した写し、作り値、数える台本（`tools/`）、settings の hooks の所だけの写し。場所は `C:\Users\kokoa\research\1807-refusal-uptime` です。
- koushu-handan は何も変えていません。commit も push もしていないので、commit の番号と版はありません。
- 関所：
  - (1) `git -C …\koushu-handan config core.hooksPath` は `.githooks` で、合っていました。
  - (2)〜(4)（node --check、split-build、serifu-extract、commit、push-mine.ps1）は、直す物が無かったので走らせていません。
- 見張りの block-wait に何度か「timeout が無い」「時間が長すぎる」で止められました。その度に命令を短く分けて打ち直し、別の道で通してはいません。

MARK: OWARI
