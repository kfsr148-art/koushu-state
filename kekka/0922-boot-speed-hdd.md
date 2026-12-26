# kekka 0922-boot-speed-hdd.md

2026-12-26 17:14 / machine: second

済み

# 0922 ハードディスクの Windows 10 で、再起動から仕事に戻るまでを短くする手（調べた結果）

**一番効く見込みの手を一つ：** 自分で作った予定の仕事と常駐物の始め方を変えます。ログオンの合図に「遅らせて始める」（10〜15 分ほど）を付け、一度に一つずつ順に始め、優先度は 7 以下（後ろで走る仕事の格）にします。こうすると、ハードディスクの読み書きを更新・守りのソフト・索引と取り合わずに済みます。ただしこれは調べた事からの見込みで、まだ測ってはいません。

---

## 1. 起動の記録で、何に時間が掛かったかを読む手（読むだけ）

**答え**
- 読む所は、イベントビューアーの「アプリケーションとサービスのログ」の下の Microsoft → Windows → Diagnostics-Performance → Operational です。眺めるだけで、何も変わりません。
- **100 番**は「Windows が起動した」という記録で、起動ごとの時間（ミリ秒）が残ります。主な欄は三つです。
  - **MainPathBootTime**：Windows の印が出てから、デスクトップかログオンの画面が出るまで。
  - **BootPostBootTime**：デスクトップが出てから、実際に使える状態（CPU とディスクが 80% 休んでいる状態）になるまで。
  - **BootTime**：上の二つの足し算。
  - ハードディスクの機械では、ログオン後の取り合いが BootPostBootTime に出るはずです。ここが長いかどうかを先に見ます。
  - 同じ 100 番でも、掛かった時間によって「警告・エラー・重大」と格が変わります。
  - 他に BootIsDegradation（いつもより遅かったか）、BootDegradationDelta（どれだけ遅くなったか）、BootPrefetchInitTime の欄があります。BootPrefetchInitTime が 60000 前後より大きいと、先読みの不具合を疑う目安になります（第三者の頁のみ・未確かめ）。
- **101〜110 番**は、遅れた物の名前と、遅れた時間（Total Time と Degradation Time）を出します。
  - 101：アプリの起動が遅い
  - 102：ドライバーの初期化が遅い
  - 103：起動時のサービスが遅い
  - 106：裏の最適化（先読み）が遅い
  - 107：機械の方針（ポリシー）の当てはめが遅い
  - 108：利用者の方針の当てはめが遅い
  - 109：機器の初期化が遅い
  - 110：セッションマネージャーの初期化が遅い
  - 104（中心の仕組みの初期化）と 105（前の最適化）は、Microsoft の頁では空欄でした。意味は第三者の頁にしか無いので未確かめです。
- 100 番だけが出て、101 番以降が付かない起動もあります。その時は記録だけでは原因が分からないので、Microsoft は起動の詳しい記録（Windows Performance Recorder で記録し、Windows Performance Analyzer で読む）を勧めています。昔の道具の xbootmgr は WPR に置き換わりました。
- 注意：Windows 7 SP1 で 100 番が残らない不具合の話（KB2966921）は古い型の話で、この機械には当てはまらないと見ます。

**元の URL**
- https://learn.microsoft.com/en-us/archive/technet-wiki/11559.event-id-100-windows-diagnostics-performance （番号の意味）
- https://eventlogxp.com/blog/windows-boot-performance-diagnostics-1/ （欄の意味。第三者の頁）
- https://learn.microsoft.com/en-us/archive/blogs/markrenoden/windows-enterprise-client-boot-and-logon-optimization-part-3-trace-capture-and-benchmarking （「80% 休み」の定義が上と一致）
- https://learn.microsoft.com/en-us/windows-hardware/test/wpt/optimizing-performance-and-responsiveness （WPR と WPA）

欄の定義は第三者の頁と Microsoft の古いブログの二つが合っているので、確かめ済みとします。104・105 の意味は未確かめです。

