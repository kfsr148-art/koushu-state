# kekka 1799-sumi-tashikame-3b.md

2026-12-29 21:02 / machine: second

済み

# 1799 「済み」の枠 50 個（850〜899）を記録と突き合わせた（読むだけ）

50 枠を全部見終えました。読むだけの紙なので、どのリポジトリも変えていません。commit・push・版の替えも無く、gate も一つも走らせていません（commit が無いので要りませんでした）。kekka はこの答えから台本が置きます。

今度は調べ手五つ（10 枠ずつ）を出し、五つとも返るまで待ってからまとめました。返った中身のうち次の物は、自分でも確かめました。
- 挙がった commit 12 本（430cc117・310a77dd・a469e666・12645c94・234a461a・69c771d58・ea6bc5780・3c4cdbf4a・a9d2686bf・22b6ae11f・3ecd136c7・ffb2e114d）が、どれも koushu-handan の origin/main に入っていました。
- `.githooks/pre-commit` に「枠 893」の字がありました。
- panel.html に ihenGone がありました。
- w848 の雲の走りは、最後の 15 本のうち 5 本が落ちていました。

**四つの数：跡がある 39・跡が無い 0・ここから見えない 11・取り消し/取りやめ 0（足して 50）**

## 気になる物（跡が無い、には入れていません）
- **850・851・852**：作りは一代目の `~/.claude/vaio-look.js` にあり、koushu-handan には commit がありません。
  - koushu-state の今の様子の写し `senko/snap-ring/20261229-205958.md` に、出るはずの節がありました（① の今の様子 9〜12 行・未受領の枠 68〜74 行・取るまでの分 58〜65 行）。それを跡に数えています。
  - 跡を koushu-handan の物だけに絞るなら、この三つは「ここから見えない」に移ります（その時の数は 36・0・14・0）。
- **879（と 855）**：w848 の WebKit の雲の試しは、最後の 15 本のうち 5 本が落ちています（自分で数えました）。調べ手が挙げた 12-28〜12-29 の番号は 52508118656・52503816199・52494915901・52367897848・52319410328 です。
  - 条件は「本当に壊れた時だけ落ちる」ですが、この 5 本がそれに当たるかは見ていません。やり直す候補の一番目です。
- **879 の 2**：むだ帳の置き場 muda-repo が、12-18〜12-21 の拾いを 128 で止めていました（arc 9521。枠 961 で扱った件）。
- **856**：本人の iPhone での確かめは、12-17 20:10 にもまだ「残り」に入っていました（arc 6102）。その後に済んだ記録はありません。
- **897**：「昼の間に止まりが出ない」は、12-19 の札（arc 10187）に「昼はまだこれから」とあるまま、その後の記録がありません。

## 跡が無い（0）
ありません。repo で見つからなかった物は、別の言葉でも探し直しました（x-text・ihenGone・VOICE_COMMIT_OK・2.1.352・okiba・枠 8NN など）。見つからなかった物は、どれも一代目の `~/.claude` か VAIO に置く物だったので、「ここから見えない」に入れました。

## ここから見えない（11）
| 枠 | 見るファイル（一代目の ~/.claude、または VAIO） | 見る字 |
|---|---|---|
| 856 件名と実際の食い違い | job-sync.js、雲待ちの見張りの台本（kumo-wait.log を書く物）、受信箱 | 束ねた仕事の件名の `subj`・frames の組み方／clear の前に受信箱へ書く「起こせなかった」の一行 |
| 861 鈴の受け取りの遅れ | bridge-ledger.js、hooks/block-wait.js・turn-mark.js（.bak-20261217-w877 との差）、inbox-midturn.txt | 「877」「60 秒」「panel-check」「inbox-midturn」、15:17:20 の鈴が 56 秒で届いた行 |
| 871 鍵の控えの頁を開いて知らせる | VAIO の phone-gate.log、notify-topic.txt と知らせの記録 | 12-17 13:21 の「設定の控えの頁」、13:22 の「鍵の字の控えの頁（押すと開く）」 |
| 877 前面の一手を短く保つ門 | block-wait.js（.bak-20261217-w877）、turn-mark.js、inbox-midturn.txt | 「panel-check」「60 秒」「rc 2」、「inbox-midturn」 |
| 878 推しのまま残った調べを洗う | zan-pick.js（.bak-20261217-w878）、orders-open.tsv、job-stack.json | 「推しを作る」「## 推し」の拾い、「推しを作る：」の行 |
| 879 むだ帳・動かない知らせ（1 の w848 の試しは跡あり：03715c8c） | digest-make.js（.bak-20261217-w879）、pages-watch.js、inbox-watch.ps1 | 「muda-repo」、公開の配りを記録だけにした所、「🔗 新しい線」を止めた所 |
| 889 待機に入らない（頼み 1・2 は跡あり：ce2fa391・雲 50040967477 success） | tsumari-ban.js（.bak-20261217-w889）、tsumari-log.tsv・idle-wake.log・kumo-wait.log | ⑧ の「手待ちなら預けを受信箱へ一行（60分に一度）」、⑩「main の雲の検査が落ちたまま」、「frame-in より前の終わりは数えない」 |
| 892 再起動の後に見張りが止まった | kumo-wait.ps1、watch-notify.ps1、jam-watch・push-plan・hayaku-ban・idle-wake・queue-next・shadow-run・stop-steps・tsumari-ban、*.bak-20261218-892、kumo-wait.log の 12-19 朝 | Check-WatchNotifyAlive・「05:25」「06:15」、「02:55」が残っていないか、「空きを測った」「プロセスを数えた」、「N分止まっていた」 |
| 896 Claude Code の新しい版 | VAIO の ~/.local/bin/claude.exe、~/.local/share/claude/versions/、okiba.json | `claude --version` が「2.1.352」、置き場の result「もう入っている」（okiba.json の在り場所は分かりません） |
| 897 空きメモリを測る所で固まる | tsumari-ban.js、free-mem.txt、watch-notify.ps1 の 462 行あたり、watch-step.txt、*.bak-20261218-897 | 「os.freemem」、「刻<TAB>MB」の一行、「空きを読んだ」「控えが古い」 |
| 898 受信箱の見張りも同じ形に | free-mem-read.ps1、inbox-watch.ps1 の 2046 行あたり、mem-orphan.ps1、git-push.ps1 の 243 行、push-retry.ps1 の 36 行、daily-reboot.ps1 の 223 行、*.bak-20261218-898 | Get-FreeMemNote・「180」、Get-FreeMB |

