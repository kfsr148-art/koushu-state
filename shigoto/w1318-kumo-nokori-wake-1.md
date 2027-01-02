# 紙 w1318-wake-1：直す前と後の台本を秘密の字の検査に通して ireru/mae・ireru/ato に置き、--dry で回す（枠 1318 の分け 1・元 w1318-kumo-nokori.md のする事 2・3）

## する事
1. ~/.claude/push-mine.ps1.w1314-mae（直す前）と ~/.claude/push-mine.ps1（直した後・1316 で stash 残りも直した後）を %TEMP% に写す
2. 写しの字を、koushu-handan の .githooks/pre-push が使ういつもの秘密の字の検査に通す（検査は緩めない）。通った数・落ちた数を返す。落ちた物は置かない
3. 通った物を koushu-handan/w1314-okurinaosu/ireru/mae/push-mine.ps1・ireru/ato/push-mine.ps1 に置く
4. ireru/ireru1314.js を --dry で回し、出た字（DRY/PUT/ALREADY/STOP/FAIL）を返す
5. 手元に在る未commitの tameshi/repair1316.ps1・kekka-w1316-wake1.md と、置いた mae/ato を窓が main へ送るよう、送る物の道の一覧を返しに書く（git の add・commit・push は窓）

## 触る物
- koushu-handan/w1314-okurinaosu/ireru/mae/・ireru/ato/（新しく置く）
- %TEMP% の写し
- ~/.claude/push-mine.ps1 と .w1314-mae は読むだけ

## 要る本人の言葉
- 1-2 15:04「やって」（台本の新しい版を公開の置き場に載せてよい。載せる前にいつもの秘密の字の検査に通す）
- 1-1 12:54「両方は両方だろうが。」（前も後も置く）
- 決め「余計なもん足すなよ」

## 守る事
- git の書き込みをしない・ファイルを消さない・許しを足さない・断られた物をやり直さない。--no-verify・--force・reset --hard を使わない。秘密の字を札・返しに書かない
