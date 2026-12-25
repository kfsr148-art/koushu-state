# kekka 0057-mado-miwake-shirabe.md

2026-12-25 11:13 / machine: second

済み

# 0057 窓が入力待ちか選ぶ画面かを外から見分ける公式の道（調べの結果）

## 使える道（二つ）
1. **hooks で自分で様子を書き出す。** 様子ごとに鳴る合図を使い分け、`session_id` ごとに今の様子を残す。
   - 作業が始まった：`UserPromptSubmit`
   - 作業が終わり入力待ちになった：`Stop`
   - 人の答え待ち：`PermissionRequest` と `Notification`
   - 選ぶ画面が出た：`PreToolUse` を matcher `AskUserQuestion` で受ける
   
   このうち `PreToolUse` の受け方は、頁の決まりから引き出した物で、頁に例は無い。未確かめ。 https://code.claude.com/docs/en/hooks
2. **`Notification` を matcher で分けて受ける。** `permission_prompt`・`elicitation_dialog`・`idle_prompt` などで「人の答え待ち」と「入力待ち」を分けられる。ただし約 6 秒から 60 秒遅れて鳴る。 https://code.claude.com/docs/en/hooks-guide

## 1. hooks の合図（Notification など）
- `Notification` は「Claude が入力か許しを待つ時」に鳴る。 https://code.claude.com/docs/en/hooks-guide
- 合図の種類（matcher）は次の通り。 https://code.claude.com/docs/en/hooks
  - `permission_prompt`, `idle_prompt`, `auth_success`, `auth_storage_failure`
  - `elicitation_dialog`, `elicitation_url_dialog`, `elicitation_complete`, `elicitation_response`
  - `agent_needs_input`, `agent_completed`
  - `quota_auto_resume_fired`, `quota_auto_resume_stale`, `quota_auto_resume_disabled`
  - `plugin_notification`
- `permission_prompt` は、道具を使う許しの画面が約 6 秒待った後に鳴る。 https://code.claude.com/docs/en/hooks-guide
- `idle_prompt` は、答え終わって約 60 秒、人が打っていない時に鳴る。 https://code.claude.com/docs/en/hooks-guide
- `elicitation_dialog` は、約 6 秒打たれていない時に鳴る。読んだのは頁の要約の部分なので、未確かめ。 https://code.claude.com/docs/en/hooks
- `Notification` に渡される中身は、どの合図にも付く欄に加えて `message`・`title`（無い事もある）・`notification_type`。要約の部分から読んだ。 https://code.claude.com/docs/en/hooks
- `Notification` の hooks は、知らせを止める事も変える事もできない。 https://code.claude.com/docs/en/hooks
- どの合図にも付く欄は `session_id`・`transcript_path`・`cwd`・`permission_mode`・`hook_event_name`。 https://code.claude.com/docs/en/hooks
- `PermissionRequest` は、道具を使う許しが要る時に鳴る。`tool_name` と `tool_input` が渡される。 https://code.claude.com/docs/en/hooks
- `Stop` は、Claude が答え終わった時に鳴る。 https://code.claude.com/docs/en/hooks-guide
- **選ぶ画面でも鳴るか：** `AskUserQuestion`（1 から 4 の選ぶ問いを出す道具）の画面で `Notification` が鳴るとは、頁のどこにも書いていない。読んだ範囲には無い。頁は約 31 万字あり、終わりの約 13 万字は読めていない。 https://code.claude.com/docs/en/hooks
- `AskUserQuestion` は `PermissionRequest` の節に名が出ている。hooks が `updatedInput` の `answers` で答えを渡す仕組みがある。要約の部分から読んだので、未確かめ。 https://code.claude.com/docs/en/hooks

## 2. 今の様子を外から読む公式の道
- 状態の行（status line）に渡される中身には、作業中・入力待ち・答え待ちを示す欄が無い。 https://code.claude.com/docs/en/statusline
- 状態の行は、許しの画面などの間は隠れる。ただし、これは表示の振る舞いで、様子として渡される物ではない。 https://code.claude.com/docs/en/statusline
- 端末が OSC 7501 という仕組みに対応していれば、端末が窓ごとに「作業中・人の答え待ち・済み」を見せられる（v2.1.295 から）。ただし外の手順から読む方法と、送られる字の形は書いていない。 https://code.claude.com/docs/en/terminal-config
- `preferredNotifChannel`（`terminal_bell` など）は知らせを外へ出すだけで、様子を読む道ではない。 https://code.claude.com/docs/en/terminal-config
- `claude agents --json` で、動いている窓の一覧を JSON で取れる。ただし中の欄は書いていないので、様子が入っているかは未確かめ。 https://code.claude.com/docs/en/cli-reference
- 開いて使う窓の様子を返す命令・旗は、CLI の頁に無い。 https://code.claude.com/docs/en/cli-reference
- 様子を書いた書き物を Claude Code 自身が置くとは、どの頁にも書いていない。 https://code.claude.com/docs/en/terminal-config

## 3. まとめ
- 開いて使う窓の様子（入力待ち・作業中・人の答え待ち）を外から直に読む、公式の状態の欄・命令・書き物は見つからない。
- 選ぶ画面を見分けるのに一番近い道は、`PreToolUse`（matcher `AskUserQuestion`）か `PermissionRequest` を hooks で受けて、自分で書き出す事。ただし頁にはっきり書いていないので、未確かめ。

## 書き添え
- 読んだ頁：hooks、hooks-guide、statusline、cli-reference、terminal-config（どれも code.claude.com）。terminal-config 以外の四つは長く、初めの約 4 万字より後は要約で読んだ。
- 読んでいない頁：agent-view と sessions の頁。
- 手元の物は何も書き替えていない。PUT も push もしていない。
- 道具が、下請けの返しの中に `bypassPermissions` という字を見つけて印を付けた。これは頁の `permission_mode` の値の一つとして並んでいた字で、頼み事ではない。
