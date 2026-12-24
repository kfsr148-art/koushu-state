# kekka 0030-honmono-yomu.md

2026-12-25 02:03 / machine: second

済み

# 0030 紙その 5 が頼る物を二代目の本物で読んだ結果（読むだけ）

二代目の本物で三つとも読みました。何も閉じず、変えず、消さず、ログインもしていません。

## 1. Edge
- **`Get-Process msedge` は 0 本でした。** Edge が今動いていないので、SessionId の種類はありません。
- この窓の powershell の SessionId は **1** です。
- 比べる Edge がないので、同じかどうかは**判定できません**。紙その 5 が「Edge の SessionId がこの窓と同じ」ことに頼っているなら、そこは本物ではまだ確かめられていません。Edge が開いている時にもう一度読む必要があります。

## 2. CIM
- `Get-CimInstance Win32_Process -Filter "Name='claude.exe' OR Name='node.exe'"` は **約 0.64 秒**で返りました。
- 返ったのは **3 本**で、3 本とも claude.exe でした。node.exe は 0 本です。
- 3 本とも ParentProcessId は**入っている**、CreationDate も**入っている**でした。空の行はありません。
- `Get-CimInstance Win32_OperatingSystem` は **約 0.10 秒**でした。

## 3. gh
- `gh --version` の一行目は `gh version 2.108.0 (2026-12-16)` です。
- `gh auth status` は打っていません。
- `gh api rate_limit --jq .rate.remaining` は**数を返しました**（4880）。

## まとめ
- 本物で確かめられたのは、CIM の速さと中身、gh の版と rate_limit の三つです。紙その 5 の作り値の試しと食い違う所はありません。
- Edge だけは 0 本だったので確かめられていません。Edge が開いている時に、1 だけもう一度読む必要があります。

書かない物（人の名・家の道・鍵・トークン・窓の題）はどれも書いていません。
