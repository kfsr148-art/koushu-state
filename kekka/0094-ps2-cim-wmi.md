# kekka 0094-ps2-cim-wmi.md

2026-12-26 00:12 / machine: second

済み

# 0094 PowerShell 2.0 で機械の様子を読む書き方（調べた結果）

Microsoft の公式の頁（learn.microsoft.com）を読んで確かめました。頁にある命令は走らせていません。手元の機械でも何も走らせていません。

## 1. `Get-CimInstance` が入った版と、2.0 で代わりに使う `Get-WmiObject`

**答え**
- `Get-CimInstance` などの CIM の命令は PowerShell 3.0 から入りました。頁の文：「The Common Information Model (CIM) cmdlets were introduced in PowerShell 3.0」。
- `Get-WmiObject` の頁には「Starting in PowerShell 3.0, this cmdlet has been superseded by `Get-CimInstance`」とあります。3.0 より前（2.0）は `Get-WmiObject` を使うことになります。
- `Get-WmiObject` は 6 以降の PowerShell では使えません（"deprecated and aren't available in PowerShell 6+"）。Windows PowerShell（5.1 まで）でだけ使えます。
- 書き方は次の通りです。
  - `Get-WmiObject [-Class] <クラス名> [[-Property] <名前…>] [-Filter <条件>] [-ComputerName <…>] [-Namespace <…>]`
  - もう一つの書き方は `Get-WmiObject -Query "select * from <クラス> where <条件>"` です。
  - `-Filter` には WQL の Where の中身だけを書き、`Where` の字は入れません。頁の例：`Get-WmiObject Win32_Service -Filter "name='WinRM'"`、`Get-WmiObject Win32_LogicalDisk -Filter "DeviceID = 'C:' "`。

**元の URL**
- https://learn.microsoft.com/en-us/powershell/scripting/learn/ps101/07-working-with-wmi
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-wmiobject?view=powershell-5.1

**注**
- `Get-CimInstance` の頁（https://learn.microsoft.com/en-us/powershell/module/cimcmdlets/get-ciminstance?view=powershell-5.1 ）そのものには、どの版から入ったかは書いてありません。
- `Get-WmiObject` が 2.0 に入っていること自体を言い切った文は見つかりませんでした。「3.0 で置き換えられた」という文から、2.0 にはあると読んでいます。

## 2. `Win32_OperatingSystem` の LastBootUpTime の字の形と、日付に直す手

**答え**
- LastBootUpTime の型は `datetime` で、説明は「Date and time the operating system was last restarted.」です。
- WMI ではこの値が CIM_DATETIME の文字で返ります。形は `yyyymmddHHMMSS.mmmmmmsUUU` です。
  - `yyyy` は年、`mm` は月、`dd` は日です。
  - `HH` は時（24 時間）、`MM` は分、`SS` は秒です。
  - `mmmmmm` はマイクロ秒の 6 桁で、いつも書かれています。
  - `s` は `+` か `-` で、UTC からのずれの向きです。
  - `UUU` は UTC からのずれを**分**で表した 3 桁です（例：`20020408141835.999999-420`）。
  - 使わない所は `*` になることがあります。
- 日付に直す手は二つあります。
  - .NET の `[System.Management.ManagementDateTimeConverter]::ToDateTime($os.LastBootUpTime)`。中身は `public static DateTime ToDateTime(string dmtfDate)`（名前空間は System.Management）です。頁の文：「Converts a given DMTF datetime to DateTime. The returned DateTime will be in the current time zone of the system.」。UTC からのずれは計算に入れて、その機械の時間帯の刻に直します。`*` の所は DateTime の一番小さい値になります。
  - スクリプトでは COM の `SWbemDateTime` も使えます。CIM_DATETIME の頁にも「In scripting, use the SWbemDateTime object to convert these to regular dates and times.」とあります。
- 書き方の例は次の通りです。
  ```
  $os = Get-WmiObject Win32_OperatingSystem
  [System.Management.ManagementDateTimeConverter]::ToDateTime($os.LastBootUpTime)
  # または $os.ConvertToDateTime($os.LastBootUpTime)
  ```

