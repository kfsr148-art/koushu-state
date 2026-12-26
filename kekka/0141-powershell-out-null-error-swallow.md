# kekka 0141-powershell-out-null-error-swallow.md

2026-12-26 10:22 / machine: second

済み

**呼んだ台本が送れたか送れなかったかを確かに知る一番手堅い形：** 呼ばれる側の台本が、送れた時は `exit 0`、送れなかった時は `exit 3` のように番号をはっきり返す。呼ぶ側は `powershell.exe -NoProfile -File 台本.ps1` で別の殻として起こし、次の行ですぐ `$code = $LASTEXITCODE` と控える。出た字は `$out = ... *>&1` で変数に受け、捨てない。`| Out-Null` は使わない。

（手元では何も走らせず、何も変えていません。読んだのは learn.microsoft.com の頁だけです。stackoverflow.com の二つの頁は自動では読めない所だったので、読めていません。）

---

## 1. `| Out-Null`・`$null = ...`・`[void](...)` で捨てられる物

- **答え：**
  - 三つとも捨てるのは「出た字」（成功の流れ＝1番）だけです。
  - 誤り（2番）・警告（3番）・`Write-Host`（6番、情報の流れ）は捨てられず、画面に出ます。
  - つまり `& 台本.ps1 | Out-Null` と書くと、誤りは画面に出たまま、記録に残したかった出た字の方が消えます。
  - Out-Null の頁は「標準の出力の流れだけに効き、誤りの流れなど他の流れには効かない。例外は表示される」と書いています。
  - `$null =` は「Out-Null と同じ効き目」で、「Out-Null より速い事が多い」とあります。
  - `[void]` は自動変数の頁に「[void] に型を変えるか Out-Null に流して捨てる」とあるだけで、三つの細かい比べはありません。
  - 全部の流れを捨てたい時は `*> $null` と書きます。流れの番号は 1 成功、2 誤り、3 警告、4 詳しい字、5 デバッグ、6 情報です。進み具合（Progress）は向け先を変えられません。
- **確かめの度合い：**
  - Out-Null が成功の流れだけを捨てる事は確かめました（Out-Null の頁と about_Output_Streams）。
  - `$null =` と `[void]` が誤りや警告を残すかどうかは、それぞれ一つの頁にしか当たれていないので「**未確かめ**」です。どの頁も「Out-Null と同じ」としか書いていません。
- **元の URL：**
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/out-null?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/scripting/learn/deep-dives/everything-about-null?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_output_streams?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_redirection?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_automatic_variables?view=powershell-5.1

## 2. `exit 0`・`exit 3` の時の `$LASTEXITCODE` と `$?`（PowerShell 5.1）

- **答え：**
  - **同じ殻の中で `& 台本.ps1` と呼んだ時：**
    - 台本の `exit N` で、呼んだ側の `$LASTEXITCODE` が N になります（exit 3 なら 3）。
    - 台本が `exit` を使わず、中で外の命令も呼ばなければ、`$LASTEXITCODE` は**前の値のまま変わりません**。前に走った物の番号が残っているので、取り違えやすい所です。
  - **`powershell.exe -File 台本.ps1` で別に起こした時：**
    - 起こした側の番号（`$LASTEXITCODE`）は次のようになります。
      - `exit N` なら N
      - 誤りなく終われば 0
      - 止まる誤りで終われば 1
      - Ctrl+C で止めた時も 0
  - **`-Command` で起こした時：**
    - 番号は 0 か 1 だけになります。最後の台本が `exit 3` でも 1 に丸められます。
    - 3 のまま返したければ、終わりに `exit $LASTEXITCODE` を足すように、と頁にあります。
  - **`$?`：**
    - 「最後の命令が成功なら True、失敗なら False」です。
    - 外の命令（exe）では「`$LASTEXITCODE` が 0 なら True、それ以外なら False」と書かれています。
    - `.ps1` を `&` で呼んで `exit 3` で終わった時に `$?` がどうなるかは、頁に書いてありません。なので `$?` ではなく `$LASTEXITCODE` を見るのが手堅いです。
- **確かめの度合い：**
  - `$LASTEXITCODE` と -File / -Command の違いは確かめました（三つの頁が同じ事を書いています）。
  - `.ps1` を `exit 3` で終えた後の `$?` は「**分からない**」です（公式の頁に書いてなく、二つ目の元も読めなかったため）。
- **元の URL：**
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_automatic_variables?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_powershell_exe?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_language_keywords?view=powershell-5.1 （exit の所）
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_scripts?view=powershell-5.1

