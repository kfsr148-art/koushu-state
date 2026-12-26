# kekka 0133-win7-clock-skew-offline.md

2026-12-26 09:02 / machine: second

済み

**時計を疑う一番手堅い見分け：** 外の HTTPS の頁の応答にある `Date` 見出しと手元の時計を比べ、差が大きければ（目安として1日を超えれば）時計を疑う。年の範囲を見る手と、最後に合わせた刻を見る手は、その補いに使う。

---

## 1. 網が切れている間、Windows 7 の時計は何で進むか・一日のずれの目安

**答え：**
- 機械の中の時計（CMOS／RTC、電池で動く）が刻を持っているのは、電源が切れている間です。Windows はその値を、起動の途中と休止状態から戻る時に読みます。動いている間は、OS が自分で刻を数えています。Microsoft の Embedded Standard 7 向けの頁に書かれています。網が無い間は、外から刻を合わせる元がありません。そのため機械の中の時計が刻を決め、正しさは保てないと Microsoft は書いています。
- **一日のずれの目安：** 部品の会社の資料では、32.768kHz の水晶は室温で ±20ppm がふつうで、これは1日あたり約1.7秒です。NTP の FAQ には「12ppm でおよそ1日1秒」とあります。温度が外れると ±200ppm まで悪くなる事があります。掲示板には、ふつうの PC で1日10秒（約115ppm）ずれたという報告もあります。
- 「Windows 7 の機械なら一日何秒」と Microsoft が書いた値は、見つかりませんでした。この点は **分からない（Microsoft は値を出していない。上の値は部品の仕様と、人の報告から出した物）**。

**元：**
- https://learn.microsoft.com/en-us/previous-versions/windows/embedded/ff794720(v=winembedded.60)
- https://learn.microsoft.com/en-us/windows-server/networking/windows-time-service/how-the-windows-time-service-works
- https://www.analog.com/en/resources/interactive-design-tools/real-time-clock-calculator.html
- https://onlinedocs.microchip.com/oxy/GUID-51CE727C-126C-4670-A2BA-189781F25924-en-US-2/GUID-120576E0-3980-4D6A-B1E3-5CDE4C9FED0B.html
- https://ntp.org/ntpfaq/NTP-s-sw-clocks-quality
- https://www.eevblog.com/forum/general-computing/strangely-accurate-rtc-time-on-debian/?wap2 （人の報告）

## 2. 起動し直した直後、網に繋がる前の時計はどこから取られるか・電池切れで年が戻る話

**答え：**
- 起動の途中で、機械の中の時計（CMOS）から取られます。Windows は初めの設定のままだと、この時計を **その土地の時刻** として扱います（UTC ではありません）。`RealTimeIsUniversal` という設定もありますが、初めからは入っておらず、Microsoft は正式には支えていないと書いています。
- **電池が切れかけた機械：** 時計が初めの日付に戻る事が、広く書かれています。例は 2000年1月1日、1970年、ボードの製造の年、2007年などです。起動の時に「Time-of-day not set」「RTC lost power」と出る事もあります。日付が戻ると、HTTPS の証明書が「まだ有効でない」か「期限切れ」と見なされ、頁が開けなくなります。
- Microsoft の古いブログにも、CMOS の電池が切れた後に CA 証明書が見えなくなった例が載っています。
- 網に繋がると起動の時に時刻を合わせる OS が多いので、電池が完全に切れるまで気づかない事がある、とも書かれています。

**元：**
- https://learn.microsoft.com/en-us/previous-versions/windows/embedded/ff794720(v=winembedded.60)
- https://learn.microsoft.com/it-it/archive/blogs/instan/the-ca-certificate-that-disappeared-after-the-cmos-battery-died
- https://computerhope.com/issues/ch000386.htm
- https://engadget.com/2289047/what-happens-when-pc-cmos-battery-dies
- https://www.dell.com/community/Desktops-General-Read-Only/BIOS-Resets-to-2007-After-Power-Failure/td-p/4186728 （人の報告）

## 3. 網に戻った後、時刻合わせが走るまでの既定の間（家の機械）・`w32tm /query /status` の読み方

