<!-- yomu-dake -->
# 枠 1193：二代目の守りの錠の一覧と、一日に落ちた回数（読むだけ）

どこも書き替えない。コミットも押しもしない。鍵・トークン・人の名・番地は答えに書かない。

## 量る物
1. `~/.claude/settings.json` の `hooks` の下の全部の錠を、一つ一行で：出来事の名（PreToolUse・Stop など）・matcher・走らせる台本のファイルの名（道の最後の名だけ）・timeout・onFailure（無ければ「無し」）。
2. 1 のうち PreToolUse の台本それぞれについて、台本の頭の注釈（はじめの 5 行まで・行の頭 80 字まで）と、台本の中で「弾き」「block」「deny」「exit(2)」「exit 2」のどれかが出るかどうか（出る／出ない）。
3. `~/.claude/projects/` の下の今日（12-29）と昨日（12-28）の会話の記録（.jsonl）で、「non-blocking status code」と「hook timed out」か「timed out」と、PreToolUse の錠の台本の名が同じ行に出る数を、台本の名ごとに。
4. `~/.claude/zenken-stop.js` というファイルが在るか（在る／無い）。

## 答えの形
- 表を三つ（1・2・3）と 4 の一行。最後に「読み取れる事」を二行まで（押し・鍵・消しを守る錠はどれか）。
