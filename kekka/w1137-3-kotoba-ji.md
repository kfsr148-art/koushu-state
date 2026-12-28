# kekka w1137-3-kotoba-ji.md

2026-12-29 02:11 / machine: second

済み

# 枠 1137（続き2）の返り：漏れの数えは途中で落ちていて、方言ごとの数は出ていません

紙の「落ちて止まっていたら」の場合です。`local-done-w1137reach.txt` は `FAIL rc=1` でした。四つの方言（aomori・bushi・okinawa・miyazaki）はどれも、数え始める前の同じ所で落ちています（01:39:05〜01:39:07）。漏れの数も誤りの数も、一つも出ていません。

そのため、手順2（`git fetch` と main の確かめ）から先は行っていません。commit も押しもせず、待ちの印 `w1137-2-reach` もそのまま残しています。ゲートも一つも走らせていません（commit の前まで進んでいないため）。`core.hooksPath` が `.githooks` であることだけは見ました。

## 出た字の終わりの 20 行（`C:/Users/kokoa/.claude/local-run-w1137reach.log`）
```
Node.js v26.15.1
== okinawa 01:39:06

C:\Users\kokoa\Desktop\mahjong\koushu-handan\tools\w507-enumh.js:12
const idx=AF-1-ST; if(!/^  }$/.test(body[idx]))throw 'bad '+body[idx];
                                               ^
bad   }
(Use `node --trace-uncaught ...` to show where the exception was thrown)

Node.js v26.15.1
== miyazaki 01:39:06

C:\Users\kokoa\Desktop\mahjong\koushu-handan\tools\w507-enumh.js:12
const idx=AF-1-ST; if(!/^  }$/.test(body[idx]))throw 'bad '+body[idx];
                                               ^
bad   }
(Use `node --trace-uncaught ...` to show where the exception was thrown)

Node.js v26.15.1
== end 01:39:07 rc=1
```
aomori と bushi も、これと同じ字で落ちています。

## 落ちた訳（読むだけで確かめました。写しは何も変えていません）
声の漏れではなく、**写しのファイルの改行の形が変わってしまったこと**が原因です。
- `tools/w507-enumh.js` は、`adviceFor(` の一つ前の行が `  }` ちょうどかを見ています。写しの `koushu-handan.html` では、その行が `"  }\r"` になっていて、ここで弾かれました。
- 改行の数を数えたところ、次のとおりでした。

| ファイル | 写し（CRLF / 全部の改行） | HEAD（CRLF / 全部の改行） |
|---|---|---|
| `koushu-handan.html` | 18538 / 18538（全部 CRLF） | 0 / 18538 |
| `parts/koushu-handan/70-tone-judge-facts.js.part` | 2448 / 2448（全部 CRLF） | 0 / 2448 |

- 残りの 5ファイル（`10-head-css.html`・`20-markup-boot-room.html`・`serifu-adv.txt`・`serifu.txt`・`ver.txt`）は LF のままで、HEAD と同じ形でした。
- 前の紙で、7個を戻す台本 `work/revert.js` がこの二つを書き直した時に、CRLF の形で書いたものと見ています（台本はそのまま `writeFileSync` で書いています）。
- この写しは `core.autocrlf=true` です。そのため、`git diff` には改行の違いが出ません。

## 次の紙への申し送り（やっていないこと）
1. 二つのファイル（`koushu-handan.html` と `70-tone-judge-facts.js.part`）を LF に戻します。中身の字は変えません。
2. 戻した後に `node tools/split-build.js check koushu-handan` で、組み上がりが合っているかを確かめます。
3. 同じ `reach.sh` を、四つの方言で切り離して走らせ直します。

検査は緩めません。続きの紙が要ります。

変えたもの：なし。commit：なし。版：v1657 は写しの上に組んだままで、まだ押していません。

MARK: TOCHUU
