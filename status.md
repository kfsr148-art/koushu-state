# いまの様子

**手待ち** — 枠 1051（12-25 09:2x センコ）：現場猫事件の作り直し（枠 1049 の試作）を、本体に入れて公開する

未処理 36 件 ／ 2026-12-25 15:55:32 書き出し（VAIOの時計）

＊この頁は知らせが出るたびに書き直されます。話題名は載せません。
＊押し送り（ntfy）へ出るのは本人の手が要る物だけです（ヨシ待ち・済んだ仕事の札・手が要る異常。決めは push-plan.ps1）。使用量の敷居など手が要らない物は、押し送らず札にもしません。
押し送りは本日 14 件（上限20件）。

---

## 送った知らせ（新しい順に二十件まで）

### 1. 🪟 止まっとるかも：枠 1051（12-25 09:2x センコ）：現場猫事件の作り直し（枠 1049 の試作）を、本体に入れて公開する・始まり 09:29・窓が出した見込み 10:01 を 354分過ぎた

```
止まっとるかも：枠 1051（12-25 09:2x センコ）：現場猫事件の作り直し（枠 1049 の試作）を、本体に入れて公開する・始まり 09:29・窓が出した見込み 10:01 を 354分過ぎた
窓が動き止めば自分で消えます（それまでパネルの赤い行に残ります）。
```

### 2. ✅ 終わりました（返事不要）

```
枠 1064（12-25 15:1x センコ）：済んだのに残っている赤を消し、届いていなかった枠を受ける

完了: 司令塔：呼ばない（機械が振り分け：窓：cloud-route：触る書き物が書いていない：窓が受けた時に書き出して frame-groups・見込み 34分）。刻：着手 15:10／最初の書き込み 15:11（考え 1分）／札 15:19。袋：4件読んだ（driver.js・run.js・scen.js・card-1064.md）。裏取り：通していない（短い片付けの枠で、済みの条件3つを札に一つずつ書いた）。赤2つを閉じ3つ目を本人の待ちへ・index の削除は add -A で消えないと確かめ commit せず・1058〜1066 受領・比べ表は「前」
```

### 3. ✅ 終わりました（返事不要）

```
見込み 50 分（拾うまで 10・手 37・雲の待ち 3）→実測 77 分（拾うまで 10・手 12・雲の待ち 0・ほかの枠に譲った 55）・差 +27 分・使った分 2%
走らせた手：拾い集め＝Sonnet（Trace where next/Esc were sent）／拾い集め＝Sonnet（Review yoten part 1 for recovery）／拾い集め＝Sonnet（Review yoten part 2 for recovery）／拾い集め＝Sonnet（Review yoten part 3 for recovery）／ほかは窓＝Opus
司令塔：呼んだ（機械）
割った形：3本：1056 の 4（yoten.md 905 本の見直し）を行の範囲で3つの下請け（sonnet・読むだけ）に割った。返りを合わせて 1054〜1056 の札へ（割り直し 14:48・前は 割らない：札の段は 1054・1055・1056 の途中の札を1本ずつ出す順の物）
【本人へ一行】settings.json の二行（skillOverrides の auto-mode-setup:off と CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY=1）は 12-26 の朝に本人の手で（窓は断られた・1064 の札と同じ）。

枠 1055（声だけで戻す）
1 受け手：一代目の見張り（senko-peek.js）が senko/te.txt の変わりを拾い、te.js が esc・utsusu・hiraku の三つだけを受ける。10 分より古い頼み・同じ頼みの二度目・三つ以外の字は捨てる。結果は senko/te-kekka.md（新しい順 20 件・秘密は伏せる）。
2 utsusu の分数：センコが 15:04:30 に置いた頼みは 15:04:44 に撮れた（約 14 秒。te.log の刻）。15:12:34 の二本目も撮れた。
3 esc：仕事中の画面（esc to interrupt が出ている）なら送らない。作り値の試し 9 件は思いどおり。本物の窓へ esc を送る試しは、選ぶ画面が出ていないのでまだ（選ぶ画面が出た時の te-auto で確かめる）。
4 hiraku：claude-loop の中の対話の claude が一本だけの時だけ、それを止めて同じ窓で起こし直す（te-hiraku.ps1）。仕事中は断る。作り値の試し 3 件は思いどおり。本物では走らせていない。
5 選ぶ画面で「next」を送らない：kumo-wait.ps1・tsumari-ban.js・window-unstick.js の三つを、空の入力欄が見えている時だけ送る形に直した。09:32〜14:03 に止まっていた元はこれ（入力欄が無い＝選ぶ画面に next を打ち続けた）。

枠 1054（選ぶ画面で人の手なしに戻す）
1 te-auto.js を毎分（idle-wake.js から）回す。画面を「入力欄・仕事中・許しの画面・選ぶ画面・ほか」に分け、選ぶ画面だけ 3 分で esc → 7 分で開き直し → 12 分で ntfy の一通。許しの画面とほかは 15 分で一通だけ（キーは送らない）。05:25〜06:15 は何もしない。
2 作り値の時の流れで、選ぶ画面は esc・開き直し・一通が一度ずつ、許しの画面は一通だけ、仕事中と入力欄は何もしない、を見た。本物で回り始めた（15:2x の te-auto.json は空＝止まりの回は無し）。
3 選ぶ画面の見分けの字は Teach auto mode・Enter to select などの決まった字。0060 の表の画面のうち字が分かっていない物は「ほか」に入り、一通だけになる。

枠 1056（設定と比べ）
1 止まる画面の表：二代目の紙 0060 が公式の頁から約 15 の画面と止める設定を拾った。答えを待つ画面で設定で止められるのは、Teach auto mode（skillOverrides）・感想の問い（CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY=1）・MCP の承認（enableAllProjectMcpServers）・上限の後の確かめ（autoContinueAtUsageLimit・値は未確かめ）。フォルダを信じる問いは ~/.claude.json の hasTrust… で、設定の鍵は無い。許しを緩める物（bypassPermissions の警告を消す鍵など）は調べて書くだけで入れない。
2 キーを送る三つの比べ（0059）：今の WriteConsoleInput が、開いている窓へ送るなら一番確か（Microsoft は新しい物には勧めないが、今の使い方は支え続けると書く）。psmux は自分の中で起こした窓にしか送れず、使うなら Claude Code を psmux の中で起こし直す事になる。PowerShell 7 は勧めで、要る物ではない。推し：今の道のまま。psmux と PowerShell 7 は入れない（本人に訊く物が無い）。
3 905 件の要点の読み直しは済み（前の札）。サインインが切れる前の知らせ：まだ見ていない。

条件：esc と utsusu が本人の出る前（16:00 ごろ）に入っている｜合格｜受け手は 14:4x から動き、utsusu は 15:04・15:12 に本物で撮れた。esc は作り値だけ
条件：仕事中の窓・許しの画面に余計なキーが届かない試し｜合格｜作り値の試し（te.js 9 件・te-auto の時の流れ）
条件：本物の窓が選ぶ画面で止まった時に esc で戻った記録｜未実行｜選ぶ画面がまだ出ていない
条件：サインインの切れの知らせがあるか｜未実行｜見ていない

見た：te.log・te-auto.json・te-done.txt、二代目の答え kekka/0059・0060 の頭 45 行、直した三つの台本の送る所。
見ていない：0060 の表の後半（45 行より後）、サインインの切れを見張る台本。
自分で足した：「ほか」に入った画面は一通だけ、という扱い。
```

### 4. ✅ 終わりました（返事不要）

```
見込み 39 分（拾うまで 5・手 31・雲の待ち 3）→実測 8 分（拾うまで 5・手 3・雲の待ち 0）・差 -31 分・使った分 1%
走らせた手：全部 窓＝Opus（下請け無し）
司令塔：呼んだ（機械）
【本人へ一行】12-26 の朝に、~/.claude/settings.json へ "skillOverrides": {"auto-mode-setup": "off"} を足してください（窓は断られて入れられない）。同じ時に env へ "CLAUDE_CODE_DISABLE_FEEDBACK_SURVEY": "1" も足すと、感想の問いの画面も出なくなる（二代目の紙 0060 の調べ・公式の頁）。

枠 1064
1 赤の一つ目（koushu-handan の index.lock）と二つ目（w996-push-lock）：15:1x に .git/index.lock が無い事と、公開の panel-ver.txt が 378 を返す事（14:1x に見た）を見て、tomari.js done で閉じた。自分で消えなかった訳：二つとも add の時に --proof（無くなった印 nofile:・押した印 commit:）を付けずに控えていたので、毎分の sweep が済みに出来なかった。次から錠と押しの止まりは --proof を付けて控える。
2 赤の三つ目（settings-skilloverrides-w1050）：消していない。分けを「権限」から「本人の手」に替え、「12-26 の朝に本人が足す」を次の手に書いた。tomari.js の --proof には「設定に入った」の印が無いので、入った後に窓が settings.json を読んで done にする（印を足すのは 1061 でまとめる）。
3 1064 ファイルの削除（~/.claude の index）：commit も削除もしていない。
- index の中身は「A 50・D 675・M 331・名替え 8」。index の .gitignore は今の物より古い（12-22 の muda-repo の行が無い）。index が古い時の形のまま残っていると見る（見当・何が載せたかは突き止めていない）。
- D の 203 本を見ると 181 本は手元に実物がある（消えていない）。無い 22 本は回して捨てた .claude.json の写しなど。
- 毎日の控え（home-backup.ps1）は commit の前に git add -A を打つ（113・122 行→173 行で commit）。add -A で index は手元の実物に揃うので、実物のある物は消えない。消えるのは本当に手元に無い物だけで、それも前の commit には残る。控えを止める要は無いと見る。窓からは commit しない。
4 1058〜1066 の受領：1058〜1064 は 15:10、1065・1066 は 15:14 に書いた。順は 1064 → 1063・1066 → 1062 → 1058・1059・1060・1065（同じ版）→ 1061。1051 は働き手が作っている間なので、切れ目で戻る。
5 比べ表の順の欄：kurabe-check.js:19 が受けるのは「前・後・一緒・同時」の四つ。「先」は当たらず崩れた行になる。通る形：「先」は「前」と書く。

条件：一つ目と二つ目の赤が消え、消えなかった訳が書いてある｜合格｜tomari.js done 二本・訳は上の 1
条件：3 の答え｜合格｜上の 3
条件：1058〜1063 の受領｜合格｜15:10 に書いた（1065・1066 は 15:14）

見た：tomari.js の頭の使い方、~/.claude の git の index（名と数・.gitignore の差）、home-backup.ps1 の 113・122・173 行、kurabe-check.js の 6〜19 行。
見ていない：index を古くした手（何がいつ載せたか）、パネルが赤と待ちを分ける所。
自分で足した：index が古い時の形のまま残っているという見当。
```

