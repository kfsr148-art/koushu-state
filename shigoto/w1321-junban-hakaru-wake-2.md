# 紙 w1321-wake-2：12人同時の二回を雲で回す形を作る（枠 1321 の分け 2）

- 元の紙：w1321-junban-hakaru.md（する事 2）
- する事：12人同時で二回、写しの列（KAKARI_STORE の作り値）で、順番の紙と別々にできる紙を混ぜて、分ける・取る・済みにする、を回す雲の台と workflow を作る。前（kakari.js.w1317-mae）と後（kakari.js）の両方を回し、前の紙が済む前に取られた数・二重に取られた数・合った数を同じ数え方で数え、結果は reports/ の新しい一本だけを押す形にする。一代目では刻の遅れで落ちるので雲で回す。workflow は作るだけで起こさない。窓が押した後に起こす命令（gh workflow run …）を返しに書く
- 参考：`w1314-okurinaosu/tameshi/kumo1318.js` と `.github/workflows/w1318-kumo-sokutei.yml`
- 触る物：`koushu-handan/.github/workflows/w1321-kumo-junban.yml`（新しく一本）と `koushu-handan/w1317-junban/kumo1321.js`（雲の台・新しく）と、雲へ載せる kakari.js の前後の写し（w1317-junban/ の下の新しいファイル）。~/.claude/kakari.js と kakari.js.w1317-mae は読むだけ
- 書かない物：本物の列・ntfy・koushu-state。秘密を使わない。git の add・commit・push はしない
- 要る本人の言葉：「測らないとダメだ」／「順番にしかできない紙は、前の紙が済むまで、どの台も取らない」（1-2 15:17）／「余計なもん足すなよ」
- 順：分け 1 と触る物が重ならないので同時に回してよい（結果の読みは窓が押して雲が返ってから）
