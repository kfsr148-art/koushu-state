# kekka 0061-tooku-kara-modosu.md

2026-12-25 15:03 / machine: second

済み

# 0061 遠くから、止まった Claude Code の窓に Esc を送る・開き直す公式の道（読むだけ）

## 家に居なくても使える道
- **道 1：Remote Control を「待ち受け型」で立てておく（`claude remote-control`）。** スマホから会話を続けられ、許しの画面と問いにも答えられます。待ち受け型なら、落ちた会話はスマホから一言送ると立ち直ります（v2.1.238 以降。`--spawn=session`・`--continue`・`--session-id` で立てた時は待ち受け自体が終わるので、手元で立て直しが要ります）。https://code.claude.com/docs/en/remote-control
- **道 2：Channels で Telegram か Discord から指示を送る（`claude --channels plugin:...`）。** 許しを中継できる channel なら、許しの画面に遠くから「はい」「いいえ」を返せます。ただし会話の窓が開いている間しか届きません。https://code.claude.com/docs/en/channels
- どちらの頁にも、「遠くから Esc を送る」「止まって固まった手元の窓を外から起こし直す」道は書かれていません。

## 1. Remote Control
- 繋いだ側から、いま動いている答え（turn）を Esc のように止める道は、頁の本文で見つかりませんでした。頁の後ろ半分は読み切れず要約で受け取っており、その要約も「書かれていない」としています（未確かめ）。https://code.claude.com/docs/en/remote-control
- 繋いだ機械からは、後ろで動いている仕事を止められます。頁の言葉は「Stop one of them from the device, and Claude Code stops that task on your machine」です（会話の答えそのものではなく、後ろの仕事の方）。https://code.claude.com/docs/en/remote-control
- 送られてきた許しの画面と AskUserQuestion の問いは、答えるまで開いたまま待ちます。それ以外の画面は既定で 5 分で閉じ、`dialogExpiry` で変えられます（要約部分のため未確かめ）。https://code.claude.com/docs/en/remote-control
- 選ぶ画面のうち `/model` と `/effort` は、選ぶ画面の代わりに引数で渡します。`/mcp` の選ぶ画面はスマホからは開きません（要約部分のため未確かめ）。https://code.claude.com/docs/en/remote-control
- `/resume` はスマホ・ウェブからは使えません。`/exit` は端末で対話中の会話でしか効きません（要約部分のため未確かめ）。https://code.claude.com/docs/en/remote-control
- 待ち受け型で落ちた会話は、繋いだ側から一言送れば「Claude Code serves it again」とあります（v2.1.238 以降、要約部分のため未確かめ）。https://code.claude.com/docs/en/remote-control
- 待ち受けを止めた後でも、同じ場所で `claude remote-control`・`claude remote-control --continue`・`--session-id <id>` を打てば会話が戻ります。期限は止めてから約 4 時間です。ただしこれは手元で打つ命令です。https://code.claude.com/docs/en/remote-control
- 繋ぎが切れた時は、手元の会話で `/remote-control` を打つと繋ぎ直せます。https://code.claude.com/docs/en/remote-control
- 機械は点けたまま、`claude` の働きも動かしたままにしておく要があります。端末を閉じると繋がらなくなります。https://code.claude.com/docs/en/remote-control
- 網が切れた時の扱い：待ち受け型は約 10 分で諦めて終わります。対話中の会話は、網が戻れば繋がり直します（要約部分のため未確かめ）。https://code.claude.com/docs/en/remote-control
- 要る物：Pro・Max・Ultra・Team・Enterprise のどれかの契約と claude.ai での入り（API キーでは使えません）。Team と Enterprise では Owner が先に有効にします。https://code.claude.com/docs/en/remote-control
- 立て方は三つです。`claude remote-control`（待ち受け型）、`claude --remote-control`（対話しながら）、会話の中で `/remote-control`。https://code.claude.com/docs/en/remote-control と https://code.claude.com/docs/en/cli-reference