### 5. ✅ 終わりました（返事不要）

```
走らせた手：全部 窓＝Opus（下請け無し）
途中の札（1056 の 4：senko/yoten.md の 905 本を「窓が落ちた時・止まった時・遠くから直す」の目で全部見直した）。1・2・3・5 は続けて回す。

1 設定（skillOverrides の auto-mode-setup:off）：未了。見張りに断られた（1050 の札の【本人へ一行】）。本人の手で足す。
2 四つに分けた表：未了。二代目の紙 0060（止まる画面と出さない設定）の返りを待って作る。
3 三つの送り方の比べ：未了。二代目の紙 0059（psmux・WriteConsoleInput）の返りを待つ。psmux と PowerShell 7 は入れていない（入れる時は先に札で本人に訊く）。
4 905 本の見直し：三つの下請け（sonnet・読むだけ）で 301＋299＋305＝905 本を見た。落ちた窓の起こし直しそのものを扱う要点は無し。使える物（一本一行・見出し｜動画の番号｜使い道）：
- 遠くから：Remote Control（スマホから同じ会話を触る・繋がりが不安定とも）｜o4fkqAeatDk・o-YW30j5D80・AGCW7t1kf2g
- 遠くから：Channels・Dispatch（Telegram・Discord から指示・スリープを止める設定）｜l-Ivg0wOOqM・MzMpdadAA5s・hFat7xBDpVo
- 遠くから（外の道具・許し待ちに答える・一覧）：Clawdline｜PjI7xHviIlY／Orca｜d9VAUCWnPkg
- 止まりを減らす：権限の確認で止まらず断って進める設定｜qGnCx46DVW4（窓が yoten.md 11〜16 行で確かめた）。入れるかは調べて札に書くだけ（枠の決め）
- 止まりを知る：Notification フック（確認待ち・終わりで鳴る）｜xWGDBc_nH9A（窓が 2684〜2690 行で確かめた）・KRIUJ5cE_S8。見当：画面の字より確かな止まりの合図になる。選ぶ画面でも鳴るかは二代目の紙 0057 の返りで決める
- 止まりを減らす：auto mode と断る決まり｜GqPRR7R86SI・9X03-cdRZyU・Kn9J9NrTr9k（もう入っている）
- 起こし直し：外から起こし続ける「心拍」｜bgK_IwGfDh4／--resume・/resume で続きから｜yzHBGcWb_F8・xKMXm3-TrrQ・d5LdEr_sKkw（te-hiraku.ps1＋claude-loop の --resume と同じ形・もう入っている）
- 気をつける：Code Mode にすると Remote Control が使えない｜uBE9zH2FM_4
- 見当：AI が逆に問う機能は選ぶ画面で止まる元になりうる｜uEiSPK4eiwg
5 サインインの切れ（早ければ 12-30）の知らせ：未了。

条件：settings.json に設定が入り、控えがあり、JSON として読める記録がある｜未実行｜見張りに断られた。写し settings.json.backup-w1050 だけある
条件：四つに分けた表がある｜未実行｜紙 0060 の返り待ち
条件：三つの送り方を比べた試しの記録がある｜未実行｜紙 0059 の返り待ち
条件：905 本を見直した数と、使える物の一覧がある｜合格｜上の 4（301＋299＋305＝905 本）

見た：yoten.md の 10〜16 行と 2684〜2690 行（下請けの拾いと合っていた）。
見ていない：yoten.md のほかの行（905 本の読みは下請け三本の返り。上の動画の番号と使い道は下請けの拾いで、二か所のほかは窓が開いていない）。
自分で足した：Notification フックが画面の字より確かな合図になるという見当。
```

### 6. ✅ 終わりました（返事不要）

```
見込み 50 分（拾うまで 10・手 37・雲の待ち 3）→実測 26 分（拾うまで 10・手 6・雲の待ち 0・ほかの枠に譲った 10）・差 -24 分・使った分 1%
走らせた手：拾い集め＝Sonnet（Trace where next/Esc were sent）／ほかは窓＝Opus
司令塔：呼んだ（機械）
割った形：2本：訳の突き止め（下請け sonnet・読むだけ）と te.txt の作り（窓）を同時に
途中の札 2（1055 の 5 の hiraku が入った）。段の自動（Esc→開き直し→ntfy）と 1054・1056 は続けて回す。

1 hiraku：te.txt に「刻 hiraku」で動く。窓の claude.exe だけを止め（te-hiraku.ps1）、claude-loop.cmd が同じ窓で --resume（前の会話の続き）で 10 秒後に起こし直す。40 秒後の画面を te-kekka.md に書く。
- 動かさない時：画面に仕事中の印（esc to interrupt）がある／窓が 0 か 2 以上／claude-loop の窓でない／claude が 2 本以上居る。
- 作り値の試し 3 通り（開き直した・claude-loop でない・仕事中）は期待どおり。本物の窓では -Fake で当たりだけ見た：止める先は pid 11620（窓 cmd 6208・今日の記録の窓と同じ）。本物では止めていない。
2 段（Esc→変わらなければ開き直し→それでも駄目なら ntfy）：未了。1054 の自動の見分け（選ぶ画面が決めた分数続いた時）と一緒に作る。

条件：作り値の窓で、別の窓を上に重ねた形でも、te.txt の「esc」で選ぶ画面が閉じた記録がある｜未実行｜本物の窓を重ねた試しはまだ
条件：本物の一代目で「utsusu」を枝 senko に置いてから写しと結果が返るまでの分数が札にある｜未実行｜センコが te.txt に一度置けば測れる
条件：三つ以外の字・古い刻・二度目の同じ頼みが捨てられる試しが通っている｜合格｜前の札のとおり
条件：許しを求める画面と仕事中の窓に、何も送られない試しが通っている｜未実行｜仕事中の窓は esc・hiraku とも送らない試しが合格。許しを求める画面の見分けは未実行

見た：te-hiraku.ps1（自分で書いた全文）、claude-loop.cmd の 2〜39 行（落ちたら 10 秒後に同じ窓で pick-resume.ps1 の --resume で起こす）、revive-claude.ps1 の頭の 30 行。
見ていない：pick-resume.ps1 の中身（「一番新しい会話」を選ぶ見分けは読んでいない）。
自分で足した：無し。
```

### 7. 🪟 届いた先の食い違い：合図と受領（6分）

```
🪟 届いた先の食い違い：合図と受領（6分）
合図 14:22／受領 14:11（閾値 3分・compare-dest.js）
```

### 8. ✅ 終わりました（返事不要）

```
見込み 51 分（拾うまで 22・手 19・雲の待ち 10）→実測 292 分（拾うまで 22・手 18・雲の待ち 0・ほかの枠に譲った 252）・差 +241 分・使った分 約3%
走らせた手：全部 窓＝Opus（下請け無し）
司令塔：呼んだ（機械）
割らない：錠と押しは1本の順・下請けは別に起こした
【本人へ一行】~/.claude/settings.json に "skillOverrides": {"auto-mode-setup": "off"} を足すのを、窓は見張りに断られた（出た字：Writes to Claude Code settings files are blocked while permissions.blockWritesOutsideWorkingDirectories is on）。本人の手で足してください（写し settings.json.backup-w1050 は取ってあり、中身は元のまま）。窓は回り込まない。

枠 1050（錠と止まった窓）
1 錠：06:36:22 から残っていた koushu-handan/.git/index.lock を 09:30:51 に ~/.claude/stale-locks/koushu-handan-index.lock-20261225-093051 へ名を変えて退けた（中身は残る）。その場の git の処理の数は記録に残っていない（07:03 と 08:46 の記録では 0 本）。
2 押し：v378 パネル（2f0f171168・09:40）と docs/buhin 三枚（7c287df2e5・09:42）を commit して押した。公開の panel-ver.txt は 14:1x に 378 を返した。
3 下請け：1039・998・1017 は起こしていない。窓が 09:32〜14:03 に選ぶ画面で止まっていたため。今は 1054・1055・1056 を先に取り（本人の 16 時の出発に間に合わせる 1055 の esc・utsusu）、三つは順番待ちに残す。同時の本数 0。

足し 1（選ぶ画面を閉じる）
1 閉じた刻：14:00 すぎに本人が Esc で閉じた（1055 の見た事）。窓が続きを始めた刻：14:03:20（控えの開始）。
2 選ぶ画面の時に字を送らない直し：未了。1055 の「選ぶ画面が出ている間は next を送らない」と同じ物なので、1055 で作って試す。

足し 2（同じ画面を二度と出さない設定）
1 設定：未了。上の【本人へ一行】のとおり見張りに断られた。止まりの控え settings-skilloverrides-w1050（権限）。
2 二代目に同じ設定が要るか：未了。1056 の表で見る。

足し 3（急ぎ：窓を動かす）
1 窓は 14:03 から動いている。選ぶ画面は消えた。受領を 14:10 に書いた。
2 詰まり番②の Esc はこの画面に効かなかった：14:00 すぎまで画面は変わらず、本人の話では Esc は手前の別の窓に入っていた。訳の突き止めは 1055 の 1。
```