---

## 2. ログオンのすぐ後に重なりやすい物と、ずらす手

**答え**

**更新（Windows Update）**
- 「アクティブ時間」の初めの設定は 8 時〜17 時です。この間は、更新の後の自動の再起動を避けます。
- 再起動に二日ほど失敗し続けると、再起動を求める知らせが出ます。
- 朝の仕事の時間をアクティブ時間に入れておけば、更新の再起動が朝の仕事にぶつかりにくくなります。
- 入れる時刻を決める方針（ScheduledInstallTime）もありますが、Home 版では方針の編集の道具（グループポリシー）が使えない見込みです（未確かめ）。
- Windows 10 の支えは 2025 年 10 月 14 日に終わっています。延長の支え（ESU）が無ければ、更新そのものが来ない事もあります（未確かめ）。
- 元：https://learn.microsoft.com/en-us/windows/deployment/update/waas-restart

**守りのソフト（Microsoft Defender）の見回り**
- 予定の見回りは、毎日なら素早い見回り（クイック）だけ、毎週ならクイックか全体を選べます。勧められているのはクイックです。
- CPU の使い方の目安は初めは 50% で、予定の見回りに効きます。決まった上限ではなく、目安です。
- 予定の見回りの 15 分前に、定義の更新を確かめます。
- 七日以内にちゃんとした見回り済みなら、次のクイックを飛ばす仕組みがあります。ただし再起動を挟んだ時は飛ばしません。
- 見回りを二回逃すと、次に電源を入れた時か、休止から戻った時に「取り戻しの見回り」が走ります。これがログオン直後に重なり得ます。
  - この取り戻しが初めから入っているかは、Microsoft の頁どうしで食い違っているので**分からない**。
- 見回りの時刻を、機械が付いていて使っていない時間帯に置くのがずらす手です。この紙は守りのソフトを変えないので、ここは調べるだけにします。
- 元：https://learn.microsoft.com/en-us/defender-endpoint/schedule-antivirus-scans 、https://learn.microsoft.com/en-us/defender-endpoint/mdav-scan-best-practices 、https://learn.microsoft.com/en-gb/defender-endpoint/manage-outdated-endpoints-microsoft-defender-antivirus

**索引（検索のインデックス）**
- 「クラシック」は、ドキュメント・ピクチャ・ミュージック・デスクトップだけを索引にします。「拡張」は PC 全体なので、より重くなります。
- 最初の索引作りは数時間掛かる事があり、その後は変わった分だけを裏で直します。
- 小さいファイルやソースコードが多い場所は索引を膨らませます。そういう場所を索引から外すのが、ずらす・減らす手です。
- 索引がいつ遠慮して止まるか（バックオフ）は、Microsoft の頁に無かったので**分からない**。
- 元：https://support.microsoft.com/en-us/windows/search-indexing-in-windows-10-faq-da061c83-af6b-095c-0f7a-4dfecda4d15a （一つだけ・未確かめ）

**自動メンテナンス（予定の仕事のまとめ走り）**
- 始める時刻を決める方針があります。決めていないと、最大 4 時間のばらつきが付きます。
- 初めの時刻は 2 時とする頁が多いですが、元は第三者の頁です。
- 時刻に機械が使われていたり遅れていたりすると「次に使っていない時」に回る、と第三者の頁に書いてあります。朝に起動した直後にまとめて走る原因になり得ますが、Microsoft の頁での裏付けは無く、**分からない**。
- Microsoft の自動メンテナンスの頁は 404 で読めませんでした（訳：頁が移ったか消えた）。
- 元：https://learn.microsoft.com/windows/client-management/mdm/policy-csp-admx-msched （一つだけ・未確かめ）

---

## 3. 予定の仕事の「遅らせて始める」の使い方と、順番の付け方の例

**答え**

**遅らせ（Delay）**
- ログオンの合図にも起動の合図にも付けられます。意味は、ログオン（または起動）から仕事が始まるまでの間です。
- 書き方は ISO 8601 の長さの形で、例えば PT5M は 5 分です。
- 元：https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-delay-logontriggertype-element 、https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-delay-boottriggertype-element

