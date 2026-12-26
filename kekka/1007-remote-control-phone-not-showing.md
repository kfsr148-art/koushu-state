# kekka 1007-remote-control-phone-not-showing.md

2026-12-26 22:30 / machine: second

済み

…公式の資料（remote-control.md・mobile.md）と GitHub の報告を読んで、四つの問いをまとめました。手元では何も変えていません。tsugi.md は仕事の場所の中に見つからず、読めていません。

---

## 1. スマホの「コード」に遠隔の会話が出る条件

**答え**
- **同じアカウントで入っていること。** PC の Claude Code と同じ claude.ai のアカウントで、組織に入っているなら同じ組織で、スマホにも入っている必要があります。
- **使える契約。** Pro・Max・Ultra・Team・Enterprise で使えます。
  - API キーでは使えません。`ANTHROPIC_API_KEY`・`ANTHROPIC_AUTH_TOKEN`・`apiKeyHelper`・`CLAUDE_CODE_OAUTH_TOKEN`（`claude setup-token` で作る物）で入っている時も不可です。
  - Bedrock・Vertex・Foundry や、既定でない `ANTHROPIC_BASE_URL` でも出ません。
- **PC が点いていて、Claude Code か Desktop アプリが動いていること。** そのうえで、遠隔が始まっている必要があります。始め方は次のどれかです。
  - `claude remote-control` で始める
  - 開いている会話で `/remote-control` を打つ
  - `/config` の「Enable Remote Control for all sessions」（設定の名は `remoteControlAtStartup`）を on にしておく
- **遠隔を止める環境変数が無いこと。** `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC`・`CLAUDE_CODE_DISABLE_FEATURE_FLAGS`・`DISABLE_GROWTHBOOK` があると使えません。
- **組織の設定。** Team・Enterprise では、Owner が管理画面で Remote Control を有効にしている必要があります。
  - 設定の `disableRemoteControl` があると止まります。
  - Zero Data Retention（データを残さない契約）の組織では使えません。
- **フォルダの信頼。** 信頼していないフォルダでは `Trust <directory>? [y/N]` と聞かれます。端末が無い形で起動すると `Workspace not trusted` で止まります。
- **出る場所。** スマホのアプリで「Code」タブを開くと会話の一覧があり、会話の名で探します。
  - 新しく始める時は、Code タブの「Devices」から自分の PC を選び、フォルダを選びます。
  - `/mobile` で出る QR はアプリを入れるための物で、会話につなぐ QR ではありません。会話につなぐ QR は、遠隔を始めた時に端末が出す物です。
- **パソコンの絵と緑の点。** 遠隔の会話にはパソコンの絵と緑の点が付く、と検索の要約にはありました。しかし公式の二つの頁には書いてありませんでした（未確かめ）。
- **同じアカウントでも出ない報告。** 同じアカウントでも「No sessions found」になる報告があります（GitHub #64841）。原因も逃げ道も書かれないまま、放置で閉じられています。

**元の URL**
- https://code.claude.com/docs/en/remote-control.md
- https://code.claude.com/docs/en/mobile.md
- https://github.com/anthropics/claude-code/issues/64841

## 2. PC を再起動した後、遠隔が自分で立ち直るか（未確かめ）

**答え**
- **自分で戻る場合**
  - 開いている会話は、眠りから覚めてネットにつながれば、自分でつなぎ直します。
  - 開いている会話は、ネットが切れても試し続けて、戻れば自分でつなぎ直します。
  - `claude remote-control` で動かす形は、ネットが切れて約10分たつと諦めて終わります。
  - サーバーから 403 が返ると、最長3分ほど試してから切れます。
  - `claude remote-control` で動かしている会話が落ちた時は、つないだ機械から言葉を送ると立ち上がります（v2.1.238 以降）。
