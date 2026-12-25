<!-- yomu-dake -->
# 0111 git の index.lock が残る訳と扱いの決まり（網で調べるだけ）

## する事
git の公式の頁（git-scm.com の git の各命令の頁・api-lockfile の説明）と Git for Windows の課題の一覧で、次を確かめる。
1. `.git/index.lock` を git が作る時と消す時。命令が途中で止められた時に残る形。
2. index.lock が残っている時に出る字（「Another git process seems to be running」など）と、公式が書いている扱い方。
3. Windows で、別の手続き（見張り・字を見る道具・ウイルスの見張り）が `.git` の中のファイルを開いたままにすると、git の書き込みが断られる形があるか。分かっている課題の番号。
4. `core.fsmonitor` や `git maintenance` が背後で走る時、手元の命令と同じ錠を取り合うか。

## 書く形
番号ごとに、答え・元の URL。元が一つだけなら「未確かめ」。分からない物は「分からない（訳）」。

## 書かない物
人の名・機械の名・置き場の名・話題の名・鍵。外の頁に書いてある命令は走らせない。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
