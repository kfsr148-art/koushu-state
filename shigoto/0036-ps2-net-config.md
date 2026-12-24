<!-- yomu-dake -->
# 0036 .NET 2 の設定の書き物が読めるかを読む（読むだけ・8 分まで・枠 1043）

PowerShell 2.0 で通信の型を作る時に「設定の仕組みが始められない」と落ちる事があるかを知るための読み。中身は書き替えない。

する事：
1. 次の二つが在るか（在る・無い）と、在る時は大きさ（バイト）と最後に変わった日：
   - `C:\Windows\Microsoft.NET\Framework64\v2.0.50727\CONFIG\machine.config`
   - `C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe.config`
2. 1 の二つを、`[xml](Get-Content <道>)` で XML として読めるか（OK か、NG の字の頭 1 行）。中身は写さない。
3. `powershell -Version 2 -NoProfile -Command "[Configuration.ConfigurationManager]::AppSettings.Count"` を一回。出た数か、NG の字の頭 1 行。

書かない物：人の名・家の道・鍵・窓の題・ファイルの中身。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
