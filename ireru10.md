# 二代目へ入れる物 その10（枠 1144 頼み2：一代目と二代目が互いに見て、戻らなければ「印を直す」を送る）

この紙は、二代目の対話の窓の Claude が、枝 nidaime の根に置かれた `ireru10.md` を読んで、段 0 から順にする。この窓は、この紙のどの段でも自分の窓・claude・cmd を止めない・閉じない。本人が打つ物は、この紙を読ませる一行だけ。

書いた刻：2026-12-28（枠 1144）。この紙は二代目のパソコン（machine-role が second）だけの物。

**どの段も、合わなければ何も変えずに、訳を `kekka/ireru10.md` に書いて止める。**

## 中身（これだけ）

順番は「30 分止まる → 再起動（その9 の ClaudeNidaimeJibunSaiki）→ それでも戻らない → もう一台が『印を直す』を送る」。この紙で入れるのは最後の所だけ。
- 二代目は一代目を見る：GitHub の枝 main の一番新しい commit が 60 分より古ければ、枝 nidaime に `shirushi/naoshi-ichi.txt` を一つ書く（一つの黙りにつき一度だけ）。
- 二代目は自分宛ての `shirushi/naoshi-ni.txt` を読む。新しい物が来たら、手元の koushu-state の写しの `.git/refs/heads/main` と `.git/refs/remotes/origin/main` のうち、40 字の一行になっていない物だけを、GitHub の main と同じ commit に書き戻す（壊れた物の写しを先に横に置く）。ほかは何も変えない・止めない・起こさない・押さない。
- GitHub を読む・書くのは `gh api` だけ。何か送った・直した・読めなかった時だけ `~/.claude/shirushi-naoshi.log` に一行。
- 台本は一代目と同じ `shirushi-naoshi.ps1`。二代目は `-Me ni` で毎分回す。

## 守る事

- その4〜その9 の「守る事」を全部そのまま守る（一代目の設定・受信箱・橋に触らない／許し・門・見張り・鉤・Defender・settings.json を変えない／この窓を閉じない・claude-loop.cmd を直に走らせない／名・鍵・番地を出さない／書くのは枝 nidaime の `kekka/` だけ／写しを取る・消さない／断られた命令はやり直さず書く／一つの命令は 1 分以内）。
- 予定の仕事を変えないの例外は、段 4 で新しい仕事 ClaudeNidaimeShirushiNaoshi を一つ作る事だけ（その9 の ClaudeNidaimeJibunSaiki も、ほかの仕事も一つも変えない）。
- 合言葉・パスワード・サインインの設定には触れない。仕事は今サインインしている本人の名で、LogonType は Interactive・RunLevel Limited。
- koushu-state の写しには、この紙では何も書かない（読むだけ）。書き戻すのは、後で「印を直す」が届いた時の台本だけ。
- するのは下の 0〜5 だけ。

## 0 役の確かめ

その4 の段 0 と同じ（`second` でなければ、また `role.ps1` が無ければ、何もせず終わる）。

## 1 koushu-state の手元の写しがあるかを読む（読むだけ）

```
$cand = @("$env:USERPROFILE\Desktop\mahjong\koushu-state", "$env:USERPROFILE\koushu-state")
$cand += @(Get-ChildItem $env:USERPROFILE -Directory -Filter koushu-state -Recurse -Depth 3 -ErrorAction SilentlyContinue | ForEach-Object { $_.FullName })
$cand | Select-Object -Unique | ForEach-Object { $_ + ' git=' + (Test-Path (Join-Path $_ '.git\refs')) }
```

`git=True` の物が一つなら、それを `$repo` とする。二つ以上なら、一番上の物を取り、ほかも結果に書く。一つも無ければ `$repo = "$env:USERPROFILE\Desktop\mahjong\koushu-state"`（無い場所）とし、「写し無し：受けて直す側は空回り、送る側だけ働く」と結果に書いて先へ進む（写しを作らない・clone しない）。

結果には、道を `~` で書く（家の道をそのまま書かない）。

## 2 枝から台本を下ろして確かめる

同じ名の仕事がもう在れば、何も変えずに State だけ控えて段 5 へ（作り直さない・消さない）：

```
Get-ScheduledTask -TaskName ClaudeNidaimeShirushiNaoshi -ErrorAction SilentlyContinue | Select TaskName,State
```

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| shirushi-naoshi.ps1 | `shirushi-naoshi-w1144.ps1` | `97ADA18BB0666DFAD29DDE884F8372BBF4C8839B78179464FBF0EBA21528D01F` |

