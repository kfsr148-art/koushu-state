# kekka 0912-old-windows-home-safety.md

2026-12-26 15:52 / machine: second

済み

今日一番効く守り：Windows 7 の機械を、親機の「ゲスト用の網（機械どうしを切り離す設定つき）」に移し、ほかの機械と同じ網に置かない。

> 断り：今回は検索の結果（見出しと要約）で確かめました。Microsoft などの頁を一枚ずつ全部開いて読んだわけではありません。期限は後から変わる事が多いので、使う前に元の頁をもう一度見てください。手元では何も変えていません。この紙のほかに足した頁もありません。

---

## 1. Windows 10 の家の人向けの守りの更新

**答え**
- **普通の更新の終わり**：2025 年 10 月 14 日。
- **延ばす仕組み（家の人向けの延長の更新、ESU）**
  - 期限は、初めの話では 2026 年 10 月 13 日でした。2026 年 6 月 25 日ごろ、Microsoft はこれを **2027 年 10 月 12 日** まで一年延ばしました。今日（2026-12-26）、家の人向けの更新はまだ出ています。
  - 前に登録した人は、何もしなくても延びた分を受けられると報じられています。
  - 一つの報道の見出しは「2027 年 10 月 14 日」としていますが、ほかの元とは日が合いません。
- **受けられる条件**：Windows 10 の 22H2 で、Home や Pro などの版であること。Microsoft の勘定（アカウント）で登録します。会社の網に入っている機械や、会社が管理している機械は対象外です。
- **日本での扱い**：日本は欧州（EEA）の特別な扱いの外なので、普通の決まりの通りです。
  - 無料で受ける道は二つ：Windows の控え（バックアップ）で設定を同期する、または Microsoft の点数（Rewards）1,000 点と替える。
  - お金で買う場合は 3,500 円（税込み）。一つの勘定で 10 台まで使えます。
  - 2027 年まで延びた事が日本語の公式の頁にも出ているかは、今回は見られていません。
- **見る道具の更新**：Edge と WebView2 は、ESU に登録していなくても、22H2 なら少なくとも 2028 年 10 月まで更新が続くと Microsoft は書いています（4 も見てください）。

**元**
- https://www.microsoft.com/en-GB/windows/extended-security-updates （公式・2027 年 10 月 12 日）
- https://www.microsoft.com/ja-jp/windows/extended-security-updates （公式・日本語）
- https://www.microsoft.com/en-us/windows/extended-security-updates
- https://www.helpnetsecurity.com/2026/06/26/microsoft-windows-10-free-security-updates-esu-program/
- https://tomshardware.com/software/windows/microsoft-extends-free-windows-10-security-updates-for-a-second-year
- https://atmarkit.itmedia.co.jp/ait/articles/2607/02/news010.html （日本語・延長）
- https://atmarkit.itmedia.co.jp/ait/articles/2510/24/news019.html （日本語・3,500 円）

---

## 2. Windows 7 を「外へつなぎに行くだけの見張り役」で使う時の危ない所（大きい順）

前提として、Windows 7 の守りの更新は 2020 年 1 月 14 日に終わりました。お金を払う延長（会社向け）も 2023 年 1 月に終わっています。今は OS に穴が見つかっても、もう直りません。

1. **外から取ってくる中身で乗っ取られる**
   - 外から入れる口を開けていなくても、こちらから取りに行った頁や返事が、そのまま入り口になります。
   - Windows 7 で Chrome と Edge は 109 が最後で、その守りの更新も 2023 年 10 月に終わりました。
   - まだ直る見る道具は、Firefox ESR 115 だけです（4 も見てください）。
   - 見る道具を使わない作りでも、中の通信の部品や組み込みの道具（PowerShell や .NET など）の穴は直りません。
2. **同じ網のほかの機械から入られる**
   - 同じ家の網の機械が一台でも汚れると、そこから入られます。
   - 道は、ファイル共有（SMB。特に古い SMBv1）、名前の問い合わせ（LLMNR や NetBIOS）に答えて合い言葉の写しが漏れる事、などです。
   - 「外に口を開けていない」というのは、家の中の網には当てはまりません。
3. **一度中に入られると、管理者の力まで取られる**
   - 機械の芯（カーネル）や、権限を上げられてしまう穴は直りません。
   - 小さな入り口が一つできるだけで、その機械をまるごと取られます。
4. **暗号の通信と、信用する証明書の古さ**
   - 古い Windows 7 の部品は TLS 1.3 などの新しい形を持っていません。
   - そのため、つながらなくなったり、弱い形に落ちたりする事があります。
   - 証明書の入れ替えが止まると、偽の相手を見抜けなくなる事もあります。
   - 程度は使う道具によって違います（分からない：どの通信の部品を使うかで変わるため）。
5. **機械に置いた鍵・合い言葉・残しの記録を盗られる**
   - 1〜3 のどれかで入られた時、被害が一番大きくなる所です（5 も見てください）。
6. **入った物を見つける力が弱い**
   - ウイルス対策の定義や、ほかの会社の対策の道具が Windows 7 で今どこまで続いているかは、**分からない**です（今回確かめていないため）。

**元**
- https://support.microsoft.com/en-us/windows/windows-7-support-ended-on-january-14-2020-b75d4580-2cc7-895a-2c9c-1466d9a53962 （公式）
- https://learn.microsoft.com/en-us/troubleshoot/windows-client/windows-7-eos-faq/windows-7-end-support-faq-general （公式）
- https://support.google.com/chrome/a/answer/7100626 （Chrome 109 が最後）
- 危ない所の順番は、上の事実から私が考えて並べた物です。順番そのものを書いた元はないので、**未確かめ**です。

