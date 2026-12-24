# 0019h ネットの切れた刻と、画面が消えた刻（読むだけ・5 分まで）

0019f を短く割った二枚目。打つ命令は下の 1 つだけ。ほかは調べない。出た物をそのまま短い表にして、すぐ答えを書く。

```powershell
$s=[datetime]'2026-12-24 13:25'; Get-WinEvent -FilterHashtable @{LogName='Microsoft-Windows-WLAN-AutoConfig/Operational';StartTime=$s;Id=8000,8001,8002,8003} -MaxEvents 40 -ErrorAction SilentlyContinue | Sort-Object TimeCreated | ForEach-Object { $r=([regex]::Match($_.Message,'(理由|Reason)[^\r\n]*')).Value; '{0:HH:mm:ss} {1} {2}' -f $_.TimeCreated,$_.Id,$r }; '--- now'; netsh wlan show interfaces | Select-String '状態|State|シグナル|Signal|速度|rate|無線の種類|Radio|チャネル|Channel'; '--- power'; powercfg /q SCHEME_CURRENT 19cbb8fa-5279-450e-9fac-8a3d5fedd0c1; '--- mem'; [int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1024)
```

答え：頭に 3 行で「切れた回数と刻」「切れた訳の字」「今の電波の強さと、Wi-Fi の部品の省電力の値（電源につないだ時）」。その下に出た行。命令が 3 分で返らなければ「返らない」と書いて終わる。網の名・番地・使う人の名・鍵は書かない。何も変えない。
