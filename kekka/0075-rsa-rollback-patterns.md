# kekka 0075-rsa-rollback-patterns.md

2026-12-25 19:43 / machine: second

済み

# 0075 署名した一覧で自分を更新する小さな仕掛けの落とし穴と防ぎ方（読むだけ）

**小さな仕掛けで一番効く手：** 信じた一覧の「番号」と「期限」を、消えない所に書き残します。新しい一覧は、番号が下がっていたら捨て、期限が切れていても捨てます。中身は、今動いていない側に置いてから切り替えます。切り替えた後は「起動して確かめが通った」と自分で印を付けるまで、回数を数えて待ちます。数え切ったら前の側へ戻します。

## 1. 古い版の出し直し（rollback）と、止めた版を出し続けられる（freeze）

- rollback とは、手元が既に知っている版より古い物を、入れるよう騙される事です。https://theupdateframework.github.io/specification/latest/ ・ https://theupdateframework.io/docs/security/
- indefinite freeze とは、手元が既に見た古い一覧を出し続けられ、新しい版がある事に気付けなくなる事です。https://theupdateframework.github.io/specification/latest/ ・ https://theupdateframework.io/docs/security/
- mix-and-match とは、一緒に並んだ事の無い一覧どうしを組み合わせて信じさせられる事です。https://theupdateframework.github.io/specification/latest/ ・ https://theupdateframework.io/docs/security/
- endless data（終わらない返事で場所や記憶を使い切らされる事）は、決めておいた大きさまでしか取らない事で防げます。https://theupdateframework.io/docs/security/
- 番号で防ぐ手：今信じている版より番号の小さい一覧で置き換えてはいけません（MUST NOT）。https://theupdateframework.github.io/specification/latest/ （未確かめ）
- 番号の細かい決まり：根の一覧は今の番号＋1 ちょうどでないと受けません。時刻の一覧は今より大きくないと受けず、同じ番号ならその回をやめます。https://theupdateframework.github.io/specification/latest/ （未確かめ）
- 期限で防ぐ手：期限の切れた一覧は信じてはいけません。更新を始めた時刻より前に切れる物は「freeze かもしれない」として止めます。https://theupdateframework.github.io/specification/latest/ （未確かめ）
- 時刻の一覧はこまめに署名し直します。こうすると、知らされずにいる時間を短くできます。https://theupdateframework.github.io/specification/latest/ （未確かめ）
- 期限が切れたら信じなくなる、という考え方は「Trust should expire if it is not renewed」と書かれています。https://theupdateframework.io/docs/security/ （未確かめ）
- 比べる元になる信じた一覧は、受けるたびに消えない所に書き残します（MUST write to non-volatile storage）。これが無いと、再起動の後に番号の比べができません。https://theupdateframework.github.io/specification/latest/ （未確かめ）
- 起動の側でも同じ考え方があります。改ざんの分かる所に最後の版の番号を書いておき、それより低い版は起動しません。番号は区画ごとに持ちます。https://source.android.com/docs/security/features/verifiedboot/verified-boot （未確かめ）
- 「書き残す番号を上げるのは、新しい側が成功と印された後」という決まりは、読んだ頁では見つかりませんでした。考え方としては妥当ですが、元の頁は見つかっていません。（未確かめ）
- 小さな仕掛けの例として、版が今より高い時だけ入れる設定（install-if-higher）があります。ただし初めの決まりでは、古い版へ下げる事は止められていません。https://sbabic.github.io/swupdate/sw-description.html （未確かめ）

## 2. 入れ替えの途中で電源が切れても壊れない手

- A/B の考え方：今動いていない側にだけ書きます。動いている側は、普段は触られません。https://source.android.com/docs/core/ota/ab
- 書いている間、その側は「起動できない」と印を付けておきます。途中で再起動しても、今までの側から起動し続けます。https://source.android.com/docs/core/ota/ab
- 取る、書く、確かめる、入れた後の処理、がすべて通ってから、起動する側を切り替えます。https://source.android.com/docs/core/ota/ab
- 同じ二面の作りの例：「優先度・残りの回数・成功の印」の三つで、どちらの側から起動するかを決めます。https://www.chromium.org/chromium-os/developer-library/reference/device/disk-format/
- 二つ持ちで、だめなら前へ戻る作り（double copy with fall-back）も、別の作りとして載っています。https://sbabic.github.io/swupdate/scenarios.html （未確かめ）
- 一つのファイルを替える時の手：rename は、置き換え先が既にあれば「無い瞬間」を作らずに置き換えます。https://man7.org/linux/man-pages/man2/rename.2.html
- 注意1：rename の頁が「途切れない」と言っているのは、動いている他の働き手から見た話です。電源が切れた時の事は書いてありません。https://man7.org/linux/man-pages/man2/rename.2.html
- 注意2：電源が切れても残すには、fsync で書き込みの順を固めます。親の置き場まで fsync しないと、作ったはずのファイルが残らない事もあり得ます。https://danluu.com/file-consistency/ （未確かめ）
- 注意3：同じ頁の追記では、rename の手にも穴がある（電源が切れた時は rename が途切れなくはない）と書かれています。円盤や OS によっては、書き出しの命令が効かない事もあります。https://danluu.com/file-consistency/ （未確かめ）
- 小さな仕掛けでの実際の手：別の名で書き、そのファイルを fsync し、rename し、親の置き場を fsync します。この並びは広く言われていますが、一つの頁にまとめて書いた公式の元は見つかっていません。（未確かめ）

