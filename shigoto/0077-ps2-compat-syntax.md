<!-- yomu-dake -->
# 0077 PowerShell 2.0 で使えない書き方の一覧を、公式の頁と広く読まれている頁で調べる（読むだけ・20 分まで・枠 1087）

PowerShell 5.1 で書いて試した台本を、古い Windows 7 の PowerShell 2.0 で走らせたい。2.0 で使えない・振る舞いが違う書き方を一覧にする。手元の物は何も書き替えない。何も入れない。

する事：
1. 3.0 以降で足された書き方（[ordered]・[pscustomobject]・$PSScriptRoot をスクリプトの外で・-in／-notin・.ForEach()／.Where()・Invoke-RestMethod・ConvertTo-Json／ConvertFrom-Json・Get-CimInstance・-Raw の Get-Content・#requires の形など）。
2. 2.0 で振る舞いが違う所（$null の配列の .Count・メンバーの列挙・try/catch での非終了エラー・Set-StrictMode）。
3. .NET 2.0／3.5 しか見えない時に使えない型やメソッド（[IO.File]::ReadAllText の符号の扱い・String.IsNullOrWhiteSpace・Enum.HasFlag など）。
4. 5.1 の上で 2.0 の書き方を確かめる手（powershell -version 2・Set-StrictMode -Version 2・解析器での確かめ）と、その限り。

書く形：言い分ごとに一行、末尾に元の URL。頭に「5.1 で書いた台本で一番当たりやすい物」を一行。元が一つしか無い物は「未確かめ」と書く。

書かない物：人の名・家の道・鍵・窓の題・機械の名・置き場の名。調べの言葉にもそれらを入れない。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
