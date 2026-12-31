# kekka 2002-ichi-hatarakite.md

2026-12-31 14:18 / machine: second

済み

紙 2002 は全部済み、main に入りました。一代目は「ireru28 の後の家」のときだけ、二代目と同じ字の働き手の台本八つを入れます。二台の違いは設定 `hataraki-dai.json` だけです。試しは全部、写しの家・写しの倉・写しの列で回しました。

## 変えた物（`w2002-ichi/`・本体と画面は変えていないので版は上げていない）
- **二代目の今の字そのままの六つ**：
  - `sagyouba.ps1` 5d89ea48
  - `kami-in.js` 29b3a627
  - `kami-matsu.js` eba81d5f
  - `kensan.js` 93f1d020
  - `nidaime-iki.ps1` 0a3ff4ce
  - この台の `~/.claude` と一字も違わないのを見てから使った（読んだだけ）。
- **二代目の字に足しただけの二つ**（消した行は 0。差分は `sabun/`）：
  - `ato/nidaime-shigoto.ps1` aab9d16c：Test-Yuzuri を足した。
  - `ato/hataraki-dai.ps1` 67dd34c0：`yuzuruSec` を読む行を足した。
- **一代目が取りすぎない形（する事 3）**：今の台本には無かったので足しました。
  - 決めは一つ：一代目は、紙を初めて見てから `yuzuruSec` 秒（一代目は 600、二代目は 0＝前と同じ）は取らずに二代目へ譲ります。
  - 二代目に空きが在れば、二代目が数分で取るので一代目には回りません。二代目が止まっているか全員働いている時だけ、紙が残って一代目が取ります。
  - 空きの数を二代目の生きている札から読む案もありましたが、札が古いと読めず、形が変わると止まるので、この形を選びました。
