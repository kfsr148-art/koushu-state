# kekka 1791-sumi-tashikame-2.md

2026-12-29 19:21 / machine: second

済み

# 1791 済みの枠の突き合わせ（2/4）の結果

41枠を全部、記録と残っている跡で突き合わせました。**「跡が無い」と言える枠は一つもありませんでした。** 読むだけの紙なので、ファイルの変更・commit・push は一つもしていません（commit hash・版はありません）。

## 四つの数（足して41）
- **跡がある：40**
- **跡が無い：0**
- **ここから見えない：1**（944）
- **取り消し・取りやめ：0**

最初に一つだけ。紙が指す `shigoto/1790-sumi-tashikame-1.md` は koushu-state の main にはありませんでした。枝 nidaime の commit 999fa20f1c に入っていたので、そこにある「する事」「返す形」を読んで、そのとおりにしました。

## 跡が無い
無し。全部の枠について、名前が替わっただけの物も含めて、言葉を替えて探し直しました。後の枠でパネルの組みが変わった物は「後で替えた」としています。

## ここから見えない
- **944（940・942・943 を棚へ戻す）**
  - 見るファイル：一代目の `~/.claude/orders-open.tsv`、`~/.claude/job-steps/shelf/w944-withdrawn.json`、`~/.claude/ledger-close.log`
  - 見る字：「取下・棚へ（枠 944」、ledger-close.log の 22:47:50 の行
  - 二代目の `~/.claude` の写しには、このファイルがありませんでした。
  - 棚の課題 #90・#87・#88・#91・#97・#100・#101 は今は全部閉じています。いちばん早く閉じたのは #90 の 12-22 08:53 で、944 が開いたままを確かめた 12-21 22:37 より後です。食い違いではありません。

## 跡はあるが、済みの条件の一部が札の時点でも欠けている物
これが「怪しい物」の候補です。やり直すかどうかは次の紙で決めてください。
- **907（rtk）**：条件は「使用量の合計の比べ」ですが、比べたのは返しの字数だけでした（0.7%）。札にもそう書いてあります。
- **909（cocomem）**：比べたのは字数で、使用量ではありません。札の「限り」に書いてあります。
- **931（tokenbuild）**：有料で鍵が要るため入れていません。札では「不合格」と「未実行」で、入れなかった訳は reports/w931.md にあります。置き場の数が減った条件だけ合格です。
- **933（Sonnet と Opus の振り分け）**：「前と後の使った量の比べ」が未実行のままです。振り分けはその後、枠 950 で替わっています。
- **938・910・912〜917・920〜923・929・930**：パネルとマスコットは、作り値や雲の Safari（幅 390）で確かめた物です。本人の iPhone の実機ではまだ見ていません。
- **918**：「わざと落とした雲の走り」の条件は、雲ではなく手元の走りを落として確かめています。

## 跡がある（40）
koushu-handan の origin/main の commit とファイルで見ました。印〔写し〕の物は、二代目の `~/.claude` にある写し（12-23〜24 付け）で見た跡です。一代目の今の様子そのものではありません。