**元の URL**
- https://learn.microsoft.com/en-us/windows/win32/cimwin32prov/win32-operatingsystem
- https://learn.microsoft.com/en-us/windows/win32/wmisdk/cim-datetime
- https://learn.microsoft.com/en-us/dotnet/api/system.management.managementdatetimeconverter.todatetime
- https://learn.microsoft.com/en-us/windows/win32/wmisdk/swbemdatetime

**未確かめ**
- `$obj.ConvertToDateTime(...)` は PowerShell が WMI の物に付け足す手です。ただ、これを説明した learn.microsoft.com の頁はまだ読んでいません。2.0 で使えるかどうかも公式の頁では確かめていません。確かな手としては `ManagementDateTimeConverter::ToDateTime` を使ってください。

## 3. `Win32_Process` で、ある名のプロセスが走っているかと、走り出した刻（CreationDate）を取る

**答え**
- 使う性質は次の通りです。
  - `Name`（string）：実行ファイルの名前で、タスクマネージャーの「イメージ名」と同じです（例：`notepad.exe`）。
  - `ProcessId`（uint32）：プロセスの番号です。終わった後に別のプロセスで使い回されるので、これだけでは見分けに使えません。
  - `CreationDate`（datetime）：「Date the process begins executing.」。字の形は 2 と同じ CIM_DATETIME です。
  - `ExecutablePath`、`CommandLine` も取れます。ただし `ExecutablePath` を読むには SeDebugPrivilege という権限が要ると頁の注に書いてあります。
- 書き方の例は次の通りです。この組み合わせは公式の頁にある `-Filter "name='…'"` の書き方を当てはめたものです。
  ```
  $p = Get-WmiObject Win32_Process -Filter "Name='notepad.exe'"
  if ($p) { $p | ForEach-Object { $_.ProcessId; [System.Management.ManagementDateTimeConverter]::ToDateTime($_.CreationDate) } }
  ```
  何も返らなければ、そのプロセスは走っていません。同じ名前のプロセスが何本もあれば、何件も返ります。

**元の URL**
- https://learn.microsoft.com/en-us/windows/win32/cimwin32prov/win32-process
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-wmiobject?view=powershell-5.1

**注**
- `Win32_Process` を `-Filter` で絞る例そのものは、公式の頁にはありませんでした。上の例は組み合わせです。

## 4. `Win32_LogicalDisk` で空きの大きさを取る

**答え**
- 使う性質は次の通りです。
  - `FreeSpace`（uint64、バイト）：「Space, in bytes, available on the logical disk.」
  - `Size`（uint64、バイト）：ディスクの大きさです。
  - `DeviceID`（string、キー）：`C:` のようなドライブの名前です。
  - `DriveType`（uint32）：0 は Unknown、1 は No Root Directory、2 は Removable Disk、**3 は Local Disk**、4 は Network Drive、5 は Compact Disc、6 は RAM Disk です。
- 公式の頁の例は次の二つです。
  - 3.0 以降の書き方：`Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType=3"`
  - `Get-WmiObject` の頁の例：`Get-WmiObject Win32_LogicalDisk -Filter "DeviceID = 'C:' "`
- 2.0 では次のように書きます。
  ```
  Get-WmiObject Win32_LogicalDisk -Filter "DriveType=3" | Select-Object DeviceID, FreeSpace, Size
  ```
  GB にしたいときは `$_.FreeSpace / 1GB` のように割ります。
- `Win32_LogicalDisk` が数えるのはその機械のディスクだけです。割り当てたネットワークのドライブは `Win32_MappedLogicalDisk` で取ります。

**元の URL**
- https://learn.microsoft.com/en-us/windows/win32/cimwin32prov/win32-logicaldisk
- https://learn.microsoft.com/en-us/powershell/scripting/samples/collecting-information-about-computers
- https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.management/get-wmiobject?view=powershell-5.1

## まとめ
- **確かめた事：** CIM の命令が 3.0 から入った事、`Get-WmiObject` の書き方、CIM_DATETIME の字の形と `ManagementDateTimeConverter::ToDateTime`、各クラスの性質の型と意味、`DriveType=3` の意味。
- **未確かめ：** `.ConvertToDateTime()` が 2.0 で使えるかどうか。
- **公式の頁に例がなく、組み合わせて書いた物：** 3 と 4 の 2.0 用の書き方。

この紙は読むだけの紙なので、余分なファイルは置いていません。
