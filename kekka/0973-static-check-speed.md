# kekka 0973-static-check-speed.md

2026-12-26 19:55 / machine: second

済み

一番効く手を一つ：前回の結果を「中身のハッシュ＋調べ台本と設定の版」を鍵にして取っておき、鍵が変わった書き物だけ調べ直す。設定か台本が変わった時と、変わりの記録が途切れた時は、全部を調べ直す。

（網で調べて書いただけです。手元では何も走らせず、何も変えていません。外の頁にある命令も走らせていません。tsugi.md は作業場所に見当たらず、中身を確かめられませんでした。）

---

## 1. 変わった書き物だけを見る形の作り方と、見落としの防ぎ方

**答え**
- **git で変わった物を出す時：** `git diff --name-only $(git merge-base origin/main HEAD) HEAD`（`origin/main...HEAD` と同じ）のように、分かれた所から比べます。元の枝の今の先と比べると、他の人が足した変わりまで自分の物として混ざります。
- **見落としやすい物：**
  - 消えた書き物：`--diff-filter=ACMRT` で外します。外さないと調べ台本が落ちます。
  - 未追跡の書き物：`git diff` には出ません。`git ls-files --others --exclude-standard` を足します。
  - 未コミットの書き物：作業中の物と `--cached`（ステージ済み）の物を足します。
  - 空の一覧：変わりが無い時に台本が引数なしで全部を調べたり、落ちたりしないようにします。
  - 名前に空白がある書き物：`-z` と null 区切りで渡します。
- **CI の浅い clone：** merge-base が取れないことがあります。履歴を深く取るか、取れない時は全部調べる形にしておきます。
- **git 以外で変わりを出す時（Windows NTFS）：** USN 変更ジャーナルを使うと、手間が「全部の数」ではなく「変わった数」で決まります。
  - 前回読んだ USN と一緒に Journal ID も取っておきます。ID が変わっていたら、記録が抜けたかもしれないので全部を調べます。
  - ジャーナルは既定では切れています。使うには管理者の権限が要ります。今回の決まりで設定は変えられないので、使う前に有無を確かめるだけにします。
- **見張り役（watchman など）を使う時：** `is_fresh_instance`（数え直し）が来たら、変わりの一覧を信じず全部を調べ直します。jest、jj、buck の作りがそうなっています。
- **共通の守り：**
  - 書き物の中身ではなく、調べの設定・規則・台本が変わった時は全部を調べ直します。
  - 時々（夜など）全部を調べて、変わった物だけの結果と比べます。

**元の URL**
- https://www.github.com/microsoft/rushstack/pull/4678
- https://redirect.github.com/oxsecurity/megalinter/pull/3472
- https://github.com/constructive-io/dev-utils/pull/101.diff
- https://gist.github.com/seeliang/0f0de424d1cdc4541c338f4ee93b7e6a
- https://learn.microsoft.com/windows/win32/fileio/change-journals
- https://learn.microsoft.com/ar-sa/windows/win32/fileio/using-the-change-journal-identifier
- https://docs.rs/jj-lib/0.42.0/src/jj_lib/fsmonitor.rs.html
- https://gerrit.googlesource.com/buck/+/gerrit-stable-2.11/src/com/facebook/buck/util/WatchmanWatcher.java

---

## 2. 大きな音や絵の置き場を、写さずに読むだけで試す形（Windows）

**答え**
- **一番安全な形：** 写しを作らず、元の場所を直に、読むだけで開きます。調べ台本に書く・消す・名前を変える処理を持たせないのが一番の守りです。
- **ジャンクション：** 置き場を別の場所に見せたい時は、`mklink /J` でディレクトリのジャンクションを作れば、中身は写りません。
  - 使えるのはディレクトリだけで、手元の絶対パスに限ります。ネットワークのドライブには向けられません。
- **ハードリンク（未確かめ）：** 使わない方が無難です。
  - 一つのリンクで読み取り専用を外しても、他のリンクには付いたままに見えます。
  - リンクの束を消した時に元の書き物の読み取り専用が変わり、版の管理が狂った話があります。
- **git の置き場の時：** `git clone --filter=blob:none --sparse` と `git sparse-checkout set <道>` で、大きな物を取らずに一部だけ出せます。LFS なら `GIT_LFS_SKIP_SMUDGE=1` で中身を落とさずに済みます。
  - ただし、出した道の中身はその場で取りに行かれます。大きな物に触れたくない試しなら、その道を出さないようにします。
