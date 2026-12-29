# 枠 1216：Windows で子のプロセスが親の優先度を継ぐかを公式の頁で確かめる（読むだけ・20 分以内）

変えるのは kekka/w1216-yuusendo-yomi.md を書く所だけ。設定・台本は変えない。

- 一代目の控え（Windows・PowerShell 5.1 の台本）は、予定表から優先度 7（BelowNormal）で起きる。台本は起きてすぐ自分の優先度を Normal に上げ、その後で git を何本も起こす。試しでは後から起こした git も Normal だった。これを公式の頁で確かめたい。

## 確かめる事（Microsoft の公式の頁：Process Creation Flags（CreateProcess の dwCreationFlags）・Scheduling Priorities・SetPriorityClass・Task Scheduler の Priority（TaskSettings の Priority の既定 7）・.NET の Process.PriorityClass）

1. 子のプロセスが親の優先度の組（priority class）を継ぐか。継ぐのは「子を起こした時の親の組」か。頁の字の短い引き。
2. 親が後から SetPriorityClass（.NET の PriorityClass）で組を上げた時、その後に起こした子は上げた組を継ぐか。前に起こした子は変わらないか。
3. 予定表の Priority 7 が何の組に当たるか（BelowNormal か）。予定表の既定が 7 である事。
4. 子が親の組を継がない場合（CREATE_NEW_PROCESS_GROUP・IDLE_PRIORITY_CLASS などの旗）が頁にあれば一行。

## 返す形（kekka/w1216-yuusendo-yomi.md）

- それぞれ：頁の題、頁の字の短い引き（一行）、台本の作り（起きてすぐ上げ、後で git を起こす）に効くかを一行。
- 鍵・トークン・人の名・リンクは書かない。