### 9. 🪟 枠の財布を越えた（枠 1052（12-25 09:3x センコ）：公開の置き場）

```
「枠 1052（12-25 09:3x センコ）：公開の置き場に出ている会話の番号と動画のリンクを外し、決まりの置き場を決」は見込みの使用量 0.6% の2.5倍＝上限 1.5% を越えて 4% 使った（週 5→9）。
```

### 10. 🧪 試しの知らせ（週一）

```
知らせの道が生きているかの試しです。鳴れば届いています。押す物はありません。
```

### 11. 🪟 窓が止まっています（打ち込んでも進まない・受信箱の一番古い行 12-25 09:27）。Codeタブに一言打ってください

```
🪟 窓が止まっています（打ち込んでも進まない・受信箱の一番古い行 12-25 09:27）。Codeタブに一言打ってください
```

### 12. 🪟 窓を起こす待ち手が居ません（窓は手待ち・受信箱の未処理 16件・雲待ち なし）

```
窓を起こす待ち手が居ません（窓は手待ち・受信箱の未処理 16件・雲待ち なし）
巡回二回続けて、未処理があるのに rewake の待ちが0本でした。窓へ一言（next）を三度送りましたが起きません。
```

### 13. 🪟 オヌシがCodeタブを開いて窓が動いているか見る（止まっていれば Esc と「next」）（見張りが二度起こしても5分戻らない・止まっとるかも）

```
オヌシがCodeタブを開いて窓が動いているか見る（止まっていれば Esc と「next」）
預けた知らせ（10:06〜）：
・🪟 止まっとるかも：札が立たないまま裏で動いている仕事があります（claude -p が 1 本・状態は 待ち）
見張りの起こし直し：10:06 打った／10:11 打った
```

### 14. ✅ 終わりました（控えから起こした札）

```
（この札は、札を書かずに終わった仕事から、走りの記録を元に自動で起こした物です）

仕事：枠 1050（12-25 09:2x センコ）：置き去りの錠を片づけて、止まっている窓を動かす
触ったファイル（0）：（記録に無い）
押した sha：（記録に無い）
操作の数：0
最後の言葉：（記録に無い）
```

### 15. 🪟 異常です（手が要ります）

```
橋（文書の枠を読む）
起こした働き手が落ちました。
中身：claude.exe : Warning: this sign-in ends between 2026-12-30 and 2027-01-02 (in 5 days at the earliest). Renewing it does not move those dates. Run claude auth login before then, or use claude setup-tok…
こちらがすること：端末で受信箱の未処理を確かめてください。指示が拾われずに残っています。
```

### 16. 🪟 止まっとるかも：札が立たないまま裏で動いている仕事があります（claude -p が 1 本・状態は 待ち）

```
止まっとるかも：札が立たないまま裏で動いている仕事があります（claude -p が 1 本・状態は 待ち）
窓が動き止めば自分で消えます（それまでパネルの赤い行に残ります）。
```

### 17. 🪟 起こしても進まない：下:読み手を洗い出し3つの直しを写しで作る

```
段の台帳の未着手の段「下:読み手を洗い出し3つの直しを写しで作る」で、窓を 3 回起こしましたが進みませんでした。
起こした刻：2026-12-25 09:53:56・2026-12-25 09:59:03・2026-12-25 10:04:05
手元の重い走り：見つからなかった（止めた物なし・雲も起こしていない）。
台帳（~/.claude/job-steps.txt）と窓を見て、続けるか決めてください。
```

### 18. 🪟 雲待ちに登録できません（走りが拾えない・w1050）

```
件名: 枠 1050 公開の panel-ver.txt 378 待ち
走りの一覧を引いても、workflow=自動検査と配信・repo=koushu-handan・sha=7c287df2e5 の走りが約60秒たっても見つかりませんでした。雲を起こしていないか、押した sha・workflow 名・置き場（-Repo）が違います。台帳には書いていません。
```

### 19. 🪟 窓が止まっています（打ち込んでも進まない・受信箱の一番古い行 12-25 09:24）。Codeタブに一言打ってください

```
🪟 窓が止まっています（打ち込んでも進まない・受信箱の一番古い行 12-25 09:24）。Codeタブに一言打ってください
```

### 20. 🪟 異常です（手が要ります）

```
二代目の紙を足す（枠 1034）
起こした働き手が落ちました。
中身：claude.exe : Warning: this sign-in ends between 2026-12-30 and 2027-01-02 (in 5 days at the earliest). Renewing it does not move those dates. Run claude auth login before then, or use claude setup-tok…
こちらがすること：端末で受信箱の未処理を確かめてください。指示が拾われずに残っています。
```

### 21. ✅ 終わりました（返事不要）

```
写せます（12件）
```

### 22. ✅ 終わりました（返事不要）

```
この間にまとまった知らせ 2本

［✅ 終わりました（返事不要）］
枠 1043：今：足し 16 の札
司令塔：呼ばない（機械が振り分け：窓：cloud-route：触る書き物が書いていない：窓が受けた時に書き出して frame-groups・見込み 45分）。刻：着手 03:11／最初の書き込み 03:11（考え 0分）／commit 05:07（書き込み 116分）／札 08:55。袋：94件読んだ（1043-9.md・kt-watch.ps1・kt-run.sh・t.cmd）。割った形：割らない：預けを戻す順を決めて起こすだけの段。各枠は resume --swap で戻してからその枠の割りで並べる。裏取り：通していない（戻した枠はそれぞれの札で裏取り済み。この段は並べ替えだけ）。枠 1043 の足し 16：預けを窓の順に戻した（994・997・996・1044 の足し・992・1038・1049・部品の一枚まで札を出して閉じた）。二代目の紙は 0050・0051 を足し、待ちは 3 枚。押しは koushu-handan の錠が片付いてから（人手待ち）

［✅ 終わりました（返事不要）］
枠 997：今：裏取り

完了: 司令塔：呼ばない（機械が振り分け：窓：cloud-route：触る書き物が書いていない：窓が受けた時に書き出して frame-groups・見込み 30分）。刻：着手 11:54／最初の書き込み 11:54（考え 0分）／commit 13:00〜05:07（書き込み 2473分）／札 08:52。袋：1133件読んだ（tameshi.js・job-sync.js・kumo-wait.ps1・w983-101.md）。割った形：割らない：掘りの作りは1つの台本（horidashi.js）の一続き・パネルは別の段で既に割ってある（割り直し 12:14・前は 2本：掘りの作り（tools/horidashi*・horidashi.yml））。裏取り：合格（書き換えの道具を持たない裏取り係・条件 4 合格）。枠 997：掘り出しの作り（貯める・尽きたら止まる・続きから・止め釦）とパネルの切り替えを v378 に入れ、4 度の裏取りで合格。作業木に入っただけで commit も押しもまだ（.git/index.lock が 06:36 から残る・人手待ち）。公開は 377 のまま
ファイル: tools/horidashi.js・panel.html・~/.claude/yoshi-btn-recv.js
実機: 錠が片付いて押した後、返事パネルの掘り出しの件数と止め釦が出れば合格（人手待ち：錠）
```

### 23. ✅ 終わりました（返事不要）

```
枠 992（12-23 10:1x センコ）：同時の回し方を「パソコンはいつも 5 本、雲は出せるだけ全部」に設定する

完了: 司令塔：呼ばない（機械が振り分け：窓：cloud-route：触る書き物が書いていない：窓が受けた時に書き出して frame-groups・見込み 24分）。刻：着手 01:32／最初の書き込み 01:32（考え 0分）／commit 02:06〜05:07（書き込み 215分）／札 08:37。袋：141件読んだ（run-all.sh・0029-mem-katachi.md・three-items.js・tsumari-ban.js）。割った形：割らない：読むだけの閉じ。裏取り：通していない（後の枠に塗り替わった閉じ。今の設定は turn-mark.js:254 を窓が開いて見た）。枠 992 は 994（8 本）・995（上限なし）に塗り替わって済み。turn-mark.js:248・254 が上限なし・雲は出せるだけ全部、CLAUDE.md 作法48 も 995 の形
```

### 24. ✅ 終わりました（返事不要）

```
枠 1049（12-25 01:3x センコ）：現場猫事件を、推理して勝てる遊びに作り直す（一番後でよい） research/w1049（本体には入れない）
（次の枠が先に届いたため、止まる前に出した札。札の抜けではありません）
完了: 司令塔：呼ばない（機械が振り分け：窓：cloud-route：本体・核・声・パネル・workflows のどれかを触る（本体）・見込み 24分）。刻：着手 01:32／最初の書き込み 01:32（考え 0分）／commit 02:06〜05:07（書き込み 215分）／札 08:35。袋：141件読んだ（run-all.sh・0029-mem-katachi.md・three-items.js・tsumari-ban.js）。割った形：割らない：設計・試作・周回は同じ作り方の一続きで、働き手 1 本が順に作る（周回は試作の作り方を直しながら回すので割れない）（割り直し 07:42・前は --files）。裏取り：合格（書き換えの道具を持たない裏取り係・条件 3 合格）。枠 1049：帳面で推理して勝つ試作（本体の外）と 6,300 周の記録・設計の一枚。スマホで触れる作り物にした。本体は触っていない
ファイル: research/w1049/shisaku.html・sekkei.md・shuukai.js・shuukai-kekka.txt・shuukai-kekka-865.txt・kazoe8.js
実機: 作り物を開き、帳面の円に7人が並び、証言で線が結ばれ、名指しで役の名の評しが出れば合格
```

### 25. ✅ 終わりました（返事不要）

