<!-- yomu-dake -->
# 0030 紙その 5 が頼る物を二代目の本物で読む（読むだけ・10 分まで・枠 1042）

紙その 5 は作り値の試しだけで通っていて、二代目の本物ではまだ確かめていない。次の三つを読むだけで確かめる。何も閉じない・変えない・消さない・ログインしない。

する事：
1. Edge：`Get-Process msedge` の本数と、それぞれの SessionId の値の種類（例「1 が 12 本」）。この窓の powershell の SessionId（`(Get-Process -Id $PID).SessionId`）。同じかどうか。
2. CIM：`Get-CimInstance Win32_Process -Filter "Name='claude.exe' OR Name='node.exe'"` が何秒で返るか（`Measure-Command` で）。返った本数と、各行に ParentProcessId と CreationDate が入っているか（値は書かず「入っている・空」だけ）。`Get-CimInstance Win32_OperatingSystem` も同じく秒だけ。
3. gh：`gh --version` の一行目。`gh auth status` は打たない。`gh api rate_limit --jq .rate.remaining` が数を返すか（数だけ）。

書かない物：人の名・家の道・鍵・トークン・窓の題。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
