<!-- yomu-dake -->
# 枠 1191：二代目の Claude Code の版と、問い・計画の道具を使っている所（読むだけ）

どこも書き替えない。コミットも押しもしない。鍵・トークン・人の名・番地は答えに書かない。

## 量る物
1. `claude --version` の一行。
2. `~/.claude` の下（settings.json・settings.local.json・agents/・skills/・commands/・hooks の台本・*.js・*.ps1・*.sh・*.md）で、次の字が出る所の数と、ファイルの名と行の番号（一つのファイルにつき 3 行まで・中身は行の頭 80 字まで）：
   - `AskUserQuestion`
   - `ExitPlanMode`
   - `EnterPlanMode`
   - `plan mode` か `permission-mode plan`
3. `~/.claude/settings.json` の `permissions` の下にある鍵の名だけ（`allow`・`deny`・`ask`・`defaultMode` など。中の値は書かない）と、`defaultMode` の値。
4. `denyInsteadOfPrompting` という字が `~/.claude` の settings のどれかに既にあるか（あれば値）。

## 答えの形
- 表を一つ（量る物の 1〜4）。最後に「読み取れる事」を二行まで。
