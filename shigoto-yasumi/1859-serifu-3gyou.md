# 紙 1859：一行の書き方で配信が止まっているのを直す（枠 1126・紙 1853 の続き・印：普通・先にする）

- 見：main:state.json の異変で、09:09 に「自動検査と配信」の「呼びうる名−声のある名＝0」の段が落ちたのを見た。koushu-handan の main の頭（08193cdd3）で同じ命令を手元で回して、同じ段が止まるのも見た。出た字は `tools/w507-enumh.js:12 … bad   function serifuShortOn(){ …`。
- 訳：その道具は、本体の `function adviceFor(` のすぐ上の行が `  }` だけなのを確かめてから切り出す。v1662 で足した一行の関数 `serifuShortOn` がそのすぐ上に在るので、九つの方言が全部止まる。本体が配信へ行けず、v1662・v1663・panel v413 が公開に出ていない。
- 本人の頼み：設定の「セリフ」の釦と耳打ちを公開する（ニンニク）。
- 動：serifuShortOn
- 検：serifuShortOn の名を字で見る検査は 0 か所。検査の道具（tools/w507-enumh.js）は 1 字も変えない。

## する事
1. fetch して main を見る。もう直っていて配信が通っていたら、何も変えずにそう書いて終わる。
2. `parts/koushu-handan/40-advice-text.js.part` の `serifuShortOn` を、中身は変えずに三行に開く（関数の頭・`try` の行・`  }` だけの行）。組み立て直し、版の番号を origin の次に上げる。
3. 確かめ：`node tools/w549-reach.js kyoto butler <出し先> --check` と `std butler` が PASS（こちらの写しでは、どちらも漏れ 0・誤り 0 で通った）。split-build check・serifu-extract check・node --check も回す。
4. commit は道を名指しし、`push-mine.ps1` だけで押す。「遠くの commit が手元に無い」で止まったら、`git-heavy.sh` で取り込んでやり直す（8 回まで・20 秒おき）。

## 守る事
- 紙 1857 が同じ作業木で動いている。ほかの紙の作りかけに触らない。同じ部品が作りかけなら、写しの作業木で作って押す。
- 検査は緩めない。`reset --hard`・`checkout -f`・`clean`・force・`--no-verify` は使わない。門に断られたら、出た字を書いて `MARK: TOCHUU`。
- 雲の走りは窓の中で待たない。main に載ったのを見たら `MARK: OWARI`（配信はこちらで見る）。
