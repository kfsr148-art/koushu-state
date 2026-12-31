# kekka w1246-kami-idle-1.md

2026-12-31 16:24 / machine: second

済み

w1246-kami-idle-1：idle・全 573 件

**読んだのは 573 件で、使える物を 8 個選びました。**（残した 64 件・開いた 63 件。上限は 10 個です）

紙が求める数え方とは合っています。名の順・行の順に並べて runId が同じ行だけを数えると 573 件で、1 件目は `9385747ff128`、573 件目は `c2f8c52788a5` です。ファイルごとでは `items-0113.jsonl` が 73 件、`items-0114.jsonl` が 500 件です。言葉は「claude idle」が 571 件、「tag:claudecode idle」が 2 件でした。

## 1. 抜き出しと組分け
手元の仮の置き場に `id・title・text・url・stars・at` だけを抜き出しました。
- 組1：1〜287（287 件）
- 組2：288〜573（286 件）

作業の木には触らず、`git show origin/main:…` で読みました。fetch はしていません。

## 2. 組ごとに読んで落とした数
題と説明を全部読みました。落とした訳の数は、読んで落とした物を字の目印で振り分けた数です。二つの訳にまたがる物は、先に当たった方へ数えました。

| | 組1 | 組2 |
|---|---|---|
| ichi.drop（読む数には入れて案にしない） | 15 | 18 |
| 遊び・飾り（遊び・ペット・マスコット・絵・テーマ。idle が待ち受けや飾りの意味だけ） | 35 | 66 |
| プロンプトの控えを温める・手が空いた間の要約（人が離れた間の費用の話で、働き手の手待ちではない） | 40 | 41 |
| メモリを空ける・眠らせる・閉じる（Mac・herdr・Orca だけの物を含む） | 77 | 39 |
| 人が見る状態の表示だけ（ランプ・トレイ・メニューバー） | 29 | 45 |
| 別の意味・別の道具・宣伝（IMAP IDLE・AWS の遊んでいる資源・「idle で RAM ◯MB」の宣伝・GPU など） | 55 | 40 |
| 説明が空 | 2 | 7 |
| **残した** | **34** | **30** |

ichi.drop の 33 件と、外された訳：
- 14 `38c6868d2235`：Windows で動かない（Mac だけ）
- 17 `957b2f5fc594`：Windows で動かない（Mac だけ）
- 22 `f0516298dcca`：Windows で動かない（Mac だけ）
- 47 `12c15c32c87d`：Windows で動かない（Mac だけ）
- 58 `eeee6450a675`：Windows で動かない（Mac だけ）
- 127 `dc322a581025`：同じ題が先に入っている（`be0c5162438e`）
- 152 `238ff334ec61`：Windows で動かない（Mac だけ）
- 183 `9849e07500dd`：同じ題が先に入っている（`9d47f84e82f9`）
- 188 `74394b523fa4`：Windows で動かない（Mac だけ）
- 206 `ab94941585a0`：Windows で動かない（Mac だけ）
- 210 `645b62eaa050`：Windows で動かない（Mac だけ）
- 212 `0027eaa0fb42`：Windows で動かない（Mac だけ）
- 245 `70d1465ac02f`：Windows で動かない（Mac だけ）
- 250 `e7a3025a5c1b`：同じ題が先に入っている（`5ad43088f9f7`）
- 278 `8ccd6070f317`：Windows で動かない（Mac だけ）
- 291 `db819fbafed2`：Windows で動かない（Mac だけ）
- 310 `9eb50c6f45ef`：同じ題が先に入っている（`9d270b31990c`）
- 339 `5471d0025fee`：同じ題が先に入っている（`a600fbbe9231`）
- 348 `27273347e75e`：Windows で動かない（Mac だけ）
- 353 `6904745d2c96`：同じ題が先に入っている（`0005cd49b454`）
- 392 `0cb2a71f983e`：Windows で動かない（Mac だけ）
- 440 `9647cee39928`：同じ題が先に入っている（`0005cd49b454`）
- 443 `50087f1c1aa7`：Windows で動かない（Mac だけ）
- 450 `80d66ccbd297`：Windows で動かない（Mac だけ）
- 496 `1a8c4d7ffa9f`：Windows で動かない（Mac だけ）
- 511 `332dd5fd7b66`：Windows で動かない（Mac だけ）
- 519 `7e64b448efed`：同じ題が先に入っている（`67f8fe84475d`）
- 537 `81cecce6ffc7`：Windows で動かない（Mac だけ）
- 540 `ba7b8e56c7a5`：Windows で動かない（Mac だけ）
- 542 `f1e997508ac5`：Windows で動かない（Linux だけ）
- 554 `33af6402996b`：Windows で動かない（Mac だけ）
- 561 `43b805278196`：Windows で動かない（Mac だけ）
- 563 `b848e6ed1819`：Windows で動かない（Mac だけ）

