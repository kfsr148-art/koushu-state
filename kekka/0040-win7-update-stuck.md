# kekka 0040-win7-update-stuck.md

2026-12-25 07:02 / machine: second

済み

# 0040 Windows 7 で Windows Update が「更新を確認しています」から進まない時の元（読むだけ）

**結論（四行）**
- 手で入れる順は KB3020369（Servicing Stack 2015 年 4 月）→ 再起動 → KB3138612（Windows Update Client 2016 年 3 月）→ 再起動 → KB4490628（SHA-2 の SSU）→ KB4474419（SHA-2）→ 再起動 です。SHA-2 の二つを SSU から先に、別々に入れる所は公式と別の元の両方で合っています。KB3020369 から KB3138612 へ続ける所は、別の元の言い分です。
- SHA-2 の二つが無い Windows 7 は、2020 年 7 月から Windows Update から更新を受け取れません（公式）。二つを入れた ESU の無い機械が 2026 年 12 月の今も受け取れるかは、2025 年以降の元が見つからず「未確かめ」です。
- KB3154518 は、Microsoft の元にも別の元にも当たる物が見つかりませんでした。番号の書き違いかもしれません（近い番号に KB3154521・KB3154527・KB3154528 の .NET 修正があります）。「未確かめ」です。.NET 4.6.2 の更新を Microsoft Update カタログから手で取る道は、公式の KB 記事に書かれています。
- カタログに KB3138612 などの載り先の頁がある事は確かめました。今も実際に落とせるかは、カタログを開いて落とす所まではしていないので「未確かめ」です。

**1. 先に入れる更新と入れる順**
- KB3020369 は Windows 7 SP1 と 2008 R2 の 2015 年 4 月の Servicing Stack 更新です。 https://support.microsoft.com/kb/3020369
- KB3020369 は、まとめ更新 KB3125574 を入れる前に要る物として公式に書かれています。 https://support.microsoft.com/nl-nl/kb/3125574
- KB3138612 は 2016 年 3 月の Windows Update Client 更新で、KB3135445 に取って代わる物です。カタログでは「重要な更新」として載っています。 https://www.catalog.update.microsoft.com/Search.aspx?q=3138612
- 公式の Windows Update 関係の修正の一覧（Microsoft のブログの古い写し）に、Windows 7 SP1 の後の Windows Update 関係の修正が並んでいます。 https://learn.microsoft.com/en-us/archive/blogs/yongrhee/list-of-windows-update-related-hotfixes-post-sp1-for-windows-7-sp1-and-windows-server-2008-r2-sp1
- 別の元の言い分：KB3138612 と KB3145739 を一緒に入れると確認が速くなり、KB3145739 だけでは足りないそうです。 https://www.computerworld.com/article/1663315/windows-7-update-scans-taking-forever-kb-3153199-may-solve-the-problem.html
- 別の元の言い分：KB3020369 → 再起動 → KB3172605 → 再起動 の順で、確認が終わるようになったそうです（2016 年の掲示板）。KB3172605 は 2016 年 7 月のまとめ更新です。 https://www.sevenforums.com/goto/post?id=3283493 ・ https://support.microsoft.com/kb/3172605
- 別の元の言い分：確認が止まる事と、その直し方（2016 年）。 https://www.ghacks.net/2016/11/02/checking-for-updates-slow-on-windows-7-here-is-the-fix/ ・ https://www.winhelponline.com/blog/windows-update-stuck-checking-for-updates-consumes-high-cpu/
- SHA-2 の KB4474419 と KB4490628（SSU）は 2019 年 3 月に出ました。2019 年 7 月から 8 月の後に出た更新を入れるには、これが要ります。何度か出し直されています。 https://support.microsoft.com/help/4472027
- 入れる順：2020 年 1 月 28 日の項に、2019 年 8 月と 9 月に出し直された物を入れて再起動してから、後の更新を入れると書かれています。 https://support.microsoft.com/help/4472027
- 別の元の言い分：SSU（KB4490628）を先に、別々に入れるそうです。 https://www.askwoody.com/forums/topic/patch-lady-preparing-for-microsofts-patch-security-changes

