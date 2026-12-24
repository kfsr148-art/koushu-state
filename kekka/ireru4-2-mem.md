# ireru4 段 2：メモリを食っている物の上から 12（読むだけ）

刻：2026-12-25 00:20:33
空きメモリ：635 MB（ComputerInfo の AvailablePhysicalMemory）

名ごとにまとめた本数と WorkingSet の合計（名は Fuse を通した）。何も止めていない。

```
Name               N   MB
----               -   --
svchost           81 1035
MsMpEng            1  387
copilotapp         9  336
claude             2  235
powershell         2  180
RuntimeBroker      6  152
explorer           1  100
dwm                1   87
SearchApp          1   84
remoting_network   1   74
OneDrive           1   69
ModuleCoreService  3   68
```

この表を取った命令の powershell も、表の powershell 2 本の中に入っている。
