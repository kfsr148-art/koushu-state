# 0019g 落ちた刻と、仕事を取らなかった訳（読むだけ・5 分まで）

0019f は 20 分で切れたので、短く割った一枚目。打つ命令は下の 1 つだけ。ほかは調べない。出た物をそのまま短い表にして、すぐ答えを書く。

```powershell
$s=[datetime]'2026-12-24 13:25'; Get-WinEvent -FilterHashtable @{LogName='System';StartTime=$s;Id=41,42,107,506,507,1074,6005,6006,6008} -MaxEvents 40 -ErrorAction SilentlyContinue | Sort-Object TimeCreated | ForEach-Object { '{0:HH:mm:ss} {1} {2}' -f $_.TimeCreated,$_.Id,$_.ProviderName }; '--- log'; Get-Content "$env:USERPROFILE\.claude\nidaime-shigoto.log" -Tail 45; '--- loop'; Get-Content "$env:USERPROFILE\.claude\claude-loop-start.log" -Tail 8; '--- revive'; Get-Content "$env:USERPROFILE\.claude\revive.log" -Tail 15; '--- mem'; [int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1024)
```

答え：頭に 3 行で「落ちた刻・起きた刻・急に電気が切れたか」「13:29〜16:13 に仕事を取らなかった訳（low-mem・list-failed・錠・行が無い）」「今の空きメモリ」。その下に出た行。命令が 3 分で返らなければ「返らない」と書いて終わる。道は `~` で書き、使う人の名と鍵は書かない。何も変えない。