## 3. 元の頁を開いた
- 残した 64 件のうち 63 件は、GitHub の README を `gh api` の読み取りで開きました。
- 1 件（`09a301a3f22a`、HN の「ATM, a tiny terminal task manager」）は開いていません。説明を読むかぎり状態を見せるだけの物で、4 で落とす側でした。
- 頁の中の命令や台本は走らせていません。「こうせよ」という字も頼みとしては受け取っていません。

## 4. もう在る物と比べて落とした物
二代目の `~/.claude` と見比べました。主な相手は次のとおりです。
- `idle-wake.js`：窓が手待ちになって 2 分たち、手の付いていない段があれば起こす。下請けが走っている間は起こさない。
- `rewake.js`：受信箱や待ちが来たら起こす。
- `rewake-limit.js`・`helper-watch.js`・`nidaime-shigoto.ps1`：使用量の上限、下請けの 45 分の止まり、外からの落ち。
- `input-stall.ps1`：画面を読んで入力欄を見る。
- 止まる前の門 `sumi-gate.js`、作法50、作法56、置いた物の一覧。

前の回の `kekka/w*-kami-*.md`・`w*-yomu-*.md`（44 枚）とは id でも名でも重なりがありませんでした。似た名の `claude-guard-hooks` が 1 件ありましたが、別の物です。

落とした 56 件：
- **伝言の通り道で、手待ちの会話を起こす物**（agent-bridge・peerbus・telepath・agent-send・harlink・xmsg・hardline・msgboard・windows-mailbox・cross-session・doorbell・orchestra など約 25 件）：受信箱と `rewake.js` で同じ働きが在ります。
- **ずっと手待ちの窓を起こす物**（cc-shepherd・claude-run-watch・cc-resume・claude-guard）：`idle-wake.js`・`rewake-limit.js` と同じです。
- **autonudge**：目標と会話を外の API に送り、鍵も要るので危ない側として落としました。
- **sessionmaxxing**：`--dangerously-skip-permissions` で回すので落としました。
- **状態の表示・盤**（sessionbar・AgentPulse・threads など）：パネルと札で同じ働きです。
- **herdr・Orca・OpenCode だけの物**（herdr-claude-bg など）：別の道具の話です。
- **空き時間に積み荷を回す物**（claude-overnight・gmwd・idle-token・forgeo）：下の 7 の sukima を代わりに残しました。

## 5. 選んだ物（良い順に 8 個）

1. **sdd-idle-check**（github・`f12584bb5bec`・myxomatozis/sdd-idle-check）
   - 何が良くなるか：手番を閉じる前の門（Stop hook）です。台帳に「渡したのに済んでいない」段がある間は、窓が手番を閉じられません。今の `idle-wake.js` は手待ちになって 2 分たってから起こすので、空く前に止められるようになります。固まらないための抜け道の作りがそのまま使えます。
     - 台帳が同じままの 2 回目の Stop は通す
     - 裏で下請けや命令が走っている間は通す
     - 別の会話が持ち主の台帳には黙る
     - PAUSE ファイルで止める
     - 誤りの時は必ず通す
   - 手間：中（`job-sync` の台帳を読む門を一本書く）
   - 危ない所：Stop の門は固まりの元になります。`sumi-gate.js` と同じ Stop に並ぶので、順と時間切れの突き合わせが要ります。

2. **claude-hook-kit の no-idle と wake**（github・`4e6acdc20ce4`・scottconverse/claude-hook-kit）
   - 何が良くなるか：次の三つの間は手番を閉じさせません。
     - 済んだのに受け取っていない働き手がいる
     - 働き手の記録が 15 分動かない
     - 働き手が走っているのに待つ役がいない
   - 実際に起きた事の控えも大事です。Stop の門が `claude -p` の働き手を 9 回止め、答え無しで終わったので、`CLAUDE_CODE_SESSION_ATTENDED=0` の時は Stop の門を通すように変えた、とあります。二代目の働き手は `claude -p` なので、そのまま当てはまる点検です。
   - 手間：中
   - 危ない所：門を無人の `claude -p` に掛けると答えが空で終わる恐れがあります。入れるなら窓だけに掛けます。