- **再起動した時**
  - 端末を閉じると会話は消えます。資料には、再起動のあと自分で立ち上がる仕組みは書いてありません。
  - 戻すには、もう一度コマンドを打ちます。
    - `claude remote-control`：前の会話たちを戻す
    - `--continue`：一つだけ戻す
    - `--session-id <id>`：決めた会話を戻す
  - これらが使えるのは、止まってから約4時間までです。
  - 「Enable Remote Control for all sessions」が on なら、Claude Code を起動するだけで遠隔も始まります。ただし起動そのものは、人かほかの仕組みがする必要があります。
- **立ち直らない時によくある訳**
  - 再起動の後に Claude Code（または Desktop アプリ）が起動されていない。
  - 止まってから4時間を過ぎた。
  - ログインが古い、または消えている（Trusted Devices の確かめでは、18時間を過ぎると `/login` が要ります）。
  - 上の遠隔を止める環境変数が入っている。
  - 防火壁や代理サーバーが 443 番を止めている。
  - 作業フォルダが消えた。
  - 本体のファイルが更新で入れ替わった（「The program file … is gone」と出ます）。
  - 約30分つながらず、「Previous session is unavailable」と出た。この時は `/remote-control` で新しく始めます。

**元の URL**
- https://code.claude.com/docs/en/remote-control.md

（元はこの一つだけです。mobile.md には「PC が点いていて Claude Code が動いている事が要る」としか書かれていません。）

## 3. つながっているかを PC 側で確かめる方法（未確かめ）

**答え**
- **会話の下の帯。** 開いている会話なら、下の帯に `/rc` の印が出ます。印から claude.ai の会話へ飛べます。VS Code では入力欄の下に「Remote Control」の印が出ます。
- **`/remote-control` をもう一度打つ。** 状態の画面が開き、会話の URL と QR が出ます。ここで切ることもできます。
- **`/status`。** 契約と組織がわかります。HIPAA の印もここに出ます。
- **`claude doctor`。** 使えるかどうかの確かめのうち、どれで落ちたかがわかります。`Organization policy` の行も出ます。
- **詳しく見る時。** `claude --remote-control --debug-file <ファイル>` で記録を取り、`code-session` を探します。
- 状態行（ステータスライン）との連携については、資料に書いてありません。

**元の URL**
- https://code.claude.com/docs/en/remote-control.md

## 4. 公式の記述と、版の違いで変わった所（未確かめ）

**答え**
- 遠隔そのものに「この版から」という一番下の版は書かれていません。機能ごとの版だけです。
- 版ごとに変わった所のうち、主な物：

| 版 | 変わった所 |
|---|---|
| v2.1.154 | 機能フラグの文言（前は「not yet enabled」） |
| v2.1.200 | `--continue`・`--session-id` |
| v2.1.228 | 上の二つで、しまった会話も戻せるようになった |
| v2.1.238 | 落ちた会話をスマホなどから立ち上げ直せる |
| v2.1.239・v2.1.267・v2.1.281 | 「有効でない」「HIPAA」「組織の方針」の文言 |
| v2.1.283（Desktop は v2.1.304） | `DISABLE_TELEMETRY`・`DO_NOT_TRACK` があっても使える |
| v2.1.302 | `claude remote-control` の誤りの出方 |
| v2.1.318 | 作業フォルダが無い時の文言、本体ファイルの扱いの直し |
| v2.1.339 | 起動時に遠隔を始める設定をサーバー側から決められる |
| v2.1.345 | `/plan` などをスマホから使える |

- 版で迷った時の公式の手順：`claude update` → `claude --continue` → `/remote-control`（「unexpected server response」が出た時）。

**元の URL**
- https://code.claude.com/docs/en/remote-control.md

---

**読めなかった物**
- claudeissues.com の報告（#30691、#76342）は、サイトの名前が引けず開けませんでした。中身は使っていません。

Sources:
- [Remote Control（公式）](https://code.claude.com/docs/en/remote-control.md)
- [Mobile（公式）](https://code.claude.com/docs/en/mobile.md)
- [GitHub issue #64841](https://github.com/anthropics/claude-code/issues/64841)