## 3. 空の `catch { }` で失われる物、一行だけ控える形、`-ErrorAction Stop`

- **答え：**
  - **catch に入る誤り：**
    - try/catch が拾うのは「文を止める誤り」と「台本を止める誤り」だけです。
    - 止まらない誤り（よくある `Write-Error` など）は catch に入らず、そのまま先へ進みます。
    - `-ErrorAction Stop`（または `$ErrorActionPreference = 'Stop'`）にすると、止まらない誤りが「台本を止める誤り」に上げられ、catch で拾えるようになります。
    - `-ErrorAction` は、それだけでは「文を止める誤り」を防ぎません。
  - **catch の中の `$_`：**
    - `$_`（= `$PSItem`）は ErrorRecord という型です。
    - `$PSItem.Exception.Message` は「例外を説明する一般の字」です。
    - 記録に向くのは `$PSItem.ToString()` で、頁は「一番すっきりした字」としています。
  - **空の catch で失われる物：**
    - 誤りがあった事と、その字・場所（`$_.ScriptStackTrace`）が失われます。
    - 公式の頁は「Swallowing an exception（例外を飲み込む）」の節で「調べがとても難しくなるので用心して」と書いています。
    - 「空の catch」という言葉そのものは使っていません。
  - **よく使われる、一行だけ控える形：**
    ```
    try { & .\台本.ps1 -ErrorAction Stop } catch { "失敗: $($_.Exception.Message)" | Add-Content 記録.txt }
    ```
  - **他に誤りを残す道：**
    - `-ErrorVariable 名前` は止まらない誤りも変数に貯めます。名前の前に `+` を付けると足していきます。
    - `$Error` には、Ignore にした物を除いた全ての誤りが残ります。
- **確かめの度合い：**
  - catch に入る物と `-ErrorAction Stop` は確かめました（about_Try_Catch_Finally・about_CommonParameters・about_Preference_Variables・例外の深掘りの頁）。
  - `$_.Exception.Message` の形は、例外の深掘りの頁にしか当たれていないので「**未確かめ**」です。
- **元の URL：**
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_try_catch_finally?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_commonparameters?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_preference_variables?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/scripting/learn/deep-dives/everything-about-exceptions?view=powershell-5.1

## 4. 出た字の最後の一行だけを拾って記録に残す軽い書き方

- **答え：** 次のように書きます。
  ```
  $out  = & powershell.exe -NoProfile -File .\台本.ps1 *>&1
  $code = $LASTEXITCODE                       # 次の行ですぐ控える
  $last = $out | Select-Object -Last 1
  "$code $last" | Add-Content 記録.txt
  ```
  - **`Select-Object -Last 1`：** 集まりの終わりから、指定した数だけ物を取ります。全部が流れ終わってから決まります。
  - **`Tee-Object -Variable 名前`：** 出た字を変数に残しつつ、先へも流します。画面にも出したい時に使います（名前には `$` を付けません）。
  - **`*>&1`：** 全ての流れを成功の流れへ寄せる書き方です。これで誤りや `Write-Host` の字も `$out` に入ります。
  - 公式の頁には、ファイルへ向ける例しかありません。変数に受ける例は無いので、ここは私の組み立てです。
  - **5.1 での用心：**
    - 外の exe の誤りの字（stderr）を `2>&1` で寄せると、行が NativeCommandError という誤りの物に包まれます。
    - この時、番号は 0 でも `$?` が False になる事がある、と広く言われています。
    - だから送れたかどうかの判断は `$LASTEXITCODE` だけで行い、`$?` を使わないのが無難です。
- **確かめの度合い：**
  - `Select-Object -Last` と `Tee-Object` の意味は「**未確かめ**」です（それぞれの公式の頁一つだけのため）。
  - 5.1 の stderr が誤りに包まれる事と、どの版で直ったかは「**分からない**」です。二つ目の元（stackoverflow.com）が読めず、公式の頁にもはっきり書いてありませんでした。
- **元の URL：**
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/select-object?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.utility/tee-object?view=powershell-5.1
  - https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_redirection?view=powershell-5.1

---

**読めなかった頁：**
- https://stackoverflow.com/questions/5260125/ と https://stackoverflow.com/questions/10666101/ は、自動の取り込みを断られました。
- about_Preference_Variables は、終わりの方の約 3 分の 1 が要約でしか読めていません。ただ、`$ErrorActionPreference` の節はそのまま読めました。
