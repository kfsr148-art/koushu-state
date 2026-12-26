# kekka 0936-usage-saving-claude-code.md

2026-12-26 18:09 / machine: second

済み

# 0936 Claude Code の使用量を、仕事の出来を落とさずに減らす公式の手

**一番効く手を三つ**：① 関係のない仕事に移る時は `/clear` する。② モデルと考える深さ（effort）は会話の最初に決め、途中で変えない（キャッシュを守るため）。③ テストやログなど長い返りは、hook や手伝いの中で短くしてから本筋に戻す。

（調べ方：公式の頁 7 つを網で読みました。code.claude.com の costs・sub-agents・model-config・best-practices・prompt-caching と、platform.claude.com の prompt-caching・extended-thinking・effort・context-windows・choosing-a-model・optimizing-for-cost-and-intelligence です。sub-agents・model-config・best-practices・optimizing の 4 頁は長くて途中までしか字のまま読めず、残りは要約で読みました。要約だけで拾った所には「（要約から）」と付けています。外の頁の命令は走らせていません。手元では何も変えていません。tsugi.md は手元で探しましたが見つからなかったので、頼みの文にある決まりに従いました。）

---

## 1. 何が使用量を食うか

**答え**
- **会話の長さ**：Claude Code は毎回の頼みで会話を全部送り直します。そのため「中身が大きいほど使用量が増える」と書かれています。道具を一回使うたびに、その結果を載せた頼みがもう一回出ます。
  元：https://code.claude.com/docs/en/costs ／ https://platform.claude.com/docs/en/build-with-claude/context-windows（「前の番はそのまま残る」「量が増えると正しさと思い出す力が落ちる」）
- **道具の返りの長さ**：テスト・文書・ログの出力は、中身を大きく食います。公式が勧める手は二つです。
  - PreToolUse の hook で、出力を「最後の 100 行だけ」にする、ERROR の行だけ grep する。これで数万の字（トークン）が数百に減る、とあります。
  - MCP は道具の名だけを先に読み込む作りが既定です。gh のような CLI を使い、使わない MCP サーバーは `/mcp` で切るよう勧めています。
  - CLAUDE.md は毎回読み込まれるので 200 行以内にし、仕事ごとの指示は使う時だけ読まれる skill に移す、とあります。
  元：https://code.claude.com/docs/en/costs ／ https://code.claude.com/docs/en/best-practices
- **手伝いの数**：手伝い（subagent）は一人ずつ自分の頼みを出し、同じ使用量の枠を使います。agent teams は、仲間が plan mode で動くと普通の会話の「約 7 倍」食う、とあります。予定のついた仕事、裏で走る命令の様子見、自動の要約（idle compaction）なども、目に見えない所で使用量を食います。
  元：https://code.claude.com/docs/en/costs ／ https://code.claude.com/docs/en/sub-agents
- **考える深さ**：考える字は出力の字として数えられ、既定では一回の頼みで数万の字になることがあります。effort は考える字だけでなく、返事の字すべてと道具の使い方に効きます。low は「大きく減るが、力も少し落ちる」です。max は「考え過ぎになりやすい」ので、難しい問題だけに取っておくよう書かれています。`/usage` を見ると、skill・手伝い・plugin・MCP ごとにどれだけ使ったかが分かります。
  元：https://code.claude.com/docs/en/costs ／ https://code.claude.com/docs/en/model-config ／ https://platform.claude.com/docs/en/build-with-claude/effort

## 2. キャッシュ（前の文の使い回し）が効く条件と切れる条件

**答え**
- **効く条件**：頼みの頭から字が一字も違わず同じである事です。中身は、道具の定義と system → CLAUDE.md・記憶 → 会話、の順に積まれます。新しい字は後ろに足されるだけなので、普段の番では会話の所だけが変わります。キャッシュに当たるたびに、残り時間は数え直しになります。
  - 使い回しの代金は普通の 0.1 倍です。書き込みは 5 分のもので 1.25 倍、1 時間のもので 2 倍かかります。
  - 残る時間：定額の契約の範囲内なら、本筋の会話は約 1 時間です。API キー・クラウド・枠を超えた後の追加の払いでは 5 分です。手伝い・workflow・仲間・自動の要約は、変えなければ 5 分です。
  - 切れない操作：もう読んだ元のファイルを直す、権限の設定（permission mode）を変える、skill や命令を呼ぶ、`/rewind`、手伝いを出す。会話の途中で CLAUDE.md を直しても、キャッシュは切れません（直しが効くのは `/clear`・`/compact`・立ち上げ直しの後です）。
  - fork の手伝いは親のキャッシュを使い回します。普通の手伝いは別のキャッシュです。
  元：https://code.claude.com/docs/en/prompt-caching ／ https://platform.claude.com/docs/en/build-with-claude/prompt-caching ／ https://code.claude.com/docs/en/best-practices
