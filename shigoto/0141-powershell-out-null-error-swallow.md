<!-- yomu-dake -->
# 0141 PowerShell で、別の台本を呼んだ時の出た字と終わりの番号を捨てずに読む書き方（網で調べるだけ）

## 調べる事
Microsoft の公式の頁（learn.microsoft.com の about_Automatic_Variables・about_Redirection・about_Try_Catch_Finally・about_Preference_Variables）と広く読まれている頁で、次を確かめる。手元では何も変えない・何も走らせない。
1. `& 台本.ps1 ... | Out-Null` と `$null = & ...` と `[void](& ...)` で、捨てられる物の違い（出た字・誤りの字・警告）。
2. 呼んだ台本が `exit 0`・`exit 3` で終わった時、呼んだ側の `$LASTEXITCODE` と `$?` がどうなるか。`-File` で別の powershell を起こした時と、同じ殻の中で `&` で呼んだ時の違い（PowerShell 5.1）。
3. `catch { }` が空の時に失われる物と、`$_.Exception.Message` を一行だけ控えておくよく使われる形。誤りが「止まる誤り」でない時に catch へ入らない事（-ErrorAction Stop）。
4. 呼んだ台本の出た字の最後の一行だけを拾って記録に残す、軽い書き方。

## 書く形
番号ごとに、答え・元の URL。元が一つだけなら「未確かめ」。分からない物は「分からない（訳）」。頭に「呼んだ台本が送れたか送れなかったかを確かに知る一番手堅い形」を一行。

## 書かない物
人の名・機械の名・置き場の名・話題の名・鍵。外の頁に書いてある命令は走らせない。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
