# kekka 0917-keystroke-injection-safety.md

2026-12-26 16:42 / machine: second

済み

打ち込む前に必ず見るべき物を三つ：① 名前付きの錠（Mutex）を取れたか、② 入力の溜まりが空か、③ 画面の終わりの行が「入力待ち」の形か。②と③が揃っても「受け付けられる」とは言い切れないので、合図は別の道でもらう形を勧めます（4番）。

---

## 1. 打ち込む前に、相手が受け付けられる時かを確かめる手と、その確かさ

**答え**
- **入力の溜まりを覗く手**：GetNumberOfConsoleInputEvents は、まだ読まれていない入力の数を返します。この数にはキーのほか、マウスや窓の大きさの変化も入ります。PeekConsoleInput は、溜まりから取り出さずに中身を読みます。
  - 数が 0 でなければ、前の入力がまだ読まれていないので、打ち込むのを待つべきです。
  - ただし数が 0 でも「相手が今受け付けられる」とは言えません。公式の頁は溜まりの様子を書いているだけで、相手が読む構えかどうかは一言も書いていません。仕事の最中でも、溜まりは空のままの事があります。
- **画面の終わりの行を読む手**：ReadConsoleOutputCharacter で、行と列を指して画面の字を読めます。
  - 公式は、この API を「新しい物には勧めない」「VT（端末の制御の印）に代わりの物は無い」としています。プログラムは自分で描いた物を自分で覚えておく前提だ、とも書いています。
  - 相手が VT で描き直す種類の物だと、終わりの行は「入力欄の形」に見えても、中では仕事が続いている事があります。
- **確かさ**：どちらの手も「打たない方がよい時」を見つける手掛かりにはなりますが、「打ってよい」の保証にはなりません。二つを合わせ、さらに 4番の「仕事が終わった合図」を待つのが一番確かです。合図の道が無いなら、少し間を置いて二度見て、二度とも同じ様子だった時だけ打つ、という形になります。この「二度見る」は私の考えで、公式の頁にはありません。
- WriteConsoleInput そのものも公式は「勧めない」としています。理由は、利用者の代わりに入力を差し込む「逆向きの API」だからです。

**元の URL**
- https://learn.microsoft.com/en-us/windows/console/getnumberofconsoleinputevents
- https://learn.microsoft.com/en-us/windows/console/peekconsoleinput
- https://learn.microsoft.com/en-us/windows/console/readconsoleoutputcharacter
- https://learn.microsoft.com/en-us/windows/console/writeconsoleinput
- https://learn.microsoft.com/en-us/windows/console/classic-vs-vt

---

## 2. Esc や Ctrl の印が残って、違うキーとして届く事があるか。防ぎ方

