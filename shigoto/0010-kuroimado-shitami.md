# 0010 黒い窓の下見（読むだけ・何も変えない・何も起こさない）

一代目が、二代目の黒い窓を起こす段を作っている。推し量りで作らないために、二代目の本物を読んで返す。
0004〜0009 はまだ無いが、待たずにこれをする。

受け取ったらすぐ `kekka/0010-hajimeta.md` に受け取った刻と、この紙に気づいた元（待ちの台本が見つけた／人に言われた）を書いて載せる。

そのあと次を読んで `kekka/0010-kuroimado-shitami.md` に載せる。

1. `~/.claude/claude-loop.cmd` の全部の行のうち、CLAUDE_EXE を決める行、`--remote-control` の行、作業の場所（cd）の行、落ちた後に起こし直す行。行の番号と字をそのまま。
2. 予定の仕事 ClaudeCodeAtLogon・ClaudeRevive の、有効か無効か、何を起こすか、最後に回った刻と結果の番号、次に回る刻、「電池の時は動かさない」「使う人がログインしている時だけ」の設定。
3. `~/.claude/bin` と `~/.local/bin/claude.exe` の版。`claude --help` の中で `--remote-control`・`--name`・`remote-control` の字がある行をそのまま。
4. claude-loop.cmd が cd する場所が在るか。無ければ「無い」と書く。
5. `~/.claude.json` で、その場所と `~` が信じる場所として通っているか（hasTrustDialogAccepted が true か false か無いか、だけ。ほかの中身は出さない）。`remoteControlAtStartup` の値。
6. 今動いている claude.exe の数と、それぞれの親の名と起きた刻。空きメモリ。
7. PowerShell とコマンドの窓の「簡易編集モード」（HKCU\Console の QuickEdit と、その下の窓ごとの値）。

守る事は tsugi.md の通り。鍵・使う人の名・トークンを出さない。道は `~` で書く。claude-loop.cmd を走らせない。予定の仕事を回さない。読めない所は「読めない」と書く。
終わったら待ちに戻る。