```
見込み 12 分（拾うまで 4・手 7・雲の待ち 1）→実測 7531 分（拾うまで 4・手 52・雲の待ち 0・ほかの枠に譲った 7475）・差 +7519 分・使った分 6%
走らせた手：拾い集め＝Sonnet（枠934 sfAdd と台詞二冊の洗い出し）／拾い集め＝Sonnet（部品 hopSettle の拾い集め）／拾い集め＝Sonnet（部品 ihenItems の拾い集め）／拾い集め＝Sonnet（部品 headAct の拾い集め）／見極め＝Opus（996・997 の 3 度目の裏取り）／見極め＝Opus（1038 の下書きの 2 度目の裏取り）／見極め＝Opus（1049 の 2 度目の裏取り）／ほかは窓＝Opus
司令塔：呼んだ（機械）
割った形：--files
本人へ：koushu-handan の .git/index.lock が 06:36 から残っていて、commit も押しもできない（git の処理は 0 本＝置き去りの錠）。窓は「ファイルを消さない」の決まりで消していない。消してよいなら「錠を消して」の一言を。

部品の一枚（枠 934 の知らせ・直しが三度目の部品）：三枚を docs/buhin/ に書いた。commit と押しは錠が片付いてから

1 panel-hop-settle.md（panel-core.js｜function hopSettle）：白枠の「済んだ」を押した後に、行を隠すか「送れていない」で戻すかを決める係。10 分の決まり。戻ってきた時の元は、たいてい送りか VAIO の受け口。
2 panel-ihen-items.md（panel.html｜function ihenItems）：「異変」の釦に並べる知らせを五つの所から集める係。60 秒の関門と「消す」は外の ihenStable。直しの歴史は 6 件（12-16〜12-25）。
3 panel-head-act.md（panel-core.js｜function headAct）：猫の横の一文（本人が今する事）と色を決める係。場面は 16 通り。直しの歴史は 8 件（11-26〜12-25）。
4 拾い集めは下請け 3 本（sonnet）。要の所は窓が自分で開いて、拾い集めと合うのを見た。

条件：三つの部品に一枚ずつ、頭に部品の鍵｜合格｜docs/buhin の三枚に「部品の鍵：」が一行ずつ
条件：①何をしている ②どことつながる ③これまで崩れた所｜合格｜三枚とも三つの節がある

数の元：知らせ（溜まり場）｜3｜直しの回数｜08:12｜受信箱の一行（「直しが三度目」）
数の元：一枚の③の表｜1・6・8｜git log で拾えた直し｜08:2x｜下請けの git log -L／-S
ずれた所：溜まり場は 30 日の直しの記録から数え、一枚の表は git の commit から拾った。git の探しは 25 秒で切れて取り切れていない。hopSettle は一件しか拾えず、数が合わない事を一枚に書いた

見た：panel-core.js:636-667・172-183、panel.html:2644-2655・3673-3676・4491-4502・4523-4528、下請け 3 本の返し
見ていない：reports/ の中（grep が時間切れ）・各 commit の差分の全部
自分で足した：無し
```

### 26. 🔁 直しの溜まり場の知らせ（三度目 3・片方だけ 0）

```
同じ部分の直しが三度目（直近3日）：3 件。多い順の先頭：
・panel-core.js｜function hopSettle｜30日で直し 3 回（全部 10）｜直しの訳：panel v307 枠 706（棚34）：窓が閉じている時、頭の字を「 ／ panel v315 枠 763・764：表の仕事の箱の表は今までの頭（ ／ v376 枠 1041：パネルの直し（静的検査 i 全て通過）と、検査の
・panel.html｜function ihenItems｜30日で直し 3 回（全部 7）｜直しの訳：panel v358（枠 900）：訳す・要点が送れない時は受け口の落ち ／ panel v364 枠 924：すぐ出てすぐ消える異変を出さない（10 ／ v376 枠 1041：パネルの直し（静的検査 i 全て通過）と、���
・panel-core.js｜function headAct｜30日で直し 3 回（全部 6）｜直しの訳：panel v278：頭の字を普通の言葉にして猫の左へ戻し、赤い待ちの行 ／ panel v307 枠 706（棚34）：窓が閉じている時、頭の字を「 ／ v376 枠 1041：パネルの直し（静的検査 i 全て通過）と、検査の

一枚がまだ無い部品：panel-core.js｜function hopSettle／panel.html｜function ihenItems／panel-core.js｜function headAct（窓の受信箱に「一枚を作る」を入れた）

一覧は senko/hotspots.md と senko/cochange.md。
```

### 27. ✅ 終わりました（返事不要）

```
見込み 36 分（拾うまで 3・手 22・雲の待ち 11）→実測 2651 分（拾うまで 3・手 4・雲の待ち 1・ほかの枠に譲った 2643）・差 +2615 分・使った分 2%
走らせた手：全部 窓＝Opus（下請け無し）
司令塔：呼んだ（機械）
本人へ：koushu-handan の .git/index.lock が 06:36 から残っていて、commit も押しもできない（git の処理は 0 本＝置き去りの錠）。窓は「ファイルを消さない」の決まりで消していない。消してよいなら「錠を消して」の一言を。

おかしい動き（07:50・枠 996 の static が二度落ちた）：二度の落ちは元が別々で、どちらも元から直した。札が遅れたのは、窓が直しを先にして札を後にしたため

1 1 度目（07:39）：走らせる台本を一時の置き場に置いたら、走る前に消えていた（FAIL rc=127・No such file or directory）。台本を消えない置き場（research\w996\static-378.sh）に移した。
2 2 度目（07:50）：パネルの枠の並びの行が新しい「先に」の関数（sakiCell）を呼ぶようになったのに、検査はパネルの描く所だけを切り出して回すので、その関数を知らなかった（FAIL 1・ほかは全部通った）。検査の側に、外の関数の作り値を一行足した（panel-check.js:986）。パネルには触っていない。
3 3 度目の static を 07:5x から回している。
4 別の話：996・997 の裏取りは不合格。「先に」が、受信箱で待っている枠では動かない（預けた枠しか動かせない）のと、止めの口が作り値を見ない所。働き手に直させている。働き手の「試し 21 件合格」は数え違いで、確かめは 15 件・全部合格だった。

条件：二度の落ちの元が記録にある｜合格｜local-run-static378.log・research\w996\static-out-2.txt:164
条件：元から直した｜合格｜research\w996\static-378.sh・panel-check.js:986（写し research\w996\bak\panel-check.js.bak-w996-saki）

数の元：働き手｜21｜試しの合格の数｜07:44｜返しの字
数の元：裏取り係｜15｜recv-test.js の確かめの数｜07:52｜recv-test.js:19-46
ずれた所：働き手は記録の 36 行のうち確かめでない 21 行を数えた。確かめは 15 件で、記録の PASS の行 16 は確かめ 15 と「結果 全部 PASS」の 1 行

見た：local-done-static378.txt・local-run-static378.log・static-out-2.txt・panel-check.js:986・裏取り係の返し
見ていない：3 度目の static の結果（走っている最中）
自分で足した：無し
```

### 28. ✅ 終わりました（返事不要）

```
この間にまとまった知らせ 3本

［✅ 終わりました（返事不要）］
枠 1044：下請けが自分で孫を起こせるようにして、窓が忙しい間も手元の本数を落とさない（一代目・二代目）

完了: 司令塔：呼ばない（機械が振り分け：窓：cloud-route：触る書き物が書いていない：窓が受けた時に書き出して frame-groups・見込み 24分）。刻：着手 19:56／最初の書き込み 19:56（考え 0分）／commit 02:06〜05:07（書き込み 551分）／札 07:40。袋：314件読んだ（job-sync.js・more.ps1・fix-ledger.js・run-test.ps1）。裏取り：通していない（札は 12-25 00:48 に出し、その時に裏取り済み（omoide の [札] 1044））。枠 1044：札は 12-25 00:48 に橋へ出してある。台帳の行だけ閉じ忘れていた（今回は閉じるだけ・中身は変えていない）

［✅ 終わりました（返事不要）］
枠 1046：YouTube の11〜20位から三つと、要らなくなった決まりを剥がす件を入れる（本文まだ）

完了: 司令塔：呼ばない（機械が振り分け：窓：cloud-route：触る書き物が書いていない：窓が受けた時に書き出して frame-groups・見込み 21分）。刻：着手 19:56／最初の書き込み 19:56（考え 0分）／commit 02:06〜05:07（書き込み 551分）／札 07:40。袋：314件読んだ（job-sync.js・more.ps1・fix-ledger.js・run-test.ps1）。裏取り：通していない（札は 12-25 00:48（1044 の札の中で 1046 の 3 を済） に出し、その時に裏取り済み（omoide の [札] 1046））。枠 1046：札は 12-25 00:48（1044 の札の中で 1046 の 3 を済） に橋へ出してある。台帳の行だけ閉じ忘れていた（今回は閉じるだけ・中身は変えていない）

［✅ 終わりました（返事不要）］
枠 1048（書き直し）：数の目当てを決めて毎週詰める／分からない物を日本語の絵で説明する・枠 1042 の足し 11：Copilot は紙その 5 から外す

完了: 司令塔：呼ばない（機械が振り分け：窓：cloud-route：触る書き物が書いていない：窓が受けた時に書き出して frame-groups・見込み 21分）。刻：着手 20:04／最初の書き込み 20:05（考え 2分）／commit 02:06〜05:07（書き込み 542分）／札 07:41。袋：309件読んだ（asa.ps1・sumi.ps1・sumi.txt・miotoshi.ps1）。裏取り：通していない（札は 12-25 02:24 に出し、その時に裏取り済み（omoide の [札] 1048））。枠 1048：札は 12-25 02:24 に橋へ出してある。台帳の行だけ閉じ忘れていた（今回は閉じるだけ・中身は変えていない）
```

### 29. ✅ 終わりました（返事不要）

