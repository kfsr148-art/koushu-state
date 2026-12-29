# kekka w1137-8-koe-ji.md

2026-12-29 14:44 / machine: second

済み

# 枠 1137-8 の答え：数えは九つとも済んでいて、甲（台本）を作り、甲と乙の二つを押せる形まで揃えました

押せる形が二つ揃いました。甲は台本に 606 本を足す物、乙は字の直し 526個を v1660 で当て直した物です。押してはいません。雲の声作りも起こしていません。いつもの写し `koushu-handan` の作業木は変えておらず、commit もしていないので hash はありません。

## 1. 数えの走り
- `local-done-w1137-7reach.txt` は在り、中身は `OK` でした。ログの終わりは `== end 14:09:17` です。
- 6 つの方言はどれも「誤り 0」で済みました。それぞれの行の `FAIL … rc=1` は「声の無い名が 0 でない」という印で、走りが誤ったのではありません。

## 2. 方言ごとの声の無い名
| 方言 | 声の無い名 | 誤り |
|---|---|---|
| aomori | 88 | 0 |
| bushi | 63 | 0 |
| hakata | 125 | 0 |
| kyoto | 112 | 0 |
| miyazaki | 55 | 0 |
| okinawa | 50 | 0 |
| osaka | 68 | 0 |
| std | 12 | 0 |
| yoji | 41 | 0 |

- 和は 614 本、方言の間の重なりを除くと 611 名です。

## 3. v1659 と乙の重なり
- **main の今：** fetch すると、GitHub の origin/main は `f2a810942`（v1659）でした。いつもの写しの main（`6707870eb`）はそれより後ろにありますが、触っていません（fetch で印が進んだだけです）。
- **行で見た重なり：** 同じ行を直していたのは 2 行です。どちらも `ADV_WORD_LIT` が一行に入った大きな行です。
  - `advice-tone-core.js` 1545 行目
  - `40-advice-text.js.part` 1626 行目
- **字で見た重なり：** この 2 行を JSON の葉ごとに比べました（`lit3.js`）。葉 294 のうち main が変えたのは 132、乙が変えたのは 5 で、両方が変えた葉は **0** です。同じ字を直した番号は無いので、両方の字を並べる物はありません。
- **ほかの行：**
  - main の 40 の 85 行目は、乙の 81〜82 行目と重なりません。
  - main の 70 の 526・2025〜2026・2377 行目は、乙と重なりません。
  - 部品 10・20 と `ver.txt` は版の字だけが重なります。
- **古い乙の patch：** 6164697bf の上に作った物なので、今の main には行のずれ（2 行・版・台詞の抜き）で、そのままでは当たりません。消してはいません（`w1137-5-koe-ji/work/out/otsu-v1658-ji.patch`）。
- **乙を v1659 の上で当て直しました。** 同じ道具（`apply526.js`・`yoji4.js`）を使いました。
  - 526個、置き換えは部品で 539、core で 35、食い違い 0 です。
  - 幼児の 4個（J278・J740・J750・J762）も入れ、古い鍵は残っていません。
  - 版は v1660 に三か所揃えました（v1658 は main がもう使っているためです）。
  - 当て直した物が「前の乙＋main の変わり」と同じかを、行と葉で突き合わせました（`same3.js`）。三つのファイルとも違いは 0 です。

## 4. 甲（台本）
- **v1659 で声が足りた名：** 新しく声が付いた名は **0** でした。yoji の「よー。」69 本は、611 名と一つも重なりません。
- **初めから台本に名が在った 5 名**（advy-50641b95・bda7e9cc・b8df5d29・0d18893e・c62ff6b2）は、足しません。
  - ただしこの 5 名は v1657 から台本に名だけ在り、`voice/` に声がありません。50641b95 は `reports/voice-m4a-out/` にだけ在ります。
  - 甲とは別に、この 5 本の声を揃える手が要ります。
- **足した名：** 606 名・29,425 字です。名と字は、乙を当てた core の `advDialVoice` ですべて合いました。
  - 足した所は、`voice-advice-dial.json`（鍵の順）・`voice-advice-dial.txt` と `voice-plan/dial.txt`（後ろへ 606 行ずつ）・`voice-plan/w1137e-add.json`・`reports/w1137e-koe-add.json` です。前の行は消していません。
- **読みの見張りに掛かった字：** 82 本でした。雲で読まれた今のカナの台帳（`reports/voice-kana.tsv`）の前例と、読みの物差しの `judge` で突き合わせました。
  - 70 本は、同じ前後の字の前例が全部通っていました。
  - 前例の無かった 12 本は、もっと短い並びで見直しました。「押さな」14 本、「押し通」109 本、「引くな」9 本、「引くん」46 本、「小三元に」179 本の前例が、どれも全部通っていました。
  - 前例が一本も無かったのは「ここは押しどす」（advy-e422189a）だけです。今ある直し `引き(?=どす)→ヒキ` と同じ形で、`["(?<![一-龯々])押し(?=どす)","オシ"]` を `voice-yomi-fix.json` に 1 本足しました（309→310 本）。
  - 「押しどす」は今ある台本・カナの台帳・台詞のどこにも無いので、今ある声の読みは変わりません。`voice-yomi-gate.js --self` は 30/30 で通りました。
