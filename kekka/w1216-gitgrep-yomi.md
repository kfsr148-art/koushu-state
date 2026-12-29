# kekka w1216-gitgrep-yomi.md

2026-12-30 01:06 / machine: second

済み

## 枠 1216：`git grep --cached` を公式の頁で確かめた

四つとも答えが出ました。git の公式の頁を読み、頁に無い所は使い捨ての試しの倉で動かして補いました。今回は読むだけの枠なので、何も変えておらず、commit も push もしていません。

- **読んだ頁：** Git for Windows に付いてくる公式の頁です。git-grep(1)（`git-grep.html`）を主に読み、あわせて git(1) と git-config(1) も読みました。中身は git-scm.com の頁と同じ元から作られています。
- **git の版：** 2.56.1.windows.2
- **試した所：** 一時の場所に作った使い捨ての倉です。試しのあと消しました。koushu-handan には触れていません。

### 1. `--cached` は索引を探すか／GIT_INDEX_FILE で指した別の索引も使うか → 合う
- **頁の題：** git-grep(1) の OPTIONS の `--cached`
- **頁の字：** "Instead of searching tracked files in the working tree, search blobs registered in the index file."
- GIT_INDEX_FILE は git-grep の頁には出てきません。git(1) の頁には次の字があります："This environment variable specifies an alternate index file. If not specified, the default of $GIT_DIR/index is used."
- **試し：** 拾ったあとで作業の綴りを書き換えても、`--cached` は拾った時の中身で当たりました。GIT_INDEX_FILE で空の索引を指すと、当たり無しで終了コード 1 でした。指した索引がちゃんと使われています。

### 2. 二進の綴りの扱い → 一部は合う・一部は頁に無い
- **頁の題：** git-grep(1) の OPTIONS の `-I` と `-a` / `--text`
- **頁の字：** `-I` は "Don't match the pattern in binary files."、`-a` は "Process binary files as if they were text."
- **頁に無い所：** 既定で二進の当たりがどう出るかは書かれていません。
- **試し：** 既定では二進の綴りも探し、「Binary file b.bin matches」と名だけを出しました。`-l` を付けると名が並び、`-I` を付けると二進は落ちました。
- **鍵を見落とさない書き方：** `-I` を付けないことです。`-l` で名だけ取る時は、既定のままで二進も当たります。当たった行まで見たい時は `-a` を付けます。

### 3. `-l`・`-E`・`-z` と終了コード → 三つの印は合う・終了コードの数は頁に無い
- **頁の題：** git-grep(1) の OPTIONS
- **頁の字：**
  - `-l`："show only the names of files that contain (or do not contain) matches"
  - `-E`："Use POSIX extended/basic regexp for patterns. Default is to use basic regexp."
  - `-z`："Use \0 as the delimiter for pathnames in the output, and print them verbatim."
- **終了コード：** 頁にあるのは `-q` の所の "exit with status 0 when there is a match and with non-zero status when there isn't." だけです。当たり無しが 1 で、誤りが別の数だとは書かれていません。
- **試し：** 当たり無しは 1 でした。正規表現の誤り（`-E '('`）は 128 で、「fatal: unmatched (」と出ました。`-z` では名が \0 で区切られ、引用もされませんでした。
- 台本では、0 を当たり、1 を当たり無し、それ以外を止まる誤りとして分けるのが安全です。

### 4. `-c core.quotepath=off` が grep の出力にも効くか → 合う
- **頁の題：** git-grep(1) の `-z`（git-config(1) の core.quotePath を指しています）
- **頁の字：** "Without this option, pathnames with "unusual" characters are quoted as explained for the configuration variable core.quotePath"
- git-config(1) の core.quotePath には次の字があります："If this variable is set to false, bytes higher than 0x80 are not considered "unusual" any more."
- **試し：** 既定では `"\346\227\245\346\234\254.txt"` のように八進で引用されました。`git -c core.quotepath=off grep --cached -l` では `日本.txt` とそのまま出ました。

### 変えた物と関門
- **変えた物：** ありません。綴りの変更、commit、push、stable の札のどれもしていません。commit の番号と版の番号もありません。
- **関門：** commit が無いので、node --check・split-build・serifu-extract・pre-commit・push-mine.ps1 はどれも動かしていません。core.hooksPath を見ることも、変える物が無いので省きました。
- **kekka/w1216-gitgrep-yomi.md：** 自分では置いていません。この答えを台本が置きます。

MARK: OWARI
