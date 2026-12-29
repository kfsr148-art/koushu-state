# kekka w1137-7-koe-ji.md

2026-12-29 12:08 / machine: second

済み

# 枠 1137-7 の答え：残り六つの方言の数えを切り離して走らせました（終わりの見込みは 13:41）

## 1. 写しと乙の patch、v1658 との重なり
- **写しは残っています。** 置き場は `C:/Users/kokoa/.claude/nidaime-jobs/w1137-5-koe-ji/work/` です。
  - `kh` と `kou` は、どちらも HEAD が 6164697bf で、`core.autocrlf=false` です。
  - `kh` で変わっているのは、乙で直した 9 ファイルだけです。
- **乙の patch も残っています。** `out/otsu-v1658-ji.patch`（9,554,176 バイト・9 ファイル）です。
- **CR は 0 です。** patch と、kh で変わったファイルを合わせた 17 ファイルを `crcount.js` で数えました。
- **main の今：** fetch すると、origin/main は `e0dd59f88` で、ver.txt は 1658 でした。
- **土台（6164697bf）から main までに、三つのファイルで変わった所：**
  - `40-advice-text.js.part`：変わった行はありません。
  - `advice-tone-core.js`：変わった行はありません。
  - `70-tone-judge-facts.js.part`：526 行目・2025〜2026 行目・2377 行目の 4 行が変わっています。
- **乙の変わりとの重なり：** kh の部品 70 の変わりは 63 か所です。その行の範囲を突き合わせると、上の 4 行と重なる所は **0** でした。
  - 念のため、別に作った index に origin/main を読み、乙の patch のうち 40・70・core の三つだけを `git apply --cached --check` で当てて見ました。rc=0 で通りました。いつもの写しの作業木と index には触っていません。
- 重なりが無いので、**土台は 6164697bf のまま**数えています。
- 紙の三つの外ですが、部品 10 と 20 は main でも乙でも変わっています。この二つは突き合わせていません。

## 2. 走らせた物
- **台本：** `nidaime-jobs/w1137-7-koe-ji/work/reach6.sh` です。
  - 前の `reach9.sh` の写しで、変えたのは頭の書き込み 1 行と、方言の並びを `kyoto miyazaki okinawa osaka std yoji` にした所だけです。
  - 写し・声の名の置き方・`w549-reach.js <方言> all --check --par`・結果の置き場（`w1137-5-koe-ji/work/out/reach-<方言>.json`）は前と同じです。
  - 済んだ aomori・bushi・hakata の json は数え直さず、そのまま残しています。
- **起こし方：** `local-run.ps1 -Name w1137-7reach -Minutes 95` で起こし（pid 15624）、続けて `kumo-set.ps1 -State waiting` で待ちに載せました。返りは `waiting w1137-7-reach` です。
  - 起こす前に、95 分の見込みで再起動の窓（`reboot-soon.js`）に掛からないのを見ました（rc=0）。
- 起こした後、ログの頭に `== start 12:11:19` が出たのを見ました。

## 3. 走りの印・刻
- **走りの印：** `w1137-7-reach`
- **始めた刻：** 2026-12-29 12:11:19
- **終わりの見込み：** 13:41（1 方言で約 14 分 × 6）
- **終わりの印：** `C:/Users/kokoa/.claude/local-done-w1137-7reach.txt`
- **出力：** `C:/Users/kokoa/.claude/local-run-w1137-7reach.log`

終わるのは待たずに返します。

## していないこと
- 押し・雲の声作り・甲を作ること（`mkkou.js`）は、していません。
- いつもの写し `koushu-handan` の部品は変えていません。commit も push もしていません。したがって commit の hash はありません。
- 版は、main が今 v1658 です。乙の写しも v1658 のままです。

## 門の結果
- (1) `core.hooksPath` は `.githooks` でした。
- (2)〜(4)（`node --check`・`split-build.js check`・`serifu-extract.js --check`・pre-commit・push-mine.ps1）は、直しも commit も push もしていないので走らせていません。走らせた `reach6.sh` は `bash -n` で構文を見て、通りました。

MARK: TOCHUU
