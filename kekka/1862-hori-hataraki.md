# kekka 1862-hori-hataraki.md

2026-12-30 14:22 / machine: second

済み

# 紙 1862：一度も働いていない決め・見張りを数える（二台目）

紙の四つは全部済み、commit `522d1a288` を main へ押しました。この機に残る会話の記録は 7 日分しかなく（1942 本・12-23〜12-30）、表の「0 回」は「この 7 日で 0 回」という意味です。本物の settings.json・フック・技能・決め書きは一字も変えていません。

## 1. 元を読んだ
- **元：** OpenScribbler/subtract の commit `9f8648949bfdd190e5bb7ab7711358225240f84a`（MIT）。全 10 本を読みました。
- **外へ送る所・書き換える所：** どちらも無しです。台本は読んで数えるだけです。
- 元の頁に在る入れ方の指示（`/plugin marketplace add`、skills への写し）には従っていません。

## 2. Git Bash で動くか
元の台本は Git Bash で終了 0 で走りますが、この機では次の 5 か所が黙って違う数を出しました。直したのは写しだけです。

| # | 元の不具合 | 写しでの直し |
|---|---|---|
| 1 | `python3` が Microsoft Store の置き物で、フックの節が黙って空になる | 本当に動く python を探し、無ければ node で読む |
| 2 | MCP を道具の定義まで数える。呼び 0 回の Claude_Docs が 3087 回と出た | 実際の呼び（tool_use）だけを数える |
| 3 | 下請けの記録 686 本が数に入らない | 探す深さを 2 から 4 にした |
| 4 | 型を書かない下請けの呼びが数に出ない | 型の無い呼びも数える |
| 5 | フックが働いた跡を数えない | 止めと、フックが記録に残した印を数える節を足した |

直した写しは全部の記録を 26 秒・終了 0 で通りました。表は、自前の一度読みの道具 `hataraki.js` で数えました。二つの数え方は次のとおり一致しました。
- Skill 3 回、MCP 11 回
- 下請け：web-fetch 309・general-purpose 299・型無し 45・Explore 20
- 止め：block-wait 903・grep-gate 26

## 3. 表（7 日分）
**フック・門**

| 物 | 働いた回数 | 最後の日 | 一回の秒 | 止めた回数 |
|---|---|---|---|---|
| block-wait.js | 10526 回（自分の控え・12-28 22:49 から） | 12-30 | 0.20 | 903 回（ほかに時間切れ 3 回） |
| grep-gate.js | 316 回（Grep の呼びの数） | 12-30 | 0.22 | 26 回 |
| naoshi-bag-hook.js | **0 回** | – | 0.28（写しで量った） | 0 回 |
| pre-commit | 81 回（この機の commit） | 12-30 | 量っていない | 数えていない |
| pre-push と secret-gate | secret-gate が 158 回走った | 12-30 | 量っていない | 秘密を見つけた回数 0 |

一回の秒は、フックの写しを 10 回走らせた平均です。そのうち node を起こすだけで 0.18 秒かかります。pre-commit・pre-push は走らせると索引を触るので、量っていません。

**技能：**
- 使われた：caveman 1 回（12-30）、hashi 1 回（12-29）、mawashi 1 回（12-29）
- 0 回：deepdive・imozuru・kiji-wake・yume・koushu-handan-dev、claude.ai から配られた 15 個

**下請け：**
- 呼ばれた型は上の 4 つで、計 673 回です。
- shireitou・hataraki-1〜3・uradori は 0 回です。

**MCP：**
- GitHub は 11 回（最後 12-30）です。
- Claude_Docs・claude-artifacts・claude-code-remote は 0 回です。呼ばれないのに、道具の定義だけは会話に載っています。
- Gmail・Calendar・Drive はつなぎの許しが無く、0 回です。

**決めのファイル：**
- CLAUDE.md は 17 回読み込まれました（最後 12-30）。
- 本体の rules 6 本は 0 回です。hontai・serifu は紙の写しの中でだけ各 2 回読み込まれました。
- koushu-handan の記憶（MEMORY.md）は 1 回です。

**1839 との突き合わせ：** 同じ組の記録で数え直し、記録 1016・check-all 13／破り 1・断られた一手 4・試しの読み込み 120 回が全部合いました。返事の字で判じる残りの破りは、式を写すだけで確かめにならないので、数え直していません。

## 4. 0 回だった物の分け
**起きていないだけの守り（外さない方がよい物）**
- **secret-gate の「見つけた」：** 158 回走って 158 回とも 0 でした。0 は守れている証です。
- **rules 4 本（kensa・koe・panel・sozai）：** 合うファイルを触った時だけ読み込まれる形です。ただし紙は nidaime-jobs から走るので、今の走らせ方では本体の rules に届いていない事も分かりました。
- **uradori と deepdive：** 「済み」の前の確かめ役ですが、呼ばれた時しか働かない形なので、今は守りとして効いていません。

**起きていないだけ（守りではない）**
- **kiji-wake：** 本人が記事を貼った時だけの手順です。この 7 日、本人の打ち込みは /remote-control の 1 行だけでした。
- **yume：** 予定表の ClaudeYume が止めてあります。最後に走ったのは 12-24 で、記録の期間より前です。

**要らない、または要らない寄り**
- **naoshi-bag-hook：** 登録の道が一台目の家（`C:/Users/user/…`）を指していて、この機では一度も走っていません。koushu-handan で Edit・Write は 555 回ありましたが、控えのファイルは一つもできていません。要るなら、道を直すかを本人が決める事になります。
- **shireitou・hataraki-1〜3：** 0 回でした。
- **imozuru：** 調べは WebFetch・WebSearch で計 4563 回ありましたが、技能は 0 回でした。
- **koushu-handan-dev：** CLAUDE.md が細部の帳として指していますが、0 回でした。
- **配られた 15 個と、呼ばれない MCP 3 つ：** この機の使い方では要りません。15 個は claude.ai の側の物です。
- **登録されていない古い台本：** 上の段の block-wait.js・block-wait.ps1・heavy-local.js、hooks-w1166 の merge-hooks.js・hooks-fragment.json です。
- block-wait.js.backup-w1168 は取り戻し用の写しなので、残す物です。

## 置いた物・版・門
- **置いた物：** koushu-handan main の `w1862-subtract/` に 6 本を置きました（README.md・hataraki.js・直した mine-usage.sh・mine-usage.diff・hyou.tsv・LICENSE-subtract.txt）。名と数だけで、会話の中身・鍵は書いていません。
- **版：** 画面と本体を触っていないので、1664 のまま上げていません。stable も触っていません。
- **門 (1)：** core.hooksPath は `.githooks` でした。
- **門 (2)：**
  - `node --check hataraki.js` と `bash -n mine-usage.sh` は通りました。
  - parts と台詞は触っていないので、split-build と serifu-extract は要りません（pre-commit の中で部品 12・部品 10 とも ok）。
- **門 (3)：** pre-commit を通して commit しました。索引は前もって空なのを確かめ、自分の 6 本だけを入れました。clone にもともと在った voice などの未 commit の変更は、そのまま残しています。
- **門 (4)：** push-mine.ps1 で押しました。
  - kakari の答えは ok です。
  - secret-gate は秘密 0 個でした。
  - pre-push は構文の NG 0 件でした。
  - `32aac2411..522d1a288 main -> main`、終了コード 0 です。

作業の置き場 `C:\Users\kokoa\research\w1862-subtract\` は消さずに残してあります（元の clone・写し・フックの写し・数えの途中の物）。そこの list.txt には家の道が入っているので、commit していません。

MARK: OWARI