**答え：**
- **既定の間：** ドメインに入っていない機械では、初めの設定は「週に1回」で、合わせ先は time.windows.com です。設定の表でも、`SpecialPollInterval` はドメインに入っていない機械で 604800秒（7日）、ドメインの機械で 3600秒です。
- **Windows 7 の家の機械での動き：** Windows Time の働き（W32Time）は、起動の時には自分で始まりません。予定の仕事「SynchronizeTime」が、それを始めます。そのため、網に戻ってもすぐには合わない事があります。
- **7日より長く空く事もある：** `SpecialPollInterval` が既定のままの機械などでは、この間が守られず、思ったより長く合わない事があると Microsoft は書いています。
- **大きくずれた時（年が戻った時）：** ドメインに入っていない機械の初めの設定では、直せる幅（`MaxPosPhaseCorrection`／`MaxNegPhaseCorrection`）が 54000秒（15時間）です。これより大きなずれは、自動では直らない事があります。ただし、この値は今の Windows Server の頁の物です。**Windows 7 で同じ値かは未確かめ**。
- **読むだけの書き方：** 形は `/query [/computer:<target>] {/source | /configuration | /peers | /status} [/verbose]` で、`/status` は W32Time の様子を見せます。読むだけなら `w32tm /query /status` と打ち、次の欄を見ます。
  - 「Last Successful Sync Time」（日本語の画面では「最終正常同期時刻」）：最後に合わせた刻です。
  - 「Source」：ここが「Local CMOS Clock」で、刻の欄が「unspecified」なら、一度も合わせられていません。この読み方は Microsoft の Q&A と人の手引きに書かれた物で、正式な文書にはありません。
- 働きが止まっている時にこの命令を打つと、誤りが返ると言われています（0x80070426）。これは **未確かめ（見つけた元が無く、確かめていない）**。
- 外の頁に載っていた時刻を直す命令（`/resync`、`/config` など）は、書き換える物なので走らせていません。

**元：**
- https://learn.microsoft.com/en-us/windows-server/networking/windows-time-service/windows-time-service-tools-and-settings
- https://learn.microsoft.com/en-us/troubleshoot/windows-client/active-directory/w32time-not-start-on-workgroup （KB2385818）
- https://learn.microsoft.com/en-US/troubleshoot/windows-server/identity/w32time-sync-specialpollInterval-ignored （KB3205089）
- https://support.microsoft.com/en-us/topic/synchronizetime-task-does-not-start-at-the-time-that-you-scheduled-on-a-computer-that-is-running-windows-7-or-windows-server-2008-r2-f1da01a2-087f-f230-db22-dc2041b2c955 （時間帯を変えると SynchronizeTime が予定通りに走らない不具合。KB2725604）
- https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-r2-and-2008/ee411037(v=ws.10)
- https://learn.microsoft.com/en-us/answers/a/2608773 （Q&A）

## 4. 台本の側で「今の時計が怪しい」と見分ける、よく使われる手

**答え：**
- **年の範囲：** 今の時計が、台本（やブラウザ）を作った日より前なら、明らかにおかしいと見ます。Firefox はこの考え方を「時計が怪しい」警告で論じています。電池切れで戻る年（2000、1970 など。2 を参照）が出たら、すぐ疑えます。
- **外の頁の Date 見出しとの差：** HTTP の応答の `Date` を時刻として読み解き、手元の時刻から引きます。やり取りにかかる時間ぶんは、ずれを許します。決まった文字列のまま比べると、形が違って失敗します。
  - Firefox の仕組みでは、差が 86400秒（1日）を超えると、誤りの元になりやすいと見ています。
  - 相手の頁の時計がずれている事もあるので、一つの頁だけで決めず、複数の頁で確かめる例もあります。
- **最後に合わせた刻からの経過：** 3 の「最終正常同期時刻」が「unspecified」か、元が「Local CMOS Clock」なら怪しいと見ます。そこから1の目安（1日数秒）を掛ければ、ありうるずれの大きさが出せます。
  - ただし Windows 7 の家の機械は週1回が既定なので、7日ほど空くのはふつうです。
  - この手を「よく使われる手」として書いた元は一つも見つけていません。1 と 3 の事実から組み立てた物なので、**未確かめ**です。

**元：**
- https://bugzilla.mozilla.org/show_bug.cgi?id=797676
- https://bugzilla.mozilla.org/show_bug.cgi?id=481887
- https://gkbrk.com/project/httptime
- https://www.npmjs.com/package/clockdrift
- https://www.linuxquestions.org/questions/linux-newbie-8/synchronization-of-date-between-server-and-apache-webserver-grep-and-sed-instructions-4175643169-post5931534/
- https://lists.w3.org/Archives/Public/ietf-http-wg/1997JulSep/0764.html （HTTP の相手の時計もずれている事が多い、という古い調べ）

---

手元では何も変えず、何も入れず、外の頁に書かれた命令も走らせていません。足した紙もありません。