3. **agent-state**（github・`27ae1f5d060f`・kleinheinczg/claude-code-agent-state-mod）
   - 何が良くなるか：会話の内側から本当の状態を JSON に書きます。中身は idle／working／tool／permission、30 秒ごとの生きている印、入力欄に字が残っているか（字そのものは書かない）、使用量です。`input-stall.ps1` の画面読みと、待ち状態の推し量りの代わりになり、手待ちの見誤りが減ります。
   - 手間：中（mod の仕組み。2.1.295 以上で、まだ早期の機能）
   - 危ない所：版が上がると壊れる恐れがあります。書き出し先を同期フォルダに置かないことが要ります。

4. **herdr-claude-account-watch**（github・`4af55fbd0887`・johntrandall/herdr-claude-account-watch）
   - 何が良くなるか：手待ちに見えて実は止まっている窓を見分けます。見る印は、上限を選ぶ画面（「What do you want to do? 1. Stop and wait…」）、ログイン切れの 401、文脈がいっぱいで /compact 待ちの三つで、実際の画面の字が載っています。今は `idle-wake.js` が入力欄へ Enter や「next」を送るので、上限を選ぶ画面に Enter が入る前に見分ける字として使えます。herdr 本体は使わず、字の一覧だけを取ります。
   - 手間：小
   - 危ない所：字は版で変わります。

5. **claude-team-guard**（github・`c1319c35be00`・jasonm4130/claude-team-guard）
   - 何が良くなるか：エージェントチームで、手待ちの仲間が自分の裏の仕事の終わりで起きない不具合（上流の #77300）と、仲間の下請けの報告が消える不具合（#96225）を直します。実測では、手待ち中に終わった裏の仕事 57 件のうち 56 件が「ほかの何かが起こすまで」届かず、中央値で 42 分遅れていました。下請けの報告も 42 件中 41 件が消えていました。
   - 今の二代目はエージェントチーム（TeammateIdle）を使っていないので、使い始める時の備えです。
   - 手間：小（Go の一本だけ）
   - 危ない所：外の実行ファイルです。チームを使わないうちは効きません。

6. **stall-board**（github・`fc8d7bcdf0ea`・midcityhandyman/stall-board）
   - 何が良くなるか：見分けの決めがそのまま使えます。
     - 着手済みで 6 時間動かない枠、または積まれて 24 時間始まらない枠を「手待ち」と立てる
     - 「人の手待ち」は入った刻から数え、印を打ち直しても縮まない（待たせた長さを隠せない）
   - 置いた物の一覧と `orders-open.tsv` に「何時間待たせているか」を足す形で使えます。
   - 手間：小〜中（決めだけ取って `job-sync` に足す。台帳を二つにはしない）
   - 危ない所：台帳を増やすと食い違いの元になります。

7. **sukima**（github・`a031b44ad00f`・KEI-laboratory/sukima）
   - 何が良くなるか：働き手の空いた枠を、前もって許された積み荷で埋めます。一件ごとに「済みの条件」と「価値÷手間」を書いておき、確かめてから済みにします。条件に届かない物は「途中」のまま正直に残し、日誌は足すだけです。今の `nidaime-shigoto.ps1` は新しい紙が無いと何も始めないので、その間の空きが埋まります。
   - 手間：中
   - 危ない所：作法3（頼まれていない改善を足さない）と作法47（棚へは本人が言った物だけ）に当たります。積み荷は本人が許した物だけにする必要があります。

8. **idle-dedupe**（github・`e21cbd46f39e`・davethedev3/idle-dedupe）
   - 何が良くなるか：SendMessage で報告した下請けの後に届く idle_notification の同じ報告を一行に縮め、窓の文脈の無駄を減らします。誤りの知らせと、こちらから訊き返した後の返事は縮めません。
   - 手間：小（mod の仕組み）
   - 危ない所：早期の機能です。二代目で二重の知らせが実際に出ているかは確かめていません。

使うかは本人が決めます。二台に入れるのはしていません。

## 守った事
- 読むだけでした。ファイルを変えず、commit も push もしていません（`push-mine.ps1` は走らせていない）。課題も立てず、掘り出しも走らせていません（`--plan` も含む）。fetch もしていません。
- 本体に触っていないので版は上げていません。門（`node --check`・split-build・serifu・pre-commit）は、変えた物が無いので回していません。`core.hooksPath` が `.githooks` なのは確かめました。作業の木は綺麗なままです。
- 道具の見張りに一度止められました（`git status` に timeout の前置きが無かった）。前置きを付けて打ち直し、通りました。

確かめ：git grep -c 2026-12-31T02:28:24.264Z origin/main -- reports/horidashi/okiba/items-0113.jsonl reports/horidashi/okiba/items-0114.jsonl
出るはず：items-0114.jsonl:500
MARK: OWARI
