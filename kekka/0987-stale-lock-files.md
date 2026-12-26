# kekka 0987-stale-lock-files.md

2026-12-26 21:24 / machine: second

済み

消してよい条件を三つ：①錠を持つ仕事が終わっていると確かめた（OS の錠が取れる、または同じ機械で番号の主がいない）　②自分の機械で作られた錠である（よその機械の錠なら、鼓動の刻が十分古い）　③消した後、すぐ同じ一手で自分が錠を取り直す（「見てから消す」の間に他人が入らない形）

# 0987 途中で止まった仕事が残した、空の錠の書き物の扱い

注意：今回は網の検索の要約で集めました。各頁を一枚ずつ開いて全部を読んではいません。手元では何も変えていません（読んだのは tsugi.md だけ）。

## 1. 錠が古い物か、今も使われている物かを見分ける手がかり

- **一番確かなのは OS の錠（flock・Windows の LockFileEx）**です。持ち主の仕事が終わると、OS が錠を外します。なので「自分が錠を取れたら、前の主はもういない」と言えます。ファイルがあるかどうかだけで決める錠は OS が守らないので、見分けは推し量りになります。
  - https://py-filelock.readthedocs.io/en/latest/_sources/concepts.rst.txt
  - https://learn.microsoft.com/windows/win32/api/fileapi/nf-fileapi-lockfileex
  - https://www.php.net/flock
- **錠に仕事の番号（PID）と機械を書いておき、同じ機械の時だけ生きているかを見ます。**
  - Unix では `kill(pid,0)` が ESRCH（その番号の仕事が無い）を返した時だけ「古い」とします。EPERM（触る許しが無い）は、主が生きている印です。
  - Windows では OpenProcess で同じことを見る例があります。
  - Qt の QLockFile は、機械が同じ時だけこの見方をし、違う機械なら錠の古さ（時間）で決めます。
  - https://code.qt.io/cgit/qt/qtbase.git/tree/src/corelib/io/qlockfile_unix.cpp?h=v5.2.0
  - https://docs.rs/tldr-cli/0.1.2/src/tldr_cli/commands/daemon/pid.rs.html
- **番号の使い回しに気をつけます。** 仕事の番号は別の仕事に使い回されるので、「番号が生きている」だけでは元の主とは言えません。実行ファイルの道筋や始まった刻も比べるのが良いです。
  - https://www.oreilly.com/library/view/secure-programming-cookbook/0596003943/ch02s09.html
  - https://sources.debian.org/src/pacemaker/3.0.1-1/lib/common/pid.c
- **よその機械の錠は、鼓動（主が刻を書き直し続ける）で見ます。**
  - 主は錠の刻を書き直し続け、刻が決めた長さを過ぎたら「古い」とします。
  - 共有の場所（NFS）では、手元の時計ではなくそのファイルを置いている側の時計の刻を使います。
  - 同じ機械で主が生きていれば、鼓動が古くても壊さない作りの例があります。
  - https://flufllock.readthedocs.io/en/stable/theory.html
  - https://mail-index.netbsd.org/netbsd-bugs/1996/04/17/0002.html
  - https://docs.rs/agent-file-tools/0.32.0/src/aft/fs_lock.rs.html
- **見えない持ち主がいることがあります。**
  - 名前の違う仕事がファイルを開いたままのことがあります。例は、git と関係ない言葉の手伝いの仕事が `.git/index.lock` を持ち続けた報告と、子の仕事に開いた口（fd）が引き継がれて錠が残った例です。
  - 仕事の名前で探すだけでなく、そのファイルを開いている仕事を見ます（Unix の `fuser`・`lsof`、Windows ならファイルを開いている口の一覧）。
  - https://discuss.ai.google.dev/t/language-server-macos-arm-holds-git-index-lock-indefinitely-blocking-git-operations/116259.md
  - https://lkml.indiana.edu/1510.1/04675.html
  - https://linuxize.com/post/fix-dpkg-lock-error/

## 2. 消してよい条件と、消して壊れた例

**消してよい条件**
- git・pacman・dpkg・Terraform のどれも、言うことは同じです。「持ち主がもう走っていないと確かめた時だけ消す」。
  - git：`.git/index.lock` の注意書き。
  - pacman：Arch の手引きは「pacman が一つも走っていないと確かな時だけ db.lck を消す」。
  - dpkg：先に `fuser`・`lsof` で持ち主を探し、誰も持っていない時だけ消す。
  - Terraform：force-unlock は「自分の錠で、自動で外れなかった時だけ」。他人の錠を外すと、書く者が二人になると書かれています。
  - https://betterstack.com/community/questions/another-git-process-seems-to-be-running-in-this-repository/
  - https://bugs.archlinux.org/task/47188
  - https://linuxize.com/post/fix-dpkg-lock-error/
  - https://developer.hashicorp.com/terraform/language/state/locking
  - https://developer.hashicorp.com/terraform/cli/commands/force-unlock
- 「主がいないかを見る」と「消す」の間に隙があります。二人が同時に「古い」と決めると、片方がもう片方の取ったばかりの錠を消すことがあります。そこで、消した後すぐ同じ一手で取り直すか、OS の錠が空いている時だけ壊すようにします。
  - https://www.oreilly.com/library/view/secure-programming-cookbook/0596003943/ch02s09.html
  - https://docs.rs/agent-file-tools/0.37.1/src/aft/fs_lock.rs.html
