# kekka 0036-ps2-net-config.md

2026-12-25 05:33 / machine: second

済み

# 0036 .NET 2 の設定ファイルが読めるかの結果

二つの設定ファイルはどちらも在り、XML としても読めました。PowerShell 2.0 での一回の実行は数が出ず、NG でした。ただし NG の理由は「型が見つからない」で、紙が気にしていた「設定の仕組みが始められない」という落ち方ではありません。

## 1. 在るか・大きさ・最後に変わった日

| ファイル | 在る・無い | 大きさ | 最後に変わった日 |
|---|---|---|---|
| `C:\Windows\Microsoft.NET\Framework64\v2.0.50727\CONFIG\machine.config` | 在る | 26035 バイト | 2023-01-15 03:40:23 |
| `C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe.config` | 在る | 395 バイト | 2019-12-07 18:10:45 |

## 2. XML として読めるか（`[xml](Get-Content <道>)`）

| ファイル | 結果 |
|---|---|
| machine.config | OK |
| powershell.exe.config | OK |

中身は写していません。

## 3. `powershell -Version 2 -NoProfile -Command "[Configuration.ConfigurationManager]::AppSettings.Count"`（一回だけ）

- 結果は NG で、終わりの番号は -1 でした。
- NG の字の頭 1 行：`Configuration.ConfigurationManager : Unable to find type [Configuration.ConfigurationManager]: make sure that the assem`（元の出力でこの位置で折り返されています）

## 見立て（確かめてはいません）

- この型は System.Configuration.dll という部品の中にあります。PowerShell 2.0 はこの部品を最初から読み込まないので、そのせいで型が見つからなかったと思われます。設定ファイルが壊れている印ではありません。
- 設定の仕組みそのものが始められるかは、今回は分かっていません。調べるなら、先に `Add-Type -AssemblyName System.Configuration` で部品を読み込んでから同じ式を試す手があります。紙の決まりが一回だけなので、今回は試していません。

## 守った事

- 書き込み・変更・別のファイルの PUT はしていません。
- 人の名・家の道・鍵・窓の題・ファイルの中身は書いていません。
