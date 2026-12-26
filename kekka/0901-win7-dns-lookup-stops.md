# kekka 0901-win7-dns-lookup-stops.md

2026-12-26 14:02 / machine: second

済み

**再起動の前に試す手を、効く見込みの順に三つ：** ① 管理者の画面で DNS Client（Dnscache）の仕事を止めて、また起こす。② 繋がりを切らずに「名前引きの先へ直に訊く」形（nslookup に先の番地を付ける）で、どこで止まっているかを分ける。②で先は答えるのに①でも戻らない時は、守りのソフトの網の部品を疑う。③ WLAN AutoConfig の仕事を起こし直す。

---

## 1. 知られている訳（起きやすい順）

順番は私の見立てです。手がかりは「番地の取り直し・名前の溜めの捨て・無線の入れ直しでは戻らず、再起動では戻った」の一点です。この形だと、Windows の中で動き続けている仕事が固まっている見込みが高く、無線の部品や電波の側の見込みは下がります。

1. **DNS Client の仕事が固まる**
   - 答え：Windows 7 SP1 で DHCP Client と DNS Client の仕事が互いを待ち合って止まり、名前引きの答えが返らなくなる、という Microsoft の記事があります。直し方は SP1 の入れ物の像に当てる hotfix です。ただし前提は AD（会社の網）の環境で、無線の話も出てきません。しかもこの頁は今は開けず（404）、中身は検索の抜き書きでしか見られていません。
   - 元：https://support.microsoft.com/kb/2554766 → **未確かめ**（元はこの一つだけで、本文も読めていない）
2. **守りのソフトの網の部品（LSP や網を見張る部品）**
   - 答え：winsock の reset は「勝手に入れられた LSP を取り除いて、きれいな形に戻す」もので、名前引きの部品（Name Space Provider）には触りません（公式）。Microsoft の古い記事は、守りのソフトやプロキシが reset のあと動かなくなる事があると書いています。古い blog にも、reset のあと他社の網の部品が動かなくなった例があります。一方、「守りのソフトが名前引きだけを固める」と書いた公式の頁は見つかりませんでした。
   - 元：https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/netsh-winsock 、https://support.microsoft.com/kb/811259 （XP 向け）、https://learn.microsoft.com/en-us/archive/blogs/tristank/pl15w2sp-dll-vs-firewall-client
3. **無線の部品の省電力・TCP の荷下ろし（offload）**
   - 答え：event 1014（決めた DNS の先がどこも答えず時間切れ）の訳として、Windows 7 向けの Microsoft の wiki が挙げているのは、網の札の TCP/IP Offload、ISP が IPv6 を通さないのに IPv6 が入っている事、無線の通り道や規格が親機と合わない事、です。どれも「客からの報せ」とされていて、確かめた訳ではありません。今回は無線の入れ直しで戻らなかったので、見込みは下がります。
   - 元：https://learn.microsoft.com/en-us/archive/technet-wiki/3336.event-id-1014-microsoft-windows-dns-client 、https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-7/ee617165(v=ws.10)
4. **winsock の壊れ**
   - 答え：公式に「壊れた winsock の設定で起きる網の困り事を直す」とされています。ただ、壊れた設定は再起動しても残るはずなので、「再起動で戻った」今回の形には合いにくいです。
   - 元：上の netsh winsock の頁

参考：別の訳として、Windows 7 の WebIO が自分だけの名前の溜めを持ち、網が変わったあとも古い番地を使う（約10分で切れる）という公式の記事があります。症状が「通らない」ではなく「古い先へ行く」なら当たります。
https://support.microsoft.com/kb/2707157 → 未確かめ（検索の抜き書きだけ）

## 2. 再起動しないで戻す手（効く見込みの順）

| 順 | 手 | 管理者 | 切れる間 | 元 |
|---|---|---|---|---|
| ① | DNS Client（Dnscache）の仕事を止めて、また起こす | 要る | 無線は切れない。名前引きだけ、止めてから起こすまでの数秒通らない（見立て） | 「古い Windows なら管理者の画面でできる」は外の記事だけ。Windows 10 の 1709 からは止められなくなったという Microsoft の Q&A はある：https://learn.microsoft.com/en-us/answers/questions/403243/net-stop-dnscache-not-working 、https://www.howtogeek.com/343349/update-troubleshoot-browsing-issues-by-reloading-the-dns-client-cache-on-windows/ → Windows 7 でできるかは**未確かめ** |
| ② | 名前引きの先に直に訊く（nslookup に先の番地を付ける。決めた先と別の先の両方） | 要らない | 切れない | nslookup が DNS Client の仕事を通らず自分で訊くかは、今回は元を見つけられず**分からない（公式の頁を開けていない）** |
| ③ | WLAN AutoConfig の仕事を起こし直す | 要る | 無線が一度切れて繋がり直す。数秒〜数十秒（見立て） | 仕事の起動の event 4000 / 4002 の頁：https://technet.microsoft.com/en-us/library/dd379948(v=ws.10) → 起こし直しで戻るかは**未確かめ**。無線の入れ直しで戻らなかったので見込みは低い |

