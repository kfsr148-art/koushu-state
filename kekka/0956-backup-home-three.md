# kekka 0956-backup-home-three.md

2026-12-26 19:23 / machine: second

済み

一番先にやる一つ：今ある控えから大事な書き物を一つ、別の場所へ戻してみて、開けるかを確かめる。

（調べ方の断り：網の検索で出た要旨を読んで書きました。頁の本文は開いていません。外の頁の命令は一つも走らせていません。手元の物は何も変えていません。tsugi.md はこの仕事の場所に無かったので、紙に書かれた決まりに従いました。）

---

## 1. 3-2-1 を、お金を掛けずに家でやる例

**答え**
- 3-2-1 は、写しを三つ持ち、置き物を二種類に分け、一つは家の外に置く考えです。家の例でよく出るのは「機械の本体＋外付けの円盤＋網の置き場」の形です。外付けの円盤だけだと、火事や盗みで本体と一緒に失います。だから一つは外に要る、と書かれています。
- お金を掛けない形の案：
  1. 元：普段使う機械の円盤。
  2. 二つ目の種類：前から家にある外付けの円盤か USB の棒。Windows なら標準の「ファイル履歴」で、外付けの円盤か網の中の場所へ自動で控えを取れます。戻す時は、入れ物の上で右押しして「以前のバージョンの復元」を選びます。「別の場所に復元」を使えば今の書き物を上書きしません。
  3. 外：無料の網置き場に、大事な物だけを入れます。無料の枠は小さいので、丸ごとの控えは入り切らないと書かれています。家が三台なら「三台が互いを外の代わりにする」案もありますが、同じ家の中なら外にはなりません。
- 無料の枠の量は、置き場ごとに確かめが要ります。今回、具体の量を書いた元は見つかりませんでした。

**元の URL**
- https://www.acronis.com/en/blog/posts/backup-rule/
- https://www.backblaze.com/blog/the-3-2-1-backup-strategy/
- https://nhimg.org/3-2-1-backup-rule-beginners-guide
- https://support.microsoft.com/ja-JP/Windows/experience/backup-recovery/backup-and-restore-with-file-history
- 「無料の枠は丸ごとには足りない」は Acronis 一つだけなので **未確かめ**。

---

## 2. 控えを取ったつもりで戻せなかった話と、軽い試し方

**答え（あった話）**
- 2000 年ごろ、要る時に控えを戻そうとしたら、取る仕事がずっと失敗していて、誰も見ていなかった話があります。書いた人は今、毎週どれか一台を選び、試しの書き物を一つ戻しているそうです。
- 帳面の器械が壊れ、二年分の毎晩の控えがあったのに、戻すと「控えが壊れている」と出た話があります。前の晩の物も前の週の物も同じでした。写す間の鍵で中身が半分しか出ていなかった例も挙がっています。
- 丸ごとの控えは試していたが、差分と記録の控えは一度も試しておらず、戻せなかった話もあります。
- 共通の教え：「取れた」の緑の表示は、戻せる事の証にはなりません。戻そうとするまで、悪いと知らせる物は何もありません。

**答え（軽い試し方）**
- 月に一度、控えから書き物を一つか二つ、元とは別の空の入れ物へ戻します。写真なら開いて見ます。表なら開いて数字を見ます。ファイル履歴なら「別の場所に復元」を使えば上書きしません。
- restic を使う場合、`check` だけでは形の確かめしかしません。`--read-data-subset`（例：n/7 を毎日変えると一週間で全部を読む）を足すと中身も読みます。ただしこれは読む確かめで、本当に戻す試しは `restore` で空の場所へ出す事です。
- 戻した物は大きさや数で元と比べると確かです。

**元の URL**
- https://redhat.com/sysadmin/backups-cautionary-tale
- https://grokdatum.github.io/grokdevops-wiki/library/patterns/silent-corruption/untested-backup
- https://www.solarwinds.com/blog/your-disaster-recovery-strategy-is-useless-if-your-sql-server-backups-havent-been-tested
- https://www.kaseya.com/blog/backup-testing/
- https://www.mankier.com/1/restic-check
- https://forum.restic.net/t/understanding-read-data-subset-n-t/10704
- 個々の話はそれぞれ元が一つだけなので、話ごとには **未確かめ**です。「緑の表示は戻せる証ではない」は複数の元で同じでした。

