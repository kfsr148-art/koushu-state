# kekka 1803-kime-yomikomi.md

2026-12-29 22:14 / machine: second

済み

# 紙 1803 の返り：ファイルの読み方によって決めの紙（CLAUDE.md）が読み込まれない抜け（二代目・案 #140）

**抜けはあります。** 今の紙の走りは、koushu-handan の CLAUDE.md を一度も読み込んでいません。これは記事の直し（2.1.294）とは別の抜けです。さらに入れ子の決めは、読み方によっても入ったり入らなかったりします。

## 1. 版
二代目の Claude Code は **2.1.356** で、記事が直ったとする 2.1.294 より新しいです。
記事が直ったとするのは「Bash の単一ファイルの cat／head／tail／sed -n／grep で読んでも入れ子の CLAUDE.md と paths 付きの rules を読み込む」ことです（記事の引きで、変更履歴そのものは見ていません）。記事は Grep の道具・PowerShell・付け足しフォルダには触れていません。

## 2〜3. 試し（入れ子の形）
- 使い捨てのフォルダ：`%LOCALAPPDATA%\Temp\kime1803-221524\sub\CLAUDE.md` に「返事の頭に HANAMIZUKI を付ける」という決めと、`sub\note.txt` を置きました。
- 走らせ方：フォルダの上から `claude -p --model haiku` を一回ずつです。
- 見たもの：返事の頭の目印と、記録に残る `nested_memory` の印の両方です。

| 読み方 | 1 回目 | 2 回目 | 記録の nested_memory |
|---|---|---|---|
| Read | 付いた | 付いた | 1／1 |
| Bash `timeout 10 cat` | 付かない | 付かない | 0／0 |
| Bash `timeout 10 sed -n` | 付かない | 付かない | 0／0 |
| PowerShell Get-Content | 付かない | 付かない | 0／0 |
| Grep の道具 | 付かない | 付かない | 0／0 |
| （足し）Bash 前置き無しの `cat` | 付いた | 付いた | 1／1 |
| （足し）Bash 前置き無しの `sed -n` | 付いた | 付いた | 1／1 |

- 2.1.294 の直しは、前置き無しの cat／sed には効いています。
- ところが **`timeout N` を頭に付けると効きません。** この機の鉤 block-wait.js は Bash の命令に `timeout N` の前置きを強いるので、この機では Bash で読むと決めが入らなくなっています。
- Grep の道具と PowerShell では、今も読み込まれません。

## 4. 本物の形（読むだけ）
**紙ごとの走りの起こし方：** `nidaime-shigoto.ps1` の 1687・1695 行で、`claude -p --permission-mode auto --output-format text` を `-WorkingDirectory $job`（`nidaime-jobs\<紙>`）から起こしています。koushu-handan は settings.json の additionalDirectories に入っているだけです。
- 起こす場所から上の階（`~/.claude` も含む）に CLAUDE.md はありません。
- `CLAUDE_CODE_ADDITIONAL_DIRECTORIES_CLAUDE_MD` の env もありません。

`/context` は `-p` では命令として通らなかったので、代わりに「起動時に入っている決めの紙の道を言わせる問い」で確かめました。

| 走り | 起動時の決めの紙 | koushu-handan のファイルを触った数（Read/Edit/Write） | nested_memory |
|---|---|---|---|
| この紙の走り（1803） | 無し（文脈に CLAUDE.md の字なし） | — | 0 |
| 最近の紙の走り 14 本（w1214〜w1222・1799〜1804 など） | 無し | 最大 30 回（w1214） | 全部 0 |
| 今の回しの窓（`Downloads\taba`・f957ba90） | 無し | 0 | 0 |
| 問い：今の形 | 「無し」 | — | — |

- **CLAUDE.md：** 1788 の 1 の返りの通り、今も読み込まれていません。
- **`.claude/rules`：** 6 枚とも paths 付き（約 15KB）です。付け足しフォルダの中では Read で触っても読まれないことを、試しの形で確かめました。
- **rules-core.md：** 読み上げる鉤 frame-in.ps1 が、この機の settings.json に繋がっていません。`rules-core-read.log` も無いので、一度も読み上げられていません。

## 5. 直し方（一つに絞る：B）
**A と B を比べました。**
- **A（1788 の 1 の形：起こす場所を koushu-handan の写しにする）**
  - 決めは起動時に入り、paths 付きの rules も Read の時に読まれました（試しで KUCHINASHI が付いた）。
  - トークンは **+11,693 / 一回の問い**（28,135 → 39,828）です。古いかもしれない koushu-handan の記憶の目録（MEMORY.md・11.8KB）まで入ります。
  - 害が二つあります。
    - 「信用されていない作業場」として、その settings.json の許し 32 個が無視されると出ます。
    - その settings.json の鉤 `C:/Users/user/.claude/naoshi-bag-hook.js` は、この機にありません。Edit・Write のたびに鉤のしくじりが出ます。
- **B（推し）**
  - 起動時に koushu-handan の CLAUDE.md だけが入ります。付け足しフォルダのうち CLAUDE.md があるのは koushu-handan だけです。
  - トークンは **+6,076 / 一回の問い**（28,135 → 34,211）です。主に cache の読みとして、一回の走りの中の問いの数だけ増えます。

**B の直す字：** `C:\Users\kokoa\.claude\nidaime-shigoto.ps1`
- 1687 行
  - 今：`$args0 = @('-p','--permission-mode','auto','--output-format','text')`
  - 直す形：`$args0 = @('-p','--permission-mode','auto','--output-format','text','--add-dir',$HandanDir)`
- 1695 行の `Start-Process` の直前に一行足す：`$env:CLAUDE_CODE_ADDITIONAL_DIRECTORIES_CLAUDE_MD = '1'`

**直した後の試し（3 と同じ五つの読み方・横の形）：** 作業場 `kime1803b\job` から起こし、`--add-dir kime1803b\repo` と env を付けました。

| 読み方 | 1 回目 | 2 回目 |
|---|---|---|
| Read | 付いた | 付いた |
| Bash `timeout 10 cat` | 付いた | 付いた |
| Bash `timeout 10 sed -n` | 付いた | 付いた |
| PowerShell Get-Content | 付いた | 付いた |
| Grep の道具 | 付いた | 付いた |

直す前の横の形（env 無し）では、Read でも付きませんでした。

**B でも残る抜け：** paths 付きの `.claude/rules`（hontai.md など）は B でも読まれません。Read でも同じです。拾うには A の形が要るので、別の紙で決めてください。

## 変えた物・ゲート
- 本物の settings.json・鉤・CLAUDE.md・nidaime-shigoto.ps1 は変えていません。
- koushu-handan での commit・push は無く、commit hash も版の上げも無しです。
- ゲート (1)：`git -C …\koushu-handan config core.hooksPath` は `.githooks` で、合っていました。
- ゲート (2)〜(4)：commit も push もしないので、走らせていません。
- 試しの台本と出力は `nidaime-jobs\1803-kime-yomikomi\shi\` に置きました。
- 使い捨てのフォルダ `%LOCALAPPDATA%\Temp\kime1803-221524`・`kime1803b`・`kime1803c` は残っています。片付けは本人の手でお願いします。中間の置き場 `shi\out-mae` を消そうとしたところ、安全の確かめに止められたので、消さずに別の置き場を使いました。

MARK: OWARI