**優先度（Priority）**
- 0 が一番高く、10 が一番低いです。初めは 7 です。
- 7・8 は後ろで走る仕事向け、4〜6 は人が触る仕事向けとされています。
- 7・8 は CPU が「通常以下」、ディスクの読み書きが「低」になります。9・10 は CPU が「休み」の格、ディスクが「とても低い」になります。
- ハードディスクの機械では、ディスクの読み書きの格が下がる点が効く見込みです。
- 元：https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-priority-settingstype-element

**休みの条件・逃した時に後で走らせる設定**
- 「休みの時だけ始める」の判定は、Windows 8 以降は 4 分触られていない事と、CPU と読み書きの 80% という目安で決まります。
- 待つ長さの設定（idle wait）と休みの長さの設定（idle duration）は、もう使われていないと書かれています。
- StartWhenAvailable（予定の時刻を過ぎた後で始めてよい）の初めは「いいえ」です。これを「はい」にした仕事は、朝の起動直後に重なる元になります。
- 元：https://learn.microsoft.com/en-us/windows/win32/taskschd/task-idle-conditions 、https://learn.microsoft.com/en-us/windows/win32/taskschd/taskschedulerschema-startwhenavailable-settingstype-element

**順番の付け方の例**（上の頁を元にした案で、Microsoft が勧める並びではありません）

| 順 | 中身 | 遅らせ | 優先度 |
|---|---|---|---|
| 1 | 仕事に要る物（コマンドの窓の作業を戻す物） | 0〜1 分 | 4〜6 |
| 2 | 同期・確かめの類 | 10 分 | 7 |
| 3 | 掃除・まとめの類 | 20〜30 分 | 8〜9。StartWhenAvailable は「いいえ」、休みの時に限る |

一度に始めるのは一つだけにし、10 分ほど間を空けます。ハードディスクは、同時に読み書きすると探しに時間を取られるので、そこを避ける考えです。

---

## 4. 効き目の測り方（前と後で比べる数）

**答え**

比べる数は次の五つです。
- **100 番の BootTime・MainPathBootTime・BootPostBootTime**（ミリ秒）。ハードディスクで一番見るべきは BootPostBootTime です。
- **101〜110 番の件数**と、その Degradation Time の足し算。
- **ログオンから仕事が戻るまでの分**。自分の仕事の記録の時刻から引き算します。今回の 40 分は、この数です。
  - 記録の時刻は、仕事を戻す仕組みが自分で書き出していれば、その時刻を使います。
- 起動の詳しい記録（WPR）を使うなら、要約の bootDoneViaPostBoot から 10 秒を引いた値が「使えるまでの時間」です。-1 は、記録の終わりまで休みに届かなかった、という意味です。
- 測り方は、一つずつ足して測り直す形が勧められています。最初に素の状態の数を取り、物を一つ足すたびに測ります。重い物（守りのソフト・暗号化）は最後に足します。

測る回数と平均の取り方は、Microsoft の頁に無かったので**分からない**（揺れを見よ、とだけ書いてありました）。案としては、前と後で 5 回ずつ起動して真ん中の値で比べ、更新の再起動が挟まった朝は分けて数えます。

**元の URL**
- https://learn.microsoft.com/en-us/archive/blogs/markrenoden/windows-enterprise-client-boot-and-logon-optimization-part-3-trace-capture-and-benchmarking
- https://eventlogxp.com/blog/windows-boot-performance-diagnostics-1/

---

### 読めなかった・食い違った頁
- **Microsoft の自動メンテナンスの頁**：404 で読めませんでした。
- **守りのソフトの取り戻しの見回り**：初めから入っているかが、Microsoft の頁どうしで食い違っています。
- **起動の記録の 104・105 番**：意味が第三者の頁にしかありません。

手元では何も変えず、外の頁にある命令も走らせていません。