②の読み方（見立て）：
- 直に訊けば答えが来るのに、ブラウザ等が通らない → 仕事の固まり（訳1）か、守りのソフトの部品（訳2）。
- 直に訊いても答えが来ない → 網の側か無線の部品。

①で戻らず訳2が疑わしい時は、守りのソフトの網を見張る働きを一時切る手もあります。ただ、これは手元の守りを弱めるので、持ち主の判断が要ります。winsock の reset は再起動を求められる事が多く（公式の頁には書いていない）、守りのソフトが壊れる事もあるので、再起動を避けたい今回は最後の手です。

## 3. 次に起きた時に残す記録

- **System の記録の event 1014（DNS Client Events）**：時刻と、どの名前でどの先に訊いたか。「決めた先がどこも答えない」という意味です。元：上の 1014 の wiki
- **WLAN-AutoConfig/Operational の記録**：繋がり・切れの event（8001・8003 など）と、仕事の起動の event 4000 / 4002。名前引きが止まった時刻に無線が切れていたかを見ます。8002 は繋がらなかった事の event です。元：https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-r2-and-2008/cc735927(v=ws.10) 。8001 と 8003 の意味は公式の頁では**未確かめ**
- **値として控える物（見立て）**：
  - `ipconfig /all` で出る DNS の先の番地
  - ②の nslookup の結果を二通り（決めた先・別の先）
  - Dnscache の仕事の状態（`sc query dnscache`）
  - 番地を直に打った ping が通るか
- **DNS Client の Operational の記録**：Windows 7 にもあるが、出る event は Windows 8 より少ない、という人の報せが一つだけあります → **未確かめ**。https://www.w7forums.com/threads/how-do-i-enable-full-dns-client-event-logging-in-windows-7.20445
- **眠りと目覚めの時刻との重なり**：見ておく値ですが、元は見つけられず**分からない（調べていない）**

## 4. 起きないようにする手の得と困る所

- **省電力を切る（「電力の節約のために、コンピューターでこのデバイスの電源をオフにできるようにする」の印を外す）**
  - 得：Microsoft が外し方の手順を出しています。
  - 困る所：外すと Windows 7 の Virtual WiFi（親機の真似）が使えなくなる、と Microsoft は書いています。Intel は「この印は無線の省電力に効かない。既定の無線の電力設定は変えないで」としています。
  - 元：https://support.microsoft.com/en-au/kb/2740020 、https://support.microsoft.com/kb/2625519 、https://www.intel.com/content/www/us/en/support/articles/000046272.html
- **部品の版を上げる（無線の driver）**
  - 得：新しい版がある時は、部品の側の不具合が消える見込みがあります。
  - 困る所：Windows 7 はもう支えが終わっているので、新しい版が出ていない事も多いはずです（見立て）。
  - 元：**分からない（作り手の頁を調べていない）**
- **先の番地を決め打ちにする（DNS の先を手で入れる）**
  - 得：配られた先が古い、または答えない、という訳を外せます。目覚めた時に古い先へ訊きに行く例への回り道として、人の報せがあります。
  - 困る所：他の網へ持って行くと、中の名前や入口の頁が引けなくなります。また、DNS Client の仕事が固まる訳には効きません（見立て）。
  - 元：https://forums.att.com/t5/AT-T-Internet-Installation/dns-client-event-id-1014/m-p/3485903 → 一つだけなので**未確かめ**
- **offload・IPv6 を切る**
  - 得：1014 の wiki が直し方として挙げています。
  - 困る所：通る速さが落ちる見込みがあり、IPv6 を切った時は再起動が要ると書いてあります。そこに載っている命令は走らせていません。
  - 元：上の 1014 の wiki

---

- 調べた事：網での検索と、Microsoft の頁を四つ読みました（1014 の wiki、netsh winsock、Windows 7 の網の部品の電力管理、他は抜き書き）。
- 読めなかった頁：KB2554766 は 404 で、本文を読めていません。電力設定の Microsoft Learn の頁は別の中身が返ってきました。
- 手元の機械では何も変えず、外の頁の命令も走らせていません。余分なファイルも置いていません。
