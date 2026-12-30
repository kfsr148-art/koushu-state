# kekka 1897-ji-dake.md

2026-12-30 16:06 / machine: second

済み

# 紙 1897：分けて数え終え、commit しましたが、押せていません

`push-mine.ps1` が押さずに終わったので、決まりどおりここで止めます。数え・試し・一覧は全部済み、自分の clone に commit してあります（`e4117c4d8`）。

## 押せなかった所
命令：
`powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\koushu-handan"`

出た字（終わり。終わりの番号は 7）：
```
pre-push: 構文検査 … 本体の <script> 7塊 ＋ 直下の .js。NG 0件
ok koushu-handan：部品 12 を繋いだ物は koushu-handan.html と一字も違わない
ok panel：部品 10 を繋いだ物は panel.html と一字も違わない
secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 0）
 ! [rejected]            main -> main (non-fast-forward)
git push の終了コード 1
先を越された。30 秒待ってから取り込む
作りかけの変更が先に入った commit と同じファイルに在る（reports/horidashi/hori/state.json・reports/horidashi/okiba/items-0094.jsonl・reports/voice-kana.tsv・voice/advy/0/advy-0394c8db.m4a・voice/advy/0/advy-07186423.m4a）。取り込まずに止めた。押していない
```
- 押す前の門（pre-push・secret-gate）は全部通りました。
- 止まった訳：先に別の commit が入っていました。作業場に残っている誰かの書きかけ（上の 5 ファイル）が、その commit と同じファイルに在るので、取り込みませんでした。私の物ではありません。
- 終わりの番号は 5 ではないので、sute の枝は作らず、switch もしていません。

**続けるのに要る事：** 上の書きかけ 5 ファイルが片付けば、同じ命令をもう一度打つと押せます。私の commit は手元の main に在ります。

## 数（二台目・決めの総数 333）
CLAUDE.md・`.claude/rules`・`.claude/skills` 三本・二代目の紙の決まりから、箇条を一行ずつ抜きました（557 行）。そのうち写し 174 行と説明 50 行は数えていません。

| 分け | 件 |
|---|---|
| 機械が止める | 48 |
| 機械が知らせるだけ | 6 |
| 止めるはずが効いていない | 14 |
| 字だけ | 184 |
| 機械では見られない | 81 |
| 和 | 333（総数と合う） |

- 止める物で一番多いのは block-wait です。次が雲の check.yml、その次が pre-commit・pre-push です。
- **台による違い：** 二台目では次の物が働いていません。
  - `job-sync.js`・`bridge-card.js`・`turn-mark.js`：二台目だと頭で抜けます。
  - プロジェクトの settings の `naoshi-bag-hook.js`：一台目の道を指しています。
  - 錠ア：`jou-a.json` が off になっています。
- 一台目は 201 件が「分からない」です（settings.json が読めないため）。
- 下請けの表の 5 行が `job-sync`・`bridge-card` で止めると書いていました。台本の頭を開いて確かめ、「効いていない」に直しました。

## 破る試し
- 「止める」から 15 件（16 行）を選び、見張りの写しと使い捨ての倉でわざと破りました。**全部止まったので、「効いていない」へ移した物はありません。**
- 別の書き方で破ると止まらない穴が 6 つ在りました。
  - `bash -c 'git push …'`・`cmd /c "git push …"`・`git.exe` を道ごと書く形（どれも push-mine を通らない押し）
  - `bash -c 'sleep 40'`・`ping -n 40`
  - `node -e` で控えに書く
- 字だけと分けた `git clean`・`checkout -f`・`rm -rf`・`reset --hard` は、どれも止まらない事を確かめました。

## 字だけの上 10 件
破りの数は、紙 1839 の数と、この 7 日の返り 1018 本を字の形で数えた物（目安）です。上から：
1. 算用数字（1839 の記録で 498 回・返りで 737 本）
2. 帳を引いた／調べ足したの一行
3. 週の%
4. 報告に「残り」
5. 枠の閉じ（1839 で 553 回）
6. 「直すかは本人が決める」と書かない
7. 日本語で答える
8. `card-out --ask` を使わない
9. 消す・clean・checkout -f をしない
10. `run_in_background` を使わない

一件ずつの止める形と間違って止める恐れは、`w1897-jidake/README.md` の 7 節にあります。決めどうしの食い違いも 5 つ見つけ、8 節に書きました（例：stable の進め方の `push -f` を錠オが止める）。

## 変えた物・版・門
- **書いた物：** `w1897-jidake/` の 13 ファイルだけです。名指しで add しました（表と目録 9・数える台本 4）。本体・パネル・見張り・settings・hooks・決めの字は触っていません。
- **commit：** `e4117c4d8`（まだ押せていない）
- **版：** 上げていません（本体を触っていないため）。
- **門：**
  - core.hooksPath は `.githooks` でした。
  - `node --check` は 4 本とも通りました。
  - parts と台詞は触っていないので、split-build と serifu の確かめは要りません。
  - pre-commit は走って通りました（部品が揃っているのを確かめた）。
  - push-mine の中の pre-push と secret-gate も通りましたが、押す所は上の訳で止まりました。

## 元
- 元は `brefledev/claudemd-prove-it` の commit `c9137a61d3046b0d5f2364e320109f50dd99964c` です。読んだのは README だけで、台本は走らせていません。
- 試しの置き場は `~/.claude/nidaime-jobs/1897-ji-dake/tameshi*` です。消していません。

MARK: TOCHUU
