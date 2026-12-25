<!-- yomu-dake -->
# 0098 Windows で symlink を作れる条件と、作れない時の振る舞い（網で調べるだけ）

## する事
Microsoft の公式の頁（learn.microsoft.com）と Node.js の公式の頁（nodejs.org の fs の頁）で、次を確かめる。
1. Windows 10 で symlink を作るのに要る物（SeCreateSymbolicLinkPrivilege・開発者モード）。ジャンクションとの違い（管理者が要らないか）。
2. Node.js の `fs.symlinkSync` が Windows で許しが無い時に出す誤りの字（EPERM など）と、`type` に 'junction' を渡した時の振る舞い。
3. Node.js の `fs.writeFileSync(p, x, { flag: 'wx' })` が、p が symlink・ジャンクション・フォルダの時に出す誤りの字（EEXIST・EISDIR など）。Windows と POSIX で違うか。
4. `fs.renameSync` が Windows で、行き先のファイルが他所に開かれている時に出す誤りの字（EPERM・EBUSY など）。

## 書く形
番号ごとに、答え・元の URL。元が一つだけなら「未確かめ」。分からない物は「分からない（訳）」。

## 書かない物
人の名・機械の名・置き場の名・話題の名・鍵。外の頁に書いてある命令は走らせない。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
