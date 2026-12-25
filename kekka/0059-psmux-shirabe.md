# kekka 0059-psmux-shirabe.md

2026-12-25 14:42 / machine: second

済み

# 0059 psmux と、窓へ外から字を送る道の比べ（読むだけ）

**一番確かな道：** すでに開いている Claude Code の窓へ送るなら、今の WriteConsoleInput（AttachConsole で相手の窓に付いてから書く）が一番確かです。psmux から字を送れるのは psmux の中で起こした物だけで、SendInput は UIPI（下記）に止められても何も知らせが返りません。（下の言い分からの見立て）

## 1. psmux
- 動く Windows は「Windows 10 or Windows 11」と書いてあります。Windows 10 の一番低いビルド番号は書いてありません。 https://github.com/psmux/psmux ／ https://docs.rs/crate/psmux/3.3.6/source/README.md
- PowerShell 7 は「PowerShell 7+ (recommended) or cmd.exe」と書いてあり、勧めているだけで要る物ではありません。cmd.exe でも動きます。 https://github.com/psmux/psmux ／ https://docs.rs/crate/psmux/3.3.6/source/README.md
- 窓は一つずつ psmux が CreatePseudoConsole で作る ConPTY です。キーは、その窓の ConPTY の入力の管へ書き込まれます。（未確かめ） https://github.com/psmux/psmux/blob/master/docs/architecture.md
- psmux の「attach」は、psmux の客から psmux の本体へ loopback TCP でつなぐ事です。すでに開いている外の窓や外の働きに後から付ける道は、どの頁にも書いてありません。（未確かめ） https://github.com/psmux/psmux/blob/master/docs/architecture.md
- 上の二つから、send-keys で字を送れるのは psmux の中で起こした物だけと見られます。使うなら、Claude Code を psmux の中で起こし直す事になります。（頁にはっきり書いた文は無く、仕組みからの見立てなので未確かめ） https://github.com/psmux/psmux/blob/master/docs/scripting.md
- Windows 11 22H2 より後（ビルド 22621 から）は passthrough の形で作り、Windows がそれを断ると passthrough 無しで作り直す、と書いてあります。（未確かめ） https://github.com/psmux/psmux/blob/master/docs/architecture.md

## 2. WriteConsoleInput
- 頁は今もあって、使えます。「新しい物には勧めないが、今の使い方はこの先も支える（continue to support existing usages for the indefinite future）」と書いてあります。（未確かめ） https://learn.microsoft.com/windows/console/writeconsoleinput
- 勧めない訳は二つあります。一つは、古いコンソールの仕組みでもう先の計画に入っておらず、仮想端末（VT）の形に同じ物が無い事です。もう一つは、SSH のような機械をまたぐ道具ごしでは思った通りに動かない事がある事です。（未確かめ） https://learn.microsoft.com/windows/console/writeconsoleinput
- Microsoft の勧めは、古いコンソールの API を仮想端末の文字の並び（VT シーケンス）に置き換える事です。同じ頁は、Windows のコンソールの API を消す計画は無い、とも書いています。（未確かめ） https://learn.microsoft.com/windows/console/classic-vs-vt
- 手に持つ入力の取っ手には GENERIC_WRITE の権利が要ります。別の窓が前にあっても届くかは、この頁に書いてありません。（未確かめ） https://learn.microsoft.com/windows/console/writeconsoleinput
- 相手の窓へ書くには、AttachConsole で相手の働きのコンソールに付きます。付けるコンソールは一つまでで、もう付いていると ERROR_ACCESS_DENIED が返ります。（未確かめ） https://learn.microsoft.com/windows/console/attachconsole
- Windows Terminal と昔の窓（conhost）の違いは、WriteConsoleInput の頁に書いてありません。別の頁に、Windows Terminal で使う擬似コンソールは古い API の呼び出しを VT に訳すが「訳は完全ではない」とあり、API は仮の場の中で動いて効き目だけが外の窓に伝わる、とも書いてあります。（未確かめ） https://learn.microsoft.com/windows/console/classic-vs-vt

## 3. ほかの道（一つ）
- SendInput（Microsoft の頁）は、キーボードの入力の流れそのものにキーを足します。同じか低い完全性レベルの窓にしか入れられず（UIPI）、それに止められても返る値でも GetLastError でも分かりません。前にある窓にだけ届くかは、頁に書いてありません。（未確かめ） https://learn.microsoft.com/windows/win32/api/winuser/nf-winuser-sendinput

読んだだけで、手元の物は書き替えていません。何も入れていません。外への書き込みもしていません。
