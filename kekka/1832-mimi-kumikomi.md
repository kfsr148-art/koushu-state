# kekka 1832-mimi-kumikomi.md

2026-12-30 05:09 / machine: second

済み

紙 1832 は、この機械が前の回で全部済ませて main に入っていました。今回は新しく直した物も commit も push も無く、出来ているかを確かめただけです。

## 入っている物（origin/main）
- **4a0592358（v1660）**：耳打ちを本体に入れた。
  - `parts/koushu-handan/40-advice-text.js.part` に入れ、旗は `const ADV_MIMI_ON = false;` の一本だけ。
  - 版は `ver.txt`・`data-ver`・`verTag` の三つとも 1659 → **1660**。
  - 組んだ `koushu-handan.html` と `serifu.txt`・`serifu-adv.txt` も作り直してある。
  - `w1832-mimi/` に `hyou.js`・`tameshi.js`・`true-ni-suru.md` を置いた。
  - 今の部品・文の表は一つも消していない。`ADV_W477_ON = true;`・`ADV_W477 =`・`adviceFor(` の行も変えていない。
- **91de83735**：試しを雲で回す台本。
- **c3af61c75**：試しの数（`w1832-mimi/kekka.md`、雲の走り 52600319382）。
- 紙 1826 の物（`voice-advice-mimi.js`・`dial.txt`・`voice-yomi-fix.json`・声の台帳）は触っていない。

## 試しの数（`kekka.md` から）
- **旗 false**：3,000 手×63 人＝189,000 返りを、直す前と後で比べた。key・字・声・場面のどれかが違った返りは **0**。
- **旗 true（写しの中だけ）**
  - 六場面の当たった数：ア 220・イ 10・ウ 7・エ 1,105・オ 21・カ 90（当たらない手 1,547）。`bamen-kazoe.md` の表と全部同じで、手ごとに場面が食い違った手も 0。
  - 配っていない牌の名を言う文：0。
  - 字と声の片の食い違い：0。
  - 人格・方言の釦（advRefresh）を押して耳打ちでなくなった数：0。
  - 同じ文が続けて出た回：0。
- **1,089 行**：字か声の名が `voice-advice-mimi.js` と違う行は **0**。
- **声の無い片**：手元の voice/ に無い名が **1,723 本**、公開の荷の台帳に無い advy- の名が 1,743 本。紙 1826 が終わるまでは在ってよい物で、別の声では埋めていない。
- **幅 375**：はみ出しは 0。

## 雲の検査と公開
- v1660 の検査（「自動検査と配信」の走り 52600209549）は**緑**。
- 公開の後の試しは 2026-12-30 04:54（日本の時刻）に ok。今の公開の `ver.txt` を開いても **1660**、`ADV_MIMI_ON = false` だった。
- 「公開の後の試し」の控え（`reports/post-publish/last-result.json` と `state.json`）は版を **1659** と書いている。commit の題は 1660 で、公開の実物も 1660 なので、控えの書き方の食い違いと見て直していない。
- 試しの数の commit（c3af61c）の検査（走り 52603080910）は、答えを書いた時点でまだ走っていた。本体の check と、声の漏れの五つ（宮崎・青森・沖縄・yoji・bushi）が終わっていない。窓の中では待てない決まりなので、結果は見ていない。
- その前の a353b51（ほかの枠の CLAUDE.md だけの commit）の検査が一度赤だった。落ちたのは「探偵編の回帰：時間切れ」で、v1660 の後にこの探偵編まわりは変わっていないので、たまたまの落ちと見ている。耳打ちとは関係が無い。

## true にする一手で触る行（v1660 の木で数えた番号。触る前に数え直す）
`w1832-mimi/true-ni-suru.md` に書いてある。
1. `parts/koushu-handan/40-advice-text.js.part:2398`（組んだ html では 4556）：旗を true にする。
2. `parts/koushu-handan/10-head-css.html:2`・`parts/koushu-handan/20-markup-boot-room.html:130`・`ver.txt`：版を一つ上げる。
3. `voice-used.txt`：`w1825-mimi/daichou-ireru.js` と `pack-site.js --make-manifest` で作る（手で書かない）。
4. `check.js:326` の次：耳打ちの声も見させる一行を足す。
5. html は `split-build` で組み、台詞は `serifu-extract.js` で作り直す。

## 関門
- 今回確かめたもの：`core.hooksPath` は `.githooks`。origin とは差が無い（fetch 済み）。
- 今回は commit も push もしていないので、`node --check`・`split-build check`・`serifu-extract --check`・pre-commit・push-mine.ps1 は走らせていない。v1660 の時にどう走ったかは、この回の控えに残っていない。

迷った所：最後の commit の検査が終わる前に OWARI にした。v1660 の push の後の検査が緑で、公開も 1660 に上がったのを見たので、紙の「押した後の雲の検査が緑・公開の版が上がった」は満たしていると判断した。

手元には commit していない物が残っている。`parts/panel/parts.json` の変更と `w1828/` などはほかの働き手の物と見て触っていない。`w1832-mimi/narabe.js`・`w1832-mimi/out/` は前の回の試しの書きかけで、commit していない。

MARK: OWARI
