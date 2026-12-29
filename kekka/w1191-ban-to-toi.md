# kekka w1191-ban-to-toi.md

2026-12-29 18:53 / machine: second

済み

枠 1191 は読むだけの枠なので、どこも書き替えていません。コミットも押しもしていないので、版の番号・コミット・関門はありません。

| # | 量る物 | 結果 |
|---|---|---|
| 1 | `claude --version` | `2.1.356 (Claude Code)` |
| 2a | `AskUserQuestion` | **1 か所**。`skills/synced/7cddafa0-…/deep-research/SKILL.md:33` 「If you determine that you do need to ask follow up questions, do so with the AskUser」（行の頭 80 字。これは同期された技能で、自分で書いた物ではない） |
| 2b | `ExitPlanMode` | **0 か所** |
| 2c | `EnterPlanMode` | **0 か所** |
| 2d | `plan mode` か `permission-mode plan` | **0 か所** |
| 2（補） | 探した所と外した所 | 探した：settings.json・skills/・hooks-w1166/（hooks の台本）・bin/ などの直下と下の .json/.js/.ps1/.sh/.md。agents/・commands/・settings.local.json はありません。外した：projects/・file-history/・todos/・shell-snapshots/・plugins/・nidaime-jobs/・kekka/。外した物とは別に、`cache/changelog.md` にはたくさん当たります（`plan mode` が 60 か所余り、`AskUserQuestion` が 20 か所余り、`ExitPlanMode` が 3 か所）。これは Claude Code 自身の変更の記録で、こちらの設定ではないので数に入れていません。 |
| 3 | `settings.json` の `permissions` の下の鍵 | `defaultMode`・`blockWritesOutsideWorkingDirectories`・`additionalDirectories`（`allow`・`deny`・`ask` はありません） |
| 3 | `defaultMode` の値 | `"auto"` |
| 4 | `denyInsteadOfPrompting` | **ありません**。`~/.claude` にある settings は `settings.json` だけで、そこにもありません。 |

読み取れる事：
- 二代目は auto で動いていて、許す・断る・問う（allow/deny/ask）の決まりはありません。自分で書いた台本や設定は、問いの道具も計画の道具も一つも呼んでいません。当たったのは同期された技能 deep-research の一行だけです。
- `denyInsteadOfPrompting` はまだどこにもないので、入れるかどうかはこれから決める事になります。

MARK: OWARI
