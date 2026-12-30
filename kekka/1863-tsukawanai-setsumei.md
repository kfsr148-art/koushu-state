# kekka 1863-tsukawanai-setsumei.md

2026-12-30 12:17 / machine: second

済み

紙 1863 は最後まで済み、main に押しました。本物の `~/.claude`・`settings.json`・`.claude.json`・本人の窓の設定は一字も触っていません。

## 旗の確かめ（claude 2.1.358・`--help` と公式の頁）
| 候補 | 実際に走らせて消えた物 | 使うか |
|---|---|---|
| `--strict-mcp-config` | claude.ai のつなぎ 5 つと remote の道具 1 つ（mcp_servers 5→0） | 使う（「道具：MCP」の行が無い紙だけ） |
| 環境 `ENABLE_CLAUDEAI_MCP_SERVERS=false` | claude.ai のつなぎ 5 つ | 使う（同じ紙だけ・その claude の手番だけの環境。旗が将来つなぎを残すようになっても切れるように、両方付ける） |
| `--settings` に `{"syncClaudeAiSkills":false}` | `anthropic-skills:*` の 15 個だけ（skills 43→28）。自前の 5 個と置き場の hashi・mawashi・koushu-handan-dev は残る | 使う（全部の紙） |
| `skillOverrides`・`--disable-slash-commands` | 前者は同期の skill に効くかが頁に無い。後者は自前の skill も消える | 使わない |

- 紙の「16 個」は、この機の一覧では 15 個でした。
- `~/.claude/skills/synced/` の中身は走らせた後もそのまま在るのを見ました（見るだけ）。

## 直した所
- 置き場：`w1863-karuku/ato/nidaime-shigoto.ps1`。
- 字：main の `w1855-mita/ato`（9752fc0b…）の上に作り、1844fac5… になりました。足したのは 20 行で、消した行は 0。ASCII・LF・BOM 無しは元と同じで、構文の誤りは 0 です。
- 紙の頭（最初の `## ` より上）に `道具：MCP` の行が無ければ、上の旗と環境を付けます。どの紙にも、仕事の部屋の `karuku-settings.json` を `--settings` で渡します。
- `--permission-mode auto`・`--add-dir`・hook はそのままで、記録に `claude tools: mcp off|on` を一行出します。

## 減った量（同じ短い頼みを前と後で 3 回ずつ・本物の `claude -p`）
| | 1 回目の要求 | 2 回目の要求（MCP がつながった後） |
|---|---|---|
| 前 | 37747（3 回とも同じ） | 41889（3 回とも同じ） |
| 後 | 33920（3 回とも同じ） | 34266（3 回とも同じ） |
| 差 | −3827（−10.1%） | −7623（−18.2%） |

- 長い仕事では、2 回目より後の要求が一つごとに約 7.6k 減ります。この数は紙の長さに依りません。
- 割合が 1830-muda の見込み（約 8%）より大きいのは、頼みが短いためです。

## 三つの確かめ
- **自前の skill**：後の形で `Skill(caveman)` が呼べました。
- **hook**：後の形でも 3 回とも block-wait.js が git を弾きました。permissionMode は前も後も auto です。
- **MCP の行が在る紙**：`mcp__claude_ai_GitHub__list_tags` が答えを返しました。後の旗では「使えない」でした。

## 写しの家の試し（`tameshi-karuku.ps1`・仮の Root・偽の枝・偽の列）
5 件とも OK です。
- 偽の claude で 3 件（行が無い紙・行が在る紙・行が `## ` の下に在る紙）を見ました。
- 本物の `claude -p` で 2 件を見ました。行が無い紙は MCP=no、行が在る紙は MCP=yes。どちらも claude.ai の skill は出ず、自前の skill は在り、hook は git を止めました。

## 過去 7 日の MCP の呼び
- 二代目の仕事の記録で数えると **10 回** でした。紙の「8 回」は 12-24 の 8 回で、その後 12-30 01:30 に紙 1857 で 2 回増えています。
- 10 回とも GitHub の道具で、`gh search issues`・`gh issue view`・`gh search repos`・`gh api …/contents` で済む物でした。Docs の MCP は 0 回です。

## 入れる台本 `w1863-karuku/ireru-1863.ps1`（見る・`-Do`・`-Modosu`）
- 1855 と 1863 の直しを一度に入れる一本です。入れる前の本物が次のどちらかの時だけ入れます。
  - A（shigoto ef206a0f…・iki ce41cd69…）なら、二つとも入れます。
  - B（1855 だけ入っている）なら、shigoto だけ入れます。
- 入れる前に控えを取り、入れた後に字と構文を照らします。違えばその場で控えから戻します。回りが走っている間は何もしません。
- 仮の Root で 8 通りを試し、全部思った通りに動きました。
- 本物の `~/.claude` は今 d03b0518… なので、見るだけでも「A でも B でもない：何もしない」と出ます。ireru18（11 時に貼った物）が入ったのを見てから、別の紙で `-Do` を走らせてください。
- 手元の作業木は取り込みで CRLF になったため、ここから走らせると「ato の字が違う：何もしない」で止まります（入れない側に倒れます）。走らせるのは LF の字（commit に入った物）からにしてください。

## commit・版・関門
- **commit**：`4137b5076`（main・origin/main に載り、ato の字 1844fac5… も main で確かめました）
- **版**：上げていません（画面と本体を触らない紙）。stable タグも触っていません。
- **関門**（どれも飛ばしていません）：
  1. `core.hooksPath` は `.githooks` でした。
  2. `node --check` を `hakari-yomu.js` と `mcp-kazoe.js` に掛けて通りました。parts と台詞は触っていないので、split-build と serifu-extract は要りませんでした。
  3. pre-commit は通りました（部品 12・10 とも本体と一字も違わない）。
  4. `push-mine.ps1` は次の通りです。
     - 1 回目：oseru は ok（mita 1863）、pre-push と secret-gate も通りましたが、`! [rejected] main -> main (non-fast-forward)` で断られました。
     - そこで `git fetch` の後、`bash ~/.claude/git-heavy.sh -- rebase -q --autostash origin/main` で取り込みました（終了 0）。
     - 2 回目：`644bf6e2f..4137b5076 main -> main`、終了 0 で押せました。
- add したのは自分の書いた `w1863-karuku/` の 14 ファイルだけで、名指しで足しました。

MARK: OWARI
