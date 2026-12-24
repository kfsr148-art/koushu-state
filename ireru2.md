# 二代目へ入れる物（二代目の Claude Code が読む一枚）

書いた刻：2026-12-24 09:2x（枠 1019）。この紙は二代目のパソコン（machine-role が second）だけの物。
初めに `~/.claude/machine-role.txt` の初めの語が `second` かを確かめる。second でなければ何もせず終わる。

## 守る事

- するのは下の 0〜5 だけ。気づいた事は直さず、結果の紙に書く。
- 鈴（枝 senko）・main・koushu-handan・koushu-voice・research には押さない。書くのは koushu-state の枝 nidaime の `kekka/` だけで、`gh api` の contents で一枚ずつ載せる（手元の置き場の枝は替えない）。
- 許し・門・見張り・鉤・Defender・settings.json を変えない。止めた 4 本（ClaudeShadowRun・ClaudeDailyReboot・ClaudeEdgeSweep・ClaudeSweepChecks）は止めたまま。
- 書き替える前に、同じ場所へ写し（`.bak-20261224b`）を取る。消す物は無い。
- 鍵・合い言葉・トークン・知らせの名・番地・本体の続き番号（シリアル）を、画面にも結果の紙にも出さない。結果の紙は公開の場所に載る。使う人の名は書かず、`~` で書く。
- 確かめていない事を「済み」と書かない。読めない所は「読めない」と書く。見込みで埋めない。
- パソコンを再起動しない。claude-loop.cmd を自分で走らせない（窓が二つになる）。

## 0 仮の形（tsugi.md）を終わらせる（一番初め・枠 1020）

今この会話は、枝 nidaime の `tsugi.md`（仮の形）の「2 分おきに shigoto/ を見る裏の台本」で待っているかもしれない。下の 4 の予定の仕事 ClaudeNidaime が入ると、仮の形と同じ紙を二つが同時に取りうるので、先に仮の形を終わらせる。

1. この会話で立てた裏の台本（2 分おきに shigoto/ を見る物）があれば、この会話の道具で止める。止めるのはこの会話で立てた物だけ。ほかの命令や常駐には触らない。
2. これから先は tsugi.md の回し方をしない（新しい紙を待たない・裏の台本を立て直さない）。紙を取るのは nidaime-shigoto.ps1 だけになる。
3. 今 tsugi.md の形で回している紙があれば、それを終えて kekka/ に載せてから 1 へ進む。途中で止めない。
4. ここで一度画面に「0 済み（仮の形を終わらせた）」と書く。tsugi.md は消さない・書き替えない（一代目が片づける）。

## 1 このパソコンの大きさを読む（読むだけ・一番初め）

何も変えずに、次を読み、`kekka/ireru2-1-spec.md` に書いて載せる（`kekka/0001-spec.md` が既に在れば、それと食い違う所だけ書き足す）。

1. CPU：型番・コアの数・同時に走る数（`Get-CimInstance Win32_Processor | Select Name,NumberOfCores,NumberOfLogicalProcessors`）。
2. メモリ：全部の大きさと今の空き（`Get-CimInstance Win32_OperatingSystem | Select TotalVisibleMemorySize,FreePhysicalMemory`、KB を GB に直す）。
3. ディスク：種類（`Get-PhysicalDisk | Select FriendlyName,MediaType,BusType,Size`）と、C の大きさと空き（`Get-Volume -DriveLetter C | Select Size,SizeRemaining`）。
4. 今の刻（`Get-Date -Format 'yyyy-MM-dd HH:mm'`）。

ここで一度画面に「1 済み」と書く。2 から先はこの数を見てから決めるので、メモリの空きが 1GB を切っていたら 2〜5 をせず、そう結果に書いて終わる。

## 2 仕事を取る台本を置く

1. 枝 nidaime に在る `nidaime-shigoto.ps1` を `~/.claude/nidaime-shigoto.ps1` へ下ろす：
   `gh api "repos/kfsr148-art/koushu-state/contents/nidaime-shigoto.ps1?ref=nidaime" -H "Accept: application/vnd.github.raw" > ~/.claude/nidaime-shigoto.ps1`
   （PowerShell の `>` は UTF-16 にするので、Bash で下ろすか、`Out-File -Encoding ascii` で書く。台本は ASCII だけ。）
