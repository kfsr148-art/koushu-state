# 二代目へ入れる物 その9（枠 1142 足し10・足し12：30分止まったら、その一台だけ再起動）

この紙は、二代目の対話の窓の Claude が、枝 nidaime の根に置かれた `ireru9.md` を読んで、段 0 から順にする。この窓は、この紙のどの段でも自分の窓・claude・cmd を止めない・閉じない。本人が打つ物は、この紙を読ませる一行だけ。

書いた刻：2026-12-28（枠 1142）。この紙は二代目のパソコン（machine-role が second）だけの物。

**どの段も、合わなければ何も変えずに、訳を `kekka/ireru9.md` に書いて止める。**

## 中身（これだけ）

二代目の Claude Code が 30 分止まったら、二代目だけを再起動する。
- 止まった＝仕事が残っている（60 分以内に書かれた `iki/iki.json` の matsu が 1 以上か、`nidaime-shigoto.lock`・`nidaime-slot-*.lock` の中の pid が生きている）のに、`~/.claude/projects` の下の .jsonl（下請けの分も）が 30 分どれも書かれていない。
- 一つの止まりにつき一度だけ（落とした後は、jsonl がまた動くまで二度目は落とさない）。Windows が起きてから 30 分の間は落とさない。
- 仕事が無い時・読めない時は何もしない。
- 落とす時は `shutdown /r /t 60`。ほかは何も止めない・起こさない。使用量の上限で待っている間の扱いは足さない（今のまま）。

## 守る事

- その4〜その8 の「守る事」を全部そのまま守る（一代目の設定・受信箱・橋に触らない／許し・門・見張り・鉤・Defender・settings.json を変えない／この窓を閉じない・claude-loop.cmd を直に走らせない／名・鍵・番地を出さない／書くのは枝 nidaime の `kekka/` だけ／写しを取る・消さない／断られた命令はやり直さず書く／一つの命令は 1 分以内）。
- 予定の仕事を変えないの例外は、段 3 で新しい仕事 ClaudeNidaimeJibunSaiki を一つ作る事だけ（ほかの仕事は一つも変えない）。
- 合言葉・パスワード・サインインの設定には触れない。仕事は今サインインしている本人の名で、LogonType は Interactive・RunLevel Limited。
- するのは下の 0〜4 だけ。

## 0 役の確かめ

その4 の段 0 と同じ（`second` でなければ、また `role.ps1` が無ければ、何もせず終わる）。

## 1 枝から台本を下ろして確かめる

同じ名の仕事がもう在れば、何も変えずに State だけ控えて段 4 へ（作り直さない・消さない）：

```
Get-ScheduledTask -TaskName ClaudeNidaimeJibunSaiki -ErrorAction SilentlyContinue | Select TaskName,State
```

| 名 | 枝 nidaime の根の名 | SHA256 |
|---|---|---|
| nidaime-jibun-saiki.ps1 | `nidaime-jibun-saiki-w1142.ps1` | `09C8B3217BB3016379FE5B090D33F717CE017DE29F47D834859252A8AF8CB1AD` |

```
$c = "$env:USERPROFILE\.claude"
$b = gh api "repos/kfsr148-art/koushu-state/contents/nidaime-jibun-saiki-w1142.ps1`?ref=nidaime" --jq .content
if ($LASTEXITCODE -ne 0) { throw 'get failed' }
[IO.File]::WriteAllBytes("$c\nidaime-jibun-saiki.ps1.new", [Convert]::FromBase64String((($b -join '') -replace '\s','')))
(Get-FileHash "$c\nidaime-jibun-saiki.ps1.new" -Algorithm SHA256).Hash
$null = [scriptblock]::Create((Get-Content -Raw "$c\nidaime-jibun-saiki.ps1.new")); 'syntax ok'
```

SHA が表と違えば置かず、頭 16 字を結果に書いて止める（`.new` は残す）。合えば置く（`nidaime-jibun-saiki.ps1` が既に在れば上書きせず止める）：

```
$c = "$env:USERPROFILE\.claude"
if (-not (Test-Path "$c\nidaime-jibun-saiki.ps1")) { Move-Item "$c\nidaime-jibun-saiki.ps1.new" "$c\nidaime-jibun-saiki.ps1"; 'placed' } else { 'already there: not placed' }
```

## 2 空打ちを一回（本当には落とさない）

```
$c = "$env:USERPROFILE\.claude"
& powershell.exe -NoProfile -ExecutionPolicy Bypass -File "$c\nidaime-jibun-saiki.ps1" -Karauchi
```

出た一行の二つ目の欄（`ugoite-iru`・`shigoto-nashi`・`karauchi-saiki`・`sumi`・`okitate`・`yomenai` のどれか）を控える。`yomenai` なら三つ目の欄（Fuse 通し）を結果に書いて止める。`karauchi-saiki` でも本当には落ちない。

## 3 毎分の仕事を作る

```
$c = "$env:USERPROFILE\.claude"
$ps = "$env:SystemRoot\System32\WindowsPowerShell\v1.0\powershell.exe"
$arg = '-NoProfile -ExecutionPolicy Bypass -File "' + "$c\nidaime-jibun-saiki.ps1" + '"'
if (Test-Path "$c\run-hidden.vbs") {
  $act = New-ScheduledTaskAction -Execute "$env:SystemRoot\System32\wscript.exe" -Argument ('//B //Nologo "' + "$c\run-hidden.vbs" + '" "' + $ps + '" ' + $arg)
} else {
  $act = New-ScheduledTaskAction -Execute $ps -Argument $arg
}
$tr = New-ScheduledTaskTrigger -Once -At (Get-Date).Date -RepetitionInterval (New-TimeSpan -Minutes 1) -RepetitionDuration (New-TimeSpan -Days 3650)
$set = New-ScheduledTaskSettingsSet -MultipleInstances IgnoreNew -StartWhenAvailable -AllowStartIfOnBatteries -DontStopIfGoingOnBatteries -ExecutionTimeLimit (New-TimeSpan -Minutes 5)
$pr = New-ScheduledTaskPrincipal -UserId ([Security.Principal.WindowsIdentity]::GetCurrent().Name) -LogonType Interactive -RunLevel Limited
Register-ScheduledTask -TaskName ClaudeNidaimeJibunSaiki -Action $act -Trigger $tr -Settings $set -Principal $pr -Description 'w1142: restart the second machine when its own Claude Code has been stopped 30 min (once per stop).' | Out-Null
$t = Get-ScheduledTask -TaskName ClaudeNidaimeJibunSaiki
'State ' + $t.State
'Every ' + $t.Triggers[0].Repetition.Interval
'Logon ' + $t.Principal.LogonType + ' / ' + $t.Principal.RunLevel
```

管理者が要ると出たら、やり直さず、出た字（Fuse 通し）を結果に書いて止める。

## 4 結果を書く

`kekka/ireru9.md` に、段ごとに一行：段 1 の SHA の頭 16 字と置いたか／段 2 の二つ目の欄／段 3 の State・Every・Logon。2 分後に `nidaime-jibun-saiki.log` の最後の一行（Fuse 通し）も足す。枝 nidaime へ押すのは今までの紙と同じ道で。

## 戻す（本人が言った時だけ）

```
Disable-ScheduledTask -TaskName ClaudeNidaimeJibunSaiki
```

台本と仕事は消さない。