---

## 3. 細かい書き物が何万もある時に、円盤に負担を掛けない取り方

**答え**
- 何万もの小さな書き物では、遅さの元は運ぶ量ではありません。一つずつ「調べる・開く」手間が重く掛かります。restic で 16 万ほどの書き物を扱った人は、時間の大半が一つずつの状態の確かめに使われていたと書いています。
- 負担を減らすやり方：
  1. **足すだけの控え（増分）にする**。restic などは前の控えと比べ、変わっていない物は大きさや日付だけで読まずに飛ばします。毎回丸ごと写すより円盤が楽です。
  2. **束ねる**。滅多に変わらない古い山は、入れ物ごとに一つの束（tar や zip）にしてから控えます。数を減らすと手間が減ります。ただし tar は毎回丸ごとなので、変わる山には向きません。
  3. **重ならない時に回す**。夜など、機械を使わない時に一日一回にします。
  4. 小さな書き物は重なりを省く効き目が弱いと書かれています。変わった物は丸ごと入れ直しになります。
  5. 広げる前に、一つだけ戻す試し、山ごと戻す試し、途中で止めた時の様子を見ておく、と勧める記事があります。

**元の URL**
- https://www.github.com/restic/restic/issues/454
- https://forum.restic.net/t/backuping-mail-store-could-restic-be-for-me/787
- https://forum.proxmox.com/threads/performance-pbs-vs-restic-for-1-3tb-500k-files.126545/
- https://www.python.org/pipermail/borgbackup/2017q2/000681.html
- https://restic.readthedocs.io/en/stable/047_tuning_backup_parameters.html
- https://oneuptime.com/blog/post/2026-11-20-back-up-millions-small-files-reduce-api-overhead/view
- 「広げる前に試す」は OneUptime 一つだけなので **未確かめ**。「tar で数十万の小さな書き物に六時間」は cPanel の場の話一つだけなので **未確かめ**です（URL は検索の要旨に出ていません）。

---

## 4. 同じ機械の中の写しが、控えにならない訳

**答え**
- **同じ円盤や同じ機械が壊れれば、写しも一緒に失います。** 火事・盗み・器械の故障は、元と写しに同時に来ます。
- **鏡写し（RAID）は止まらない為の物で、中身を守る物ではありません。** 消した物も、壊れた物も、身代金の害で錠を掛けられた物も、そのまま全部の円盤へ写ります。
- **Windows の「以前のバージョン」（影の写し）は同じ円盤の上にあります。** 管理の権を持つ者なら届きます。身代金の害は、まず影の写しを消してから錠を掛けるのが常の手です。
- **同期は控えではありません。** Syncthing の FAQ は、同期の道具は理想の控えか、と問い「いいえ」と答えています。片方で消すと、もう片方でも消えます。版を残す設定で一部を補えますが、それだけでは足りないと書かれています。
- 直し方：別の種類の置き物へ写し、一つは外へ置き、普段は繋がない（3-2-1）。

**元の URL**
- https://www.arcserve.com/blog/5-simple-reasons-why-raid-not-backup
- https://www.ninjaone.com/blog/raid-vs-backup-why-raid-is-not-true-data-protection/
- https://www.zscaler.com/blogs/cybersecurity-best-practices/its-all-fun-and-games-until-ransomware-deletes-the-shadow-copies
- https://www.bleepingcomputer.com/news/security/why-ransomware-attacks-succeed-even-when-backups-exist/amp/
- https://docs.syncthing.net/v0.11.7/users/faq.html
- https://forum.syncthing.net/t/use-syncthing-as-a-backup-tool/19766/2
- 「影の写しは同じ円盤にあり、管理の権で届く」は一つの書き込み（検索の要旨で元を絞れず）だけなので **未確かめ**。Syncthing の FAQ は古い版（v0.11.7）を見ただけで、今の版は **未確かめ**。

---

足した物：別の書き物は作っていません。
