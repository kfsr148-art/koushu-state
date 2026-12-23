# 二代目の直し（二代目の Claude Code が読む紙）

書いた刻：2026-12-24 02:4x。この紙は二代目のパソコン（machine-role が second）だけの物。
初めに、このパソコンの役が second かを確かめる。second でなければ何もせず終わる。

## 守る事

- するのは下の 0〜3 だけ。気づいた事は直さず、結果の紙に書く。
- 橋の枠は取らない・書かない。鈴（枝 senko）、main、koushu-handan、koushu-voice、research には押さない。
- 予定の仕事（Claude* の 23 本）は、下の「0」の 4 本を無効にするほかは変えない。
- 門・見張り・鉤・許し・Defender の設定を変えない。settings.json を変えない。
- 書き替える前に、同じ場所へ写し（.bak-20261224）を取る。消す物は無い。
- 鍵・合い言葉・トークン・settings.json の中身を、画面にも結果の紙にも出さない。結果の紙は公開の場所に載る。使う人の名は書かず、~ で書く。
- 確かめていない事を「直った」と書かない。元が分からなければ「分からん」と書く。
- パソコンを再起動しない。

## 0 二代目では止める 4 本（枠 1015 の調べ）

`Disable-ScheduledTask` で次の 4 本を無効にする。消さない。管理者が要ると断られたら、そこで止めて結果に書く。

- ClaudeShadowRun（一代目と同じ課題を取り合う）
- ClaudeDailyReboot（05:30 の再起動は一代目だけの決め）
- ClaudeEdgeSweep（毎朝 05:30 に Edge を全部閉じる）
- ClaudeSweepChecks（一代目では無効の物が有効になっている）

## 1 自動の起動が起きない元

今の様子：~/.claude/claude-loop.cmd の窓が「指定されたパスが見つかりません。」を出し、10 秒ごとに起き直し、loop-guard が 6/5 で止めた。

元（一代目の窓が台本を読み、同じ形を作って確かめた・枠 1015）：claude-loop.cmd の 14 行目が `~/.local/bin/claude.exe` を起こすが、二代目の claude は winget で入ったので `.local/bin` のフォルダーが無い見込み。

初めに `Test-Path ~/.local/bin/claude.exe` を見る。無ければ公式の入れ方 `irm https://claude.ai/install.ps1 | iex` で入れる。台本は書き替えない。入ったのを `~/.local/bin/claude.exe --version` で見て、この 1 は終わり。在るのに起きない時だけ、下の順で探す。

1. claude-loop.cmd と、そこから呼ぶ物を読み、開こうとする道（フォルダと、claude の本体）を全部書き出す。
2. 一つずつ、在るかを確かめる。koushu-handan が実際にどこに在るかと、where claude の答えも見る。
3. 無かった道だけを、二代目で本当に在る道に直す。一代目の使う人の名や置き場が字のまま入っている見込みがある（まだ確かめていない）。
4. 同じ間違った道が ~/.claude のほかの台本にも在るかを数える。直さず、名前と数だけ結果に書く。
   claude-update.ps1 と daily-reboot.ps1 も同じ `~/.local/bin/claude.exe` を呼ぶ見込みなので、在るかを必ず見る。
5. 確かめは、直した道が全部在る事と、claude --version が通る事まで。claude-loop.cmd そのものは走らせない（窓が二つになり、仕事を取り始めるため）。

## 2 python

元：Windows に初めから在る「ストアを開くだけの python.exe」を、入れる台本が本物と見て飛ばした。

1. python --version が本当に版を返すかを見る。返すなら何もしない。
2. 返さなければ winget で Python 3.14 を入れる（`winget install -e --id Python.Python.3.14`）。
3. 入れた後も偽物が先に当たるなら、~/AppData/Local/Programs/Python/Python3* を、使う人の PATH の頭に足す。PATH の残りは変えない。
4. 新しい PowerShell で python --version が通るのを見る。

## 3 look.js

koushu-handan の .claude/look.js が在るのを見て、~/.claude/look.js へ写す。もう在って中身が同じなら何もしない。

## 終わりに

1. 束を展いた所（ダウンロードの taba）に tashikame.ps1 が在れば回し、通った数と通らない物の名を控える。在るだけで直さない。
2. 結果を nidaime-kekka.md 一枚に書き、koushu-state の枝 nidaime にだけ載せる（gh api の contents で一枚だけ。手元の置き場の枝は替えない）。中身は：書いた刻、0〜3 それぞれ「済み／まだ／分からん」、元だった道、見た物、残り。
3. 画面には、0〜3 が済んだかだけを短く日本語で書いて終わる。続きの仕事は始めない。
