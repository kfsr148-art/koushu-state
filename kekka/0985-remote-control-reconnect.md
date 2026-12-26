# kekka 0985-remote-control-reconnect.md

2026-12-26 21:23 / machine: second

済み

自分でつなぎ直すか：**起動の時に網が無ければ、自分ではつながない（網が戻ってから手で `/remote-control` を打つ）。一度つながった後に切れた時は、自分で試し直す。**

## 1. 起動と同時に遠隔をつなぐ設定と、つながるまでに要る物

**答え**
- 毎回つなぐには三つのやり方がある。
  - `/config` の **Enable Remote Control for all sessions** を `on` にする。
  - 設定ファイルに `remoteControlAtStartup: true` と書く。ただし効くのは自分用の `~/.claude/settings.json` か、管理側の設定だけ。作業の場所ごとの設定に書いた `true` は無視される。`false` の方はどこに書いても効く。
  - 一回だけなら、起動の時に `claude --remote-control`（短く書くと `--rc`）を付ける。
- 要る物：
  - 契約：Pro・Max・Ultra・Team・Enterprise のどれか。API の鍵では使えない。Team と Enterprise では、持ち主（Owner）が先に遠隔を許しておく必要がある。
  - 入り方：claude.ai の印で `/login` してあること。全部の権限を持つ印が要る。`CLAUDE_CODE_OAUTH_TOKEN` や `setup-token` で作った印ではつながらない。
  - 網：Anthropic の API へ 443 番で外向きに出られること。内向きの口は開かない。
  - 環境の変数：`CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC` か `CLAUDE_CODE_DISABLE_FEATURE_FLAGS` があると使えない。
  - 使えない道：Bedrock・Google Cloud・Microsoft Foundry の経由、または `ANTHROPIC_BASE_URL` を別の宛先に向けている時。
  - 場所：その作業の場所を信頼済みにしてあること。
- 入る資格が無い時、`claude --remote-control` は遠隔を切ったまま普通に起動する。止まらずに起動するので、つながっていない事に気づきにくい。

**元**
- https://code.claude.com/docs/en/remote-control
- https://code.claude.com/docs/en/settings

## 2. 網がまだ無い時に起動すると、後から自分でつなぎ直すか。待つ間隔

**答え**
- 網が無いまま起動すると、自動でつなぐ働きは立ち上がらない。出る知らせは「Couldn't verify your organization's policy for remote control」。公式の直し方は、網（VPN を含む）を先に戻してから `/remote-control` を打つこと。勝手につなぎ直すとは書いていない。
- 一度つながった後に網が切れた場合は違う。公式には、画面に失敗が出るまでは試し続け、網が戻れば自分でつながる、とある。眠りから覚めた時も、網があれば自分でつながる、とある。
- 待てる時間について公式に書いてある事：
  - `claude remote-control`（遠隔だけを待つ動かし方）は、およそ10分であきらめて終わる。
  - 拒まれる返事（HTTP 403）が続く時は、およそ3分試してから切る。
  - 生きている合図がおよそ30分届かないと、対話の窓でも切れる。
- 試し直す間隔そのもの（何秒ごとか）は、どこにも書いていない。
- 公式とは逆の報告もある。「つなぎ直し中」のまま戻らず、手で `/remote-control` を打ち直すと戻った、という報告（#34255・#35705）。

**元**
- https://code.claude.com/docs/en/remote-control
- https://claudeissues.com/issue/34255-bug-remote-control-automatic-reconnection-doesnt-work-connection-drops-silently
- https://claudeissues.com/issue/35705-remote-control-reconnection-fails-permanently-after-ios-connection-drop

「起動時に網が無いと自分ではつながない」という点は、公式の頁一つだけが元なので **未確かめ**。

## 3. 画面に鍵が掛かっている間や、窓が後ろにある間に、つながらない・切れるという報告

**答え**
- 公式に書いてあるのは、「計算機を起こしたまま、`claude` を動かし続けること。窓を閉じると切れる」という所まで。鍵・蓋・窓が後ろにある時の話は書いていない。`CLAUDE_CLIENT_PRESENCE_FILE` は鍵が掛かっているかどうかを伝える仕組みだが、携帯への知らせを決めるだけで、つながりには関わらない。
- 報告されている事：
  - Windows で、設定の10分の後に眠るか鍵が掛かると、携帯の側から切れる（#56127。解決済みの印は付いているが、何で直ったかは見ていない）。
  - 鍵と画面が消えた状態で、Windows の Modern Standby が計算機を眠らせてしまうので、起こしておいてほしいという要望（#71875。まだ開いている）。
  - 鍵を掛けただけで、Desktop の後ろの仕事が止まる（#72851。遠隔とは別の窓口の話）。
- 眠らせない設定にしていても、20〜60分ごとや約25分ごとに切れるという報告も多い（#32727・#31853）。つまり、鍵や眠りが原因だとは決まっていない。

**元**
- https://claudeissues.com/issue/56127-bug-remote-session-ios-app-disconnects-when-os-windows-sleeps-locks-the-screen-1
- https://claudeissues.com/issue/71875-remote-control-keep-the-host-awake-with-the-screen-off-and-while-locked-windows
- https://claudeissues.com/issue/72851-bug-session-lock-alone-no-sleep-no-quit-kills-long-running-background-tasks-in-c
- https://claudeissues.com/issue/32727-remote-control-frequent-disconnections-every-20-60-min-on-v2-1-71-was-stable-24h

これらの報告は検索結果の抜き書きで読んだだけで、一つずつ開いて中身や今の状態は確かめていない。「窓が後ろにある間に切れる」という報告は見つからなかった（**未確かめ**）。

## 4. つながったかを、画面を見ずに確かめる手がかり

**答え**
- 手元に今のつながりの具合を出す命令や記録のファイルは、公式には無い。手がかりになるのは次の物。
  - 別の機械の claude.ai/code か、携帯の Claude アプリの Code の欄で、その会話の名が並んでいるかを見る。「Remote Control disconnected」や「Can't reach」と出ていれば切れている。
  - 起動の時に `--debug-file <ファイル名>` を付け、後でそのファイルの中を `code-session` で探す。遠隔だけを待つ動かし方なら `--verbose` で、つながりの記録を詳しく出せる。
  - `claude doctor` で、どの資格の確かめに落ちたかが分かる。
- `/status` がつながりの具合を出すとは、公式に書いていない。

**元**
- https://code.claude.com/docs/en/remote-control

元が公式の頁一つだけなので **未確かめ**。

---
- 調べ方：公式の頁は remote-control と settings を全部読んだ。settings-reference は初めの一部しか読んでいないので、`remoteControlAtStartup` の詳しい説明そのものは見ていない。報告の側は検索を2回して、出てきた抜き書きを読んだ。
- 手元では何も変えていない。外の頁の命令も走らせていない。
- tsugi.md はこの作業の場所に無かったので、頼みの文に書かれた決まりの通りにした。
- 足しのファイルは作っていない。
