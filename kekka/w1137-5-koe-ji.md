# kekka w1137-5-koe-ji.md

2026-12-29 02:41 / machine: second

済み

漏れの数えは aomori の途中で、9 方言が終わるまで 40〜50分ほど掛かる見込みです。紙の決まりどおり、走りの印と始めた刻を書いてここで手番を閉じます。

# 枠 1137（後半・支度）：途中の返り

まだ途中です。乙（字の直し）は patch まで作りました。2 の 9 方言の漏れの数えは切り離して走らせていますが、まだ終わっていません。そのため、甲（台本）はまだ作っていません。押しも、雲の声作りも起こしていません。いつもの写し `koushu-handan` は何も変えておらず、commit もしていません。

## 走らせている物（2）
- **印**：`w1137-5-reach`（`kumo-set.ps1` で待ちに載せました。見込みの終わりは 03:36 ごろです）
- **始めた刻**：2026-12-29 02:46:44（`local-run.ps1 -Name w1137-5reach`、pid 17256）
- **終わりの印**：`C:/Users/kokoa/.claude/local-done-w1137-5reach.txt`
- **出力**：`C:/Users/kokoa/.claude/local-run-w1137-5reach.log`。方言ごとの結果は `work/out/reach-<方言>.json` に出ます。
- **回し方**：
  - 字を直した写しの html で、雲の voice-reach と同じ形で回しています（`w549-reach.js <方言> all --check --par`）。
  - 9 方言の順は aomori・bushi・hakata・kyoto・miyazaki・okinawa・osaka・std・yoji です。
  - 声の名は 6164697bf の tree から、写しの外に空のファイルで置きました（40,624本）。
  - 02:50 の時点では aomori の途中です。
- 前の枠の数え（w1137reach）は `w507-enumh.js` の「bad   }」で落ちていました。今回の写しでは、同じ読み込みが通るのを先に見てあります。

## 済んだ物
**置き場**：`C:/Users/kokoa/.claude/nidaime-jobs/w1137-5-koe-ji/work/`
- `kh/`：6164697bf の写しで、乙を当てた物です（声は外して取り、改行は LF、`core.autocrlf=false`）。
- `kou/`：6164697bf のままの写しです。甲はここに作ります。

**1. 乙（字の直し）**
- 道具は `work/apply526.js` です。
- 入れたのは 526個です（部品70 が 368・部品40 が 158）。
  - 置き換えた所は、部品で 539か所、`advice-tone-core.js` で 35か所です。
  - 数の食い違いは 0 です。
  - H616 の 2か所のうち 1か所は、長い H715 が先に直す所でした。どちらも「入れる」なので、名指しの重なりとして認めました。
- 幼児の段の値は `work/yoji4.js` で直しました（部品40 と core の両方）。
  - J278：2か所ずつ替えました。
  - J740・J750・J762：1か所ずつ替えました。
  - 古い鍵は残っていません。
- 版は v1658 にしました（data-ver・verTag・`ver.txt` の三か所）。
- 確かめた物：
  - `split-build.js build` で組み、`check koushu-handan` は ok でした。
  - `<script>` の 7塊は NG 0、`node --check advice-tone-core.js` は通りました。
  - `serifu-extract.js` で抜き直し（口調の混入 0件）、`--check` は二つとも本体と一致でした。
  - CR は、変えたファイルも patch も全部 0 です。
- patch は `work/out/otsu-v1658-ji.patch`（9,554,176 バイト・9 ファイル）です。
  - 6164697bf への `git apply --check` は通りました。
  - 台帳 `voice-used.txt` の作り直しは、声がそろってから乙と一緒に入れる分なので、まだ入っていません。

**2. 甲の道具**
- `work/mkkou.js` を用意しました。中身は次のとおりです。
  - 9 方言の結果から、声の無い名と字を集めます。
  - 名と字が合うかを `advDialVoice` で見ます。
  - 枠 773 と同じ形で書きます：json は鍵の順、二つの dial.txt は後ろへ足す、add.json は `voice-plan/w1137e-add.json` と `reports/w1137e-koe-add.json`。前の行は消しません。
  - 読みの見張りも出します。say() の後に麻雀の言葉の漢字や一字の見張りの字（槓 引 攻 戦 守 押）が残る物を `out/kou-yomi-risk.tsv` に出します。
- 読みの関門（`voice-yomi-gate.js`）は雲の VOICEVOX のカナが要るので、手元では回せません。この見張りで代わりに拾います。

## 段ごとの分
| 段 | 刻 | 分 |
|---|---|---|
| 門・前の返りと表を読む | 02:41〜02:44 | 約3分 |
| 写しを作る・526個と幼児の 4個を当てる・版 | 02:44〜02:45 | 約2分 |
| 組み・構文・台詞の抜き直し・乙の patch | 02:45〜02:46 | 約1分 |
| 漏れの数えを切り離して走らせる | 02:46 | — |
| 甲の道具・二つ目の写し・patch の当て見 | 02:47〜02:50 | 約3分 |

## 門
- `core.hooksPath` は `.githooks` でした。
- いつもの写しは変えていないので、commit の門・pre-commit・push-mine はまだ走らせていません。
- 仕事の置き場では、上の node --check・split-build check・serifu-extract --check が全部通りました。

## 残り4件
1. `local-done-w1137-5reach.txt` を見て、9 方言の声の無い名の数を読む。
2. `node mkkou.js kou kh` で甲を作る。読みの見張りに掛かった物を先に直し、甲の patch（または束）を置く。
3. 当てる順（甲→声作り→乙＋台帳）と、当てた後の印（sha256）を書く。
4. 作る声の本数と、見込みの大きさを出す。

MARK: TOCHUU
