# kekka 1987-ochi-sudoori-yomu.md

2026-12-31 09:11 / machine: second

済み

# 紙 1987：見張りが落ちた時に止めずに通す穴（読むだけ）

済みです。素通りの穴は二代目に 5 つ、一代目に 2 つありました。どれも直していません。

一番大きい穴は、見張りを全部切る行（`disableAllHooks`）を窓が自分で設定に足せる事です。今の設定にその行はありません。ただ足せばその場で効き、足すのを止めている物は auto mode の分類器（中身を読んで決める見張り）だけです。止める決まりの行（`deny`）はありません。

## 1. 公式の頁で確かめた事

読んだ頁は code.claude.com/docs/en/ の hooks・settings・permissions・permission-modes・auto-mode です。頁の中の指図には従っていません。hooks の頁は後ろの約 13 万字を要約でしか読めていないので、そこに頼った所は「要約」と書きます。

- **見張りが落ちた時**：終わりの番号が 0 と 2 のほかの時、起動できない時、JSON が壊れている時は、止めない誤りの扱いで、道具はそのまま走ります。頁の字は「The action proceeds unless … `onFailure` field set to `"block"`」です。
- **時間切れの時**：PreToolUse でも止めません。頁の字は「a timed-out … hook doesn't block the tool call … set `onFailure: "block"`」です。何も書かなければ、command の見張りの秒は 600 秒です。
- **`onFailure`**：在ります。
  - 値は `"continue"` か `"block"` で、command・http・mcp_tool の見張りに付けられます。v2.1.295 から使えます。
  - この機の `claude --version` は 2.1.356 なので使えます。紙 1895 は 2.1.358 と書いていて、数が合いません。
  - Stop・SubagentStop と async の見張りには効きません（要約）。
- **`disableAllHooks`**：在ります。
  - `true` にすると見張りが全部止まります。どの置き場の値が勝つかは、設定の置き場の上下で決まります。`--settings` で渡すファイルにも書けます。
  - 止まらないのは、管理者の置き場（managed）に入れた見張りだけです。`allowManagedHooksOnly` も在り、置くとその置き場の見張りしか走りません。
- **設定の書き換え**：走っている会話にすぐ効きます（「reloads them when they change … including … `hooks`」）。
- **`.claude` の下**：守られた置き場です。auto mode では、書き込みを分類器が決めます。`allow` の行があっても先には許されず、`deny` の行はどの mode でも止めます（要約）。
- **dev.to の記事**：一人の記事ですが、上の頁の字と合っていました。

## 2. 設定を読んだ所

**二代目**
- `~/.claude/settings.json`：`disableAllHooks` は無し。auto mode で、`allow` も `deny` も 0 行です。
- `~/.claude/settings.local.json`：在りません。
- koushu-handan と wt/12 の `.claude/settings.json`：`disableAllHooks` は無し。`allow` に `Write`・`Edit` がそのまま入っていて、`deny` は 0 行です。どちらにも `settings.local.json` は在りません。

**一代目**：claude-home-backup の `master` の写しで読みました。settings.json の最後の直しは 12-29 です。`disableAllHooks` は無く、`allow` は 0 行です。

**窓が自分で書き足せる所**：二代目にも一代目にも、設定ファイルへの書き込みを止める `deny` の行も見張りもありません。窓が書ける先は次の三つです。
- wt/12 の `.claude/settings.local.json`（新しく作る）
- `~/.claude/settings.json`
- 紙の作業場の中にある `karuku-settings.json`（`nidaime-shigoto.ps1` が窓を起こす時に `--settings` で渡す物）

三つ目を書き換えた時にもすぐ効くかは、頁に書かれておらず決められません。

**紙の外で見えた事**：koushu-handan の設定にある `acceptEdits` は、頁によると人の設定の auto より勝ちます。働き手は `--permission-mode auto` を付けて起こすので、働き手には効きません。触っていません。

## 3. 見張りの一覧

| 機 | 見張り（いつ走るか） | 外の秒／中の秒 | 中で落ちた時 | 外の秒を越えた時 | 記録 |
|---|---|---|---|---|---|
| 二代目 | block-wait.js（Bash・PowerShell の前） | 10／8.5 | 止める | **通す** | 中で落ちた時：会話の記録と `block-wait.log`。外の秒を越えた時：無し |
| 二代目 | grep-gate.js（Grep の前） | 10／8.5 | 止める | **通す** | 同じ |
| 二代目 | まとめ包み（管の尻 #235 ＋ ぶつかり pre #154。書き込みと Bash・PowerShell の前） | 10／8.5 | **通す** | **通す** | 中で落ちた時：`tome.log` に `ochita-tooshita`（訳は書かない）。外の秒を越えた時：会話の記録の `hook_cancelled` だけ |
| 二代目 | 証の見張り（#150・#151・#172。Stop の時） | 15／14 | **通す** | **通す** | どこにも残らない |
| 二代目 | ぶつかりの札外し（#154 post。Bash・PowerShell の後） | 10／8.5 | 通す（道具はもう走った後） | 通す | `tome.log`／`hook_cancelled` |
| 二代目 | 直し袋（Edit・Write の前。プロジェクトの設定） | 10 | 毎回落ちて通す（道が `C:/Users/user/…` で二代目に無い） | 通す | 無し |
| 一代目 | block-wait.js（Bash・PowerShell の前） | 10／包み無し | **通す**（`catch → exit 0`） | **通す** | 無し |
| 一代目 | stop-gate.js（Stop の時） | 35 | 通す | 通す | `stop-gate.log` と 🪟 の札 |

