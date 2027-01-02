# kekka w1325-kimari-ichimai.md

2027-01-02 19:24 / machine: second

済み

この紙は二枚に分けて列へ戻しました。直しには手を付けていないので、commit も push もしていません。

**何をしたか**
- 最初の `node kakari.js mite 1325 --kami w1325-kimari-ichimai.md` は `"suru":"wakeru","hajime":true` を返しました。決めのとおり、自分では進めずに分けました。
- 門(1)を見ました：`git -C wt/1 config core.hooksPath` は `.githooks` で、合っています。
- 分けた紙を二枚、写しの外（`~/.claude/nidaime-jobs/w1325-kimari-ichimai/`）に置きました。
  1. `w1325-kimari-a-atsume.md`（する事1・2・4の表と台本の分・5）
     - `~/.claude` の台本から決まりを全部探し、`~/.claude/kimari.json` 一枚に集めます。一つずつ元（本人の言葉か、見つからないか）を付けます。
     - 台本がその紙を読むように直します。値は今のまま移します。
     - 食い違う物は変えずに並べて返します（メモリが一代目 0・二代目 1.5 ギガの件など）。
     - 前の字の控えを残し、写しで30分・1時間・2時間の早回しをします。12人同時を二回（雲）回し、違う動きと二重取りが0かを数えます。散らばっていた所の数と、仕事一つの秒も数えます。
     - 置き場は koushu-handan main の `w1325-kimari-ichimai/`（`kagi/` は除く）です。
  2. `w1325-kimari-b-kagi.md`（する事3と4の鍵の分）
     - `~/.claude/kimari.json` の書き換えだけを止める PreToolUse の鍵の台本を、新しいファイルとして作ります。
     - 写しで試し、止まる数と、ほかの台本の直しが止まらない数を数えます。
     - 本人が貼る一行を返します。本物の settings.json は触りません。
     - 置き場は `w1325-kimari-ichimai/kagi/` だけです。
- 二枚が同じファイルを触らないように、決まりの紙の道を `~/.claude/kimari.json` に揃えました。本人の言葉・決め・守る事も両方に写してあります。
- `node kakari.js wakeru 1325 --moto w1325-kimari-ichimai.md --kami <a> --kami <b>` の返りは `{"waketa":"1325","kami":["w1325-kimari-ichimai-wake-1.md","w1325-kimari-ichimai-wake-3.md"],"moto":["w1325-kimari-ichimai.md"],"aki":2,"shu":"toru"}`（exit 0）でした。

**門**
- node --check・split-build・serifu-extract・commit・push-mine.ps1 は、今回は直しも commit も無いので走らせていません。
- 写しの作業場（`nidaime/ww1325-kimari-ichimai`）に書きかけの物はありません。

**残り2件**
1. w1325-kimari-ichimai-wake-1.md（集める・台本を直す・早回しと12人同時の試し）
2. w1325-kimari-ichimai-wake-3.md（鍵の台本・写しでの試し・本人が貼る一行）

止まり：
- 何：枠 1325 はこの台では進めていません（取った時に分ける決まり）。二枚の分けた紙が列で空いた台を待っています
- 出た字：「{"waku":"1325","kami":"w1325-kimari-ichimai.md","motsuFun":0,"suru":"wakeru","hajime":true,"sanjuppun":false,"tsugiFun":0,"wakenaiKazu":0,"kotoba":"取ったら必ず分ける：wakeru <枠> --moto <紙> --kami <道> --kami <道>…／分けられなければ wakenai <枠> --kami <紙> --wake <訳> を書いて続ける"}」
- 試した道：kakari.js mite ×1／kakari.js wakeru ×1（打ち直していない）
- 次：空いた台が wake-1・wake-3 を取って回す
- 足りない：人の手は要りません。鍵の一行を貼る本人の手は wake-3 が済んだ後に要ります

確かめ：git rev-parse --abbrev-ref HEAD
出るはず：nidaime/ww1325-kimari-ichimai
MARK: TOCHUU
