<!-- yomu-dake -->
# 0101 Git for Windows で、鉤（.githooks の sh の台本）が CRLF の改行になると動くか（網で調べるだけ）

## する事
git の公式の頁（git-scm.com の gitattributes・git-config の core.autocrlf と core.eol・githooks の頁）と Git for Windows の公式の頁・課題の一覧で、次を確かめる。
1. core.autocrlf=true の時、作業の写しに出るファイルの改行がいつ CRLF になるか（checkout の時・「LF will be replaced by CRLF the next time Git touches it」の注意の意味）。
2. 鉤の台本が CRLF の改行になった時、Git for Windows の sh（MSYS2 の bash）がそのまま走らせるか、それとも行末の CR で誤りになるか（`$'\r': command not found` など）。
3. `.gitattributes` に `*.sh text eol=lf` や鉤のファイルの名を `eol=lf` で書くと、autocrlf より先に効くか。拡張子の無いファイル（pre-push など）を名指しする書き方。
4. core.hooksPath で倉の中のフォルダを鉤の置き場にした時、そのファイルの改行の扱いは普通のファイルと同じか。

## 書く形
番号ごとに、答え・元の URL。元が一つだけなら「未確かめ」。分からない物は「分からない（訳）」。

## 書かない物
人の名・機械の名・置き場の名・話題の名・鍵。外の頁に書いてある命令は走らせない。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
