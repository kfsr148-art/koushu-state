# kekka 0981-phone-paste-flow.md

2026-12-26 20:04 / machine: second

済み

# 0981 スマホから長い文を貼って送る手間を減らす形（網で調べた結果）

**一番手間が減る形：** 決まった文と送り先を前もって入れたショートカットを一つ作ります（「実行時に表示」は切る）。それを背面タップに割り当て、一回の押しで送れるようにします。送った後は、相手からの受付番号や「配信済み」の表示で届いたかを確かめます。

---

## 1. iPhone で、貼り間違いや送り先の取り違えを減らす工夫

- **送り先は手で選ばず、決めておく。** ショートカットの「メッセージを送信」で受信者を保存済みの連絡先に決めておけます。相手ごとにショートカットを一つずつ作れば、毎回選ばずに済むので取り違えが減ります。この作り方は外部の解説一つでしか見つけられなかったので、未確かめです。
  - https://apple.gadgethacks.com/how-to/how-to-send-photos-in-imessage-with-one-tap-shortcut-guide/
- **グループ宛ての注意。** 「会話を検索」で取ったグループを受信者に入れると失敗する、という報告が一件あります。グループは手で選んで固定するのが安全です。報告は一件だけなので未確かめです。
  - https://developer.apple.com/forums/thread/859146
- **送った後に直せる時間。** iMessage どうしなら、送った後 15 分以内に 5 回まで編集できます（Apple 公式）。取り消し（送信取り消し）は 2 分以内です。ただし 2 分の方は Apple の頁では確かめられず、複数の外部記事に書かれていただけです。SMS と RCS では編集も取り消しもできません。
  - https://support.apple.com/en-au/105083
  - https://support.apple.com/guide/ipad/unsend-and-edit-messages-ipada5de43bd/16.0/ipados
  - https://www.techradar.com/phones/ios/how-to-unsend-an-imessage
- **貼り付けの許可。** iOS 16.1 から、「設定」→ 各アプリ →「ほかのアプリからペースト」で、許可・拒否・毎回確認をアプリごとに選べます。よく使う送り先のアプリだけ「許可」にすると、確認の手間が減ります。知らないアプリは「確認」のまま残すと、意図しない貼り付けを防げます。
  - https://macrumors.com/2022/10/17/ios-16-1-paste-from-other-apps-settings
  - https://support.buffer.com/article/629-adjusting-allow-paste-permissions-in-ios

## 2. 決まった文を一回の押しで出す、ショートカットや辞書の使い方

- **ユーザ辞書（テキスト置換）。** 「設定」→「一般」→「キーボード」→「テキスト置換」で、短い読みと長い文を組にします。例えば「gm」と打つと決まった文に変わります。iCloud でほかの機器とも同期されます。短めの決まり文句に向いています。
  - https://support.apple.com/en-al/guide/iphone/use-text-replacements-iph6d01d862/16.0/ios
- **背面タップでショートカットを動かす。** 「設定」→「アクセシビリティ」→「タッチ」→「背面タップ」で、ダブルタップかトリプルタップにショートカットを割り当てられます（iPhone 8 以降、iPad は不可）。決まった文と決まった送り先を入れたショートカットをここに置けば、本当に一回の操作で済みます。
  - https://support.apple.com/guide/shortcuts/apd897693606/ios
  - https://support.apple.com/111772
- **確かめ画面を出さずに送る。** 「メッセージを送信」の「実行時に表示」を切ると、作成画面を開かずにそのまま送れます。決まった時刻に送る自動化にもできます。どちらも外部の記事二つに書かれていましたが、Apple の公式の説明は見つけられませんでした。なお確かめ画面を飛ばすと取り違えは直せないので、送り先を固定したショートカットに限るのが安全です。
  - https://apple.gadgethacks.com/how-to/how-to-send-photos-in-imessage-with-one-tap-shortcut-guide/
  - https://www.idownloadblog.com/?p=932622

## 3. 送った後に、届いたかをすぐ確かめる見せ方の例

- **iMessage の表示。** 吹き出しの下に「配信済み」、相手が開封証明を入れていれば「開封済み」と出ます。どちらも相手と自分が iMessage を使っている時だけです。SMS（緑の吹き出し）では出ません。
  - https://support.apple.com/en-md/guide/messages/ichtee6857f6/mac
  - https://discussions.apple.com/docs/DOC-250008552
- **ボットから送る場合。** Telegram の sendMessage は、成功すると `ok: true` と送ったメッセージ（`message_id` 付き）を返します。この番号を画面に出せば「受け付けられた」ことの証拠になります。ただし相手が読んだかまでは分かりません（ここは自分の推論です）。
  - https://core.telegram.org/bots/api
- **ntfy の場合。** 送ると `id`、`time`、`event: "message"` の入った JSON が返る、と外部の資料に書かれています。公式頁の該当部分は検索結果の抜粋では確かめられなかったので、未確かめです。
  - https://docs.ntfy.sh/publish/

**見せ方の案：** 送った直後に「受付番号と時刻」を一行出します。そのうえで「配信済み／開封済み」を別の欄に分けて出すと、「出した」と「届いた」の取り違えが起きにくくなります（1 と 3 の情報をまとめた自分の案です）。

## 4. 許しの一言を安全に受け取る形（誰が何を許したかが残る）の例

- **GitHub Actions の環境の必須レビュー担当。** レビュー担当は最大 6 人（チームも可）まで決められ、そのうち一人が承認すると先へ進みます。承認か却下かを選び、一言のコメントも残せます。30 日承認されないと自動で失敗になります。自分が始めた実行を自分で承認できないようにする設定もあります。
  - https://docs.github.com/en/enterprise-server@3.5/actions/managing-workflow-runs/reviewing-deployments
  - https://github.blog/changelog/2023-10-16-actions-prevent-self-reviews-for-secure-deployments-across-actions-environments
  - 承認者と時刻がどこに、どれだけの期間残るのかは、公式の説明で確かめられませんでした（未確かめ）。
- **n8n の Slack 承認。** 「Capture Who Responded」を入れると、押したボタンが Slack の対話型ボタンになり、答えた人の ID・名前・チャンネル・メッセージが出力に残ります。資料は公式文書一つだけなので未確かめです。
  - https://docs.n8n.io/integrations/builtin/app-nodes/n8n-nodes-base.slack/approvals
- **残す項目の最小の組。** 何の流れか（流れの ID）、許した人の ID、何をしたか（承認か却下か）、時刻の四つを、後から書き換えられない記録に残すのがよい、とされています。これは販売元の宣伝記事なので、割り引いて読むべきです（未確かめ）。
  - https://hoop.dev/blog/immutable-audit-logs-for-workflow-approvals-in-slack

**安全に受け取る形の案：** 自由に打った文字を許しとして読み取るのはやめます。代わりにボタンで受け取り、押した人の ID と時刻を記録します。さらに自分で自分を許せないようにし、期限が過ぎたら自動で取り消します（GitHub と n8n の資料をまとめた自分の案です）。

---

調べたのは網の検索だけです。外の頁の命令は何も走らせておらず、手元のファイルも設定も変えていません。追加のファイルも作っていません。この依頼に出てくる tsugi.md は作業の場所に見当たらなかったので、依頼文に書かれた決まりに従いました。
