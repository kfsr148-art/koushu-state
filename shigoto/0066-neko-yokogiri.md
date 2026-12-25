<!-- yomu-dake -->
# 0066 スマホの頁で、小さな絵を左右に走らせる時の確かな書き方を調べる（読むだけ・15 分まで・枠 1069・1070）

一枚の頁（HTML と JavaScript だけ）で、数枚の絵を順に替えて走る猫を見せ、画面の端から端まで 3 秒ほどで横切らせたい。下の釦は押せるまま、頁が横にずれない形にしたい。公式の頁（MDN・WebKit・web.dev など）で調べる。手元の物は何も書き替えない。何も入れない。

する事：
1. 動かす道の比べ：CSS の transform: translateX と transition／@keyframes、Web Animations API（element.animate）、requestAnimationFrame で毎こま動かす、の三つ。iPhone の Safari で滑らかさ・電池・裏に回った時の止まり方の違い。
2. 絵のこまを替える道：background-position を steps() で送る形と、img の src を替える形の違い（ちらつき・読み込み）。
3. 上を通る絵を押せなくする：pointer-events: none の働き。position: fixed の絵が画面の外にはみ出しても頁が横にずれない書き方（overflow-x: clip と hidden の違い、iPhone での注意）。
4. 左向きに走らせる時の絵の反転（transform: scaleX(-1)）と、translateX と一緒に使う時の順の注意。
5. 「動きを減らす」設定（prefers-reduced-motion）の扱いとして勧められている事。

書く形：言い分ごとに一行、末尾に元の URL。頭に「推しの組み合わせ」を一行。元が一つしか無い物は「未確かめ」と書く。

書かない物：人の名・家の道・鍵・窓の題・機械の名・置き場の名。調べの言葉にもそれらを入れない。

この紙と同じ名で kekka に載せ、待ちに戻る。守る事は tsugi.md の通り。
