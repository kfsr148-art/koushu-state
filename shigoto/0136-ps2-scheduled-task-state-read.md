<!-- yomu-dake -->
# 0136 古い Windows（7・PowerShell 2.0）で、予定表の仕事が今走っているかを読むだけで知る書き方（網で調べるだけ）

## 調べる事
Microsoft の公式の頁（learn.microsoft.com の schtasks・Task Scheduler の COM の頁）と広く読まれている頁で、次を確かめる。手元では何も変えない・何も走らせない。
1. PowerShell 2.0 には Get-ScheduledTask が無い。代わりに `schtasks /query /tn 名 /fo csv /v` で「状態」を読む形と、その列の見出しが Windows の言葉（日本語・英語）で変わる事。
2. COM の `Schedule.Service` を New-Object -ComObject で開き、GetFolder・GetTask で State を読む形。State の数（0〜4）がそれぞれ何を指すか。
3. 2 と 1 のどちらが、言葉の違いに左右されず、管理者でなくても読めるか。
4. 「走っている」と読んだ直後に別の物が走り出す隙を狭める、よく使われる手（錠のファイルを先に作る等）。

## 書く形
番号ごとに、答え・元の URL。元が一つだけなら「未確かめ」。分からない物は「分からない（訳）」。頭に「PowerShell 2.0 で一番手堅い読み方」を一行。

## 書かない物
人の名・機械の名・置き場の名・話題の名・鍵・仕事の名。外の頁に書いてある命令は走らせない。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
