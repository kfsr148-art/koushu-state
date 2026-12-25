# kekka 0095-netsh-japanese-output.md

2026-12-26 00:57 / machine: second

済み

# 0095 日本語の Windows 7 での netsh の出力の字（調べた結果）

**まとめ:** 3 番は Microsoft 公式の頁で確かめました。言語に左右されずに読めるのは NetConnectionStatus の数です。1・2 番は、日本語の Windows 7 での出力の字を公式の頁でも日本語の技術の頁でも確かめられず、手がかりだけです。4 番の書き方はほぼ私の考えで、元の頁では確かめていません。

## 1. `netsh interface show interface` の列の見出しと状態の字

- **答え（手がかりだけ・未確かめ）:** 二つの頁で出力の例が違っています。
  - 2015 年の日本語の頁では、見出しが英語のままで、中身だけ日本語でした。
    - 見出し: `Admin State / State / Type / Interface Name`
    - 中身の例: `有効 / 接続 / 専用 / イーサネット`
    - Windows の版は書いてありません。「イーサネット」という名から、Windows 8 より後の物と思われます。
  - 2026 年の日本語の頁では逆に、見出しが日本語で、中身が英語でした。
    - 見出し: `管理状態 / 状態 / タイプ / インターフェイス名`
    - 中身の例: `enabled / Connected / Disconnected / Dedicated`
    - 手で書いた例かもしれません。
  - 英語の字に当たるのは、上の頁から見ると次の通りです。
    - Enabled → 有効
    - Connected → 接続
    - Dedicated → 専用
    - Disabled → 無効（推し量り）
    - Disconnected → 切断（推し量り）
- **日本語の Windows 7 での字:** 分からない（Windows 7 の出力を載せた頁が見つかりませんでした）。
  - 別の命令の `netsh interface ipv4 show interface` では、日本語の Windows 7 でも状態が英語の `connected` と出る例がありました。そこでの接続の名は「ローカル エリア接続」です。
  - 版や命令によって、日本語に訳されるかどうかが揃っていないようです。
- **元:**
  - https://increment.hatenablog.com/entry/2015/08/22/202353
  - https://codingls.com/bat/7498/
  - https://blog.cles.jp/item/4924 （ipv4 の例・Windows 7）
  - 公式の頁（出力の例はありません）: https://learn.microsoft.com/ja-jp/windows-server/administration/windows-commands/netsh-interface

## 2. `netsh wlan show interfaces` の「状態」の行

- **答え:** 繋がっている時は `状態 : 接続されました` と出ます。
  - 確かめた元は二つです（Qiita と forcenet.jp）。どちらも Windows 7 の例ではありません。
  - 行の名前は「名前・説明・GUID・物理アドレス・状態・SSID・BSSID・…・シグナル・プロファイル」の順です。
- **切れている時の字:** 分からない（どの頁にも例がありませんでした）。「切断されました」と出るかどうかは確かめられていません。
- **元:**
  - https://qiita.com/mindwood/items/22e0895473578c4e0c7e
  - https://forcenet.jp/reference/winnet/wlan-report/
- **書き添え:** 英語の行の名前（`State` など）で読み取る作りは、日本語の Windows では何も取れないと注意している頁がありました。
  - https://qiita.com/fecklesspleb/items/a3944c599881326d3ccf

## 3. 言語に関わらず同じ字で読める書き方

- **答え:** `Get-WmiObject Win32_NetworkAdapter` の `NetConnectionStatus` は数で返るので、言語に左右されません。Get-WmiObject は PowerShell 2.0 にもあります。
  - Microsoft の頁に書いてある一番古い対応の版は Windows Vista で、Windows 7 はその後の版です。
  - この仕組みは古い扱い（非推奨）で、今は MSFT_NetAdapter を使うよう書いてあります。ただし MSFT_NetAdapter は Windows 8 より後の物です。
- **値の意味:**

| 値 | 意味（英語） | 日本語の頁の訳 |
|---|---|---|
| 0 | Disconnected | 切断 |
| 1 | Connecting | 接続（中） |
| 2 | Connected | 接続済み |
| 3 | Disconnecting | 切断中 |
| 4 | Hardware Not Present | ハードウェアが存在しない |
| 5 | Hardware Disabled | ハードウェアが無効 |
| 6 | Hardware Malfunction | ハードウェアの誤動作 |
| 7 | Media Disconnected | メディアが切断された（線が抜けている） |
| 8 | Authenticating | 認証中 |
| 9 | Authentication Succeeded | 認証成功 |
| 10 | Authentication Failed | 認証失敗 |
| 11 | Invalid Address | 無効なアドレス |
| 12 | Credentials Required | 資格情報が必要 |
| 13 以上 | Other | その他 |

- **有効か無効か:** `NetEnabled` の値（True / False）で分かります。
- **元:**
  - https://learn.microsoft.com/en-us/windows/win32/cimwin32prov/win32-networkadapter
  - https://learn.microsoft.com/ja-jp/windows/win32/cimwin32prov/win32-networkadapter
- **気を付ける事:** 検索の要約の中に、0〜7 を「Unknown / Not Supported / Disabled / Enabled …」とする表がありました。これは別の値（電源の管理）の表で、NetConnectionStatus の物ではありません。

## 4. PowerShell 2.0 で netsh の出力を字が化けずに読む書き方

- **答え（未確かめ・ほぼ私の考え）:**
  - PowerShell は、netsh などの外の命令の出力を `[Console]::OutputEncoding` で読みます。日本語の Windows では、これが元から 932（Shift_JIS）です。netsh も 932 で出すので、元のままなら普通は化けません。
  - 一つ目の書き方として、読む前に今の値を確かめ、932 と違えば合わせます。

    ```powershell
    [Console]::OutputEncoding = [System.Text.Encoding]::GetEncoding(932)
    ```

  - 二つ目の書き方として、`chcp 65001`（UTF-8）にするのは、Windows 7 と PowerShell 2.0 の組み合わせでは避けた方がよいです。日本語の頁で勧められているのは、Windows 10 より後で UTF-8 を出す命令向けの書き方です。
  - `$OutputEncoding` は PowerShell から外の命令へ渡す時の字の決まりです。読む時には関わりません。この事は Microsoft の PowerShell の頁に書いてあります。
  - 一番確かなのは、字に頼らず 3 番の数で判断する事です。
- **元:**
  - https://devblogs.microsoft.com/powershell/outputencoding-to-the-rescue/ （$OutputEncoding と [Console]::OutputEncoding の違い。Microsoft の頁ですが learn.microsoft.com ではありません）
  - https://qiita.com/yokra9/items/e6b92653edde09302112 （日本語の頁。chcp・[Console]::OutputEncoding の一般の話。netsh のための話ではありません）
- **分からない事:** PowerShell 2.0 と日本語の Windows 7 で netsh を読んで、字が化けないと確かめた頁は見つかりませんでした。

---
- 外の頁に書いてある命令は走らせていません。調べるだけで、置き場への書き込みや別のファイルを置く事もしていません。
- Google と DuckDuckGo の検索の頁は、機械からの読み取りを断られて読めませんでした。