**答え**
- **Esc**：VT の入力の形（ENABLE_VIRTUAL_TERMINAL_INPUT）では、Esc は 0x1B という字になります。同じ 0x1B が、矢印などの印の頭、Alt を押した字の頭、Ctrl+[ にも使われます。
  - なので、Esc の直後に別の字が続けて届くと、相手が「Alt+その字」や矢印などの印と読み違える事があり得ます。
  - 一つだけの Esc と印の頭をどう見分けるか（待つ時間など）は、公式の頁に書いてありません。→ **分からない（公式に見分け方の記述が無い。相手のプログラム次第）**
- **Ctrl**：一つ一つのキーの記録（KEY_EVENT_RECORD）には、Ctrl・Alt・Shift の押し具合を表す欄（dwControlKeyState）があります。WriteConsoleInput ではこの欄を好きに書けます。
  - 字の欄（uChar）は配列を当てはめた後の字です。ただ、相手が Ctrl の欄を自分で見る作りなら、別のキーとして扱われる事はあり得ます。
  - 左 Ctrl と右 Alt が一緒だと AltGr として扱われる、と公式にあります。
- **人が押したままのキー**：SendInput（窓へキーを送る別の道）について、公式は「押したままのキーは戻さない。既に押されているキーが、送ったキーに混ざる事がある」と書いています。押し具合は GetAsyncKeyState で確かめて直すように、とも勧めています。WriteConsoleInput でも同じ事が起きるかは、公式に記述がありません。→ **分からない（WriteConsoleInput 側の記述が無い）**
- **Ctrl+C**：ENABLE_PROCESSED_INPUT が入っていると、Ctrl+C は Windows が受け取り、入力の溜まりには入りません。
- **防ぎ方**（公式の記述からの私の考え）
  - 打ち込む記録は、押す時（bKeyDown=TRUE）と離す時（FALSE）を対にします。
  - Ctrl などの欄は 0 にして、字は uChar だけで渡します。
  - 一言の中に 0x1B などの制御の字を入れず、改行は最後の Enter だけにします。
  - 人がキーを押している最中は打ちません。
  - 溜まりを捨てる FlushConsoleInputBuffer は、公式が「溜まりの状態を思わぬ形で壊す事がある」と書いているので、印の残りを消す手には使いません。

**元の URL**
- https://learn.microsoft.com/en-us/windows/console/console-virtual-terminal-sequences
- https://learn.microsoft.com/en-us/windows/console/key-event-record-str
- https://learn.microsoft.com/en-us/windows/console/input-record-str
- https://learn.microsoft.com/en-us/windows/console/setconsolemode
- https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-sendinput
- https://learn.microsoft.com/en-us/windows/console/flushconsoleinputbuffer

---

## 3. 二つのプログラムが同時に打ち込んだ時に、字が混ざるか。順番を守らせる手

**答え**
- **混ざるか**：WriteConsoleInput は「溜まりの今ある入力の後ろに足す」とだけ書いてあります。二つのプログラムが同時に書いた時、一度に書いた分がまとまったまま入るかどうかは書いてありません。
  - SendInput には「一度に送った分は、他の入力と混ざらない」という約束がありますが、これは SendInput だけの約束で、WriteConsoleInput の頁には同じ記述がありません。
  - 一言を何度にも分けて書けば、その間に別のプログラムの字が入るのは確かです。→ 一度に書いた分が混ざるかは **分からない（公式に記述が無い）**
- **順番を守らせる手（名前付きの錠）**
  - 打ち込む側はみな、同じ名前で CreateMutexW を呼びます。このとき二番目の引数（bInitialOwner）は FALSE にします。
  - WaitForSingleObject で錠を取り、一言の分を**一度の WriteConsoleInput**でまとめて書いてから ReleaseMutex で返します。
  - 同じ名前の錠が既にあると、ERROR_ALREADY_EXISTS が返り、その錠を開けた事になります。
  - 名前の頭が `Local\` なら同じログオンの中だけ、`Global\` なら全体で共有されます。同じ利用者の窓どうしなら `Local\` で足ります。
  - WAIT_ABANDONED は、錠を持ったプログラムが返さずに終わった、という意味です。錠は取れますが、守っていた物の様子は確かでない、と公式にあります。この時は打ち込みを一回見送り、1番の確かめをやり直すのが安全です。
  - 錠を待つ時間には限りを付けます（例えば数秒）。他人が先に同じ名前の錠を作って邪魔する事があり得るので、名前は人に読まれにくい物にするよう公式が勧めています。

**元の URL**
- https://learn.microsoft.com/en-us/windows/console/writeconsoleinput
- https://learn.microsoft.com/en-us/windows/win32/api/winuser/nf-winuser-sendinput
- https://learn.microsoft.com/en-us/windows/win32/api/synchapi/nf-synchapi-createmutexw
- https://learn.microsoft.com/en-us/windows/win32/termserv/kernel-object-namespaces
- https://learn.microsoft.com/en-us/windows/win32/sync/using-mutex-objects
- https://learn.microsoft.com/en-us/windows/win32/api/synchapi/nf-synchapi-waitforsingleobject

---

## 4. 打ち込みの代わりに、対話のプログラムへ一言を渡す道の例

**答え**
- **hook（対話のプログラムの仕組みの例）**：Stop、UserPromptSubmit、SessionStart、Notification などの時に、決めておいた命令が走ります。
  - UserPromptSubmit と SessionStart は、出力の additionalContext で話の中へ一言を足せます。
  - Stop の hook は `"decision": "block"` と理由（reason）を返すと、止まらずに続けさせられます。見張りが置いたファイルを Stop の hook が読み、その中身を理由として渡せば、キーを打たずに一言を届けられます。
  - 届くのは仕事が終わった時だけなので、仕事とぶつかりません。
  - 続けさせる回数には上限があり、8 回続けて block すると次は止まります。
  - Notification の hook は話へ一言を足せません。ただ「入力を待っている」という合図には使えるので、1番の「打ってよい時」を知る手になります。
  - **未確かめ**：元の頁は一つで、取り出した中身は要約でした。
- **頭の無い形（-p）**：`-p "一言" --resume 会話の番号` や `--continue` で、決まった会話へ一言を渡せます。
  - 窓とは別に走るので、窓へ打ち込むのとは違います。開いている窓の画面には出ません。
  - `--input-format stream-json` という形もありますが、その中身の書き方は確かめられませんでした。
  - **未確かめ**：元の頁が一つです。
- **ConPTY（擬似コンソール）**：見張りが相手のプログラムを自分で起こす形なら、入力の管に書くだけで済み、WriteConsoleInput が要りません。公式もこちらが今の道としています。ただし、既に動いている窓には後から繋げません。

**元の URL**
- https://code.claude.com/docs/en/hooks
- https://code.claude.com/docs/en/headless
- https://learn.microsoft.com/en-us/windows/console/creating-a-pseudoconsole-session
- https://learn.microsoft.com/en-us/windows/console/classic-vs-vt

---

### まとめ（勧める順）
1. 一番よいのは、打ち込みをやめる形です。見張りはファイルに一言を置くだけにし、対話のプログラムの Stop の hook が仕事の終わりに読みます。これなら仕事とぶつかりません。
2. 打ち込みを続けるなら、次の順で行います。
   1. 名前付きの錠を取る（待つ時間に限りを付ける）。
   2. 入力の溜まりが 0 か見る。
   3. 終わりの行が入力待ちの形か見る（できれば Notification の合図も待つ）。
   4. Ctrl などの欄を 0 にし、押す・離すを対にした記録を一度の WriteConsoleInput で書く。
   5. 錠を返す。
3. ここで調べたのは網の上の頁だけで、手元では何も試していません。
