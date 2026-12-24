# kekka 0024-orca-shirabe
始めた刻 2026-12-24 15:28:58・終えた刻 2026-12-24 15:32:42・machine: first（もう一台が止まっていた間にこちらで済ませた）

対象：Orca（複数の AI の会話を並べ、スマホから見る・動かす道具。MIT の公開物）。同じ名の別物が複数ある。手元では何も入れず・打っていない（公の頁を取って読んだだけ）。

1. **Windows 10**：Windows 版（x64・ARM64 の入れ物）はある（手引き Install「Download」・説明書き README「Install」）。**Windows 10 で動くかは未確認**（読んだ所に Windows の最低版の記載がない。最低版の記載があるのは macOS 13.4 以上だけ）。
2. **要る物**：Claude Code は先に自分でログインしておく（手引き Claude Code「Setup」・元一つ）。作業場は git の写し（worktree）を使う（手引き first-session「Add a repository」「Create a worktree」・README の機能欄。git を使わない素の置き場も足せる：Mobile companion「Files and projects」）。スマホは iOS／Android の専用アプリ（ベータ）と一回のペアリング。Orca の登録（サインイン）は中継（Orca Relay）を使う時だけ、同じ網内か Tailscale なら不要（Mobile companion「Pairing」「Troubleshooting」・元一つ）。Orca 本体・git の要る版は未確認。
3. **料金**：本体は無料の公開物（README「License」と外の紹介記事の二つで一致）。AI の利用料は自分の契約・鍵の側に掛かる（外の紹介記事・元一つ）。中継やクラウドの作業場（Cloud Sandboxes）が有料かは未確認。
4. **外へ送る物**：
   - 使われ方の記録（初めから入・切れる）：版・OS・乱数の識別子・機能の使用・AI の種類とトークン数など。指示文・返事・端末の出力・ファイルの中身・置き場の名や道は除く設計。送り先は米国の PostHog、送る時に接続元の IP は相手に見える。切り方は Settings → Privacy か環境変数 DO_NOT_TRACK=1（手引き Privacy & Telemetry「Summary」「What product telemetry contains」「Where product telemetry goes」「How to opt out」、方針 Privacy Policy「Product-usage telemetry」。どちらも作り手の文）。
   - 中継：ペアリングや端末の識別子・経路の情報を処理し、データは中継の設備を通る。地域は米国と香港、Cloudflare の網（Privacy Policy「Mobile and remote connections」ほか・Telemetry「What is separate」）。「中身の暗号化は、付帯の情報すべてを隠すわけではない」と書いてある。
   - 通知：スマホの押し知らせを入れると題・本文（案件名や AI の字を含み得る）が中継の口と Apple／Google の配信を通る（手引き Notifications「Disable mobile push from a host」・Privacy Policy「Notifications」）。`ORCA_MOBILE_PUSH_MODE=disabled` で止められる。
   - ペアリングしたスマホは、PC の作業場のファイルを読み、端末に打てる（Mobile companion「Access and trust」・元一つ）。使用量は手元のログインで Anthropic から取る（手引き Claude Code「Usage & rate limits」・元一つ）。

見込み（確かめていない）：Electron 製なので Windows 10 でも起動する公算はあるが、記載がないので入れる前の確かめが要る。

結び：本体は無料で Windows 版はあるが Windows 10 対応の明記はなく未確認。スマホから使うなら中継（要登録・米国/香港）か自分の網かを選ぶことになる。
