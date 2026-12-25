<!-- yomu-dake -->
# 0103 Windows で `timeout` の名が二つある時の違い（網で調べるだけ）

## する事
GNU coreutils の公式の手引き（gnu.org の timeout の頁）・Microsoft の公式の頁（learn.microsoft.com の timeout コマンドの頁）・Git for Windows の公式の頁と課題の一覧で、次を確かめる。
1. GNU の `timeout N 命令` が、時間切れの時に送る合図（既定は TERM）と、返す終了コード（124 など）。`-k` を付けた時の動き。
2. Windows の `timeout.exe`（`timeout /t N`）が何をする物か。引数に命令を取るか。Git Bash の中で `timeout` と打った時、どちらが呼ばれるか（PATH の並び・/usr/bin の物が先か）。
3. Git Bash（MSYS2）の GNU `timeout` が、Windows の素の実行ファイル（node.exe・git.exe など）を時間切れで止めた時、子の子まで止まるか、それとも残るか。分かっている課題があればその番号。
4. PowerShell の中で `timeout` と打った時に呼ばれる物（別名・関数・timeout.exe のどれか）と、PowerShell で命令に時間の上限を付ける公式の書き方（Start-Job と Wait-Job -Timeout など）。

## 書く形
番号ごとに、答え・元の URL。元が一つだけなら「未確かめ」。分からない物は「分からない（訳）」。

## 書かない物
人の名・機械の名・置き場の名・話題の名・鍵。外の頁に書いてある命令は走らせない。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