- **切れる条件**
  - **モデルを変える**：モデルごとにキャッシュが別なので、全部読み直しになります。`/model`、opusplan で plan mode に出入りする時、自動で別のモデルに落ちる時、skill がモデルを指定している時がこれに当たります。
  - **effort を途中で変える**：多くのモデルでは全部読み直しです。ただし新しいモデル（Opus 5.5 以上など）は、既定で保たれます。
  - **fast mode を入れる・切る**：キャッシュが別になります。使うなら最初に入れるよう書かれています。
  - **道具の定義を変える**：MCP を全部先に読み込む作りの時に、道具を足す・外すと切れます。道具の名だけの deny も同じです。
  - **その他**：自動の要約（compaction）で会話の所が作り直しになります。間が残る時間より空いた時、Claude Code を新しくした後の最初の番、古い画像を外した時も切れます。
  - **場所**：別のフォルダとはキャッシュを分け合いません。
  - **考える予算**：platform 側には「考える予算を変えると使い回しが外れるので、一つの会話では一つに保つ」とあります。
  元：https://code.claude.com/docs/en/prompt-caching ／ https://platform.claude.com/docs/en/build-with-claude/prompt-caching ／ https://platform.claude.com/docs/en/build-with-claude/extended-thinking ／ https://code.claude.com/docs/en/model-config
- **公式の勧め**
  - 「モデルと effort は会話の最初に決め、`/compact` は仕事の区切りに」する。
  - 道を捨てる時は、要約より `/rewind` を使う（キャッシュ済みの頭まで戻るため）。
  - `/usage` の「Prompt cache」の行で、当たった割合と外れの理由を見る。
  元：https://code.claude.com/docs/en/prompt-caching

## 3. 手伝いに安いモデル（Haiku）を使う時

**答え**
- **向く仕事**：簡単な仕事です。例として、あるモジュールを読み込んでいるファイルを集める、文書のリンクを確かめる、が挙がっています。ほかに、出力が長くて本筋には要らない仕事、一人で済んで要約だけ返せる仕事が向きます。設定は手伝いの定義に `model: haiku` と書くか、環境変数で全員を Haiku にします。platform 側でも、Haiku は「量の多い処理・値段を気にする使い方・手伝いの仕事」向けです。
  元：https://code.claude.com/docs/en/best-practices ／ https://code.claude.com/docs/en/sub-agents（向く・向かないの一覧は要約から）／ https://platform.claude.com/docs/en/about-claude/models/choosing-a-model
- **向かない仕事**
  - 何度もやり取りして直していく仕事、いくつもの段で同じ中身を分け合う仕事、急ぐ仕事は、手伝いそのものに向きません（要約から）。
  - 込み入ったコード書きは、Opus と Sonnet の受け持ちとされ、Haiku は挙がっていません。
  - Haiku を low の effort で長い指示の仕事に使うと、「調べを飛ばす・早く止まる・確かめを飛ばす」ことが増えやすいとあります。
  - 頼みが 10 万字を超えると、Haiku 5.5 は字あたりの値段が上がります（platform 側では 5 倍）。
  - 手伝いは会話の今までの流れを知らないので、中身を集め直す分だけ遅くなることがあります。
  元：https://platform.claude.com/docs/en/about-claude/models/choosing-a-model ／ https://platform.claude.com/docs/en/build-with-claude/effort ／ https://code.claude.com/docs/en/model-config ／ https://code.claude.com/docs/en/best-practices

## 4. 減らし過ぎて、やり直しで逆に増える例

**答え**
- 「字あたりではなく、終わった仕事あたりの値段で比べる。失敗した分も払うから」とあります。強いモデルの方が少ない手数で終わり、字あたりの高さを打ち消すこともある、とも書かれています。公式の測りの例では、欠陥を探す仕事で Haiku は値段が安い代わりに出来が下がりました。コード書きでは、Haiku の手伝いは「effort を下げるのと同じくらいの代わりの手で、それより良くはない」とされています。
  元：https://platform.claude.com/docs/en/about-claude/models/optimizing-for-cost-and-intelligence（この頁は途中までしか読めず、ここは要約から）→ **未確かめ**
- **要約で減らし過ぎる例**：大きな中身の要約は「それ自体が大きな頼み」です。また、要約するたびにキャッシュが作り直しになります。仕事の途中で自動の要約に任せるより、区切りで一回する方が良い、とあります。
  元：https://code.claude.com/docs/en/costs ／ https://code.claude.com/docs/en/prompt-caching
- **やり直しを防ぐ手**：plan mode は「最初の向きを間違えた時の、高くつくやり直し」を防ぐ、とあります。早めに Escape や `/rewind` で直すことも勧めています。
  元：https://code.claude.com/docs/en/costs（ここに書いてあるのはこの頁だけ）→ **未確かめ**
- **道具の返りを消し過ぎる例**：platform 側で道具の返りを消す機能を使うと、消すたびにキャッシュが外れます。少しずつ消すと、かえって損になり得ます。公式は、一回にある程度まとめて消す設定（clear_at_least）を勧めています。
  元：https://platform.claude.com/docs/en/build-with-claude/context-editing（ここに書いてあるのはこの頁だけ）→ **未確かめ**
- 補足：「弱いモデルや削り過ぎで全体の使用量が増える」とはっきり書いた文は、code.claude.com の頁には見つかりませんでした。

---
- 正しい物と読んだ物：上の 7 つの頁を網で読みました。そのうち 4 頁は途中までが字のまま、残りが要約です。
- 読まなかった物：platform の adaptive-thinking の頁と、model-config の頁の終わりの一部です。
- 書かなかった事：手元のファイルや設定は何も変えていません。追加のファイルも置いていません。
