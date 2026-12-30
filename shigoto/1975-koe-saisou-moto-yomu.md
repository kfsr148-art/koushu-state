# 紙 1975：「声をm4aで作る」の二回目の走り（attempt 2）を誰が起こしているかを読む（読むだけ・印：最後）

読むだけの紙です。何も変えない（走らせない・走り直さない・止めない）。書くのは kekka の一枚だけ。GitHub（gh）から読める物だけで見る。

- 分かっている事（紙 1971 の返り）：koushu-handan の「声をm4aで作る」で続いて落ちている 6 本は、どれも二回目の走り（attempt 2）で、collect 段の `git commit`（`.github/workflows/voice-m4a.yml` 169 行）が `nothing added to commit` で終了 1 になった物。一回目は声を main に押せている。

## する事
1. 落ちた 6 本それぞれで `gh api repos/kfsr148-art/koushu-handan/actions/runs/<番号>/attempts/1` と `/attempts/2`（取れなければ `gh api repos/kfsr148-art/koushu-handan/actions/runs/<番号>` の run_attempt・triggering_actor・updated_at）から、一回目と二回目の刻・起こした者（「本人」「機械（bot・Actions・トークン）」とだけ書く）を表にする。
2. 走り直しを起こしそうな作りを探す。koushu-handan の `.github/workflows/` で `rerun`・`re-run`・`attempt` の字（`gh api "search/code?q=rerun+repo:kfsr148-art/koushu-handan"` など）と、`kfsr148-art/claude-home-backup`（枝 master・この機の `~/.claude` の写し）で `gh run rerun`・`rerun-failed`・`/rerun` の字を探し、ファイルと行番号で示す。
3. 2 で見つけた物が、一回目が成功した走りまで走り直す筋か（成功・失敗のどちらを拾うか）を、その行の前後から言う。
4. voice-m4a.yml 169 行の前後で、押す物が無い時に止まらずに通る形になっているか（`git diff --cached --quiet` で抜ける等）を行番号付きで示す。

## 返す形
- 初めに一行：二回目を起こしているのは何か（どのファイルの何行目）と、一回目が成功した走りまで走り直しているか。次に 1〜4 の表。
- 元はどの走り・どの commit・どのファイルの何行目かを付ける。命令の中の鍵・メール・会話の番号・話題名・知らせの宛先・トークンの名は書かない。直し案は書いてよいが、何も変えない。全部見たら `MARK: OWARI`。