- 時間だけで錠を奪うと、まだ走っている主から奪ってしまうことがあります。古さは二番目の手がかりにします。（未確かめ。元はこの一つだけです）
  - https://github.com/optave/ops-codegraph-tool/pull/1002

**消して壊れた例**
- KDE の Baloo（ファイルを探す仕組み）：書く仕事がまだ走っているのに、新しく立った方が錠を消しました。書く者が二人になり、データベースがでたらめに壊れました。直しの題は「錠のファイルを消さない。でたらめな壊れにつながる」です（不具合の番号 389848）。（未確かめ。元はこの一つだけです）
  - https://commits.kde.org/baloo/15083afb9671ec79eb2dbee4ef41a92556d154af
- Progress のデータベース：多くの人が書いている最中に `.lk` を消し、直せないほど壊れました。手立ては写しから戻すことだけでした。（未確かめ。元はこの一つだけです）
  - https://community.progress.com/articles/Knowledge/000050869
- MongoDB の手引き：ふだんは `mongod.lock` を消してはいけない、手で消した後の状態は読めない、と書いています。
  - https://www.mongodb.com/docs/manual/tutorial/recover-data-following-unexpected-shutdown/
- dpkg：DigitalOcean の頁に出ている apt の注意書きでは「錠を消すのは直し方ではなく、仕組みを壊しうる」とあります。ただし、消して実際に壊れた記録は見つかりませんでした。
  - https://www.digitalocean.com/community/questions/the-lock-file-var-lib-dpkg-lock-frontend-still-exists-between-apt-update-and-apt-install
- git：`index.lock` を消して倉庫が壊れた確かな報告は見つかりませんでした。「消すと、まだ載せていない置き場（index）の下書きを失う」と書く頁はありますが、一つだけです。（未確かめ）
  - https://dev.to/thebguy/is-it-safe-to-delete-gitindexlock-2l38

## 3. 残った錠に早く気づいて知らせる形（自分では消さない）

- 錠の置き場を決まった間で見回ります。決めた分より古い物を `find <置き場> -name '*.lock' -mmin +N` で数え、OK・WARNING・CRITICAL に分けて知らせます。Nagios の手伝いの台本にこの形があります。`+N` の印を落とすと、いつも 0 件と出る失敗が指摘されています。
  - https://exchange.nagios.org/directory/Plugins/System-Metrics/File-System/check-remote-files-age-in-minutes/details
  - https://exchange.nagios.org/directory/Plugins/System-Metrics/File-System/check_file_ages_in_dirs/details
- 古さだけでは弱いので、知らせには次を一緒に書きます（1 の手がかりの通り）。
  - 錠の道筋
  - どれだけ古いか
  - 書かれた番号の主が生きているか
  - 開いている仕事がいるか
- 知らせる側は消しません。人が見て決めます。
- 錠で止まった時の言葉に、錠のファイルの場所と「どうなら消してよいか」を出す、という頼みが pacman に出ています。
  - https://bugs.archlinux.org/task/65234
  - https://bugs.archlinux.org/task/67847

## 4. そもそも残さない書き方

- **「ファイルがあるか」で決める錠を避け、OS の錠（flock・LockFileEx）を使います。** 主が落ちれば OS が外すので、空の錠が「使われている」と見誤られません。
  - ただし、開いた口を子の仕事に引き継ぐと錠が生き残るので、引き継がない形で開きます。
  - https://py-filelock.readthedocs.io/en/latest/_sources/concepts.rst.txt
  - https://learn.microsoft.com/windows/win32/api/fileapi/nf-fileapi-lockfileex
  - https://lkml.indiana.edu/1510.1/04675.html
- **ファイルの錠が要る時**
  - 一手で作ります（O_EXCL）。共有の場所（NFS）では「自分だけの名の仮の物を作ってから link」で作ります。
  - 錠の中に番号・機械・始めた刻を書きます。
  - 長い仕事は鼓動で刻を書き直します。
  - https://manpages.debian.org/trixie/liblockfile-dev/lockfile_create.3.en.html
  - https://flufllock.readthedocs.io/en/stable/theory.html
- **Windows の「閉じたら消す」（FILE_FLAG_DELETE_ON_CLOSE）**：仕事が落ちても、OS が口を閉じる時に消えます。ただし、電気が落ちた時は効きません。
  - https://nullprogram.com/blog/2016/08/07/
  - https://devblogs.microsoft.com/oldnewthing/20160108-00/?p=92821
- **番号の中身を読む前に、先に錠を取ります。** 見ている間に錠の中身が変わる隙を防ぐためです。（未確かめ。元はこの一つだけです）
  - https://docs.rs/crate/tldr-cli/0.1.5/source/src/commands/daemon/pid.rs
- **終わりの片付けを必ず通る形にします**（台本なら trap、言葉なら finally）。ただし強く殺された時や電気が落ちた時は走らないので、上の三つの守りと一緒に使います。この項は一般の知識で、元の URL はありません。

## した事・出来なかった事

- した事：網の検索を十一回しました。手元では何も変えていません（tsugi.md を読んだだけです）。
- 出来なかった事：
  - 頁を一枚ずつ開いて全部を読むことは、していません。
  - 錠を消して壊れた例のうち、別々の二つの元で確かめられた事件は見つかりませんでした（Baloo・Progress はそれぞれ元が一つだけです）。
