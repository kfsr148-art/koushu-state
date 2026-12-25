# kekka 0123-win7-wifi-reconnect.md

2026-12-26 07:23 / machine: second

済み

# 0123 Windows 7 の無線が「繋がって見えるのに先へ通らない」時（調べた結果）

Microsoft の頁のうち、全文を読んだのは 5 つです（netsh wlan の頁 2 つ、ipconfig の頁、Windows 7 の繋ぎ方の頁、時計の合わせ方の記事）。ほかの頁は検索結果の抜粋しか見ていません。頁に書いてある命令は一つも走らせていません。

---

## 1. 登録を消さずに `netsh wlan disconnect` → `netsh wlan connect name=<登録の名>` で繋ぎ直せるか。Windows 7 でも同じ書き方か

**答え：はい。Windows 7 でも同じ書き方で使えます。**
- Windows 7 向けの頁の「Applies To」は「Windows 7, Windows Server 2008 R2」です。
- 書き方は次の二つです。
  - `connect name=ProfileName [[ssid=]WirelessNetworkName] interface=InterfaceName`
  - `disconnect interface=InterfaceName`
- `name` は必ず要ります。登録してある無線の設定の名を入れます。
- `interface` が要るのは、無線の口が二つ以上ある時だけです。
- `disconnect` の説明は「指定した口を無線から切る」だけです。登録を消すのは別の命令 `delete profile` です。
- ただし「disconnect は登録を消さない」とはっきり書いた一文はありません。命令が分かれていることからそう読める、という程度です。
- 古い Vista／2008 向けの頁も読みました。そちらは Applies To に Windows 7 が無く、書き方はほぼ同じでした。

元の URL：
- https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-r2-and-2008/dd744890(v=ws.10)
- https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-R2-and-2008/cc755301(v=ws.10)
- https://learn.microsoft.com/en-us/previous-versions/windows/it-pro/windows-server-2008-r2-and-2008/gg252629(v=ws.10) （「繋ぐには netsh wlan connect を使う」とだけ書いてあります）

---

## 2. 番地が 169.254 で始まる時に何が起きているか。`ipconfig /release` と `/renew` で直るか

**答え：**
- **何が起きているか（未確かめ）：** 番地を配る役（DHCP）から返事が無いため、Windows が自分で番地を付けている状態です（APIPA と呼びます）。
  - 169.254.0.0〜169.254.255.255 はこの用途に取ってある範囲です。
  - この番地のままでは、ほかの網や外へは通りません。
  - 配る役が見つかれば、正式な番地に置き換わります。
  - ここは公式の頁ですが、検索の抜粋しか見ていないので「未確かめ」とします。
- **`/release` と `/renew`（全文を読んだ）：**
  - `/release` は配る役に返す知らせを送り、今の番地を捨てます。
  - `/renew` は番地を取り直します。番地を自動でもらう設定の口でしか使えません。
  - 「169.254 がこれで直る」とは、頁に書いてありません。
  - 配る役が返事をすれば取り直せる仕組みですが、返事が無い原因（電波や親機の側）が残っていれば、また 169.254 に戻るはずです。これは頁ではなく私の推論です。

元の URL：
- https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/ipconfig （全文を読みました。APIPA という語が一度出るだけです）
- https://support.microsoft.com/kb/220874 （抜粋のみ）
- https://technet.microsoft.com/en-us/library/cc958957.aspx （抜粋のみ）

---

## 3. 名前引きだけが通らない時に `ipconfig /flushdns` で直るか

**答え：未確かめ。**
- 頁に書いてあるのは、`/flushdns` が「名前引きの控え（DNS の控え）を空にして、初めからにする」ことと、「引けなかった」という控えも消えて調べに役立つ、ということだけです。
- ですから直るのは、古い控えや「引けなかった」控えが残っているのが原因の時に限られます。名前を引く先そのものに届かない時は、これでは直りません（ここは推論です）。
- Windows 7 で同じ動きをすると書いた頁は見ていません。

元の URL：https://learn.microsoft.com/en-us/windows-server/administration/windows-commands/ipconfig

---

## 4. 時計が大きくずれていると https の証明書の確かめで落ちるか（Windows 7 での出方）

**答え：**
- **落ちるか：はい。** Microsoft の時計の係の記事に「時計が大きく狂っていると、最初の何回かの SSL のつなぎが失敗することがある」と書いてあります。
- ただしこの記事は、自動で時計を直す仕組み（Secure Time Seeding）の説明です。この仕組みは Windows 10（2015 年 11 月版）からで、**Windows 7 は対象に入っていません**。Windows 7 では、時計が自然に直るのは見込めないということになります。
- **Windows 7 での出方：分からない（Windows 7 で画面に何と出るかを書いた Microsoft の頁が見つかりませんでした）。** 証明書の期限切れや「まだ有効でない」の出方を扱った Microsoft の頁もありましたが、AI が書いた回答だったり、サーバー向けだったりして、確かめには使えませんでした。

元の URL：https://learn.microsoft.com/en-us/archive/blogs/w32time/secure-time-seeding-improving-time-keeping-in-windows

---

## 5. 無線の口の電源の節約で、しばらくすると先へ通らなくなる事があるか。その決めの場所（読むだけ・変えない）

**答え：未確かめ（検索の抜粋しか見られませんでした）。**
- 抜粋で分かったこと：
  - Microsoft の記事は、Windows 7 と Windows Server 2008 R2 向けに書かれています。
  - 決めの場所（画面）：デバイスマネージャー →「ネットワーク アダプター」→ 無線の口を右クリック →「プロパティ」→「電源の管理」の欄 →「電力の節約のために、コンピューターでこのデバイスの電源をオフにできるようにする」。
  - 決めの場所（レジストリ）：ネットワークの部品の区分の下にある `PnPCapabilities` という値です。0 が「節約を使う」（初めの値）、24 が「Windows 7 が口の電源を切らない」です。
- 頁を開けなかったわけ：
  - learn.microsoft.com のこの記事の URL を開くと、中身が電源管理の一般の説明の頁に置き換わっていました。
  - support.microsoft.com の同じ記事は、開く許しが無く読めませんでした。
- 抜粋には、この設定は主に「眠りに入る時」の口の扱いを決めるもの、とありました。「起きている間にしばらくすると通らなくなる」とはっきり書いた所は見ていません。なので**その点は分からない（全文を読めていないため）**です。

元の URL：
- https://learn.microsoft.com/en-us/troubleshoot/windows-client/networking/power-management-on-network-adapter （開くと一般の頁に置き換わる）
- https://support.microsoft.com/en-au/kb/2740020 （読めませんでした）

---

### 参考（問いの外）
Windows 7 SP1 で、無線のつながりが一定の時間で切れる不具合を直す公式の修正があるようです（KB 3094412）。抜粋で見ただけで、未確かめです。https://support.microsoft.com/en-us/kb/3094412

### 守ったこと
読むことと調べることだけをしました。ファイルの書き込み・コミット・push・PUT・別のファイルを置くこと・設定の変更は、どれもしていません。