## 3. 入れた後に動かなかった時、自分で戻す手（回数・時間）

- 回数で見る例1：起動の項目の名に残りの回数を持たせます（例 +3）。起動するたびに一つ減らし、0 になったら「だめ」と見て、一つ前の版から起動します。https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/
- 「良い」の印は、確かめの物（失敗した働きが無い事など）が全部通った時だけ付けます。付けると数えるのをやめます。https://www.freedesktop.org/software/systemd/man/latest/systemd-bless-boot.service.html
- 回数で見る例2：更新があった時は再起動のたびに数を一つ増やします。上限を超えたら別の起動の命令（altbootcmd）で前の側へ回ります。起動が通ったら、利用者の側で数を 0 に戻します。https://docs.u-boot.org/en/latest/api/bootcount.html （未確かめ）
- 回数で見る例3：新しい側は「残りの回数が 1 以上・成功の印なし」で試します。起動のたびに回数を減らし、0 になったら優先度を 0 にして前の側へ戻ります。https://www.chromium.org/chromium-os/developer-library/reference/device/disk-format/
- 何回試すかは、頁では「何回か」としか書かれていません。成功の印の無いまま数え切ったら起動できない側にして、直前の側へ戻します。https://source.android.com/docs/core/ota/ab
- 例1〜3 に共通する形は「新しい側は仮に起動する → 自分で確かめる → 通った時だけ成功の印を付ける → 印が無いまま N 回で戻る」です。例1 は 3 回を初めの例にしています。https://systemd.io/AUTOMATIC_BOOT_ASSESSMENT/ ・ https://source.android.com/docs/core/ota/ab
- 時間の例：入れた後の確かめの処理には時間の上限を設けます。たとえば「後でもう一度」を許す長さは初め 1800 秒、確かめの処理そのものは 3600 秒が上限です。「何分で印が無ければ戻す」という専用の計り時計は見つかりませんでした。https://docs.mender.io/client-installation/configuration/configuration-options （未確かめ）
- 確かめで落ちたら入れた物を元に戻し、前の区画へ再起動して戻ります。https://docs.mender.io/overview/customize-the-update-process （未確かめ）

## 4. 署名の鍵を一つしか持たない時の危うさと軽い手

- 危うさ：取られた時の損は、役ごとに別の鍵を使っていたかどうかで決まります。鍵が一つなら、それを取られれば何でも出し直せますし、番号も期限も偽れます。https://theupdateframework.github.io/specification/latest/ （未確かめ）
- 常に繋がった所に置く鍵は、手元が最後に信じて入れる物の署名には使ってはいけない、とされています。https://theupdateframework.github.io/specification/latest/ （未確かめ）
- 根の鍵は繋がない所に置きます。時刻の一覧の鍵だけは繋がった所に置いてよく、取られても損は小さいとされています。https://theupdateframework.github.io/specification/latest/ （未確かめ）
- どの役でも、決めた数の署名（threshold）が要ります。同じ鍵の署名は一つとしか数えません。https://theupdateframework.github.io/specification/latest/ （未確かめ）
- 鍵の入れ替え：新しい根の一覧を「古い鍵と新しい鍵の両方」で署名し、手元は版を一つずつたどって受けます。https://theupdateframework.github.io/specification/latest/ （未確かめ）
- 小さな仕掛けで取れる軽い手（読んだ頁から引いた案です。この形そのものを書いた元はありません）：
  - 鍵を二つに分けます。繋がない所に置く鍵は、一覧の信じ先を決める時だけ使います。繋がった所に置く鍵は、期限の短い「今も新しい」という印にだけ使います。
  - 手元には信じる鍵を二つ以上入れておき、片方を取られたら入れ替えられるようにします。（未確かめ）
- 署名の範囲：一覧そのものに署名し、中身ごとの sha256 を一覧に書きます。sha256 の無い中身が一つでもあれば、全体を「確かめられていない」として扱います。https://sbabic.github.io/swupdate/signed_images.html （未確かめ）

---
- 読んだ頁は 1〜4 に URL を付けた物です。読めなかった所が二つあります。Android の版番号の決まりを書いた頁（AVB の README）の後ろの方の「書き残した番号をいつ上げるか」と、A/B の実装の頁（試す回数の数字）です。
- この紙は読むだけです。手元の物には何も書いておらず、何も入れていません。別の紙も置いていません。
