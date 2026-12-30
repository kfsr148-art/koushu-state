# kekka 1894-oshikaesu.md

2026-12-30 16:02 / machine: second

済み

Still running; I'll wait for the notifications.

B（100 本）が戻りました（回した 17・うち自分で出来た 3・本人だけ 14）。下請けが頼みに無い写し `wake/_tmpB2.txt` を一つ作っています。リポジトリの外（research）なので消さずに置き、数には混ぜません。A と C を待ちます。

C（123 本）も戻りました（回した 10・自分で出来た 3・本人だけ 7）。残りは A（押し返す側の 102 本）です。

## 紙 1894 の返り：数は 4 つともそろいました。ただし commit が止まっていて、押していません

**止まった訳。** `C:\Users\kokoa\Desktop\mahjong\koushu-handan\.git\index.lock` が 16:12:29 から残っています（3.8MB）。16:17:34 には git の process が一つも無かったので、止まった git が残した lock と見ています。この lock は私の物ではありません。ファイルを消さない決めがあるので、消していません。

- 打った命令：`git add w1894-oshikaesu/README.md w1894-oshikaesu/oshikaesu.js w1894-oshikaesu/tameshi.js w1894-oshikaesu/wake.tsv && git commit -q -F -`
- 出た字（16:12 ごろ・16:17 ごろの 2 回とも同じ）：
  `fatal: Unable to create 'C:/Users/kokoa/Desktop/mahjong/koushu-handan/.git/index.lock': File exists.`
  `Another git process seems to be running in this repository, or the lock file may be stale`
- commit の hash：無し（commit できていません）。`push-mine.ps1` は走らせていません。
- 書いた物は `w1894-oshikaesu/` に置いたまま、まだ commit していません（作業木に残っています）。
- 続きに要る事：lock を外す（持ち主の働き手か本人）。その後で、上の add と commit を一度打ち、`push-mine.ps1` で押す。

**門（関門）の結果。**
- hooksPath：`.githooks` なので合格。
- `node --check`：`oshikaesu.js` と `tameshi.js` の両方とも通りました。
- `parts/` と台詞には触っていないので、`split-build.js check` と `serifu-extract.js --check` は当たりません。
- pre-commit：lock で止まり、そこまで行っていません。
- 版：本体と画面を触っていないので、上げていません（紙のとおり）。

## 試した事
1. **元。** martinCouso/resourceful-agent を commit `d69dbe80a2e60c25652d618358cf291a0723d79a` で `~/research/w1894-resourceful/src/` に浅く取りました。読んだのは `hooks.json`・`handoff-guard.sh`・`README` です。入れる台本（`install.sh`・`consent.sh`）は走らせていません。
2. **`oshikaesu.js`。** 返りの終わり（空でない最後の 30 行）を文ごとに読み、本人へ回した言い方を拾います。Stop hook の形でも、数える形でも動きます。
   - 元にあった「断られた後にもう一度試す・別の道で届く」の押し返しは、回り込みになるので入れていません。
   - settings.json に許しを書く所（standing consent）も外しました。
3. **押し返さない物。** 次の言葉が同じ文に在れば通します：サインイン／パスワード／署名／settings.json・hook・許し／お金・契約／入れるか・決める／門・見張り・止められた物。実機・iPhone・stable も通します。
4. **押し返す字。** 「自分で出来る所をもう一度見る。門に止められた物なら、止めた字を書いて閉じてよい」だけです。`stop_hook_active` が真なら通すので、同じ手番で押し返すのは一回だけです。
5. **hook の形の試し。** `tameshi.js` で 10 通り起こし、外れは 0 でした。

## 5. この 7 日の数（12-24〜12-30・返り 1,018 枚）
目で読んだのは 325 枚です。台本が拾った 124 枚と、終わりに「本人・ください・もらう」などが在る 201 枚を、opus の下請け 3 本で分けました。迷いと見本は私が開いて確かめ、1875 だけは「本人だけ」から「自分で出来た」に直しました。

| 数 | 枚 |
|---|---|
| 本人へ回した数 | **65** |
| そのうち自分で出来た数 | **18**（台本が押し返したのは 12） |
| そのうち本人だけの物だった数 | **47** |
| 押し返しすぎた数 | **90**（押した 102 のうち、回していなかった 64 と本人だけの 26） |
| 取りこぼし（自分で出来たのに押さなかった） | 6 |

- 紙の見本の 1874 と 1875 は、どちらも押し返す側に入りました。
- 押し返しすぎの多くは、「本人が…」を主語にした説明の文と、「見てください」という丁寧な言い回しを、回しと取った物です。
- 目で読まなかった残り 693 枚は、もっと広い網に掛け、当たった 117 枚のうち頼む形の 22 行を目で読みました。迷ったのは `ireru3` の 1 枚だけで、宛てが本人か窓か読めないので数えていません。数えれば、回した数は 66 になります。

## 6. 秒と入れ方
- **秒：** 一回の手番の終わりごとに、約 1 秒増えます（node の立ち上がりが中ほど 0.96 秒・最長 1.9 秒）。判定そのものは一枚 1.3ms です。押し返した時は、もう一手番回る分の時間が足されます。
- **推し：** 今の言葉のままでは入れません。押しすぎが当たりの 7.5 倍あるからです。入れるなら、先に二つ締めてから、次の 7 日で当て直します。
  - 「本人に」と頼む形（してもらう・お願い・貼って・打って）がそろった文だけを数える。
  - 「決めます」を押し返さない言葉に足す。
- **入れ方の下書き：** `README.md` に書きました。`settings.json` の `hooks.Stop` に一行足すだけで、`nidaime-shigoto.ps1` は変えなくて済みます。settings.json を変えるのは本人の手で、入れるかも本人が決めます。

**その他。** 下請けが頼みに無い写しを `~/research/w1894-resourceful/wake/` の中に 2 枚作りました（`_tmpB2.txt` と `.tmp_b3.txt`）。リポジトリの外なので、消さずに置いてあります。会話の中身・鍵・会話の番号は書いていません。

MARK: TOCHUU