- **気を付ける所：** 数えは「v1657＋乙」の html で行った物で、v1659＋乙で数え直してはいません（数え直すと 2 時間半ほど掛かります）。
  - main が消した字 182 の 12 字の切れ端は、611 名の字には残っていませんでした。
  - ただし方言に直した後の字とは突き合わせきれないので、雲の声の数え（voice-reach）を最後の確かめにしてください。

## 5. 写しの検査
| 検査 | 甲だけ（kou） | 甲＋乙（kh） |
|---|---|---|
| `node --check`（advice-tone-core.js・voice-advice-persona.js、html の `<script>` 7 塊） | 通った・NG 0 | 通った・NG 0 |
| `split-build.js check koushu-handan` | ok | ok |
| `serifu-extract.js --check` | 二つとも本体と一致 | 二つとも本体と一致 |

- CR は、変わったファイル 21 と patch 2 を合わせた 23 ファイルで 0 です。
- 甲を当てた後に mkkou を空打ちすると「足す名 0」でした。

## 6. 置き場・当てる順・sha256・本数・大きさ
**置き場：** `C:/Users/kokoa/.claude/nidaime-jobs/w1137-8-koe-ji/work/`
- `out/kou-v1659.patch`（甲・6 ファイル・15,930,907 バイト）
  - sha256 `67d0fdcd1e67b42e177c49bfc725c808ee6522b79bdc2cf2fa92ff31251a0f10`
- `out/otsu-v1660.patch`（乙・9 ファイル・9,557,536 バイト）
  - sha256 `0a3dafe5172c2595da0945c927ee502f95837308728102f436f553d5e7398bd2`
- 写しは `kou/`（甲だけ）と `kh/`（甲＋乙）で、どちらも土台は `f2a810942` です。

**当てる順：** 甲 → 雲の声作り（606 本）→ 乙と台帳（voice-used）です。
- 二つの patch が触るファイルは重なりません。`git apply --check` は、甲を当てた後に乙を当てても、乙の後に甲を当てても通りました。

**当てた後の sha256（甲のファイル・どちらの写しも同じ）：**
- voice-advice-dial.json `3c90483c14f85b7e7dd4ae508906bd54c17117db13b49bca0c5ec46e3aecdc51`
- voice-advice-dial.txt `de408baf01c1bd2caabdd3af6264c09b349298fd07fc208bc2e2fde54667c191`（62,331→62,937 行）
- voice-plan/dial.txt `5a61eba033efe28d4492ce21de34f02ed01254f958e0cf0ac88c807b6c829323`
- voice-plan/w1137e-add.json と reports/w1137e-koe-add.json `5c2248ba75eff2a760b5f070708adcc0fc9f1967e56cfb2b3c5eb5395c1101cd`
- voice-yomi-fix.json `0849612b78f73176710131137101be5790e4f0614b7086fb5f33e1f28e12a20f`

**当てた後の sha256（乙のファイル）：**
- advice-tone-core.js `c6f422834d00abf2ffa84bfa6e33f00c50caae0bee0c64105bd4c01d49f84d2e`
- koushu-handan.html `d14384a0d16f66ae3fe031559b6af5b03a52a80e9c09b4b22a08f076e23f68a1`
- 10-head-css.html `95f7222aaf106c8487a447da6395bb7071f08cd5195a0a3a23c8b4a3964f56bc`
- 20-markup-boot-room.html `8308446d4bf244ff64c06c1a361356d759dd37d210d5af0fc01079ef79f41885`
- 40-advice-text.js.part `2bf3429afc002bd0bc131900919aa885a1c910b6f4059ce447daa14c77afc59a`
- 70-tone-judge-facts.js.part `9267cbfdb34e3e7eabaa249e4c02889e15c6dbe5e85ff4b2981e1d2d6742e378`
- serifu.txt `e9406c3d11aede49ab4d2c2bb58e7b30ac6de430b60925466dd1a8ecedabdc9e`
- serifu-adv.txt `422433d210e6ab941db92e4359748a7395b18617e7640b0e37147bba030783c0`
- ver.txt `fe35907591696b6a53ef1010575751a6ff02c810b26a6738e718fbfab4af0e55`（1660）

**作る声：** 606 本です。ほかに、台本に名だけ在って声の無い 5 本があります。

**見込みの大きさ：** 一本 20.8KB で数えると 12.3MB、一字 579B で数えると 16.2MB です。

**使った道具（work/ に在り、どれも `node --check` が通りました）：** mkkou.js（reach の置き場を w1137-5 に向けた写し）・lit3.js・same3.js・gone.js・stale.js・yomirei.js・yomirei2.js・scriptchk.js

## 門
- (1) `git -C …/koushu-handan config core.hooksPath` は `.githooks` でした。
- (2) `node --check`・`split-build.js check`・`serifu-extract.js --check` は、上の 5 のとおり二つの写しで通りました。
- (3)(4) pre-commit と push-mine.ps1 は、紙が押さないと決めているので走らせていません。commit の hash はありません。
- 版：main は v1659 です。乙の写しは v1660 です。

MARK: OWARI