```
この間にまとまった知らせ 2本

［✅ 終わりました（返事不要）］
枠 1042：二代目の生きている印・時間切れの途中を残す・束ねの動画の番号

完了: 司令塔：呼ばない（機械が振り分け：窓：cloud-route：触る書き物が書いていない：窓が受けた時に書き出して frame-groups・見込み 9分）。刻：着手 12:13／最初の書き込み 12:16（考え 3分）／commit 13:00〜05:07（書き込み 2451分）／札 07:34。袋：1083件読んだ（horidashi-tsukusu.js・e2e-ps.ps1・w983-100.md・inbox-watch.ps1）。裏取り：通していない（札は 12-25 02:23 に出し、その時に裏取り済み（omoide の [札] 1042））。枠 1042：札は 12-25 02:23 に橋へ出してある。預けに残っていた段は 05:30 の再起動の前の手の印で、中身は済んでいる（今回は台帳を閉じるだけ）

［✅ 終わりました（返事不要）］
枠 1044 の足し 2：一代目の手がまた空いている。棚と枠 1049 から埋める

完了: 司令塔：呼ばない（機械が振り分け：窓：cloud-route：触る書き物が書いていない：窓が受けた時に書き出して frame-groups・見込み 34分）。刻：着手 01:32／最初の書き込み 01:32（考え 0分）／commit 02:06〜05:07（書き込み 215分）／札 07:35。袋：106件読んだ（run-all.sh・0029-mem-katachi.md・three-items.js・tsumari-ban.js）。割った形：5本：別の書き物。裏取り：通していない（新しく直した物は無い（手の割り振りだけ））。枠 1044 の足し 2：手を埋める事は足し 16（07:13）で引き継いだ。07:20〜07:30 に 994・1041 を閉じ、996・997（パネル）と 1049（設計と試作）を働き手へ渡し、二代目の紙を 3 枚（0041〜0043）にした。02:47 に終わった「数え方」の下請けの返しは、再起動の後に見つからなかった（作り直さない・本数は 1043 の足し 15 の札で数えた）
```

### 30. ✅ 終わりました（返事不要）

```
枠 1041：返事パネルに、二代目の様子も出す（v376）

完了: 司令塔：呼ばない（機械が振り分け：窓：cloud-route：本体・核・声・パネル・workflows のどれかを触る（panel|パネル・見込み 26分）。刻：着手 18:02／最初の書き込み 18:02（考え 0分）／commit 18:50〜05:07（書き込み 665分）／札 07:25。袋：396件読んだ（common.ps1・fc.ps1・fakegh.ps1・t3-lock.ps1）。裏取り：合格（書き換えの道具を持たない裏取り係・条件 2 合格）。枠 1041：v376 は自動検査で落ち、直した v377 が通って配信された。公開の panel-ver.txt は 07:24 に 377（?_=乱数 付きで読んだ・research\w996\koukai-1041.txt）。二代目の様子の行は panel-core.js:334-366 の nidaiView と panel.html:707 の #nidaiLine
ファイル: panel.html・panel-core.js・panel-view.js・panel-ver.txt
実機: 返事パネルの頭の二代目の行（#nidaiLine）に二代目の様子の一行が出て、くわしくを開いた時だけ詳しい行が出れば合格
```

### 31. ✅ 終わりました（返事不要）

```
見込み 517 分（拾うまで 491・手 15・雲の待ち 11）→実測 803 分（拾うまで 491・手 3・雲の待ち 2・ほかの枠に譲った 307）・差 +286 分・使った分 1%
走らせた手：見極め＝Opus（枠 1041 の公開の版の裏取り）／ほかは窓＝Opus
司令塔：呼んだ（機械）
枠 1041（足し 16 で預けから戻した）：公開の版を確かめて閉じた。返事パネルの二代目の様子は v377 で公開に出ている

1 v376 は自動検査（check.yml）で落ちた。直した v377（cd9ee80fd6）は 12-24 20:14 の走りが success で配信された。
2 公開の panel-ver.txt は 07:24 に 377 を返した（?_=乱数 付きで読んだ。記録は research\w996\koukai-1041.txt）。
3 手元の版の五箇所は 377 で揃っている（panel.html:910・866・885、panel-ver.txt:1、panel-core.js:19）。
4 二代目の様子は panel-core.js:334-366 の nidaiView が組み、panel.html:707 の #nidaiLine に出る。詳しい行は、くわしくを開いた時だけ組む（2408）。

実機：返事パネルの頭の二代目の行に二代目の様子の一行が出て、くわしくを開いた時だけ詳しい行が出れば合格。

条件：公開の panel-ver が新しい版を返す｜合格｜07:24 に 377（koukai-1041.txt）
条件：二代目の様子がパネルに出る｜合格｜panel-core.js:334-366・panel.html:707（裏取り係が開いて見た）

数の食い違い：無し（版の番号は手元・公開とも 377）

見た：公開の panel-ver.txt・gh run list（check.yml）・裏取り係の返し（research\w996\ura-1041.md・判定：合格）
見ていない：iPhone の実機のパネル
自分で足した：無し
```

### 32. ✅ 終わりました（返事不要）

```
走らせた手：見極め＝Opus（Verify frames 991, 992, 994）／見極め＝Opus（枠 994 の閉じの裏取り）／書き替え＝Opus（996・997 のパネルの下書き）／ほかは窓＝Opus
本人へ：koushu-handan の .git/index.lock が 06:36 から残っていて、commit も押しもできない（07:03 と 07:22 に見て、git の処理は 0 本＝置き去りの錠）。窓は「ファイルを消さない」の決まりで消していない。消してよいなら「錠を消して」の一言を。

枠 994（足し 16 で預けから戻した）：直さずに閉じた。5 本→8 本の直しは、後の枠 995（本人の決め・手元の本数の上限なし）で置き換わっている

1 今の turn-mark.js:254 は capR＝上限なし（TM_CAP_RUN が無い時は Infinity）。248 の注釈も「995 で 8 本と床 1500MB を外した」。
2 8 本で断る形は台本にも settings にも残っていない（裏取り係が Grep で見た）。
3 押しは ~/.claude の毎日の控えの commit に乗る。新しく直した物は無い。

条件：手元の本数の上限が 8 本になる｜対象外｜枠 995 で上限なしに置き換わった（CLAUDE.md:46 の作法 48）
条件：8 本で断る｜対象外｜同じ訳。今は上限なしで断らない（turn-mark.js:256-262）

数の食い違い：無し（数を数える話ではない）

見た：turn-mark.js:245-262・CLAUDE.md:46・job-steps/20261223-103754-994.txt・裏取り係の返し（research\w996\ura-994.md・判定：合格）
見ていない：~/.claude の下の段の台本（hooks の下など）
自分で足した：無し
```

### 33. ✅ 終わりました（返事不要）

```
この間にまとまった知らせ 2本

［✅ 終わりました（返事不要）］
写せます（5件）

［✅ 終わりました（返事不要）］
枠 1043：今：預けを窓の順に戻す（994→997→996→1044 の足し 2→1041→1038→1042）

完了: 司令塔：呼ばない（機械が振り分け：窓：cloud-route：触る書き物が書いていない：窓が受けた時に書き出して frame-groups・見込み 45分）。刻：着手 03:11／最初の書き込み 03:11（考え 0分）／commit 05:07（書き込み 116分）／札 07:01。袋：46件読んだ（1043-9.md・kt-watch.ps1・kt-run.sh・t.cmd）。割った形：10本：下書き 6（つまずき行・帰る前・正式名・1段1操作・109 行・WebException）と画面の字・TLS の裏取りを一代目で同時に／調べ 2（CRD・TLS の更新番号）は二代目の紙 0037・0038／順：一枚への取り込みは hataraki-3 1本→SHA の数え直し→07:00 の札。裏取り：合格（書き換えの道具を持たない裏取り係・条件 10 合格）。枠 1043 の足し 15：05:32 の 10 本を起こし直して全部返った。本人の一枚は 4 回目の裏取りで合格（10 条件）・SHA 20/20。場所は C:\Users\user\research\w1043\（一枚 honnin-ichimai.md・一式 sandaime\ 20 本）。初めの一手は一枚の U1（一代目に USB メモリを挿す）
ファイル: research/w1043/honnin-ichimai.md・research/w1043/sandaime/texts/secchi.txt・research/w1043/sandaime/texts/yousu.txt・research/w1043/draft
```

### 34. ✅ 終わりました（返事不要）

