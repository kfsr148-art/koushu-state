# 紙 w1319-wake-1：枠 1319 の分け 1（控えを作り、ireru1317.js を --dry で回してから kakari.js に入れる）

元の紙：w1319-junban-ire.md（する事 1・2）

## する事
1. ~/.claude/kakari.js の隣に kakari.js.w1317-mae の名で前の字の控えを作る（決：「測らないとダメだ」）
2. koushu-handan の main の w1317-junban/ireru1317.js を読む（手元に無ければ timeout 付きの git fetch の後 git show origin/main:w1317-junban/ireru1317.js・書き込みの git はしない）
3. ireru1317.js を --dry で回し、当たる所・STOP が無いかを見る
4. 入れる（控え→入れる→node --check→落ちたら控えの字へ戻す、を一続きで。kakari.js は常駐と列の回し手が毎分使う）。この台だけに在る行は残す（言：「両方は両方だろうが。」）
5. 入れた後の字で node --check が通った事、控えとの違いが ireru1317.js の当てる所だけな事を返りに書く

## 触る物
- C:/Users/user/.claude/kakari.js
- C:/Users/user/.claude/kakari.js.w1317-mae（新しく作る）
- 読むだけ：koushu-handan の w1317-junban/ireru1317.js

## 要る本人の言葉
- 「両方は両方だろうが。」（1-1 12:54）
- 「ニンニクで」（1-2 15:17・順番にしかできない紙は、前の紙が済むまで、どの台も取らない。両方の台に入れる）
- 決め：「余計なもん足すなよ」「測らないとダメだ」

## 守る事
- git の add・commit・push をしない。ファイルを消さない。許しを足さない。settings・hook・許し・門・署名・stable タグに触らない。--no-verify・--force・reset --hard は使わない
- 本物の列・ntfy には書かない