- **設定** `dai-ichidai.json` e67ffa60：前の字に `"yuzuruSec": 600` を一行足しました。
- **入れる台本** `ireru29.ps1`（ireru28 と同じ作り）：
  - ireru28 の後の家だけを受けます。知らない字が一つでも在れば何も変えません。
  - 要る物（kakari.js・jou.js・secret-gate.js・run-hidden.vbs・claude・node・gh・git）が無ければ、名を書いて止まります。
  - 途中で落ちたら全部戻します。前に無かった物は消さずに `backup-w2002-<刻>\atokara\` へ移します。
  - `-Modosu`（戻す）と `-Ninzuu`（人数）があります。settings.json と予定表は触りません。

## 試し（する事 4・同）
- **入れる台本（一代目の家の写し）**：17 通り全部思った通りでした。入る・二度入れる・戻る（一バイトまで同じに戻る）・指紋違い・要る物が無い・途中で落ちる三通りを含みます。
- **一枚を取って仕上げる・16 人同時**：入れた家の回し手そのもの（一代目 4 人）と、二代目の今の字（12 人）を、同じ紙の列で回しました。

| 回 | 結果 |
|---|---|
| 16 人同時 一回目 | 16 枚とも済み・二重に取った紙 0・失われた変更 0（二代目 12・一代目 4） |
| 16 人同時 二回目 | 同上。一代目の 1 枚目は、二代目が 12 枚取った後だった |
| 二代目に空きが在る（紙 6 枚） | 一代目は 0 枚 |
| 二代目が止まっている（紙 4 枚） | 一代目が待った後に 4 枚とも取った |

- 試しの間だけ `yuzuruSec` を 600 から 20 秒に縮めました。600 秒のままの待ちと、本物の GitHub での取り合いは回していません。
- **無駄**：

| 回 | 一代目が待った回数 | 取り合いで見送った印 | 同じ台の中の取り合い | 書けなかった書き込み |
|---|---|---|---|---|
| 16 人 一回目 | 64 | 46 | 2 | 0 |
| 16 人 二回目 | 64 | 47 | 1 | 0 |
| 空きが在る | 30 | 59 | 4 | 0 |
| 止まっている | 24 | 0 | 0 | 0 |

- 試しの中で直した物：
  - PowerShell は名の大小を分けないので、`$script:ninzuu` が引数の `-Ninzuu` を上書きしていました。名を替えました。
  - 試しの台本にも同じ取り違えがあり、止まった時と空きが在る時の一回目は、数は合っていたのに NG と出ていました。直してから二つとも回し直しました。

## 門
- (1) `core.hooksPath` は `.githooks` でした。
- (2) 変えた .js と parts は 0 なので、`node --check`・split-build・serifu は当たる物がありません。ps1 四つは ParseFile で誤り 0 でした。
- (3) pre-commit は通りました（部品を繋いだ物と一字も違わない、の二行）。
- (4) push-mine.ps1 で押しました。secret-gate は 0 件でした。
- push-mine.ps1 の出は、私が付けた文字コードの変換で崩れて読めませんでした。押した後に fetch すると origin/main の頭は **5b1ee4230** でした（取り込みは起きていません）。
- 押した後の確かめの fetch に、うっかり timeout を付けてしまいました（書き込みの git には付けない決め）。fetch は普通に終わり、害はありません。

## 本人の手が要る所
本物の二台の `~/.claude` は触らない決めなので、置いた物の一覧には書いていません。ここに置きます。

**一代目の窓が打つ一行（入れる）：**
```
$f = Join-Path $env:TEMP 'ireru29.ps1'; Invoke-WebRequest -UseBasicParsing -Uri 'https://raw.githubusercontent.com/kfsr148-art/koushu-handan/5b1ee4230/w2002-ichi/ireru29.ps1' -OutFile $f; powershell -NoProfile -ExecutionPolicy Bypass -File $f -Commit 5b1ee4230
```

**本人が一代目に一回だけ貼る一行（予定表・17:00〜18:00 ごろ・ireru29 が「入れた」と言った後に。登録はしていない）：**
```
$a = New-ScheduledTaskAction -Execute "$env:WINDIR\System32\wscript.exe" -Argument ('//B //Nologo "' + $env:USERPROFILE + '\.claude\run-hidden.vbs" "' + $env:WINDIR + '\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -File "' + $env:USERPROFILE + '\.claude\nidaime-shigoto.ps1"'); $t = New-ScheduledTaskTrigger -Once -At (Get-Date).AddMinutes(1) -RepetitionInterval (New-TimeSpan -Minutes 3); $s = New-ScheduledTaskSettingsSet -MultipleInstances IgnoreNew -ExecutionTimeLimit (New-TimeSpan -Hours 1 -Minutes 15) -StartWhenAvailable; $p = New-ScheduledTaskPrincipal -UserId $env:USERNAME -LogonType Interactive; Register-ScheduledTask -TaskName 'ClaudeIchidaiHataraki' -Action $a -Trigger $t -Settings $s -Principal $p
```

**止める一行：**
```
Disable-ScheduledTask -TaskName 'ClaudeIchidaiHataraki'
```

## 残り
1. 本物の一代目にはまだ入っていません。一代目の窓が上の一行を打ち、本人が予定表の一行を貼った時に入ります。
2. 二代目の `~/.claude` にも同じ二つの字を入れるのは別の紙です。二代目では `yuzuruSec` が 0 なので、入れなくても働きは変わりません。
3. 置き場について：
   - sparse-checkout の古い錠（06:09）は消さず、`git add --sparse` で置きました。
   - 長い走りのために、待ちの台帳に三つ（w2002-ireru・w2002-too・w2002-too2）を登録しました。三つとも終わりの印は出ています。

確かめ：git grep -c Test-Yuzuri 5b1ee4230 -- w2002-ichi/ato/nidaime-shigoto.ps1
出るはず：5b1ee4230:w2002-ichi/ato/nidaime-shigoto.ps1:2
MARK: OWARI