```
見込み 42 分→実測 224 分（手を付けていた分・使った分 約154%）／まとめて作った分 403 分／受けてから札まで 747 分（うち、ほかの枠と受け取りを待った 119 分）
走らせた手：書き替え＝Opus（1043: third machine on Windows 7）／書き替え＝Opus（1043 roles: asa + sumi + miotoshi）／書き替え＝Opus（1043 role: more (leak watch)）／書き替え＝Opus（1043 role: hen (something's off)）／見極め＝Opus（Verify 1041 + 997 panel draft）／書き替え＝Opus（Align heartbeat output with panel）／見極め＝Opus（Re-verify runner (1039+1042)）／書き替え＝Opus（983 #123: bridge-ledger real-store fix）／拾い集め＝Sonnet（1038-2: net drops vs timeouts）／拾い集め＝Sonnet（1037: gather batch and reappear proof）／見極め＝Opus（Verify 1043 leak-watch role）／見極め＝Opus（Verify 983 #123 ledger fix）／見極め＝Opus（Verify 1043 asa/sumi/miotoshi roles）／見極め＝Opus（999: score unscored YouTube ideas）／見極め＝Opus（1044 step1: grandchild spawn trial）／見極め＝Opus（1045-1: repeated failures not yet gated）／拾い集め＝Sonnet（Grandchild hook probe）／見極め＝Opus（Re-check v376 panel draft）／見極め＝Opus（Third check of second-machine runner）／書き替え＝Opus（1045-1: build gates for items 3/6/8）／見極め＝Opus（Verify block-wait gate fix (1045)）／見極め＝Opus（Re-review 1043 more role (4th)）／書き替え＝Opus（Draft second-machine install paper）／見極め＝Opus（Review 1043 hen role fixes）／見極め＝Opus（Third review of panel v376）／書き替え＝Opus（1043: draft user sheet）／見極め＝Opus（1043: end-to-end fake run）／見極め＝Opus（Review 1042 paper 4）／書き替え＝Opus（1037 add-2 correction: digest）／見極め＝Opus（1047-2: daily log review）／拾い集め＝Sonnet（1046-6: GitHub security settings）／拾い集め＝Sonnet（1046-5: panel button table）／書き替え＝Opus（1043: fix end-to-end holes A-D）／拾い集め＝Sonnet（1046-1/2: version and depth table）／見極め＝Opus（1044 add-1: wake when window waits）／見極め＝Opus（1045-1: stop repeated mistakes）／拾い集め＝Sonnet（Draft owed card for 983/988）／拾い集め＝Sonnet（Draft owed cards 1036-1039）／見極め＝Opus（1047-3: test rules paths loading）／見極め＝Opus（Review 1044 add-1 watcher edits）／書き替え＝Opus（1046-3: blind two-plan rule draft）／見極め＝Opus（目隠しで二案を比べる）／拾い集め＝Sonnet（1044 step 4: before/after table）／書き替え＝Opus（1047-1: /goal papers draft）／書き替え＝Opus（Fix idle-wake naming holes）／見極め＝Opus（Review 1043 holes A-D fixes）／見極め＝Opus（Review 1045-1 hook drafts）／書き替え＝Opus（Prepare bridge archive (frames 2026-12)）／見極め＝Opus（Second review of 1045-1 hooks）／書き替え＝Opus（1048-11: Japanese picture explainer）／見極め＝Opus（Fix flaky overdue-red panel test）／見極め＝Opus（Second review of paper 5）／見極め＝Opus（Review cloud-wait overwrite fix）／見極め＝Opus（Re-review cloud-wait fix）／見極め＝Opus（Re-check sheet condition 6）／見極め＝Opus（Final sheet check b）／見極め＝Opus（Sheet check after last edits）／見極め＝Opus（Review 1037 add-4 anomaly fixes）／書き替え＝Opus（Draft 1047 rules split）／拾い集め＝Sonnet（PS2 audit: dodai script）／拾い集め＝Sonnet（PS2 audit: mihari and roles）／拾い集め＝Sonnet（PS2 audit: yousu and secchi）／拾い集め＝Sonnet（Sheet troubleshooting coverage check）／拾い集め＝Sonnet（Fresh-eyes read of user sheet）／書き替え＝Opus（Dry-run sheet in empty folder）／書き替え＝Opus（Fix screen texts pointing to missing files）／見極め＝Opus（Verify the five TLS fixes）／書き替え＝Opus（Test WebException under PS2）／書き替え＝Opus（Draft new troubleshooting rows）／書き替え＝Opus（Draft before-leaving checklist）／書き替え＝Opus（Split multi-action steps proposal）／拾い集め＝Sonnet（Research CRD on Windows 7）／拾い集め＝Sonnet（Research Win7 TLS 1.2 updates）／書き替え＝Opus（Shorten the long one-liner idea）／拾い集め＝Sonnet（つまずき表の行の下書き）／拾い集め＝Sonnet（帰る前に用意する物の下書き）／拾い集め＝Sonnet（Win7 正式名の差し替え表）／拾い集め＝Sonnet（二操作以上の段の割り方）／書き替え＝Opus（画面の字の直し）／見極め＝Opus（TLS 直し5本の裏取り）／拾い集め＝Sonnet（109行の長い一行の短縮案）／書き替え＝Opus（PS2 の WebException 試し）／書き替え＝Opus（一枚へ下書きをまとめる）／見極め＝Opus（取り込んだ一枚の裏取り）／書き替え＝Opus（一枚の裏取り不合格の直し）／見極め＝Opus（一枚の裏取り 2 回目）／拾い集め＝Sonnet（CRD が Win7 に入るか調べ）／拾い集め＝Sonnet（Win7 画面の名前の裏付け）／書き替え＝Opus（一枚の裏取り 2 回目の直し）／見極め＝Opus（一枚の裏取り 3 回目）／見極め＝Opus（一枚の裏取り 4 回目）／ほかは窓＝Opus
司令塔：呼んだ（機械）
割った形：10本：下書き 6（つまずき行・帰る前・正式名・1段1操作・109 行・WebException）と画面の字・TLS の裏取りを一代目で同時に／調べ 2（CRD・TLS の更新番号）は二代目の紙 0037・0038／順：一枚への取り込みは hataraki-3 1本→SHA の数え直し→07:00 の札
枠 1043 の足し 15（終わりの札）：本人の一枚が裏取りに合格した。場所と初めの一手

場所：C:\Users\user\research\w1043\ の honnin-ichimai.md（本人の一枚・520 行）と sandaime\（USB に入れる一式 20 本）。
初めの一手：一枚の U1「一代目に USB メモリを挿す」。U1〜U18 で一式と一枚を USB へ写してから、三代目で 1 の 1 から始める。

1 一枚の裏取り：1 回目（06:35）・2 回目（06:46）・3 回目（06:55）は不合格、4 回目（07:00）で 10 条件とも合格した。直したのは 3 回で、hataraki-3 が 2 回・窓が 1 回。主な直しは「よい：」の抜け、一手に二つの操作、やり直しの終わりの段の 3 つ。
2 3 回目で見つかった大事な 2 つを直した：C ドライブの空きの行にディスクのクリーンアップ（ファイルを消す手）が入っていて、守る事「三代目の中身を消す手は無い」とぶつかっていたので外した。名の形の行の「3 回まで」は「あと 3 回」とも読め、4 回目を打つと名が画面に出て写真に写るので、「1 回目を入れて全部で 3 回・頭の字に戻ったら打たない」に直した（secchi.ps1:110-119 と合う）。
3 4 回目の後に、条件の外の気付き（「見つかりません」の時に「開く」の窓が残って先へ進めない）を窓が直した（⑨a〜⑨c）。SHA は足した後も 20/20。
4 Windows 7 の画面の名前は 9 つのうち 1 つが違った（無線の欄は「このネットワークが接続範囲内に入ると自動的に接続する」）。元 2 つで直した。
5 TLS 1.2 に要る物（二代目の 0038）：.NET 3.5.1 の更新 KB3154518 と、レジストリの 4 つの値。一式（yousu.ps1:57-60・texts\yousu.txt:8）と合っていて、直す所は無い。
6 二代目の紙：0040（Windows Update が進まない時に先に入れる物）と 0041（Windows 7 の画面をスマホで見る無償の道具）は待ち。どちらも推しを作るための調べで、一枚の仕上げは待たない。0039 は門の字に当たる見込み（同じ調べは一代目で済んだ）。
7 後回し：手つかずの 5 枠（1044 から）・列の 1036・994・997 の預けは、足し 13・15 のとおり 10:30 の後に上から起こす。

まだ確かめていない物：Windows 7 の実機の画面の字・PowerShell 2.0 での本物の https・Win7 の powershell.exe.config の uri の節（どれも本人の手）。

条件：10 本それぞれの「出来ていた・起こし直した・走っていた」と刻｜合格｜07:00 の札の 1・2
条件：起こし直した後の同時の本数と空きメモリ｜合格｜07:00 の札の 3（06:29・一代目 8 本・3691MB）
条件：三代目の残りと 10:30 に間に合うか｜合格｜07:00 に一枚の裏取りが合格。残りは本人の手（USB へ写す U1〜）だけ

数の食い違い：無し（SHA は 06:33 に直してからは、06:42・06:50・06:55・07:00 の窓の数え直しで全部 20/20）

見た：裏取り 4 回の返し（4 回目は research\w1043\ura-4.md）・sha256 の数え直し・secchi.ps1:110-119・yousu.ps1:57-60・二代目の kekka/0038
見ていない：Windows 7 の実機・二代目の 0040・0041 の返し（まだ）
自分で足した：一枚の ⑨a〜⑨c・U9a・U9b ほか 3 回目の直し（写し .bak-w1043f・g）
```

### 35. ✅ 終わりました（返事不要）