- 900：d6028451d（panel v358）・reports/w900.md・shots/w900-dead.png・パネルの「VAIO の受け口が応えない」。#86 は 12-19 20:44 に閉じた（枠 919）
- 901：455fa833a。#82〜#86 は全部「棚-採用」の印。〔写し〕shelf-run.js に five_hour・seven_day を読む所
- 902：a3af29536・2c8586473・.claude/agents の三本。〔写し〕skills/caveman
- 903：721ce6979・shots/w903-old.png と w903-new.png。〔写し〕okiba.js の「枠 903」
- 904：#83 は 12-19 18:59 に閉じた。〔写し〕resume-note.js・pick-resume.ps1
- 905：tools/panel-diff.js・tools/visual-website-diff/pagediff.py・reports/yarikata.md の「2の2」
- 906：〔写し〕skills/deepdive と bridge-card.js の三行の門
- 907：〔写し〕bin/rtk と caveman の SKILL.md 27 行目
- 908：ef3d23a25（.claude/skills/koushu-handan-dev/SKILL.md）。〔写し〕bin/skill-doctor
- 909：〔写し〕omoide.js
- 910：523a7f5b6・cfc6754ca・3e95619e3（v1645）。#85・#82 は閉じた。後で替えた（枠 938：読み直しと判定中）
- 911：2ccbd9895・tools/horidashi.js の 20 行目（二つの軸）。掘り出しの記録は 12-19 12:49 が最後
- 912：2f28a39bd（v359）。番号の一覧は今も panel の 70 番の部品にある。後で替えた（▶・つぎは枠 915 で消した／台ごとに分けたのは枠 1181）
- 913：d461ca4db（v360）。後で替えた（枠 1135：くわしくは五行だけ）
- 914：fe1dc6cda（v362）。loopFold が 20-body.html から消えた
- 915・916：fe1dc6cda。70 番の部品の 136 行目に「▶・つぎ・ほかの予定・済んだ N件 は出さない」
- 917：fe1dc6cda。90 番の部品の 66 行目に「v362（枠 917）」
- 918：fe1dc6cda・panel-check.js の ochita の試し。〔写し〕ochita.js
- 919：4752b1291。yt-yoyaku.yml と x-honyaku.yml に `[ "$C" = 200 ]`。「届けた」の行は枠 937 の札（02:55）で出ている
- 920・921：fe1dc6cda。番号の一覧（fr-n・fr-now）が今もある。後で替えた（枠 1181）
- 922：84fb275de（v363）。「リセット時の見込み」の字はパネルのどこにも無い
- 923：84fb275de。70 番の部品の 67 行目に「v363（枠 923）」
- 924：e7e46a172（v364）・panel-view.js に「枠 924」が 2 か所
- 925：fa9a5771e。〔写し〕job-sync.js と frame-measure.js に「枠 925/927」。後の札に見込みと実測の差が出ている
- 926：ed8bd57f0・369e4a0d2・13e090759。scope-pick.js の 13〜15 行目
- 927：b9ed9196e・reports/w927.md。枠 928 の札の頭に差 -3 分
- 928：b9ed9196e・reports/w928.md。〔写し〕bridge-card.js の「未実行」
- 929：1fffa50d4（v365）。panel-core.js と 50 番の部品に「済み」の字
- 930：4ab5df1c6（v366）。50 番の部品の 22 行目
- 931：4ab5df1c6・reports/w931.md（入れなかった決めの記録）
- 932：8bec14865。作法62 は今は .claude/skills/mawashi/SKILL.md の 188 行目（後で替えた：枠 1076 以後に CLAUDE.md からスキルへ移した）
- 933：927d00814。mawashi の作法63。hataraki-1〜3 は model: opus
- 934：e186ca835・docs/buhin/panel-okurenai-hikae.md・docs/buhin/serifu-futatsu.md。〔写し〕buhin-ichimai.js と hotspots-card.js
- 935：c4eff6821。mawashi の作法47 の一。〔写し〕idle-wake.js・reboot-hold.js・rewake-limit.js・shelf-run.js に「枠 935」。残りの条件は枠 936 の札で合格
- 936：58f9532bc。#88 の本文 4〜5 行目に「足し（枠 936）」
- 937：bdd5b0041・221cc60a0。tools/x-text.js の 34 行目、x-honyaku.yml の `--tools ""`
- 938：50dc0f9d9・84a22f30c・75ff1c6de。phone-gate-kit/mascot/hantei.ts と lib/mascot.js の 173 行目。#96 は閉じた
- 939：100e7ecf8・reports/w939.md。#94 は閉じた。〔写し〕yt-fetch.js に PYTHONIOENCODING

## 関門と、手を付けなかった所
- `git -C koushu-handan config core.hooksPath` は `.githooks` でした。
- 何も変えていないので、node --check・split-build check・serifu-extract --check・commit・push-mine.ps1 は、どれも回していません。
- 手元の clone は main が origin/main より 2 つ遅れていますが、そのままにしました。読んだのは全部 origin/main です。clone にもとからあった、まだ git に入っていないファイル（.claude/settings.local.json.vaio）にも触っていません。
- 書いたのは、この仕事の場所にある読むための控え `w/arch.md` と `w/tree.txt` だけです。

MARK: OWARI
