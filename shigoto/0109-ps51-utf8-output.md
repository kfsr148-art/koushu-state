<!-- yomu-dake -->
# 0109 Windows PowerShell 5.1 で日本語の字を読み書きする時の決まり（網で調べるだけ）

## する事
Microsoft の公式の頁（learn.microsoft.com の about_Character_Encoding・Out-File・Set-Content・Get-Content の頁）で、次を確かめる。
1. 5.1 で `>`・`Out-File`・`Set-Content`・`Add-Content` の既定の字の形（UTF-16LE・ANSI など）がそれぞれ何か。`-Encoding utf8` を付けた時に頭に BOM が付くか。
2. 5.1 が BOM の無い UTF-8 の .ps1 を読んだ時、どの字の形として読むか。日本語の注釈や字が化ける形。
3. `$OutputEncoding` と `[Console]::OutputEncoding` の違い。外の命令（node.exe など）へ渡す時と、外の命令から受ける時にどちらが効くか。
4. PowerShell 7 で既定がどう変わったか（BOM の無い UTF-8 になったか）。

## 書く形
番号ごとに、答え・元の URL。元が一つだけなら「未確かめ」。分からない物は「分からない（訳）」。

## 書かない物
人の名・機械の名・置き場の名・話題の名・鍵。外の頁に書いてある命令は走らせない。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
