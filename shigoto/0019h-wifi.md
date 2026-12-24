# 0019h 今の重さを見る（読むだけ・3 分まで）

0019d・0019f・0019g が三枚とも 20 分で切れた。Windows の出来事の記録（Get-WinEvent）は、この紙では読まない。打つ命令は下の 1 つだけ。ほかは調べない。出た物をそのまま写して、すぐ答えを書いて終わる。

```powershell
Get-Date -Format 'HH:mm:ss'; [int]((Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory/1024); Get-Process | Sort-Object CPU -Descending | Select-Object -First 8 Name,Id,@{n='CPUs';e={[int]$_.CPU}},@{n='MB';e={[int]($_.WorkingSet64/1MB)}} | Format-Table -AutoSize; Get-Content "$env:USERPROFILE\.claude\nidaime-shigoto.log" -Tail 30; Get-Date -Format 'HH:mm:ss'
```

答え：頭に「始まりの刻・終わりの刻・空きメモリ」。その下に出た行。命令が 1 分で返らなければ「返らない」と書いて終わる。道は `~` で書き、使う人の名と鍵は書かない。何も変えない。