## 取り消し・取りやめ（0）
ありません。

## 跡がある（39）
- 850・851・852：koushu-state の senko/snap-ring/20261229-205958.md に節がある（上の「気になる物」を見てください）
- 853：430cc117（v343）、panel.html:937〜938 の btnNarabe、reports/w853-research.md
- 854：73b4a50a、panel-view.js:529〜531 の busy854。後で替えた（枠 924・1203）
- 855：f8c9777c、w848-webkit-send.yml:27 の macos-latest（落ちの件は上に書きました）
- 857：reports/w857-research.md（1d7108d9）。帳面に貼るのはセンコの側で、貼ったかはここから見えない
- 858：1751fb99（v344）。後で外した（枠 1205・v401、panel.html:939）
- 859：8b56f3aa（v348）、panel.html:4382・4598 の yomuSend。受け手の yoshi-btn-recv.js は一代目の中
- 860：1d7108d9a・30f86bf1a（v342）、panel.html:349〜350。後で替えた（枠 885）
- 862：ffb2e114d（v345）、panel.html:4749 の ihenStable。後で替えた（875・895・924・1067/1068）
- 863：e1f093600（v347）・d24ae8347、panel.html:971〜972。後で替えた（872・873・1207・1211）
- 864：e1f093600、panel.html:4698 の askSend('kiji')
- 865：e1f093600、panel.html:973 の btnWakari・wakariIn。後で替えた（枠 1207）
- 866：c0ea52107、CLAUDE.md:51、reports/yarikata.md:168、reports/use-where-20261217.md
- 867：d8db23dee（reports/w867-research.md）。後で替えた（枠 902 で caveman を自前で入れた）
- 868：reports/w867-research.md の三つの名（決めは「入れない」のとおり）
- 869：f0fd252f2（reports/w869-research.md）。採用は 876（234a461ae）、CLAUDE.md:57
- 870：310a77dd（v346）、parts/panel/95-js-pullstate-tail.js.part:267・277。後で替えた（枠 879：03715c8c）
- 872：a469e666（v349）、reports/w872-buttons.png。後で替えた（枠 1211・v403）
- 873：7fbf0caa（v350）・2ef936fc、10-head-css.html:261、panel-check.js:2198
- 874：7fbf0caa、20-body.html:274 の #ihenList、reports/w873-ihen.png
- 875：12645c94（v355）・ce2fa391（雲 50040967477 success）、panel-view.js:393・658
- 876：234a461a・5dd34f3c、CLAUDE.md:6・57、docs/sahou-keii.md の作法60。後で替えた（枠 880）
- 880：234a461ae、CLAUDE.md:57、koushu-state の senko/digest.md:11。後で替えた（枠 948）
- 881：bec24e758・5dd34f3cf、rules-core.md:2・9、CLAUDE.md:48。後で替えた（枠 948）
- 882：69c771d58（v351）、雲 49987406288 success、reports/horidashi/20261217-0555.json。後で替えた（枠 883）
- 883：panel.html:952〜953 の btnHori、horidashi.yml は workflow_dispatch だけ、reports/w884-buttons.png
- 884：69c771d58・fd6d275ad、reports/w884-research.md、horidashi の 0603.json。後で替えた（888・911）
- 885：0516d3ad0（v352）、panel.html:3639、w885-mae/ato-*.png。後で替えた（枠 1156）
- 886：ec294de89（v353）・dac461557、reports/w886-okiba*.png、ops の #72・#76・#81 は CLOSED。後で替えた（965・998・1156）
- 887：ea6bc5780（v354）・693f2c2f0、panel.html:959〜960、tools/horidashi.js:138〜140、reports/w887-hitokoto.png
- 888：3c4cdbf4a、CLAUDE.md:58 の作法61、tools/horidashi.js:54〜57 の NOCOUNT
- 890：a9d2686bf、x-honyaku.yml:155・yt-yoyaku.yml:200、雲 50048753802 success。後で替えた（枠 937：bdd5b0041）
- 891：2a4217f53、help-count.js:20（画面を読む直しの方は一代目の中）
- 893：22b6ae11f、.githooks/pre-commit:7・14 の「枠 893」と VOICE_COMMIT_OK
- 894：22b6ae11f、reports/r1217-0616-2.md・r1217-0626-2.md・r1218-0634-2.md
- 895：3ecd136c7（v356）・0b347e4ba（v357）、panel.html:4756・4761 の ihenGone、reports/w895-ihen-a/b/c.png
- 899：koushu-ops の #85 の本文に「追記（枠 899）」、2026-12-19 に CLOSED、作ったのは枠 910

## 見ていない所
- 860〜869 の組は、雲の走りと棚を開いていません。
- 880〜889 の組は、後の枠（911・948・965・998・1156）の替えを、行と commit で確かめただけです。それらの枠の文までは全部読んでいません。

残りの番号はありません。

MARK: OWARI
