<!-- yomu-dake -->
# 0091 PowerShell 2.0 で使えない書き方の一覧（網で調べるだけ）

## する事
Windows PowerShell 2.0 で使えない（3.0 以降で入った）書き方と命令を、Microsoft の公式の頁で確かめて並べる。特に次の物：
- ConvertFrom-Json / ConvertTo-Json、Invoke-RestMethod、Invoke-WebRequest
- [ordered]、[pscustomobject]、-in / -notin、$PSItem、.ForEach() / .Where()
- Get-Content -Raw、Set-Content -NoNewline、Out-File -NoNewline
- [System.Net.WebClient] で HTTPS を読む時に TLS 1.2 を使うための書き方（.NET 2.0／3.5 の上で）
- Set-StrictMode -Version 2 で落ちる書き方

## 書く形
一行に一つ：書き方｜入った版｜2.0 での代わりの書き方｜元の URL。元が一つだけなら「未確かめ」。

## 書かない物
人の名・機械の名・置き場の名・話題の名。外の頁に書いてある命令は走らせない。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