2. 下ろした物の SHA256 を、枝の物と比べて同じなのを見る。
3. 中身を読む。する事は：役が second の時だけ、`shigoto/` の新しい紙を一枚取り、`claude -p --permission-mode auto` で回し、結果を `kekka/<同じ名>` に載せる。新しい紙が無ければ claude を起こさない。同じ紙は二度回さない（`~/.claude/nidaime-done.txt` に先に名を書く）。落ちたら「落ちた」と書く。本体・パネル・push・stable を名指す紙は受けない。
4. 構文を見る：`powershell -NoProfile -Command "$null = [scriptblock]::Create((Get-Content -Raw ~/.claude/nidaime-shigoto.ps1))"` が何も出さずに通る事。

## 3 遠隔の名を koushu-nidaime に分ける

スマホの Code の一覧で二台を見分けるため。名を決めているのは `~/.claude/claude-loop.cmd` の `call "%CLAUDE_EXE%" … --remote-control koushu-handan "%BOOT_PROMPT%"` の一行だけ（ClaudeCodeAtLogon も ClaudeRevive もこの台本を起こすだけで、名は持たない）。

1. `~/.claude/claude-loop.cmd` を `claude-loop.cmd.bak-20261224b` へ写す。
2. `if not defined LOOP_TAG set "LOOP_TAG=koushu"` の行のすぐ下に、次の 6 行を足す（ASCII だけ・改行は CRLF のまま）：

```
rem   * W1019 (2026-12-24): Remote Control name per machine. machine-role.txt first word 'second'
rem     -> koushu-nidaime (so the phone's Code list tells the two apart). missing/other -> koushu-handan.
set "ROLE1="
if exist "%USERPROFILE%\.claude\machine-role.txt" for /f "usebackq tokens=1" %%r in ("%USERPROFILE%\.claude\machine-role.txt") do if not defined ROLE1 set "ROLE1=%%r"
if not defined RC_NAME if /i "%ROLE1%"=="second" set "RC_NAME=koushu-nidaime"
if not defined RC_NAME set "RC_NAME=koushu-handan"
```

3. `if not defined BOOT_PROMPT set "BOOT_PROMPT=boot: read …` の行のすぐ上に、次の 2 行を足す（二代目は一代目の受信箱を取らない）：

```
rem   * W1019: the second machine must not take the first machine's inbox.
if not defined BOOT_PROMPT if /i "%ROLE1%"=="second" set "BOOT_PROMPT=boot: this is the second machine (koushu-nidaime). do not read inbox.txt or the bridge. wait for the user."
```

4. `--remote-control koushu-handan` を `--remote-control %RC_NAME%` に替える。ほかの行は変えない。
5. 確かめ：台本が ASCII だけで CRLF のままな事。足した 4 行（set と if の行）だけを写した小さな .cmd を作り、`echo %RC_NAME%` が `koushu-nidaime` を出す事。claude-loop.cmd そのものは走らせない。名が効くのは、次に claude-loop.cmd が起きた時から（今の `claude --rc` の窓は閉じない）。

## 4 予定の仕事を一本足す

名は `ClaudeNidaime`。10 分おきに一度、窓を出さずに台本を回す。前のが走っている間は重ねない（IgnoreNew）。

```
$a = New-ScheduledTaskAction -Execute "$env:WINDIR\System32\wscript.exe" -Argument ('//B //Nologo "' + $env:USERPROFILE + '\.claude\run-hidden.vbs" "' + $env:WINDIR + '\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "' + $env:USERPROFILE + '\.claude\nidaime-shigoto.ps1"')
$t = New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(2) -RepetitionInterval (New-TimeSpan -Minutes 10)
$s = New-ScheduledTaskSettingsSet -MultipleInstances IgnoreNew -ExecutionTimeLimit (New-TimeSpan -Minutes 30) -StartWhenAvailable
Register-ScheduledTask -TaskName ClaudeNidaime -Action $a -Trigger $t -Settings $s
```

`run-hidden.vbs` が `~/.claude` に無ければ、足さずに止めて結果に書く。管理者が要ると断られたら、そこで止めて結果に書く（やり直さない・別の道で足さない）。

## 5 一度だけ回して見る・結果を書く

1. `~/.claude/nidaime-shigoto.ps1` を手で一度だけ回す（予定の仕事を待たない）。新しい紙が在れば一枚だけ回るので、終わるまで待つ（20 分で切れる）。
2. `~/.claude/nidaime-shigoto.log` の終わりの行と、`kekka/` に載った紙の名を見る。
3. 結果を `kekka/ireru2.md` 一枚に書いて載せる。中身は：書いた刻、0〜5 それぞれ「済み／まだ／分からん」、見た物、残り。
4. 画面には、0〜5 が済んだかだけを短く日本語で書いて終わる。続きの仕事は始めない（あとは ClaudeNidaime が紙を取る）。
