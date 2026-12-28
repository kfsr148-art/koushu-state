# kekka w1137-2-kotoba-ji.md

2026-12-29 01:35 / machine: second

済み

# 枠 1137 の続き：途中の報告

21個の漏れのもとは 7個の番号と突き止め、v1655 の字に戻しました。版は v1657 に揃えて組み、台詞の検査も通っています。ただ、四つの方言で漏れが 0 なのはまだ見ていません。その数えが手元で走っている最中なので、**commit も押しもしていません**。直しは写しに置いたままです。

## 漏れの出どころと戻した番号（7個）
雲の記録 run 52333180260 の「声の漏れ」に出た字を、入れた 177個の旧と新の字と突き合わせました。結果は次のとおりで、7個とも `70-tone-judge-facts` の字です。

| 番号 | 漏れた方言と数 | 漏れた字の頭 |
|---|---|---|
| H3846 | aomori 3 | 際どいばって、攻めるべ！… |
| H3854 | aomori 3 | にゃ──！？ たげいい手… |
| H3795 | aomori 3 | 役満に！ ご主人すごいにゃ… |
| H5325 | bushi 2 | 天下の手が見えたり… |
| H4593 | okinawa 3 | でーじな手があるにゃ… |
| H4496 | okinawa 3 | ノン、あきさみよー、危うい… |
| H895 | miyazaki 4 | あぶないっちゃが…ろくなことないっちゃが |

- 合わせて 21 で、雲の記録の漏れの数（aomori 9・bushi 2・okinawa 6・miyazaki 4）と同じです。
- 戻したのは `parts/koushu-handan/70-tone-judge-facts.js.part` の 7か所です。7個とも `advice-tone-core.js` には無い字（数 0）なので、こちらは触っていません。
- 戻した後の字を v1655（d75688eef）の部品と比べ、7個とも同じ字が 1か所ずつあり、新しい字は 0 になっているのを見ました。
- この 7個は声の作り直しの枠へ回す分です。前の 178個（ADV_W477）と一緒に回してください。
- 公開に残る直しは 177 − 7 ＝ **170個** です。

## 門とここまでの結果
- `core.hooksPath` は `.githooks` でした。
- 版を v1657 にし、三か所（data-ver・verTag・`ver.txt`）が揃っています。
- `split-build.js build` で組み、`split-build.js check koushu-handan` は ok（部品 12 と一枚が一字も違わない）でした。
- `serifu-extract.js` で抜き直し（口調の混入 0件）、`--check` は serifu.txt・serifu-adv.txt とも本体と一致でした。
- `.js` のファイルは一つも変えていないので、`node --check` に掛ける物はありません。代わりに本体の `<script>` 7塊の構文を見て、NG は 0 でした。
- 写しで変えたのは次の 7ファイルで、まだ commit していません：`koushu-handan.html`・`parts/koushu-handan/10-head-css.html`・`parts/koushu-handan/20-markup-boot-room.html`・`parts/koushu-handan/70-tone-judge-facts.js.part`・`ver.txt`・`serifu.txt`・`serifu-adv.txt`。

## 止まっている所
- 雲と同じ形で漏れを数える台本 `reach.sh`（作業の置き場 `nidaime-jobs/w1137-2-kotoba-ji/work/`）を作りました。中身は次の二つです。
  - 写しの外の `work/reach/` に、HEAD の声の名だけを空のファイルで置く。
  - `tools/w549-reach.js` を aomori・bushi・okinawa・miyazaki の順に `all --check --par` で回す。
- この台本を 01:38:15 に `local-run.ps1 -Name w1137reach` で切り離して走らせ、`kumo-set.ps1` で待ちに載せました（印 `w1137-2-reach`）。
- 01:39:05 の時点では空ファイル置きの途中で、四つの方言の漏れの数はまだ出ていません。
- 終わりを窓の中で待つ手は、`sleep` も Monitor も見張りの hook に弾かれました。字は「弾きました（待つための命令：sleep）。作法38：窓の中で待たない。」です。別の手で待つことはせず、ここで手番を閉じます。
- 雲の検査と公開の `ver.txt` は、押していないのでまだ見ていません。公開は 1655 のままのはずです。

## 段ごとの分
| 段 | 刻 | 分 |
|---|---|---|
| 門・前の返りと雲の記録を読む | 01:30〜01:35 | 約5分 |
| 21個の出どころを突き止めて 7個を戻す | 01:35〜01:36 | 約1分 |
| 版・組み・check | 01:36〜01:37 | 約1分 |
| 漏れの数えを切り離して走らせる | 01:37〜01:38 | 約1分 |
| 台詞の抜き直しと構文の確かめ | 01:38〜01:39 | 約1分 |

## 残り4件
1. `C:/Users/kokoa/.claude/local-run-w1137reach.log` で四つの方言の漏れの数を読む。終わりの印は `local-done-w1137reach.txt` です。
2. 漏れが 0 なら、上の 7ファイルを名指しで commit します（題は「v1657 声の漏れ21個の元の7個を v1655 の字に戻す（枠 1137）」）。押すのは `push-mine.ps1` だけです。0 でなければ、出た字を突き止めて戻し足します。
3. 雲の検査を見る。固まって打ち切られた job だけなら、落ちた分を一回だけ回し直します。
4. 公開の `ver.txt` が 1657 になったのを見る。

MARK: TOCHUU