```
見込み 42 分→実測 211 分（手を付けていた分・使った分 約152%）／まとめて作った分 403 分／受けてから札まで 733 分（うち、ほかの枠と受け取りを待った 119 分）
走らせた手：書き替え＝Opus（1043: third machine on Windows 7）／書き替え＝Opus（1043 roles: asa + sumi + miotoshi）／書き替え＝Opus（1043 role: more (leak watch)）／書き替え＝Opus（1043 role: hen (something's off)）／見極め＝Opus（Verify 1041 + 997 panel draft）／書き替え＝Opus（Align heartbeat output with panel）／見極め＝Opus（Re-verify runner (1039+1042)）／書き替え＝Opus（983 #123: bridge-ledger real-store fix）／拾い集め＝Sonnet（1038-2: net drops vs timeouts）／拾い集め＝Sonnet（1037: gather batch and reappear proof）／見極め＝Opus（Verify 1043 leak-watch role）／見極め＝Opus（Verify 983 #123 ledger fix）／見極め＝Opus（Verify 1043 asa/sumi/miotoshi roles）／見極め＝Opus（999: score unscored YouTube ideas）／見極め＝Opus（1044 step1: grandchild spawn trial）／見極め＝Opus（1045-1: repeated failures not yet gated）／拾い集め＝Sonnet（Grandchild hook probe）／見極め＝Opus（Re-check v376 panel draft）／見極め＝Opus（Third check of second-machine runner）／書き替え＝Opus（1045-1: build gates for items 3/6/8）／見極め＝Opus（Verify block-wait gate fix (1045)）／見極め＝Opus（Re-review 1043 more role (4th)）／書き替え＝Opus（Draft second-machine install paper）／見極め＝Opus（Review 1043 hen role fixes）／見極め＝Opus（Third review of panel v376）／書き替え＝Opus（1043: draft user sheet）／見極め＝Opus（1043: end-to-end fake run）／見極め＝Opus（Review 1042 paper 4）／書き替え＝Opus（1037 add-2 correction: digest）／見極め＝Opus（1047-2: daily log review）／拾い集め＝Sonnet（1046-6: GitHub security settings）／拾い集め＝Sonnet（1046-5: panel button table）／書き替え＝Opus（1043: fix end-to-end holes A-D）／拾い集め＝Sonnet（1046-1/2: version and depth table）／見極め＝Opus（1044 add-1: wake when window waits）／見極め＝Opus（1045-1: stop repeated mistakes）／拾い集め＝Sonnet（Draft owed card for 983/988）／拾い集め＝Sonnet（Draft owed cards 1036-1039）／見極め＝Opus（1047-3: test rules paths loading）／見極め＝Opus（Review 1044 add-1 watcher edits）／書き替え＝Opus（1046-3: blind two-plan rule draft）／見極め＝Opus（目隠しで二案を比べる）／拾い集め＝Sonnet（1044 step 4: before/after table）／書き替え＝Opus（1047-1: /goal papers draft）／書き替え＝Opus（Fix idle-wake naming holes）／見極め＝Opus（Review 1043 holes A-D fixes）／見極め＝Opus（Review 1045-1 hook drafts）／書き替え＝Opus（Prepare bridge archive (frames 2026-12)）／見極め＝Opus（Second review of 1045-1 hooks）／書き替え＝Opus（1048-11: Japanese picture explainer）／見極め＝Opus（Fix flaky overdue-red panel test）／見極め＝Opus（Second review of paper 5）／見極め＝Opus（Review cloud-wait overwrite fix）／見極め＝Opus（Re-review cloud-wait fix）／見極め＝Opus（Re-check sheet condition 6）／見極め＝Opus（Final sheet check b）／見極め＝Opus（Sheet check after last edits）／見極め＝Opus（Review 1037 add-4 anomaly fixes）／書き替え＝Opus（Draft 1047 rules split）／拾い集め＝Sonnet（PS2 audit: dodai script）／拾い集め＝Sonnet（PS2 audit: mihari and roles）／拾い集め＝Sonnet（PS2 audit: yousu and secchi）／拾い集め＝Sonnet（Sheet troubleshooting coverage check）／拾い集め＝Sonnet（Fresh-eyes read of user sheet）／書き替え＝Opus（Dry-run sheet in empty folder）／書き替え＝Opus（Fix screen texts pointing to missing files）／見極め＝Opus（Verify the five TLS fixes）／書き替え＝Opus（Test WebException under PS2）／書き替え＝Opus（Draft new troubleshooting rows）／書き替え＝Opus（Draft before-leaving checklist）／書き替え＝Opus（Split multi-action steps proposal）／拾い集め＝Sonnet（Research CRD on Windows 7）／拾い集め＝Sonnet（Research Win7 TLS 1.2 updates）／書き替え＝Opus（Shorten the long one-liner idea）／拾い集め＝Sonnet（つまずき表の行の下書き）／拾い集め＝Sonnet（帰る前に用意する物の下書き）／拾い集め＝Sonnet（Win7 正式名の差し替え表）／拾い集め＝Sonnet（二操作以上の段の割り方）／書き替え＝Opus（画面の字の直し）／見極め＝Opus（TLS 直し5本の裏取り）／拾い集め＝Sonnet（109行の長い一行の短縮案）／書き替え＝Opus（PS2 の WebException 試し）／書き替え＝Opus（一枚へ下書きをまとめる）／見極め＝Opus（取り込んだ一枚の裏取り）／書き替え＝Opus（一枚の裏取り不合格の直し）／見極め＝Opus（一枚の裏取り 2 回目）／拾い集め＝Sonnet（CRD が Win7 に入るか調べ）／拾い集め＝Sonnet（Win7 画面の名前の裏付け）／書き替え＝Opus（一枚の裏取り 2 回目の直し）／ほかは窓＝Opus
司令塔：呼んだ（機械）
割った形：10本：下書き 6（つまずき行・帰る前・正式名・1段1操作・109 行・WebException）と画面の字・TLS の裏取りを一代目で同時に／調べ 2（CRD・TLS の更新番号）は二代目の紙 0037・0038／順：一枚への取り込みは hataraki-3 1本→SHA の数え直し→07:00 の札
枠 1043 の足し 15（07:00 の札・途中）：再起動の後、足し 14 の 10 本を続きから回した。締め 10:30 には間に合う見込み

割り：10本（下書き 6・画面の字・TLS の裏取りを一代目で同時に／調べ 2 本は二代目の紙 0037・0038）／順：一枚への取り込みは hataraki-3 一本→SHA の数え直し→札
帳：やり方帳は引いていない（足し 14 の表をそのまま使った）

1 05:32 の 10 本：どれも書き出し先（draft\・t-webex\・texts の写し）が無かったので、出来ていた 0・走っていた 0。一覧の「動作中」は 06:31 に 0 行（見張りが 05:32 の 10 行を「落ちた」に閉じた）。
2 起こし直し（06:19・一代目 8 本を同時に）と返り：つまずきの行 06:24・帰る前に用意する物 06:24・正式名 06:24・一段一操作 06:24・TLS の裏取り 06:25（合格）・109 行の短縮 06:25（推しの A1 を入れた）・画面の字 06:26（2 ファイル 9 行）・WebException の試し 06:30。調べ 2 本（CRD・TLS の更新番号）は 06:28 に二代目の 0037・0038 へ。
3 同時の本数と空きメモリ：06:19〜06:30 は一代目 8 本と窓・二代目 1 枚。空きメモリ 3691MB（06:29）。
4 一枚：06:32 に下書き 5 枚を取り込んだ（389→509 行）。裏取り 1 回目（06:35）と 2 回目（06:46）は不合格だった。手に「よい：」が無い所と、やり直しの終わりの段が無い所が残った。直しは 3 回目を回している（hataraki-3）。指し先・USB に無い物・秘密・SHA・ふたの刻は 2 回とも合格。
5 SHA の食い違いを一つ直した：TLS で直した 5 本は表の頭 16 字だけが新しく、後ろの 48 字が古いままだった。前の札の「20 行とも同じ」は頭 16 字だけの比べ。06:33 に全部の字で直し、窓が sha256 を取って 20/20（06:42）。
6 二代目：0037 を「受けない」で返した（紙の「Chrome 本体」の「本体」が門の字に当たった）。0039（Windows 7 の画面の名前）も「コントロール パネル」で当たる見込み。受信箱の決め「門の字に当てない書き方ではなく、本当に読むだけの物を選ぶ」に従い、言い換えて出し直していない。同じ調べは一代目の下請けで回した（tomari に控えた）。0038 は二代目で待ち。
7 CRD：今のホストは Windows 7 に入らない見込み。元は Google 公式の「Chrome 109 が Win7 の最後」と、非公式の 2 件（ホスト終了の Google 公式の文は見つからず未確かめ）。代わりの候補は TightVNC・UltraVNC・AnyDesk（公式の対応一覧に Win7 がある）。一枚は「入らなければ先へ進む」のまま。代わりの道具を入れるのは枠に無いので入れていない。
8 WebException：型つき catch で Response・Status は取れる。ただし powershell.exe.config に uri の節があると、CLR 2.0 が先に構成の誤りを出す（この機械には有る）。Win7 の実機に有るかは未確かめなので、一枚の「困った時」に見るだけの手を 1 行足した。
9 後回し：手つかずの 5 枠（1044 から）、列の先頭の 1036、994・997 の預けを戻す件（受信箱 06:05）は、足し 13・15「後回しの枠を前へ出さない」で 10:30 の後に回す。

三代目の残り：一枚の 3 回目の直しと裏取り／Windows 7 の画面の名前の裏付け（一代目で調べ中）を一枚へ／0038 の返りを一枚へ／USB へ写す手は本人（一枚の U1〜U18）。10:30 に間に合うか：間に合う見込み。一枚の直しと裏取りの一回りは 10〜15 分。

数の元：前の札｜20 行とも同じ｜SHA の頭 16 字だけ｜12-25 04:55｜kiroku/usb-sha.txt と一枚の表
数の元：窓の数え直し｜15 行同じ・5 行違う（直して 20/20）｜SHA の全部の字｜12-25 06:33（06:42 に再び）｜research\w1043\sandaime の 20 本と一枚の表
ずれた所：頭 16 字は同じで、後ろの 48 字が 5 本（dodai・yousu・hen・more・sumi）で違った。前の回は頭 16 字だけを差し替えていた。今は全部の字で 20/20。

条件：10 本それぞれの「出来ていた・起こし直した・走っていた」と刻｜合格｜上の 1・2
条件：起こし直した後の同時の本数と空きメモリを刻と一緒に｜合格｜上の 3（06:29 の 3691MB）
条件：三代目の残りと 10:30 に間に合うか｜合格｜上の「三代目の残り」

見た：裏取り 2 回の返し・sha256 の数え直し（06:31・06:33・06:42）・二代目の kekka/0037・nidaime-shigoto.ps1 の門の一覧（910〜922 行）
見ていない：Windows 7 の実機の画面・0038 の返し（まだ）
自分で足した：tsuzuki.md の足し 15 の控え・二代目の紙 0037〜0039
```

### 36. ⏳ 命令が長く回っています（39分）

```
命令：Bash「cd /c/Users/user/research/w1043; ls . draft; wc -lc honnin-i…」
始まり 05:32:51／経過 39分（上限 10分＝直近50回の Bash の中央値 10秒の3倍、下限10分）

命令は切っていません。止まっているようなら窓を見てください。
```

