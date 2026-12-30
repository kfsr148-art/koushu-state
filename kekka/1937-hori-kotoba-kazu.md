# kekka 1937-hori-kotoba-kazu.md

2026-12-30 23:40 / machine: second

済み

# 紙 1937 の返し：12-29 から掘った言葉ごとの新しく入った件の数（読むだけ）

12-29・12-30 の掘り出しは 11 回あり、items に新しく入った件は合わせて 15,585 件でした。一件も入らなかった言葉は「済んだと嘘」と「flapping」です。一回丸ごと入らなかったのは「済んだと嘘」の回だけです。

読んだのは今の origin/main（`55c5667ea`）です。`items-0001`〜`items-0097` の 97 ファイル、48,477 行を、`git show` で名の順に読みました。fetch はしていません。読めない行は 0 行でした。

## 1〜3　回ごとの表（runId の古い順）

| runId | 言葉（多い順に二つ・件） | 件の数 | 入っていたファイル |
|---|---|---|---|
| 2026-12-29T09:59:17.776Z | claude enforce（2807）／claude guardra（661） | 3569 | items-0066〜0073 |
| 2026-12-29T11:59:27.794Z | claude guardrail（2384）／claude adherence（43） | 2430 | items-0073〜0078 |
| 2026-12-29T15:26:49.672Z | claude hallucination（779）／tag:claudecode 嘘（24） | 824 | items-0078〜0080 |
| 2026-12-29T17:05:33.165Z | claude evidence（5516）／claude unverified（118） | 5656 | items-0080〜0091 |
| 2026-12-29T17:59:28.083Z | claude incremental（294）／claude flaky（121） | 421 | items-0091〜0092 |
| 2026-12-29T18:58:15.652Z | claude affected（63）／（q が空）（5） | 68 | items-0092 |
| 2026-12-29T20:45:52.291Z | claude heartbeat（240）／tag:claudecode 誤検知（6） | 256 | items-0092〜0093 |
| 2026-12-29T22:22:13.427Z | claude watchdog（408）／（q が空）（4） | 413 | items-0093〜0094 |
| 2026-12-29T23:13:13.105Z | claude estimation（204）／claude 見積（16） | 233 | items-0094 |
| 2026-12-30T07:01:54.766Z | claude estimate（1309）／claude duration（151） | 1491 | items-0094〜0097 |
| 2026-12-30T07:54:56.833Z | claude clarify（221）／tag:claudecode clarify（1） | 224 | items-0097 |

- 「〜」で書いたファイルは、その間の番号全部に入っていました。
- 「q が空」の行は、言葉を付けずに新着を取る掘り先（note・zenn・devto・gh-releases）から入った物です。毎回 1〜87 件ほど混ざっています。

## 4　state.json の印と表の突き合わせ

state.json には、言葉ごとの done の印は残っていません。done の印（`done: true`）があるのは、今の回の言葉「聞き返 clarify」一つだけです。その代わり `covered` に、掘った語ごとの最後に触った刻が入っています。そこで「`covered` に 12-29 以降の刻があるのに、items に一件も無い語」を拾いました。

- **回ごと一件も無い語**
  - 「claude 済んだと嘘」「tag:claudecode 済んだと嘘」：`covered` の刻は 12-29 14:39〜14:40 です。この刻に始まった runId は items に一行もありません。
- **その回の中で 0 件だった語**
  - claude flapping、tag:claudecode flapping（watchdog の回）
  - claude 聞き返（clarify の回）
  - tag:claudecode guardra、tag:claudecode enforce（enforce の回）
  - tag:claudecode adherence（guardrail の回）
  - tag:claudecode unverified、tag:claudecode evidence（evidence の回）
  - tag:claudecode flaky（incremental の回）
  - tag:claudecode affected（affected の回）
  - tag:claudecode estimate、tag:claudecode duration（estimate の回）

数のずれが一つあります。clarify の回は、state.json の `newThisRun` では 219 件です。items の同じ runId を数えると 224 件で、5 件多くなります。この差は、同じ state.json の `droppedThisRun` 5 と同じ数です。どちらが正しいかは決めていません。

## 5　まとめ

**件の数が 0 の言葉**
- 済んだと嘘（12-29 14:39 の回。items に runId ごと無い）
- flapping（watchdog の回の中で 0）
- 聞き返（日本語の側。clarify の回では claude 聞き返が 0 件、tag 側が 1 件）

**件の多い言葉、上から三つ**
1. claude evidence　5516 件（その回は合わせて 5656 件）
2. claude enforce　2807 件（その回は合わせて 3569 件）
3. claude guardrail　2384 件（その回は合わせて 2430 件）

## していない事
- ファイルの変更・commit・push は、紙のとおりしていません。版の番号も上げていません。commit が無いので、commit の前に回す検査（node --check・split-build・serifu-extract・pre-commit・push-mine.ps1）は一つも回していません。push していないので、名指す commit の印もありません。
- 掘り出しも台本も起こしていません。fetch もしていません。
- items の中の題やリンクは写していません。数と言葉だけです。

MARK: OWARI