## 2. Channels
- Channels は、動いている会話へ出来事を押し込む MCP サーバーです。Telegram・Discord・iMessage との会話の橋や、webhook の受け口に使えます。https://code.claude.com/docs/en/channels
- 会話の窓が開いている間しか届きません。いつでも受けたいなら、後ろで動く働きか、閉じない端末で立てるよう書かれています。https://code.claude.com/docs/en/channels
- Claude の返事の文は手元の端末には出ず、道具を呼んだ跡と「sent」のような確かめだけが出ます。https://code.claude.com/docs/en/channels
- 許しの画面が出ると会話はそこで止まります。許しの中継（permission relay）を持つ channel なら、遠くから許す・断るができます。https://code.claude.com/docs/en/channels
- channel で返事ができる人は誰でも許しを出せるので、送り手の許し名簿は信じる人だけにするよう注意があります。https://code.claude.com/docs/en/channels
- `--dangerously-skip-permissions` でほとんどの画面は飛ばせますが、信じられる場でだけ使うよう書かれています。どの型でも自動では許さない操作は残ります。https://code.claude.com/docs/en/channels
- `-p` の型では、選ぶ問いや計画の承認のように端末の入力が要る道具は止められていて、入力待ちで固まらないようになっています。https://code.claude.com/docs/en/channels
- Esc を送る、会話を開き直す、といった事ができるとは頁に書かれていません（書かれていないので未確かめ）。https://code.claude.com/docs/en/channels
- 手元に要る物：Bun と、channel ごとのプラグイン（`/plugin install telegram@claude-plugins-official` など）と、ボットの鍵の設定。https://code.claude.com/docs/en/channels
- 立て方は `claude --channels plugin:telegram@claude-plugins-official` です。今は研究版（research preview）で、書き方が変わる事があります。使えるのは許し名簿に載ったプラグインだけです。https://code.claude.com/docs/en/channels
- Pro・Max・Ultra は `channelsEnabled` の設定なしで、会話ごとに `--channels` を付ければ使えます。Team と Enterprise は管理側で有効にする要があります。https://code.claude.com/docs/en/channels

## 3. 続きから開き直す旗（--continue・--resume など）
- `--continue` と `-c` は、いま居る場所で一番新しい会話を開きます。`claude -p` や SDK で作った会話、最初の言葉が `/loop` だった会話は飛ばします。https://code.claude.com/docs/en/cli-reference と https://code.claude.com/docs/en/sessions
- 「一番新しい」を何の時刻で決めるか（最後に書いた時刻かどうか）は、どちらの頁にも書かれていません（未確かめ）。https://code.claude.com/docs/en/sessions
- 一番新しい会話がまだ後ろで動いている時は開かず、「Your most recent conversation is running in the background」と出して終わります（一頁だけなので未確かめ）。https://code.claude.com/docs/en/sessions
- 会話が一つも無い時は「No conversation found to continue」と出して終わります（一頁だけなので未確かめ）。https://code.claude.com/docs/en/common-workflows
- `--resume` は、番号か名を付ければその会話を開き、付けなければ選ぶ画面を出します。番号なら、どの場所から打っても全部の場所を探します（読み切れず要約で受け取った所を含みます）。https://code.claude.com/docs/en/cli-reference と https://code.claude.com/docs/en/sessions
- 同じ会話を二つの端末や二つの `claude -p` で同時に開き直すと、両方が一つの記録に書き込み、後で一方の言葉が抜ける事があります。両方を残したい時は、それぞれに `--fork-session` を付けるよう書かれています（一頁だけなので未確かめ）。https://code.claude.com/docs/en/sessions
- `--fork-session` は、開き直す時に新しい会話の番号を作る旗です。https://code.claude.com/docs/en/cli-reference
- `claude -c -p "query"` のように、`-p` と組み合わせて外の命令から続きを打てます。https://code.claude.com/docs/en/cli-reference
- 後ろで動いている会話に端末から `claude -p --resume <会話> "言葉"` を打つと、その会話に繋がります（一頁だけなので未確かめ）。https://code.claude.com/docs/en/sessions
- 同時に開く事を防ぐ錠（lock）や、別の所で開いている時の警告は、どの頁にも書かれていません（未確かめ）。https://code.claude.com/docs/en/sessions

## 調べの限り
- 今回は手元の物を何も書き替えていません。何も入れておらず、外へ何も PUT していません。
- Remote Control の頁と CLI の頁は長くて途中で切れ、後ろの部分は要約で受け取りました。その部分から取った行には「要約部分のため未確かめ」と付けています。
- channels-reference の頁と、後ろで動く会話の頁は開いていません。
