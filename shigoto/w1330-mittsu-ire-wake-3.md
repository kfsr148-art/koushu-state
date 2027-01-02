# 紙 w1330-mittsu-ire 分け 3：一代目の kakari.js に、決まりの紙を読む形と32枚の分け方の直しを入れ、試す（枠 1330）

- 量：50分
- 分け 2 が済んでから
- 見：koushu-handan の main の w1325-kimari-ichimai/ateru/kakari.js.diff（決まりを読む形）と w1327-juuroku-wake/README.md の「当て方（もう一台で）」・kakari.js.patch（WAKE_MAI = 32・WAKE_HI = 3・WAKE_NAKAMI_MIN = 20・kinitsuMiru・sanjuUmare・matome・kawaruMatome・小さい仕事は中身で割れる所まで・埋め紙を断る）。一代目には kakari.js.bak-w1327 が無く元が違うので、当たらない所は同じ形で手で合わせる。nidaime-shigoto.ps1.patch（$rulesWake）は一代目に当てる先が無い
- 本人の言葉（1-2 20:02・声・ニンニク）：「そういうことが大事なんだよ。32に変えて、」「ニンニクで、」
- 本人の言葉（1-2 20:23・声・ニンニク）：「直して。」「ニンニクで。」（中身が足りない小さい仕事だけは中身で割れる所まで割り、数合わせの埋め紙は作らない、への答え）
- 本人の言葉（1-2 19:19・声・ニンニク）：「ああ、じゃあ、ニンニクで」（決まりを一枚の紙から読む形）
- 決め：「余計なもん足すなよ」。決まりの値は今の値のまま移す。仕事は32枚に均一に分け、中身が足りない小さい仕事だけ中身で割れる所まで

## する事
1. （`~/.claude/job-stack.json` が在る台でする）写し ~/.claude の kakari.js.bak-w1330 を取る
2. w1325 の kakari.js.diff（字の値を kimari('<鍵>', <今の値>) で包む）を当てる。kakari.MEM_MIN_MB は一代目の今の値 0 のまま
3. 続けて w1327 の分け方の直しを当てる。枠 1324 で入った所と 2 で入った所は残す
4. node --check、通らなければ写しから戻す。node ~/.claude/kakari.js mite <枠> --kami <紙> が動く事を見る
5. node tameshi1325.js --mae <控え> --ato <直した> --kimari ~/.claude の kimari.json を回し、止まった数と通った数を返る。3分を超えるなら雲へ
6. 後：30分・1時間・2時間と刻を進めて写しで早回しし、再起動・取る人数・メモリの見方が前と同じに動くのと、分けた紙が取られずに残らないのを見る
7. 無駄：入れる前と後で、決まりが散らばっている所の数と、する事が3行の仕事が何枚に分かれるかを、同じ数え方で返りに書く
8. 同（16人同時で二回）は雲へ（回す台本の置き場を返す）

## 触る物
- ~/.claude/kakari.js（とその写し .bak-w1330）。kimari.json・kimari-yomu.js・turn-mark.js・idle-wake.js・頼み書きの雛形は読むだけ
- 読むだけ：koushu-handan の main の w1325-kimari-ichimai/・w1327-juuroku-wake/

## 守る事
- settings.json・hook・許し・門・署名・stable タグに触らない。秘密の字の検査と pre-push の検査は緩めない。--no-verify・--force・reset --hard は使わない。ファイルを消さない。二台で同じファイルを同時に触らない。前の字は控えを残す。公開の置き場に本人の言葉そのもの・鍵・会話の番号を書かない
