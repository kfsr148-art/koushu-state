# 二代目の直し（二代目の Claude Code が読む紙）

書いた刻：2026-12-24 02:4x。この紙は二代目のパソコン（machine-role が second）だけの物。
初めに、このパソコンの役が second かを確かめる。second でなければ何もせず終わる。

## 守る事

- 直すのは下の三つだけ。気づいた事は直さず、結果の紙に書く。
- 橋の枠は取らない・書かない。鈴（枝 senko）、main、koushu-handan、koushu-voice、research には押さない。
- 予定の仕事（Claude* の 23 本）は、有効・無効・時刻・優先を変えない。一代目とぶつからないかは一代目の側で調べている。
- 門・見張り・鉤・許し・Defender の設定を変えない。settings.json を変えない。
- 書き替える前に、同じ場所へ写し（.bak-20261224）を取る。消す物は無い。
- 鍵・合い言葉・トークン・settings.json の中身を、画面にも結果の紙にも出さない。結果の紙は公開の場所に載る。使う人の名は書かず、~ で書く。
- 確かめていない事を「直った」と書かない。元が分からなければ「分からん」と書く。
- パソコンを再起動しない。

## 1 自動の起動が起きない元

今の様子：~/.claude/claude-loop.cmd の窓が「指定されたパスが見つかりません。」を出し、10 秒ごとに起き直し、loop-guard が 6/5 で止めた。

一番の当たり（一代目の記録からの見込み・二代目では確かめていない）：claude-loop.cmd は `call "%CLAUDE_EXE%"` で起こす。その既定が `~/.local/bin/claude.exe` の見込み。二代目の claude は winget で入った見込みで、置き場が違う。まず CLAUDE_EXE の字と `where claude` の答えを比べる。違えば、`where claude` で出た本当の道に CLAUDE_EXE の既定だけを直す。合っていたら、下の順で探す。

1. claude-loop.cmd と、そこから呼ぶ物を読み、開こうとする道（フォルダと、claude の本体）を全部書き出す。
2. 一つずつ、在るかを確かめる。koushu-handan が実際にどこに在るかと、where claude の答えも見る。
3. 無かった道だけを、二代目で本当に在る道に直す。一代目の使う人の名や置き場が字のまま入っている見込みがある（まだ確かめていない）。
4. 同じ間違った道が ~/.claude のほかの台本にも在るかを数える。直さず、名前と数だけ結果に書く。
   claude-update.ps1 と daily-reboot.ps1 も同じ `~/.local/bin/claude.exe` を呼ぶ見込みなので、在るかを必ず見る。
5. 確かめは、直した道が全部在る事と、claude --version が通る事まで。claude-loop.cmd そのものは走らせない（窓が二つになり、仕事を取り始めるため）。

## 2 python

元：Windows に初めから在る「ストアを開くだけの python.exe」を、入れる台本が本物と見て飛ばした。

1. python --version が本当に版を返すかを見る。返すなら何もしない。
2. 返さなければ winget で Python 3.12 を、この使う人だけに入れる（Python.Python.3.12・--scope user）。
3. 入れた後も偽物が先に当たるなら、~/AppData/Local/Programs/Python/Python3* を、使う人の PATH の頭に足す。PATH の残りは変えない。
4. 新しい PowerShell で python --version が通るのを見る。

## 3 look.js

koushu-handan の .claude/look.js が在るのを見て、~/.claude/look.js へ写す。もう在って中身が同じなら何もしない。

## 終わりに

1. 束を展いた所（ダウンロードの taba）に tashikame.ps1 が在れば回し、通った数と通らない物の名を控える。在るだけで直さない。
2. 結果を nidaime-kekka.md 一枚に書き、koushu-state の枝 nidaime にだけ載せる（gh api の contents で一枚だけ。手元の置き場の枝は替えない）。中身は：書いた刻、三つそれぞれ「済み／まだ／分からん」、元だった道、見た物、残り。
3. 画面には、三つが済んだかだけを短く日本語で書いて終わる。続きの仕事は始めない。