```
$c = "$env:USERPROFILE\.claude"
$b = gh api "repos/kfsr148-art/koushu-state/contents/shirushi-naoshi-w1144.ps1`?ref=nidaime" --jq .content
if ($LASTEXITCODE -ne 0) { throw 'get failed' }
[IO.File]::WriteAllBytes("$c\shirushi-naoshi.ps1.new", [Convert]::FromBase64String((($b -join '') -replace '\s','')))
(Get-FileHash "$c\shirushi-naoshi.ps1.new" -Algorithm SHA256).Hash
$null = [scriptblock]::Create((Get-Content -Raw "$c\shirushi-naoshi.ps1.new")); 'syntax ok'
```

SHA が表と違えば置かず、頭 16 字を結果に書いて止める（`.new` は残す）。合えば置く（`shirushi-naoshi.ps1` が既に在れば上書きせず止める）：

```
$c = "$env:USERPROFILE\.claude"
if (-not (Test-Path "$c\shirushi-naoshi.ps1")) { Move-Item "$c\shirushi-naoshi.ps1.new" "$c\shirushi-naoshi.ps1"; 'placed' } else { 'already there: not placed' }
```

## 3 手で一回走らせる

```
$c = "$env:USERPROFILE\.claude"
$t0 = Get-Date
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$c\shirushi-naoshi.ps1" -Me ni -Repo $repo
'sec ' + [int]((Get-Date) - $t0).TotalSeconds
```

本物の走りなので、一代目の main が 60 分より古ければ、ここで一度だけ `shirushi/naoshi-ichi.txt` を送る（それで正しい）。何も出なければ「一代目は新しい・自分宛ては無い」で、それも正しい。出た行（Fuse 通し）と秒を控える。`wakaranai` なら結果に書いて止める。1 分を超えたら止めずに秒を結果に書く。

## 4 毎分の仕事を作る

```
$c = "$env:USERPROFILE\.claude"
$ps = "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe"
$arg = '-NoProfile -ExecutionPolicy Bypass -File "' + "$c\shirushi-naoshi.ps1" + '" -Me ni -Repo "' + $repo + '"'
if (Test-Path "$c\run-hidden.vbs") {
  $act = New-ScheduledTaskAction -Execute "$env:SystemRoot\System32\wscript.exe" -Argument ('//B //Nologo "' + "$c\run-hidden.vbs" + '" "' + $ps + '" ' + $arg)
} else {
  $act = New-ScheduledTaskAction -Execute $ps -Argument $arg
}
$tr = New-ScheduledTaskTrigger -Once -At (Get-Date).Date -RepetitionInterval (New-TimeSpan -Minutes 1) -RepetitionDuration (New-TimeSpan -Days 3650)
$set = New-ScheduledTaskSettingsSet -MultipleInstances IgnoreNew -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Minutes 5)
$pr = New-ScheduledTaskPrincipal -UserId ([Security.Principal.WindowsIdentity]::GetCurrent().Name) -LogonType Interactive -RunLevel Limited
Register-ScheduledTask -TaskName ClaudeNidaimeShirushiNaoshi -Action $act -Trigger $tr -Settings $set -Principal $pr -Description 'w1144: watch the first machine; send fix-the-mark once when it stays silent; fix own broken refs when asked.' | Out-Null
$t = Get-ScheduledTask -TaskName ClaudeNidaimeShirushiNaoshi
'State ' + $t.State
'Every ' + $t.Triggers[0].Repetition.Interval
'Logon ' + $t.Principal.LogonType + ' / ' + $t.Principal.RunLevel
'Args ' + ($t.Actions[0].Arguments -replace [regex]::Escape($env:USERPROFILE), '~')
```

管理者が要ると出たら、やり直さず、出た字（Fuse 通し）を結果に書いて止める。

## 5 結果を書く

`kekka/ireru10.md` に、段ごとに一行：段 1 の写しの道（`~` で）と git=True/False／段 2 の SHA の頭 16 字と置いたか／段 3 の出た行と秒／段 4 の State・Every・Logon・Args。2 分後に `Get-ScheduledTaskInfo -TaskName ClaudeNidaimeShirushiNaoshi` の LastTaskResult と、`shirushi-naoshi.log` が在れば最後の一行（Fuse 通し）も足す。枝 nidaime へ押すのは今までの紙と同じ道で。

## 戻す（本人が言った時だけ）

```
Disable-ScheduledTask -TaskName ClaudeNidaimeShirushiNaoshi
```

台本と仕事と log は消さない。送った「印を直す」の紙（`shirushi/naoshi-ichi.txt`）も消さない。
