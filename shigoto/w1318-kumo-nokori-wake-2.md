# 紙 w1318-wake-2：雲で直す前と後を測る workflow を一本作る（枠 1318 の分け 2・元 w1318-kumo-nokori.md のする事 4）

## する事
1. koushu-handan/.github/workflows/w1318-*.yml を一本作る：雲の上で写しの倉（bare）と写しの列を作り、押しを偽の送り手へ差し替えた上で、ireru/mae/push-mine.ps1 と ireru/ato/push-mine.ps1 を同じ数え方で測る
   - 3回り／30分・1時間・2時間の早回し／12人同時を二回（見張りが state.json・ntfy-latest.txt を書き換え続ける中で、押す・重なる・送り直す・済みにする）
   - 数える物：断られた押し・残った stash・消えた変更・二重に押した物・済みの印まで付いたか・手元で済んでから済みの印までの分
   - 結果は走りの記録（artifact か step summary）に出す。本物の倉・列・ntfy には押さない
2. 試しの台（tameshi/ の下・前の手の tameshi1314.js・nise1314.js を元にしてよい）を雲で使える形に揃える
3. 窓が main へ押した後に起こす命令（gh workflow run w1318-*.yml）と、結果の読み方を返しに書く

## 触る物
- koushu-handan/.github/workflows/w1318-*.yml（新しく一本）
- koushu-handan/w1314-okurinaosu/tameshi/ の下
- ireru/mae・ireru/ato は読むだけ（分け 1 が置く）

## 要る本人の言葉
- 1-2 14:41「やって」（1314 の測る試しを雲で回してよい）
- 決め「測らないとダメだ」「余計なもん足すなよ」

## 前後の順
- 分け 1 が mae/ato を置き、窓が main へ押してから雲を起こす（workflow は main に入ってから走る）

## 守る事
- git の書き込みをしない・ファイルを消さない・許しを足さない・断られた物をやり直さない。作り値は偽の送り手へ（作法14）。一手30秒まで・3分を超える物は雲へ