---

## 3. 古い機械がある時に、ほかの機械への広がりを減らす手

**家の親機の設定だけでできる物**
- 古い機械を、**ゲスト用の網（別の SSID）** か、機器用に分けた網に移す。ゲスト用の網の中で、機械どうしを切り離す設定（「ネットワーク分離」「AP 分離」などの名前）も入れる。
  - NSA の家の網の手引きは、少なくとも「家の網・ゲスト用の網・機器用の網」の三つに分ける事を勧めています。
- 親機の管理画面から、外から入れる口を開ける設定（ポートの転送、DMZ）を全部消す。
- 自動で口を開ける仕組み（UPnP）を止める。
- 親機そのものの中の物（ファームウェア）を新しくし、管理用の合い言葉を初めの物から替える。
- 無線の暗号は WPA3 か WPA2 にする。
- 有線しかない機械なら、親機に「ゲスト用の有線の口」や網を分ける仕組み（VLAN）があるかを見る。ない親機もあるので、その時は**分からない**（機種によるため）。

**機械の側でする物**
- 網の種類を「パブリック」にし、Windows の壁（ファイアウォール）で外から入ってくる通信を全部止める。
- ファイル共有とプリンター共有を止める。SMBv1 も止める。
- 名前の問い合わせ（LLMNR、NetBIOS over TCP/IP）を止める。
- 普段は普通の勘定で動かし、管理者の勘定を使わない。
- 使わない道具は消す。見る道具は Firefox ESR 115 にする。
- 新しい側の機械でも、Windows の壁と更新を入れておく。古い機械から入られるのを防ぐためです。

**元**
- https://media.defense.gov/2023/Feb/22/2003165170/-1/-1/0/CSI_BEST_PRACTICS_FOR_SECURING_YOUR_HOME_NETWORK.PDF （NSA・家の網の手引き）
- https://www.michigan.gov/documents/msp/Home_Network_Security__IoT_Devices_Snapshot_694834_7.pdf （ゲスト用の網で分ける事）
- 機械の側の細かい手は、今回一次の頁で確かめていないので、**未確かめ**です。

---

## 4. 見る道具の守りの更新の期限

| 見る道具 | Windows 7 | Windows 10 |
|---|---|---|
| Chrome | 109 が最後。守りの更新は 2023 年 10 月 10 日に終了 | 22H2 では今も更新あり。ただし 1809 より古い版は Chrome 160 が最後。Windows 10 全体の終わりの日は家の人向けには出ていない。会社向けの ESU の機械には 2028 年 10 月まで続けると Google の掲示板にある（家の人に当てはまるかは**分からない**） |
| Edge | 109 が最後。2023 年 10 月 10 日に終了 | 22H2 で少なくとも 2028 年 10 月まで（ESU がなくても） |
| Firefox | ESR 115 で、2027 年 3 月まで（前は 2026 年 8 月だったのを延ばした。この後また見直すと書いてある）。**元は一つ（Mozilla）なので未確かめ** | 通常版がそのまま使える。終わりの日の話は見つからず、**分からない** |

**元**
- https://support.google.com/chrome/a/answer/7100626 （Chrome が動く条件）
- https://www.ghacks.net/2026/12/08/chrome-160-will-be-the-last-version-for-windows-10-builds-older-than-1809/
- https://support.google.com/chrome/a/thread/332420301/support-for-chrome-and-windows-10-update （Google の掲示板）
- https://learn.microsoft.com/en-us/deployedge/microsoft-edge-support-lifecycle （公式・Edge）
- https://www.windowscentral.com/microsoft/windows-10/microsoft-edge-support-windows-10-until-2028-for-free
- https://www.windowscentral.com/software-apps/microsoft-announces-end-of-support-for-edge-on-windows-7-and-windows-81 （Edge 109）
- https://support.mozilla.org/en-US/kb/firefox-users-windows-7-8-and-81-moving-extended-support （Mozilla・一つだけ）

---

## 5. 鍵や合い言葉をその機械に置かないための分け方

**答え**（よく使われる分け方。今回は一次の頁で確かめていないので、全部**未確かめ**です）
- **大事な鍵は新しい機械か、別の守りの所に置く**
  - 合い言葉の管理の道具、パスキー、物の鍵（ハードウェアの鍵）は、更新の続く機械や電話に置く。
  - 古い機械で開いたり打ったりしない。
- **見張りに渡す鍵は、狭く・短く・別にする**
  - 見張り役専用の、力が小さい鍵（読むだけ・一つの所だけ）を作る。
  - 期限をつけ、いつでも取り消せる物にする。
  - 本人の勘定の合い言葉や、全部できる鍵は渡さない。
- **鍵を出す側を外に置く**
  - 古い機械は、外の仕組みから短い間だけ使える券を受け取るだけにする。
  - そうすると、盗られても被害は券一枚の期限の間で止まります。
- **見張り役用の勘定を分ける**
  - 本人がふだん使う勘定、メール、お金の勘定には、その機械から入らない。
  - 入る所には二段の確かめ（多要素認証）を入れておく。
- **控えと記録に鍵を残さない**
  - 設定の書き物、残しの記録、コマンドの履歴に鍵が書き残されていないかを見る。
  - 盗られたかもと思ったら、すぐ取り消して作り直せる手順を決めておく。

**元**
- 分からない（今回、一次の頁を開いて確かめていないため）。
