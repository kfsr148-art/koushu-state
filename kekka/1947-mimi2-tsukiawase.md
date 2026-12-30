# kekka 1947-mimi2-tsukiawase.md

2026-12-31 00:22 / machine: second

済み

紙 1947 は止まっています。読みの直しは作りましたが、作業場 wt/6 の git の鍵が残っていて commit できず、押しも声の走り（印 w1947）も起こしていません。

**止まっている所（本人にしてもらう事）**
- 次の二つの鍵が残っています。どちらも 12-31 00:23:32 の 0 バイトで、今は動いている git がありません。
  - `C:/Users/kokoa/Desktop/mahjong/koushu-handan/.git/worktrees/6/index.lock`
  - `C:/Users/kokoa/Desktop/mahjong/koushu-handan/.git/worktrees/6/info/sparse-checkout.lock`
- 訳はこちらの手違いです。書き込みの git である `git sparse-checkout add` に `timeout 30` を付けて打ち、途中で打ち切られて鍵が残りました。紙の「書き込みの git の頭に timeout を付けない」に反していました。
- commit の時に出た字：
  ```
  fatal: Unable to create 'C:/Users/kokoa/Desktop/mahjong/koushu-handan/.git/worktrees/6/index.lock': File exists.
  Another git process seems to be running in this repository, or the lock file may be stale
  ```
- 作法の「ファイルを消さない」に従い、鍵は消していません。紙 1877 で同じ事が起きた時と同じく、`~/.claude/oita-ichiran.md` に一行（人手待ち）を足しました。
- お願い：二つの鍵を消してよいか見て、消してください。
- 消した後の続き：wt/6 で `voice-user-dict.json` だけを add・commit → `push-mine.ps1` → `voice-m4a.yml`（kind=dial・印 w1947）を起こす。

**1. 6,594 本のうち `voice/` に在る数（origin/main 6f58bdd3e の木で数えた）**
- 在るのは 6,525 本、無いのは 69 本です。
- 無い 69 本は、走り 52774229732（終わりの印は failure）の読みの関門の表 `reports/voice-m4a-out/yomi-gate.tsv` の 69 行と、名が全部同じでした。
- 紙 1939 で直した片 1 の 10 本は、全部入っていました。
- 無い本の名：
  advy-b0cfd0a9・b50eec50・4f6ba5fa・59ed2b73・5d3df066・690d5ba6・882079f5・a1ac0ce0・c7bdf874・e4167eae・fe9fb78f・50a04930・51b1a404・76b02cd9・ca448fa3・edcadf7a・54cc733d・664e05e2・7465db50・91462156・93344d0b・9d5d32b6・a460b4f6・aef5c7a7・eb7d3d62・3fe0b31f・4665eea8・4be05b78・611c5b94・62d3725e・84a2d886・8c1c420a・9f3ebe2e・9fd507f3・5692d984・597b8f86・6cfe0171・7a994bf6・9e831016・a60206b5・c814def2・f8b584a5・561f951a・c14052c4・c434a2ba・fe6ba2c7・3fc16982・59b54e36・728a8ef1・72c336ce・98592e35・c27a47cf・f4e861fc・5de701b7・845d02df・9b1ee9c1・a79f66b2・ba1b8209・cd57786c・de99b7d9・e58953dd・e8ac58ab・fb17eb08・6c4ee1d6・af75eb2a・bce3d6e5・dd6e8699・dfbccd85・ef5005a4

**2. 突き合わせ（`w1853-mimi/tsukiawase.js`）**
- 台本は `voice-plan/w1924-1〜4.txt`、カナは origin/main の `reports/voice-kana.tsv` で比べました。
- 結果：台本 6,594 本・声のカナが無い 69 本・同じ 6,525 本・違う 0 本（読み違い 0・揺れ 0・まだ分けていない 0）。
- 入った分の読み違いは 0 です。

**3. 無い 69 本の読みの直し（作った・commit はまだ）**
- 外れた訳は三つで、紙 1932 の時と同じ形です。
  - 小さい ャュョ を大きく読んだ：セッシヤ・キヨウシツ・テイシユ 等。
  - ツが詰まった：シュッジン・ナナッツクリ・オットメル 等。
  - ヘを助詞と取ってエと読んだ：エイオ・ジョオエキ・ノエヤ 等。
- 直し：`voice-user-dict.json` に priority 10 の語を 52 語足し、前からの「ヂャス」にも priority 10 を付けました。
  - 紙 1939 で片 1 の 10 本が全部通ったのと同じ直しです。
  - 台本の字は変えていません。
  - 「ニツカ」に priority 10 を付けた後でも外れた 1 本（マモリニツカイ）は、長い語「マモリニツカイ」を入れました。
- 確かめた事：
  - 69 行どれにも新しい語が一つ以上当たり、当たらない行は 0、使われない語も 0 です。
  - 毎回作り直す redo の 127 本には、新しい語が一つも当たりません。
  - 69 本は全部 `dial.txt` に在るので、同じ命令を一度起こせば、その本だけ作り直されます。
- 声の作りを手元で回していないので、これで関門を通るかはまだ確かめていません。走りの関門で分かります。
- `wari.js --check`（origin/main の写しで回した）：台本 6,594 本・片 1649／1649／1649／1647・違い 0（終了 0）。

**4. 走りの番号と残り**
- 走りは起こしていません（番号はありません）。起こす前に見た時、ほかの声の走りは回っていませんでした。
- 残りは 69 本です。

**関門**
- `core.hooksPath` は `.githooks` でした。
- `node --check`：.js は変えていないので掛けていません（辞書の JSON が読めるのは node で確かめました）。
- `split-build.js check`：parts は触っていないので掛けていません。
- `serifu-extract.js --check`：台詞は触っていないので掛けていません。
- pre-commit・secret-gate・pre-push は、commit の前で止まったので走っていません。
- 押していないので、押した後の commit hash はありません。版は上げていません。`stable` は触っていません。

**wt/6 に残っている物（触らずに置いた）**
- `voice-user-dict.json`：今回の直しです。未 commit で在ります。
- `reports/voice-m4a-out/advy-0c31816b.m4a`：打ち切られた sparse-checkout が書きかけて「変わった」と出ています。こちらでは戻さず、commit にも入れない物です。

残り 2 件：
1. 鍵を消してもらった後、commit・押し・走り w1947 を起こす。
2. 走りの後に 69 本が入ったかと、読み違いを数え直す。

MARK: TOCHUU