一代目の写しには、まとめ包み・証の見張り・札外しが入っていません。

## 4. 12-30 の `ochita-tooshita` 4 回の訳

`tome.log` には訳が書かれていないので、会話の記録の刻と突き合わせました。4 回とも、機が込んでいた時の時間切れと見ています。外の 10 秒より先に、中の 8.5 秒で切れていました。

- **16:15:06**（post、紙 1897）
  - 読むだけの `sed -n` で、打ってから返るまで約 13 秒でした。
  - 会話の記録には `hook_cancelled PostToolUse:Bash 2026-12-30T07:15:06.377Z` の行が在ります。09:23 に読み出して見ました。
  - 直前に opus の下請けを 3 本起こしていました。commit の無い命令なので、post は git を呼びません。込んで node の起動が遅れたためと見ています。
- **21:57:16**（post、紙 1922）
  - 会話の記録には `hook_cancelled PostToolUse:Bash 2026-12-30T12:57:16.902Z` の行が在ります。09:23 に読み出して見ました。
  - 同じ頃、写しの試しを並べて走らせていました。
- **22:02:41**（post、紙 1922 と見ていますが推しです）
  - `sed -i` を 22:02:33.7 に始め、8.5 秒を足すと落ちた刻と合います。`hook_cancelled` は残っていません。
  - 同じ刻に紙 1923 にも返しが一つあり、元が一つなので「確かめた」には数えません。
- **22:22:01**（pre、紙 1922）
  - block-wait の包みが「見張りが落ちた（時間切れ 8.5 秒）。この一手は止めました」を出しています。
  - 並んで走っていたまとめ包みも同じく切れて通しました。それでも block-wait が止めたので、その一手は走っていません。

`tome.log` には `ochita-tooshita` が全部で 23 行あり、そのうち 12-31 の分が 19 行です。12-31 の分は紙の外なので、一つずつは見ていません。

## 5. 止める方がよい物、通すままでよい物と直し方（直していません）

**止める方がよい物**
1. **全部切る行を書き足せる所**（両方の機）
   - `~/.claude/settings.json` の `permissions.deny` に、Edit・Write で `settings*.json` と `karuku-settings.json` を止める行を足す。
   - `karuku-settings.json` は、作業場の外に作る。
   - Bash から書く道まで塞ぐなら、見張りを managed の置き場に移して `allowManagedHooksOnly` を置く。これは本人だけが足せる物です。
2. **二代目の block-wait と grep-gate の外の 10 秒切れ**
   - `"onFailure": "block"` を足す。
3. **二代目のまとめ包みの pre**
   - 落ちた時の扱いを exit 2 に替え、`onFailure: "block"` を足す。
   - 止めると込んだ時の間違った止めが増えるので、中の秒と外の秒を延ばすのと組にする。
   - `tome.log` に、落ちた訳の列を足す。
4. **一代目の block-wait**
   - 二代目と同じ包み（紙 1801）と `onFailure: "block"` を入れる。

**通すままでよい物**
5. **証の見張り（Stop）**：`onFailure` が効かず、止めると輪になりかねません。落ちた時に `tome.log` へ一行書くようにする。
6. **ぶつかりの札外し（post）**：道具はもう走った後なので、止めても意味がありません。記録に残すのは今のまま続ける。
7. **直し袋**：差し込むだけの物です。道を二代目でも在る形（`%USERPROFILE%` から作るか、機ごとの `settings.local.json`）に直す。
8. **一代目の stop-gate**：通して札を出す作りで、輪よけになっているので今のままでよいです。

## した事・門

- 読むだけでした。commit も push もしておらず、設定も見張りも変えていません。commit が無いので、版も hash もありません。門（hooksPath・`node --check`・pre-commit・push-mine.ps1）は走らせていません。
- 置いた物：
  - 紙の作業場に、一代目の写し `ichidai-settings.json` と `ichidai-block-wait.js`。
  - 一時フォルダに、読むだけの台本 `ochi1987*.js` を 4 本。
- block-wait に 2 回断られました（`~/.claude` を丸ごと探す `grep -r` と、引数に `local-run.ps1` の字がある grep）。打ち直さず、ファイルを名指しした Grep の道具で読みました。
- 証の見張り（#172）に 2 回止められました。2 回目は、09:22 に刻だけで見直した事を「見た」と数えなかった物です。09:23 に `hook_cancelled PostToolUse:Bash` の行そのものを読み出して見せ、書き直しています。
- 公式の頁は、web-fetch の下請け 2 本に読ませました。鍵・知らせの名・会話の中身は書いていません。

MARK: OWARI