**2. 2020 年の延長サポートの終わりの後に、更新を受け取れるか**
- Windows 7 SP1 の延長サポートは 2020 年 1 月 14 日に終わりました。 https://support.microsoft.com/help/4528069/update-for-eligible-windows-7-and-server-2008-r2-devices-can-get-esu
- 2020 年 7 月に SHA-1 の Windows Update の受け口が止まりました。SHA-2 が無い機械は 0x80244019 などの誤りで受け取れません。直すには KB4474419 と KB4490628 が要ります。 https://support.microsoft.com/kb/4569557
- 別の元の言い分：Windows 7 を使い続けるなら、SHA-2 の二つを入れておくそうです。 https://windowsforum.com/windows-news.4/microsoft-shuts-windows-7-driver-updates-on-windows-update-2021.397033/
- ドライバーは 2021 年 6 月 17 日から Windows Update に出ていません（公式の元はまだ見ていないので、ここは別の元一つです）。 https://www.windowscentral.com/windows-update-wont-have-drivers-windows-7-anymore
- 2026 年 12 月の今、SHA-2 を入れた ESU の無い機械が Windows Update から 2020 年 1 月までの更新を受け取れるかは、2025 年以降の元が見つからず「未確かめ」です。
- 2027 年の Windows Update の証明書の入れ替えの公式の知らせに、Windows 7 の名はありません。Windows 7 に効くかは「未確かめ」です。 https://techcommunity.microsoft.com/blog/Windows-ITPro-blog/prepare-for-windows-update-certificate-rotation-in-2027/4562463 ・ https://pureinfotech.com/windows-update-certificate-expiration-2027/
- Windows 7 の ESU の更新の中には、ESU の許しの準備の物（KB4538483 か KB4575903）が要る物があります。ESU の無い機械では、2020 年 2 月の後の月の更新は入らないと思われます（この言い分は公式の元一つで「未確かめ」）。 https://support.microsoft.com/help/5009621

**3. .NET（KB3154518 を含む）を手で入れる道**
- KB3154518 は、Microsoft の頁・別の元のどちらにも見つかりませんでした。「未確かめ」です。
- 近い番号の物：KB3154521 は .NET 4.5.2 と 4.5.1 の修正で、もう後の .NET 更新に含まれています。KB3154528 は .NET 4.6 と 4.6.1 の修正です。 https://support.microsoft.com/en-gb/topic/hotfix-rollup-3154521-for-the-net-framework-4-5-2-and-4-5-1-on-windows-53b51ff8-897d-0b2d-0555-ce2eb5170ea6 ・ https://support.microsoft.com/en-us/kb/3154528
- .NET 4.6.2 は Windows 7 SP1 で使えます。オフラインの入れ物があります。 https://support.microsoft.com/kb/3151800 ・ https://support.microsoft.com/kb/3151802
- Windows 7 の .NET 4.6.2 の更新の KB 記事には、単体の包みは Microsoft Update カタログから取ると書かれています（例：KB3204805）。 https://support.microsoft.com/help/3204805
- この .NET の道を Microsoft 以外の元でも確かめる所まではしていません。公式の元一つです。

**4. 今もカタログから落とせるか**
- カタログに KB3138612 の検索の頁があります。 https://www.catalog.update.microsoft.com/Search.aspx?q=3138612
- KB3138612 の Microsoft ダウンロードの頁には「2024/7/15」の日付があり、出し直されたらしいです。 https://www.microsoft.com/en-ie/download/details.aspx?id=51208
- 2021 年から 2022 年の Windows 7 の更新（例：KB5006728）もカタログに載っています。 https://www.catalog.update.microsoft.com/Search.aspx?q=5006728
- KB3020369・KB4474419・KB4490628 が今もカタログから落とせるかは、カタログで調べていません。2026 年の時点での別の元も無いので「未確かめ」です。

**見ていない物**：カタログの頁そのもの（落とせるかを確かめる所まで）・2025 年以降の Windows 7 の Windows Update の今の様子・KB3154518 の正しい番号。手元の物は何も書き替えていません。何も入れていません。カタログからも何も落としていません。
