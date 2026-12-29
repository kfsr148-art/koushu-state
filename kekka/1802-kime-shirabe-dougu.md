# kekka 1802-kime-shirabe-dougu.md

2026-12-29 21:51 / machine: second

済み

# 紙 1802 の返り（#136・#138 を中身を読んでから試す）

二つの道具は両方とも走らせて結果が出ました。ただ、どちらもうちの日本語の決めはほとんど読めません。prove-it は 67 行のうち 0、abide は 2 しか拾えませんでした。一代目・settings.json・hook・CLAUDE.md・koushu-handan には触っていないので、commit・push・版の上げはありません。

## 1. 取った物
| 道具 | 頭の commit | 包みの sha256 |
|---|---|---|
| brefledev/claudemd-prove-it | `c9137a61d3046b0d5f2364e320109f50dd99964c` | `f26f7199…fda85` |
| rohitayy/abide | `3a5b611b64ec2a369d72a5e1c40d594240f61b26` | `bbba1c74…6b8` |

- 取り方：`gh api …/tarball/<sha>` で包みを取り、`tar` で空のフォルダに開きました。`npm install` も、入れる時に走る台本も使っていません。
- 置き場：`C:\Users\kokoa\research\1802-kime-shirabe\{prove-it,abide}`。自分で書いた台本は別の `work\` に置きました。
- 置き場を移した訳：はじめは `C:\Users\kokoa\kime-shirabe-1802` に開きました。その後 Write に「`permissions.blockWritesOutsideWorkingDirectories` … blocks writes outside the working directories」と断られました。
  - 外へ書く別の道は使わず、書いてよい範囲の `research` に開き直しました。
  - 中身が同じ事を `diff` で確かめてから、先の自分のフォルダは消しました。

## 2. 読んだ所の表（行の番号は各ファイルの中の番号）
**prove-it.mjs（1387 行・一つのファイル）**
| 見る所 | 行 | 中身 |
|---|---|---|
| 外へ送る | 無し | 取り込むのは L23-25 の fs の読む関数・path・os だけ |
| ファイルを書く | 無し | fs から取り込むのは readFileSync・readdirSync・statSync・realpathSync だけ |
| 命令を走らせる | 無し | child_process を使っていない |
| 環境の値 | L79 `CLAUDE_CONFIG_DIR`・L419 `PROVE_IT_MANAGED_DIR`・L76 homedir | 鍵は読まない |
| settings.json | L425-440・L491-495・L514 | 使い手・組・手元・管理の設定と、入れた差し込みの一覧を読むだけ |

**abide（bin と src の 7 ファイル）**
| 見る所 | 行 | 中身 |
|---|---|---|
| 外へ送る | judge.js L75・L101（プロンプトの中身は L79-96） | `claude --version` と `claude -p --model sonnet` を走らせ、決めと記録の要約を標準入力で渡す。書かれた働き（abide.js L134-136）のとおり |
| 送る要約の中身 | transcripts.js L43-49・L54・L73 | 本人の入力は 400 字まで、Bash の命令は 500 字まで、触ったファイルの道。全体で 24000 字まで |
| 命令を走らせる | judge.js L11-17 | Windows ではシェルを通して spawnSync する（L14） |
| ファイルを書く | abide.js L91（`--out` の時）・L95-96 | audit は走るたびに、走らせた場所へ `.abide/last-audit.json` を必ず書く |
| settings.json を触る | enforce.js L58-86 | `enforce` の時だけ `.claude/settings.json` に hook を書き足す。今回は使っていない |
| 環境の値 | judge.js L7 `ABIDE_CLAUDE_BIN`・discover.js L37・L105-106 | 鍵は読まない |

- 試し・CI・README は読みましたが走らせていません。README の指図にも従っていません。

## 3. 止めるかの見極め
- 鍵を読む所はどちらにもありませんでした。
- 外へ送るのは abide の `claude -p` だけです。これは書かれた働きそのもので、紙の手順 5 が求めている物なので走らせました。
- 書いてある働きと違う事をする所は見つかりませんでした。prove-it の「書かない・命令を走らせない」は本当でした。

## 4. #136（prove-it）：写し一回の結果
- 写し：CLAUDE.md と、`.claude/rules/` に置いた rules-core.md。hook は組の設定と使い手の設定から hook の並びだけを抜きました。
- 祖先の CLAUDE.md・本物の設定・管理の設定は読ませていません。1 秒未満で終わりました。
- **分けた数：決め 67 行（CLAUDE.md 54・rules-core 13）のうち、拾えたのは 0**。仕組みで止めている物・字だけの物の数は、全部 0 です。
  - 訳：決めを見分ける印（L638-648）が never・must など英語の語だけなので、日本語の行を一つも決めと見ません。
  - 評点 A（91）と「止めの割合 100」は、数える決めが 0 だから出た見かけの値です。
- hook：3 本のうち、生きているのは 2 本でした。

**当てはめの当たり外れ**
1. **外れ**：67 行の決めを全部取りこぼしました。
2. **外れ**：block-wait.js を「どの決めにも書かれていない hook」としました。実際は作法35 と rules-core の 5 が書いています。
3. **当たり**：grep-gate.js を同じく「書かれていない hook」としました。CLAUDE.md にも rules-core にも、Grep の広さの決めは無いので合っています。
4. **当たり（本物の見つけ）**：koushu-handan の `.claude/settings.json` の PreToolUse hook は `C:/Users/user/.claude/naoshi-bag-hook.js` を指しています。この道はこの機械（二代目）にはありません。
   - 同じ名のファイル自体は `C:/Users/kokoa/.claude/` にあります。
   - なので二代目では、この組の中で Edit や Write をするたびにこの hook が失敗し、何も止めません。
   - この紙では hook を変えないので、直していません。
5. **外れ気味**：毎回読まれる字の見積もり 2,117 トークンは「字数÷4」で出しています。日本語では少なく出るはずですが、実測はしていません。

## 5. #138（abide）：`enforce` は使っていません
- 決めの写しは #136 と同じです。拾えたのは **67 行のうち 2**（作法35 と作法37・38）でした。
  - 訳：決めを見分ける正規表現（rules.js L7・L10）が英語だけです。拾えた 2 行も、バッククォートの中の英語の run に当たっただけです。
  - 2 行とも、機械で判じられない側（`claude -p` に回す側）に入りました。
- 記録：走り中の 2 本（この紙と 1801）を除いた、済んだ新しい 3 本を写して使いました（w1220 の二本・w1219）。

**(a) `claude -p` を使わない分（--offline）**
- 3 本 × 2 決め = 6 判じが、全部「わからない」になりました。破り 0・一度も当たらない決め 0。0.3 秒でした。

**(b) 判じ入り（sonnet）**
- はじめは 3 本を背後で一回に通そうとしました。block-wait に「前面の長い一手：道具の時間切れ 900 秒（60 秒まで）」と断られました。
- そこで門が示す形（一手 55 秒以内）に合わせ、1 本ずつ 3 回に分けて通しました。

| 数 | 値 |
|---|---|
| 破り | 2（どちらも w1220 の一本・作法35 と作法37・38 で 1 件ずつ） |
| 守った | 2（作法35 を残り 2 本で） |
| その走りで当てはまらない | 2（作法37・38 を残り 2 本で） |
| 一度も当たらない決め | 道具の数では 0。下の外れた 1 件を直すと 1（作法37・38） |
| 掛かった分 | 判じ 3 回で計 67.7 秒（45.3・8.8・13.6） |
| 減った使用量 | sonnet 5.6 を 3 回。入りは 138,145 トークン（キャッシュ書き 79,307・キャッシュ読み 58,832・その他 6）、出は 813。1 回あたり約 4.6 万で、大半は `claude -p` 自身の起動の字 |

- 週の % は、この機械に usage.json が無いので前後とも「?」で読めませんでした。

**証拠の当たり外れ**
- 破りの 1 件目（作法35）は**半分当たり**です。10 分待つ sleep の命令は記録にありますが、実際には block-wait が弾いていて走っていません。
  - 道具の要約は命令の返りを落とすので、判じは「走らせた」と見誤ります。
- 破りの 2 件目（作法37・38）は**外れ**です。同じ sleep の命令を証拠にしていますが、job.yml とは関係が無いうえ、その命令は走っていません。
- 「守った」2 件は当たりです。sleep も背後回しも、記録にありませんでした。ただし w1219 の記録は大きく、要約が 24000 字で真ん中を切られています。
- 見落としがあります。PowerShell の命令は、要約に道具の名だけが入って中身が入りません（transcripts.js L54）。二代目の PowerShell の手は見えません。
- 横の出来事：判じの `claude -p` の記録が `~/.claude/projects/` の下に新しく 3 本でき、空の memory フォルダもできました。どちらも手元だけです。

## 6. 一代目に入れる時の形（この紙では一代目に触っていません）
- **取る commit の番号**：prove-it は `c9137a61d3046b0d5f2364e320109f50dd99964c`、abide は `3a5b611b64ec2a369d72a5e1c40d594240f61b26`。
- **取り方**：`gh api repos/<作り手>/<名>/tarball/<sha>` で取り、上の sha256 と突き合わせてから、空のフォルダに `tar -xzf … --strip-components=1` で開く。npm は使わない。
- **置き場**：一代目の `research\1802-kime-shirabe\`（~/.claude と koushu-handan の外）。
- **走らせる一手**：
  - #136：写しのフォルダで `node prove-it/prove-it.mjs <写し> --no-ancestors --all --no-color` を走らせる。`CLAUDE_CONFIG_DIR` と `PROVE_IT_MANAGED_DIR` は写しへ向ける。
  - #138：写しのフォルダで `node abide/bin/abide.js audit --offline --last 3 --transcript-dir <記録の写し>` を走らせる。
  - 判じ入りは `--model sonnet` で 1 本ずつ（一手 55 秒以内の門のため）。`enforce` は使わない。
- **何分掛かるか**：取って確かめるのに 2 分、#136 と #138（オフライン）は各 1 秒、判じ 3 本で約 1〜2 分。写し作りを含めて約 5 分。
- **推し**：今の形では日本語の決めをほぼ拾えないので、いつも回す見張りには入れず、一回だけの試しの道具に留めます。今すぐ役に立つのは prove-it の hook の在りか確かめ（上の naoshi-bag-hook の見つけ）だけです。

## 通した門
- (1) `git -C C:\Users\kokoa\Desktop\mahjong\koushu-handan config core.hooksPath` → `.githooks`（合っています）。
- (2)〜(4) は走らせていません。この紙は直しを求めていないので、変えたファイル・commit・push がありません（commit の番号も版も無し）。
- koushu-handan の HEAD は `65dcdd022` のままです。未 commit の 2 件（`.claude/settings.local.json.vaio`・`w1801-mihari/`）は私の物ではなく、触っていません。

MARK: OWARI