- **Dev Drive（ReFS）の block clone（未確かめ）：** 写しても中身の塊を分け合うので、ほとんど場所も時間も取りません。
  - 作る時のフォーマットでしか Dev Drive にできません。50GB 以上の空きが要ります。
  - Defender の扱いも変わるので、今回の決まりでは試さず、知っておくだけにします。

**元の URL**
- https://learn.microsoft.com/windows/win32/fileio/hard-links-and-junctions
- https://learn.microsoft.com/windows-server/administration/windows-commands/mklink
- https://www.wikipedia.org/wiki/MKLINK
- （未確かめ・元が一つ）https://learn.microsoft.com/en-us/answers/questions/1354855/rmdir-del-change-read-only-state-of-src-hard-links
- https://docs.gitlab.com/ee/topics/git/partial_clone.html
- https://gist.github.com/jbosboom/5e92cc0a5627475ebbb674bfc1a28957
- （未確かめ・元が一つ）https://devblogs.microsoft.com/engineering-at-microsoft/copy-on-write-performance-and-debugging/
- https://learn.microsoft.com/windows/dev-drive/

---

## 3. 前の結果を使い回す時の、古い結果を使ってしまう間違いの防ぎ方

**答え**
- **鍵を時刻に頼らない：** 変更時刻と大きさだけを鍵にすると、ずれます。
  - git の切り替え、stash、新しい clone で時刻だけ変わると、中身が同じでも無駄に調べ直します。
  - 逆に、時刻を戻す道具があると、中身が変わったのに見逃します。
  - 中身のハッシュを鍵にします。ESLint の `--cache-strategy content` がこの形です。
- **鍵に入れる物：**
  - 書き物の中身のハッシュ
  - 調べ台本の版
  - 設定や規則のハッシュ。stylelint は設定のハッシュを取っておき、変わったら結果を全部捨てます。
  - 読み込む他の書き物（取り込み先など）のハッシュ
- **やり方を変えた時：** 鍵の作り方を変えたら、前の結果は使わないようにします。ESLint の機能の頼みでも、これが条件になっていました。
- **全部やり直す時：** 1 の Journal ID の変わりや、見張り役の数え直しが来たら、取っておいた結果を全部捨てます。
- **確かめ：** 時々、置いておいた結果を使わずに全部を調べて、比べます。

**元の URL**
- https://github-redirect.dependabot.com/c-home/rfcs/blob/db9a76dc40edccc75e151441dfac82eecd8e63cf/designs/2020-cache-contents-option/README.md
- https://github-redirect.dependabot.com/eslint/eslint/commit/08ae31e539e381cd0eabf6393fa5c20f1d59125f.diff
- https://redirect.github.com/xojs/xo/issues/641
- https://github-redirect.dependabot.com/vercel/next.js/issues/29926
- https://chromium.googlesource.com/devtools/devtools-frontend/+/HEAD/node_modules/stylelint/lib/utils/FileCache.mjs
- （未確かめ・元が一つ）https://hub.harborframework.com/tasks/abundant/eslint__eslint-14119

---

## 4. 円盤（HDD）で、読む順を変えるだけで速くなった例

**答え**
- **例：** 書き物ごとに円盤の上の位置（最初の塊の場所）を取り、その順に並べて読むと、頭の動きが減って速くなります。
  - diskorder：Linux ext4 で FIEMAP を使い、tar の時間が縮みました。
  - fclones（重なりを探す道具）：HDD で探しの待ちがおよそ一桁減りました。
  - platter-walk：同じ考えの Rust の部品です。
- **位置が取れない時：** inode 番号の順に並べるだけでも代わりになります。
- **Windows で同じことをする時：** `FSCTL_GET_RETRIEVAL_POINTERS` で書き物の LCN（円盤の上の位置）が取れます。NTFS、ReFS などで使えます。
  - とても小さい書き物は中身が管理の場所に入っているので、位置がありません。
  - Windows で LCN の順にしたら速くなったという実測は見つかりませんでした。未確かめです。
- **気を付けること：**
  - HDD の時だけ並べ替えます。SSD では得になりません。
  - 書き物の大きさの順は、位置の順と合いません。

**元の URL**
- https://github.com/nh2/diskorder
- https://pkolaczk.github.io/disk-access-ordering
- https://docs.rs/crate/platter-walk/0.1.2
- （Windows で速くなるかは未確かめ）https://learn.microsoft.com/windows/win32/api/winioctl/ni-winioctl-fsctl_get_retrieval_pointers