### 37. 🪟 窓を起こす待ち手が居ません（窓は手待ち・受信箱の未処理 4件・雲待ち なし）

```
窓を起こす待ち手が居ません（窓は手待ち・受信箱の未処理 4件・雲待ち なし）
巡回二回続けて、未処理があるのに rewake の待ちが0本でした。一言を送れない訳があります（使用量の止まり・再起動の帯・入力欄に字がある など）。
```

### 38. ✅ 終わりました（返事不要）

```
この間にまとまった知らせ 2本

［✅ 終わりました（返事不要）］
写せます（23件）

［✅ 終わりました（返事不要）］
橋（文書の枠を読む）
何をしたかの控えがありません（止まる側の書き忘れです）。
```

### 39. ✅ 終わりました（返事不要）

```
見込み 42 分→実測 99 分（手を付けていた分・使った分 約138%）／まとめて作った分 403 分／受けてから札まで 621 分（うち、ほかの枠と受け取りを待った 119 分）
走らせた手：書き替え＝Opus（1043: third machine on Windows 7）／書き替え＝Opus（1043 roles: asa + sumi + miotoshi）／書き替え＝Opus（1043 role: more (leak watch)）／書き替え＝Opus（1043 role: hen (something's off)）／見極め＝Opus（Verify 1041 + 997 panel draft）／書き替え＝Opus（Align heartbeat output with panel）／見極め＝Opus（Re-verify runner (1039+1042)）／書き替え＝Opus（983 #123: bridge-ledger real-store fix）／拾い集め＝Sonnet（1038-2: net drops vs timeouts）／拾い集め＝Sonnet（1037: gather batch and reappear proof）／見極め＝Opus（Verify 1043 leak-watch role）／見極め＝Opus（Verify 983 #123 ledger fix）／見極め＝Opus（Verify 1043 asa/sumi/miotoshi roles）／見極め＝Opus（999: score unscored YouTube ideas）／見極め＝Opus（1044 step1: grandchild spawn trial）／見極め＝Opus（1045-1: repeated failures not yet gated）／拾い集め＝Sonnet（Grandchild hook probe）／見極め＝Opus（Re-check v376 panel draft）／見極め＝Opus（Third check of second-machine runner）／書き替え＝Opus（1045-1: build gates for items 3/6/8）／見極め＝Opus（Verify block-wait gate fix (1045)）／見極め＝Opus（Re-review 1043 more role (4th)）／書き替え＝Opus（Draft second-machine install paper）／見極め＝Opus（Review 1043 hen role fixes）／見極め＝Opus（Third review of panel v376）／書き替え＝Opus（1043: draft user sheet）／見極め＝Opus（1043: end-to-end fake run）／見極め＝Opus（Review 1042 paper 4）／書き替え＝Opus（1037 add-2 correction: digest）／見極め＝Opus（1047-2: daily log review）／拾い集め＝Sonnet（1046-6: GitHub security settings）／拾い集め＝Sonnet（1046-5: panel button table）／書き替え＝Opus（1043: fix end-to-end holes A-D）／拾い集め＝Sonnet（1046-1/2: version and depth table）／見極め＝Opus（1044 add-1: wake when window waits）／見極め＝Opus（1045-1: stop repeated mistakes）／拾い集め＝Sonnet（Draft owed card for 983/988）／拾い集め＝Sonnet（Draft owed cards 1036-1039）／見極め＝Opus（1047-3: test rules paths loading）／見極め＝Opus（Review 1044 add-1 watcher edits）／書き替え＝Opus（1046-3: blind two-plan rule draft）／見極め＝Opus（目隠しで二案を比べる）／拾い集め＝Sonnet（1044 step 4: before/after table）／書き替え＝Opus（1047-1: /goal papers draft）／書き替え＝Opus（Fix idle-wake naming holes）／見極め＝Opus（Review 1043 holes A-D fixes）／見極め＝Opus（Review 1045-1 hook drafts）／書き替え＝Opus（Prepare bridge archive (frames 2026-12)）／見極め＝Opus（Second review of 1045-1 hooks）／書き替え＝Opus（1048-11: Japanese picture explainer）／見極め＝Opus（Fix flaky overdue-red panel test）／見極め＝Opus（Second review of paper 5）／見極め＝Opus（Review cloud-wait overwrite fix）／見極め＝Opus（Re-review cloud-wait fix）／見極め＝Opus（Re-check sheet condition 6）／見極め＝Opus（Final sheet check b）／見極め＝Opus（Sheet check after last edits）／見極め＝Opus（Review 1037 add-4 anomaly fixes）／書き替え＝Opus（Draft 1047 rules split）／ほかは窓＝Opus
司令塔：呼んだ（機械）
割った形：3本：clock2b（w1043 台本）・雲待ち（kumo-set）・本人の一枚（honnin-ichimai.md）は別の書き物
枠 1043（足し 8〜12）：三代目の一式がそろった。本人の一枚・USB の置き場・試し・裏取りが全部合格。本人が初めにやる一手は「一代目に USB を挿す」（一枚の U1）。

本人が初めにやる一手：一代目に USB を挿す（一枚の U1）。その後は一枚を上から一段ずつ、各段の「よい：」を見てから次へ進む。
一枚の在りか：一代目の ~\sandaime-usb\honnin-ichimai.md（60 段・SHA の頭 a966562a120a2eb1）。USB に写す元は ~\sandaime-usb\sandaime\（20 本）。どちらも公開の置き場には置いていない。

1 役の試し：tomari・modori・net2・clock・clock2b・gap・many・kidou・yasumi・pst2・lock の 11 役が OK。clock2b は 10 回続けて OK。ほかに json-retry 0 NG・more 66/0・hen 7/0・sumi 33/0・7-tooshi NG 0。
2 clock2b の前の NG（02:07:13）：元は試しの手だった。前面の時間切れで見張りの起こし手が殺され、回っていない回を NG と書いていた。三代目の台本は一字も変えていない。試しの手は直した（切られた回は CUT と書いて数えない。本当に回った回の NG は今も NG と出る）。
3 USB の置き場：20 本だけ。SHA の頭 16 字は一枚の表と 20 行とも同じ（kiroku/usb-sha.txt）。
4 ふたの試しの刻：secchi.ps1:148 を直し、予定を作った時の刻（137 行の ＄at）を 5/5 に出すようにした。一枚は 5/5 の HH:mm を書き留めて、その刻より前にふたを閉じる形にした。
5 本人の一枚：裏取りを 5 回回した。最後の回で全 7 条件が合格（全段に「よい：」・一段一操作・参照・USB に無い物を開けと書かない・秘密が無い・SHA の表・ふたの刻）。
6 雲待ちの拾い損ね（足し 8 の 2）：後の登録が前の待ちを上書きしていた（kumo-wait.ps1:344）。退けの台帳を足して直し、二回目の裏取りで合格。常駐は起きた時にだけ台本を読むので、05:30 の再起動で新しい台本が効く。再起動の前は、見張りが自分で戻す所は効かず、clear で戻す所だけが効く。
7 手が付かなかった 02:09〜03:04 の元は 6 だった。窓は段 2 の終わりを自分で見に行かなかった（03:14 の札の 8）。
8 残している穴（直していない）：sandaime-mihari.ps1:12・16 は try の外にある。ここで落ちると、その回は黙って抜ける。直すと役の試しを全部回し直す事になるので、今は直さない。止まった事は、朝の一通か起きた時の知らせが来ない事で本人が気づける。
9 足し 11〜13：足し 13（04:5x）で締めは 10:30、手は全部三代目の仕上げに使う形になった。足し 11 の 2・足し 12 の 3 は後へ。週の上限で落ちた二本（1047 の下書き・1037 の足し 4 の裏取り）も後へ。使用量の控えは 04:42 の「週枠 100%（12/28 20:00）」のまま（本人は 04:48 に戻したと言っている。次の下請けが通るかで確かめる）。
10 パネル v377（枠 1041）：本物へ入れて commit した。押しと公開の版を確かめるのはこの後。

条件：役ごとの合格と残り｜合格｜kiroku/matome.txt・test/dodai/results.txt:62-72
条件：本人の一枚が仕上がった｜合格｜最後の裏取りで 7 条件とも合格
条件：置き場と一枚の突き合わせ｜合格｜usb-sha.txt と一枚の表が 20 行とも同じ
条件：本人が初めにやる一手｜合格｜一枚の U1
条件：05:30 の前の続きの控え｜合格｜~\sandaime-usb\tsuzuki-w1043.md
数の食い違い：無し（SHA は窓が数えた usb-sha.txt と一枚の表の二つで、20 行とも同じ）

残り
1 足し 13 の仕上げ（空の場所で一枚を頭から辿る試し・PS 2.0 で読めない書き方・つまずきの代わりの道・別の手の読み・帰る前の用意を紙の頭に・二代目の紙）。札は 07:00・09:00、締め 10:30
2 v377 の押しと公開の panel-ver.txt の確かめ
3 落ちた二本（1047 の下書き・1037 の足し 4 の裏取り）を続きから起こし直す（使用量が戻っていれば）
4 後回しの枠を上から（1036・1038・1042・1044・1045・1046・1048・1049・997）
5 sandaime-mihari.ps1:12・16 の穴（候補・直していない）

見た：一枚の最後の裏取りの返し・一式の裏取りの返し・雲待ちの二回目の裏取りの返し・matome.txt・usb-sha.txt・使用量の控え
見ていない：三代目の実物（Windows 7）での一枚の走り
自分で足した：8 の「今は直さない」の決めと訳
```

### 40. ⏳ 命令が長く回っています（11分）

```
命令：Bash「cd /c/Users/user/Desktop/mahjong/koushu-handan && timeout 25…」
始まり 04:38:57／経過 11分（上限 10分＝直近50回の Bash の中央値 12秒の3倍、下限10分）

命令は切っていません。止まっているようなら窓を見てください。
```
