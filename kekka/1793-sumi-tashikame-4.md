# kekka 1793-sumi-tashikame-4.md

2026-12-29 19:25 / machine: second

済み

# 1793 「済み」の仕事の確かめ（4/4）の結果

38枠すべてを、記録の文と札を突き合わせて見ました。koushu-handan の commit・今のファイル、雲の走り、reports とも並べています。読むだけの紙なので、何も変えていません。commit も push もしていないので、版も変わっていません。

**四つの数：跡がある 35 ／ 跡が無い 1 ／ ここから見えない 2 ／ 取り消し・取りやめ 0（足して38）**

- 「する事」と「返す形」は、koushu-state の **nidaime 枝**の `shigoto/1790-sumi-tashikame-1.md` から読みました。紙には「同じ置き場」とありますが、main 枝にはこのファイルがありません。
- `~/.claude` の台本（tsumari-ban.js・turn-mark.js・bridge-pick.js など）は、このPCにある写しで中身を見ました。一代目のPCで今動いている物と同じかどうかは確かめていません。

## 跡が無い（1件）

| 枠 | 名 | 無い条件 | 探した所 | 今も要るか |
|---|---|---|---|---|
| 840 | 急ぎが割り込めない件の再発・確かめの台本の取り残し | 「再起動の後の試し」が無い。札も「次の再起動の後に job-sync-slow.log を読む・今は試せていない」で終わっている | 記録全体を「job-sync-slow」で探した（2件、どちらも頼み側）。後の札で「再起動の後」「slow.log」も探した。pre-commit の版の関門（08c38f115、`.githooks/pre-commit` 64〜69行）は今もある | 要らない寄り。861（長い一手の間は合図が届かない）と 885（前の一手を短くする関門 block-wait.js）で、直し方そのものが替わった。ただ、一代目のPCで job-sync-slow.log を一度読めば安く閉じられる |

## ここから見えない（2件）

| 枠 | 見るファイル（一代目の `~/.claude`） | 見る字 |
|---|---|---|
| 806 | `job-stack.json`・`job-steps/done/2026-12-16-w806-*.txt`・`job-stack.json.bak-20261216-w806` | 208・209・218・305・…・733 が閉じて done にあること。587 だけが残っていること |
| 828 | `orders-open.tsv`・`orders-open.tsv.bak-20261217-w828` | 「済：やらない（枠 828）」の行（775 の 7・2、782 の 2〜5、783 の 1 など） |

## 跡がある（35件）

- 800：v326 の commit 9f117e47a で入れ欄を外した。後で替えた（枠 870：鍵の欄、枠 900）
- 801：9f117e47a。yt-yoyaku.yml に zenyaku がある。札 798〜803 に表と試し（18秒・$0.0012）
- 802：panel.html 902行が `>要点<`
- 803：fbce549ba（v327）。x-honyaku.yml に yoyaku がある
- 804：cb3628a1f（panel-view.js）。後で替えた（枠 854：73b4a50a0）
- 805：cb3628a1f。tsumari-ban.js の写しの 346・396行に枠 805 の線引きがある
- 807：05dc78409（v328）。panel-core.js 778行の headName
- 808：05dc78409。panel.html に緑の文（頼まれた仕事を進めています…）が0件
- 809：d3aba0e86 と c04765ea4（v330・v331）。panel.html に「▶」がある
- 810：2f24b4171（v329）。reports/w810.md
- 811：7de07766e（v331）
- 812：f71d0813d。tools/stall-ring.js 51行が 05:30〜05:45。枠 840 の事実に「05:30 の再起動の後」とある
- 813・814：926840b13。CLAUDE.md 55行（58 止まった物）、tomari.js（brief）、reports/w813.md と w813-research.md
- 815：11e512e7b。panel-view.js に「本人の一言が要る」が4か所
- 817：札 815・817・818 の 5 に、⑥⑦との分け目が一行ある（条件は札の中身そのもの）
- 818：watch-notify.ps1 の写しに「本人の一言が要る止まり」。CLAUDE.md 56行（59）は b4bf1ef6e
- 820：ee2067913。reports/w820.md。inbox-watch.ps1 の写しに sj= がある
- 821：tsumari-ban.js の写しに w821 と toolAt
- 822：230e2e100（v332）。panel-core.js 278行の lab が wakuNum を通す。job-sync.js の写し 774行
- 823：turn-mark.js の写しに urgent-gate。後で替えた（枠 840・861・885）
- 824：札に外しの表と案がある。ただし、やる事にある「reports/ に置く」は handan に無い。控えは一代目の `~/.claude/w794-stage/w824-research.md` にあると札に書いてある
- 829：札 824 の §6 に、消す物の表と写しの置き場
- 833：590183801（v333）。panel.html に pasteHold・tX2・tDiag がある。後で替えた（枠 847・870）
- 837：91ed426a7（v334）。panel-core.js の foot.all と foot-stats.js の写し
- 838：(a)(b) の全文が橋の記録に残っている。844 の事実で「センコが入れ済み」
- 839：札にずれの表と、senko-seikaku.md・senko-kuchou.md の全文
- 841：a511369 と 8ba34dd。panel.html 2043行で釦の字が「まとめ」、summary3 がある
- 842：3d3af29 と 8ba34dd。MutationObserver と k570。kansuji.js の写し
- 843：bridge-pick.js（bridge-pick-last）・bridge-ledger.js（--none）・tsumari-ban.js の写し
- 844：札に「消す行0・書き替える行0」と、「八」の全文
- 845：e362e0e（v338）。今の panel.html 259行が `.shotsrow.btn4row{margin-bottom:0;}`
- 847：当時は未了（ntfy が 403 で断っていた）。後で替えた（枠 870：310a77dd7 で VAIO の受け口へ直に送る、v346。枠 900：v358）。受け口に、12-17 22:37 に通った記録がある
- 848：w848-webkit-send.yml がある。後の札で「w848 訳す・要点を WebKit で押して知らせまで success」（20:06 の出し直し）
- 849：a293093ac（v340）。panel.html 1836行が「様子」

## 関門

- **1（hooksPath）**：`git -C koushu-handan config core.hooksPath` は `.githooks` でした。
- **2〜4（node --check・split-build・serifu・commit・push-mine.ps1）**：ファイルを何も変えておらず、commit も push もしていないので、回していません。
- **作業場の残り物**：照らし合わせ用に、記録の写しを `~/.claude/nidaime-jobs/1793-sumi-tashikame-4/arch.md` に置きました。どの倉の中でもありません。
- **自分で起こした物ではない残り物**：koushu-handan に、追跡されていない `.claude/settings.local.json.vaio` が一つあります。触っていません。

MARK: OWARI
