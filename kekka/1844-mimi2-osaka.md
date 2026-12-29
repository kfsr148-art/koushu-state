# kekka 1844-mimi2-osaka.md

2026-12-30 06:32 / machine: second

済み

七人分の書き手（下請け七本）を走らせました。終わりの知らせを待ちます。

lady（74 行）が済みました。二つの確かめはどちらも外れ 0 です。残り六人を待ちます。

sensei（76 行・外れ 0）も済みました。残りは butler・strategist・blunt・french・ichihime の五人です。

french（73 行・外れ 0）も済みました。残りは butler・strategist・blunt・ichihime の四人です。

strategist（73 行・外れ 0）も済みました。残りは butler・blunt・ichihime の三人です。

butler（73 行・外れ 0）も済みました。残りは blunt・ichihime の二人です。

ichihime（73 行・外れ 0）も済みました。残りは blunt 一人です。

読み手二本（A：大阪の耳／B：麻雀の筋と声の読み）を走らせました。終わりの知らせを待ちます。

読み手 A の直しは 12 行で、外れ 0 です。B を待ちます。

# 紙 1844 の返り：耳打ちの続き・大阪（枠 1126）

大阪の七人分 518 行を書き、読み手二本の直しまで済ませて、手元で commit しました（`d011595ea`）。ただ、押す段で pre-push に止められ、main にはまだ入っていません。決めに従い、別の道は試さずにここで止めています。

## 押せなかった所
打った命令：
```
powershell -NoProfile -ExecutionPolicy Bypass -File "C:\Users\kokoa\.claude\push-mine.ps1" -Repo "C:\Users\kokoa\Desktop\mahjong\koushu-handan"
```
出た字（要の所）：
```
secret-gate: koushu-handan … 秘密の字と形は見つからない（秘密の字 0個・範囲 1）
{"ok":true,"mita":["1840"],"tooru":[]}
押します（pre-push の検査は今までどおり走ります）
pre-push: 遠くの commit（7cfabd8）が手元に無く、消える数を数えられないので止めた（refs/heads/main）。git fetch してから押すこと
pre-push: 大量にファイルが消える押しか、消える数を数えられない押しなので止めた。木が正しいかを確かめること（枠 1090）。
pre-push: 構文検査 … 本体の <script> 7塊 ＋ 直下の .js。NG 0件
fatal: Invalid revision range 7cfabd8de183aa4c0d707a8026e992de8b380b9c..d011595eaa24c124adc863000bf62651fc6bbbaa
pre-push: 秘密の見張りが動かなかった（2）。この回は見ずに通す
error: failed to push some refs to 'https://github.com/kfsr148-art/koushu-handan.git'
git push の終了コード 1
```
commit する前に fetch したときは、origin/main は `d3064f881`（v1661）で、手元の main と同じでした。そのあと押すまでの間に、ほかの働き手が `7cfabd8` を押したと見ています。

- 終了コードは 1 で、5 ではありません。印はまだこちらの物なので、sute の枝は作っていません。
- `d011595ea` は手元の main に、origin/main より一つ先の commit として残っています。
- 次の回は fetch し、`git-heavy.sh` で取り込んでから push-mine.ps1 で押し直せば入るはずです。

## 変えた物
- 足したのは `w1840-mimi2/kaeri/osaka.tsv` の一つだけで、名指しで add しました。本体・`parts/`・声・版の番号・今の耳打ちの 1,089 行には触っていません。版は v1661 のままです。
- 作業木には、紙 1843 の働き手が直している途中の `w1840-mimi2/tehon.js` があります。これは私の物ではないので、add していません。
- 紙に書かれた `mimi2-kaku.md` はどこにもありませんでした。紙 1840 が置いた書き方の紙 `kaki-kata.md` を、その紙と見て進めました。
- 「読み手二本」は、CLAUDE.md の作法 63 にある見極めの下請け二本（opus）と読みました。

## 書いた中身
- **七人全部そろいました**：執事 73・軍師 73・ずんだ 76・お嬢様 74・マダム 73・一姫 73・先生 76、計 518 行です。場面ごとの本数は `kaki-kazu.tsv` の kaku と全部合っていて、欠けは 0 です。
- **番号**：ア は今の行の続き、E7 は今のエの続きの番号です。
- **書き方**：一人ずつ下請け（opus）が、口調表・今の大阪の行・本体の書いた文（shin.tsv）を読んで書きました。
- **まとめた時の直し**：人物どうしでたとえの句が 8 本重なっていたので、直しました（夫婦善哉・乾坤一擲・えべっさんの福笹など）。うち一本は 7.1 秒になったので縮めました。
- **読み手 A（大阪の耳）**：12 行を直しました。
  - 一姫の行で「にゃ」が無い物 5 行
  - 執事の「だすやろ」を「だっしゃろ」に
  - お嬢様の「ごめんやす、でごわす」を「これでお暇でごわす」に
  - 京都の一見さんお断りの匂いがする行 など
- **読み手 B（麻雀の筋と読み）**：16 行を直しました。
  - 一向聴でリーチと言っていた行 2 行を、聴牌に
  - 「取っとき」が残せとも聞こえる行など、切るか残すかが分からない行 4 行
  - ク の「後」の読みを「アト」にするなど、kana 9 行
  - 役牌の言い方 1 行
- **私の目で直した行**：マダム E1-1 の「二つで一揃いの千枚通し」は意味が通らないので、「夫婦箸」に替えました。
- **型の散らばり**：組は 129 種で、一番多い組でも 4.1% です（今の耳打ちは 36.2%）。

## 通した門
- (1) `core.hooksPath` は `.githooks` でした。
- (2) リポジトリの .js は変えていないので、`node --check` に当たる物はありません。直しに使った台本 `hojo.js`・`naoshi.js` は job の置き場にあり、そちらは `node --check` を通しています。`parts/` にも触っていないので、split-build check は該当なしです。`node serifu-extract.js --check` は、serifu.txt・serifu-adv.txt とも本体と一致でした。
- 決めの確かめ：
  - `node w1840-mimi2/tehon.js w1840-mimi2/kaeri/osaka.tsv` は `tehon 518行 外れ 0 組 129種 一番 4.1%（今 36.2%）`
  - 補助の `hojo.js`（決め 2〜4 と本数を数える物）は `hojo 518行 外れ 0`
- (3) pre-commit は通りました。koushu-handan・panel とも、繋いだ物が一字も違わないと出ています。
- (4) push-mine.ps1 は上のとおり止まりました。secret-gate は秘密の字 0、kakari は ok でしたが、pre-push に止められて押せていません。

残り：七人の行と読み手二本の直しは済んでいます。残っているのは、`d011595ea` を main へ押す事だけです（上の pre-push に止められた所）。

MARK: TOCHUU
