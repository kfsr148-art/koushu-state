# kekka w1272-retsu-botan-tsuzuki-2.md

2027-01-01 14:26 / machine: second

済み

雲のパネル検査の落ちを直して押しましたが、紙の終わり（本人の手0回で、公開のパネルから本物の列の段が替わる）はまだ満たせていません。一代目に dan が入っていないためで、この台からは入れられません。

## この続きでした事
1. 前の押し（a2a8aa5dd）の雲の検査「自動検査と配信」の中で、「check（種類:panel）パネルとウィジェット（B）」が落ちていました（FAIL 1件）。出た字は「✗ panel-core.js の読み込みの道が違う（PANEL_VER 427・script の位置 83403／83449・指定 2件・VER 427）」です。
2. 訳は、前の回に私が足した `panel-core.js` の `retsuView` です。今の刻の予備に `Date.now()` を使っていました。この部品の中では今の刻を取らない決まりがあり、検査（`panel-check.js:2848`）はそれを見ています。
3. 直し：`retsuView` は、呼ぶ側（`paintRetsu`）が渡す `nowS` だけを使う形にしました。渡されない時、待ちは「不明」と出ます。パネルは今も今の刻を渡しているので、見た目と送りは変わりません。版は v427 のまま上げていません。
4. 手元で `retsuView` を動かして、待ちの分（「待ち 10分」）と、列を読めていない時の「まだ読んでいない」が前と同じに出るのを見ました。
5. 列の記録（枝 nidaime の `narabi/narabi.json`）の `dan` は、前の回にこの台で試した2件（1272）だけでした。一代目には、まだ dan が入っていません。
6. `~/.claude/oita-ichiran.md` に一行足しました。中身は「紙 1272：一代目の PowerShell に README の一行（`ireru1272.js`）を貼ってもらう・1271 より先に」です。

## 押した commit
- **02f2b6b68**（push-mine.ps1 が出した物・main へ・git push の終了コード 0）
- 版：返事パネル v427 のまま

## 通した門
- `core.hooksPath` は `.githooks`
- `node --check panel-core.js`：通る
- split-build の check：`panel-core.js` は部品ではないので要りません。commit の時に hook が回し、koushu-handan と panel の二つとも「一字も違わない」でした。
- 台詞には触れていないので、serifu-extract はしていません。
- pre-commit：通りました。「パネルを変えたが panel-check.js は変わっていない」という知らせが出ましたが、足した表示・釦・送りは無いので、検査は足していません。
- push-mine.ps1：secret-gate 0個、kakari oseru は ok、pre-push は構文 NG 0件、押せました。

## 残り
1. 一代目に dan を入れる事（本人の手が要ります）。一代目の PowerShell に `w1272-retsu-botan/README.md` の「一代目に入れる」の一行を貼ってもらう必要があります。それまでは、公開のパネルで段の釦を押しても受け手が捨て、列の段は替わりません。
2. 02f2b6b68 の雲の検査の結果は、まだ見ていません。画面の検査は、この押しの後に雲が回し直します。320px と 390px で崩れないかも、手元では見ていません。
3. 段を替えた数と、効くまでの秒は、次の日に数えます（数え方は README にあります）。

止まり：
- 何：一代目の `~/.claude`（kakari.js と受け手 yoshi-btn-recv.js）に dan が入っていない。公開のパネルの段の釦から本物の列の段が替わる所が止まっています。
- 出た字：「2 [{"at":1798780054,"ji":"dan","waku":"1272","kara":0,"made":-1},{"at":1798780069,"ji":"dan","waku":"1272","kara":-1,"made":0}]」（列の記録の dan は、この台で試した2件だけ）
- 試した道：打ち直していない ×0
- 次：本人が一代目で一行を流した後に、列の記録の `ji:"dan"` と一代目の `yoshi-btn.log` を数える
- 足りない：本人の手（一代目の PowerShell で `w1272-retsu-botan/README.md`「一代目に入れる」の一行を一度流す）

確かめ：git grep -c "var now = Number(nowS) || 0," 02f2b6b68 -- panel-core.js
出るはず：02f2b6b68:panel-core.js:1
MARK: TOCHUU
