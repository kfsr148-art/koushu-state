# kekka 1901-mimi3-matome.md

2026-12-30 17:43 / machine: second

済み

The seven tables on origin/main all have 0 missing. Waiting for the four writers to finish.

The kyoto french writer is running; three other writers are still running too.

The rule matches std, bushi and miyazaki on every group (osaka differs on 3, and I'm leaving osaka alone). Writers are still running for yoji butler, yoji strategist, kyoto french and kyoto ichihime.

Yoji butler passes with 0 misses. Writers are now running for yoji strategist, yoji blunt, kyoto french and kyoto ichihime.

Yoji strategist passes with 0 misses. I sent out yoji lady; four writers are still running (kyoto french, kyoto ichihime, yoji blunt, yoji lady).

Kyoto french passes with 0 misses. Kyoto sensei is the last kyoto writer and is now running. Yoji blunt, yoji lady and kyoto ichihime are still running too.

Kyoto ichihime passes with 0 misses. Yoji french is now running. Still running: kyoto sensei, yoji blunt, yoji lady.

Both kyoto readers are running. Also running: yoji blunt, lady, french and ichihime. After those, only yoji sensei is left to write.

Yoji blunt passes with 0 misses. The last writer, yoji sensei, is now running. Still running: yoji lady, yoji french, yoji ichihime, and the two kyoto readers.

Yoji lady passes with 0 misses. Still running: yoji french, yoji ichihime, yoji sensei, and the two kyoto readers.

Kyoto humor-eye reader: 383 keep, 16 to fix. Three of those 16 are butler/strategist lines that paper 1879 already wrote. The paper says lines already written are not rewritten, so I'm leaving those three as they are and listing them in the report. I'm waiting for the local-eye reader before I start fixes.

The kyoto fixer is running. Also running: yoji french, ichihime and sensei.

The kyoto table is now 399 lines with 0 misses and 0 missing. The two readers are doing their second read of the 25 fixed lines. Yoji french, ichihime and sensei are still being written.

Humor-eye second read: 4 to fix. Waiting for the local-eye reader's second read.

Yoji french passes with 0 misses. Still running: yoji ichihime, yoji sensei, and the kyoto local-eye reader's second read.

The kyoto third-round fixer is running, along with the yoji ichihime and sensei writers.

Yoji ichihime passes with 0 misses. Yoji sensei is the only writer left, plus the kyoto third-round fixer.

Kyoto is committed. Only yoji sensei is still being written; once it's in I'll put the yoji table together and send out the readers.

Both yoji readers are running. When they finish, the fixes go in, I put the table in place, and then I do one more merge and push.

Yoji humor-eye: 23 to fix. Waiting for the local-eye reader.

Two yoji fixers are running: one has 28 lines (butler, strategist, blunt), the other 22 (the remaining four people).

Fixer B (22 lines) passes with 0 misses. In コ, ［二索］ appears in std on main as well, so I'm leaving it. Waiting for fixer A.

Both yoji readers are doing their second read of the 50 fixed lines.

Humor-eye second read: 4 to fix. Waiting for the parenting-eye reader's second read.

The yoji third-round fixer (8 lines) is running. After that come placing the table, the commit, and the merge and push.

# 紙 1901 の返り：耳打ちの表を九つの方言とも main に入れました

九つの方言の表がそろい、origin/main に在ります。kaki-kazu.tsv と突き合わせて、九つとも欠け 0 でした。`tehon.js` の外れも、今回入れた五つは全部 0 です。

| 方言 | 行 | tehon.js（外れ・組の種類・一番多い組の割合） | 欠け |
|---|---|---|---|
| std・osaka・hakata・aomori | 各 399 | （前から main に在った物・今回は触らず） | 0 |
| miyazaki | 399 | 外れ 0・153 種・2.8% | 0 |
| okinawa | 399 | 外れ 0・156 種・2.5% | 0 |
| bushi | 399 | 外れ 0・142 種・2.3% | 0 |
| kyoto | 399（七人×57） | 外れ 0・157 種・2.5% | 0 |
| yoji | 399（七人×57） | 外れ 0・165 種・3.5% | 0 |

欠けの数え：手順の紙には数える道具が無かったので、`kaki-kazu.tsv` の `kaku` と突き合わせる小さな数えを作りました（`~/.claude/nidaime-jobs/1901-mimi3-matome/kazoe.js`）。origin/main から取り出した九つの表に通しています。

## したこと
1. **宮崎・沖縄・武士**：前の紙の表を `w1868-mimi3/kaeri/` に置き、置いた所で `tehon.js` の外れ 0 を見てから、一つずつ名指しで commit しました。
   - 宮崎：紙 1881 の `miyazaki-naoshi.tsv`。
   - 沖縄：紙 1883 の `okinawa-final.tsv`。
   - 武士：紙 1884 が clone に残した物。
   - 時間切れで失わないよう、この三つは先に一度押しました（6a183e5da）。紙の「一回で全部押す」とは違い、押したのは二回です。
2. **京都**：
   - 紙 1879 で書けていたのは執事と軍師の二人でした。二人とも書き直さずに使いました。
   - 残りの五人（ずんだ・お嬢様・フランス・一姫・先生）を `mimi3-kaku.md` の手順で書きました。
   - 読み手二本（土地の目・笑いの目）が「直す」とした行と、人どうしでたとえが重なった 2 行、合わせて 25 行を直しました。
   - 二度目でも「直す」が付いた 5 行は三度目を書き、表に入れました。
3. **幼児**：七人とも新しく書きました（紙 1885 には書けた人物がありませんでした）。
   - 読み手二本の「直す」、たとえの重なり 2 行、text と kana の食い違い 1 行、合わせて 50 行を直しました。
   - 二度目でも「直す」が付いた 8 行は三度目を書き、表に入れました。
4. **押し**：取り込みと `push-mine.ps1` を `local-run.ps1` で裏に回し、`kumo-set.ps1` で待ちを登録しました。二回とも押せたので、待ちは消してあります。

## 私が決めた事（見てほしい所）
- **幼児の先生の本数**：kaki-kazu.tsv では先生だけ 104 本になっています。これは紙 1840 の先生の行がまだ無かった時の数です。今は main に紙 1840 の先生の行が 73 本在るので、`tasu` の 57 本だけ書き、番号は紙 1840 の行の続き（nan1840+1）から振りました。欠けもこの数で数えています。
- **紙 1879 の行は直していない**：読み手は、紙 1879 が書いた執事と軍師の行にも「直す」を 5 本付けました（執事 ア7・ケ9・E4 9、軍師 キ9・ク9）。紙の「書けた行は書き直さない」に従い、そのまま残しています。
- **番号の振り直し**：京都の 18 行は、番号が紙 1840 の行と重なっていました（E7 など）。main の std と同じ決め（今ある一番大きい番号＋1 から振る）で番号だけ振り直し、字は一字も変えていません。幼児は振り直す行が 0 でした。
- **沖縄の作業木**：clone の作業木には、commit されていない沖縄の表の直しが残っていました。紙 1883 の最終版で置き換え、前の物は `1901-mimi3-matome/mae/` に写しを取ってあります。

## 三度目の行（表に入っています）
- **京都**：
  - ずんだ サ10「七対子は鴨川のカップルなのや。［西］はお邪魔虫、払うて攻めよう。」
  - ずんだ ケ10「渡月橋は走って渡ろ！ 役牌は鳴いて攻めるさかい、［南］はさいなら。」
  - お嬢様 サ8「七対子は葵祭の二葉葵どす。まず［西］の枯れ葉を払うて攻めます。」
  - 先生 サ6「攻めますえ。［西］は書き損じの賞状、払うて七対子を揃えまひょ。」
  - 先生 ク9「お点前は一礼から。守りでも［九筒］を先にほかして、降りるんはまだまだどす。」
  - 訳：二度目の読みで、似た行との重なり・七対子を崩すように聞こえる・たとえが繋がらない、と言われた行です。
- **幼児**：
  - 執事 キ10「［北］はおべんとうのバラン、よけて払って平和で攻めましゅ。」
  - 執事 E4 7「宝ものだらけでしゅ！［南］はぼっちゃまのへそのお、きりのはこで守りましょう。」
  - ずんだ コ10「混一色はきいろいようちえんバシュ。［北］はのりおくれ、払って攻めて。」
  - フランス コ7「贅沢でしゅの！［北］はケーキのうえのピーマン、払って一色に染めましょ。」
  - フランス サ5「攻めましゅの。［西］はきのうのバゲット、払って七対子のペアしゃがし。」
  - フランス サ7「七対子で攻めるなら、［西］はおやしゅみのじかんのテレビ、けちて払いましょ。」
  - 一姫 ク10「まだおきてるにゃ。［九筒］はけだま、けほっと払って、降りるのはあと。」
  - 一姫 E6 9「［南］はおにわでとったとかげ、くわえてかえって守るにゃ。」
  - 訳：二度目の読みで、たとえの重なり・聞き取りにくさ・崩し方がほかの行と揃っていない、と言われた行です。

## 気に入った行
- 京都 ずんだ「障子の張り替えは端から破るさかい、攻めるならまず［南］なのや。」
- 京都 一姫「［南］は二条城の鶯張り、きゅっと鳴る前に払うて押しよし。」
- 幼児 執事「ぼっちゃまのおはなをかむように、［南］をちーんと払いましょう。」
- 幼児 軍師「［南］からまめまきだ、おにはしょと、攻めはうち！」

## commit（版は上げていません：言葉の表だけで、本体・画面・声は触っていない）
- 77ef906dc 宮崎
- 7ae16ef07 沖縄
- 8dc62a32a 武士
- 8ffed03ee 京都
- 35a1ce153 幼児
- 取り込み：一回目の押しで 6a183e5da、二回目の押しで 68d2dad18 まで origin/main に載りました。

## 門
| 門 | 結果 |
|---|---|
| (1) core.hooksPath | `.githooks`（合格） |
| (2) node --check | clone の中の .js は変えていないので要りません。作業場に作った kazoe.js・kumu.js・sasikae.js は通りました |
| (2) split-build.js check | parts に触っていないので要りません |
| (2) serifu-extract.js --check | 本体の台詞に触っていないので要りません |
| (3) commit（pre-commit hook あり） | 五回とも hook が走って通りました |
| (4) push-mine.ps1 | 二回とも secret-gate は秘密 0、kakari.js oseru は ok、pre-push は NG 0 件で、push の終了コードは 0 でした |

stable のタグには触っていません。ほかのリポジトリにも押していません。

残り0件

MARK: OWARI
