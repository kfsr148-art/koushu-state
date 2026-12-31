# kekka 2026-koe-zenbu.md

2026-12-31 22:23 / machine: second

済み

push-mine.ps1 has started the push and the pre-push checks are running; it was moved to the background. I'll continue once it reports.

# 紙 2026：三つ目の耳打ちの声を main へ全部入れた。公開の頁ではまだ鳴らない（途中）

v1668 は main へ押せました。ただ、公開の頁で新しい声が取れたのは見ていません。見張りが声の倉の配信を起こす一手を断ったためで、紙の決めに従ってこの紙は `MARK: TOCHUU` で返します。

**本人に訊く一行：声の倉（koushu-voice）の配信 `deploy.yml` を起こしてよいですか。それとも定時の回（20 分ごと）を待ちますか。**

## した事
1. **枝を今の main に合わせた**：今の origin/main（v1667）に、枝の v1668 の commit（4f3d4ec7d）を一つだけ当てました。
   - 紙 1974・1977 の写し（68d0bc9de・f4e022ddc）は、main の 52595d413・918b50dce と差分が同じでした。`git cherry` が「-」を出したので、重なりは落ちています。
   - ぶつかりは無し。版は main の次の **v1668** です（`data-ver`・`verTag`・`ver.txt` の三箇所が同じ）。
   - 書いた物：`w1979-mimi3/README.md` に紙 2026 の節を足し、`out/*.json` は数え直しの結果で更新しました。
2. **合わせた後の字で数え直した**：
   - 声の無い名 **0**：足す 4,103 行の声の名 7,159 本は、木にも台帳 `voice-used.txt` にも全部在りました。
   - 読み違い **0**：6,997 名を見ました。
   - 場面の付かない手 **0**：27 場面の見本 51 手。3,213 組で文の出ない組も 0 です。
   - 表 9,304 行の食い違いは 0。`hyou.js --check` は部品の行と同じでした。`pack-site.js --make-manifest` は 56,202 本で、差はありません。
   - `kazoe.js --check` だけは「違う」と出ました。訳は手元の改行が CRLF になっていた事だけで、数え直しは commit した `hazusu.tsv` と一字も違いません（外す行 2）。
3. **荷の実の大きさ**（`tameshi.js ni`・pack-site.js と同じ数え方・HEAD の木の blob 83,469 本を一本ずつ測った）：
   - 声の倉 **997.8MiB**。上限 1,024MiB まで 26.2MiB 残るので、越えていません。
   - 本体の倉は 119.0MiB です。
4. **押した**：push-mine.ps1 で押した commit は **e83203285**（main へ）。
   - 雲の「自動検査と配信」（run 52974339515）は、最後に見た時はまだ走っていました。終わった段は全部緑で、check（本体）・パネル B・声の漏れの 6 方言が残っています。
   - **公開の頁は見ていない**：新しい声三つ（advy-0000d194・advy-6d8a8feb・advy-fff2bb71）は、まだ 404 です。
     - 声の倉の配信 `deploy.yml` を起こす `gh workflow run deploy.yml -R kfsr148-art/koushu-voice --ref main` は、見張り block-wait.js に二度断られました。二度目は `KUMO_MARK=… KUMO_SUBJ=… KUMO_SHA=…` の前置きを付けた形です。出た字は「弾きました（待つための命令：台帳に載せない雲の走り（gh workflow run は kumo-set と同じ命令で））」。
     - 決めに従って、別の形では試していません。止まりは `tomari.js` に控えました（種：権限）。
     - 定時の配信は、今日は最後が 08:00（UTC）の回でした。

## 通した門と結果
- `core.hooksPath` は `.githooks` でした。
- `node --check`：check.js・w1832-mimi/hyou.js・w1979-mimi3 の js 三つ、全部通りました。
- `split-build.js check koushu-handan`：通りました（ok）。
- `serifu-extract.js --check`：本体と一致しました。
- commit の pre-commit：通りました。
- push-mine.ps1 の段は全部通りました：kakari の確かめ（ok）、取り込みの rebase、secret-gate（秘密の字 0）、pre-push（構文 NG 0・部品一致・台詞一致・声の名の不足 0）。
- 雲の検査：走り中です（終わった段は緑）。
- stable の印には触っていません。

## 残り
1. 声の倉の配信を起こす（本人のヨシか、定時の回）。
2. 雲の検査の緑を見届ける。
3. 公開の頁で新しい声三つが鳴る形（m4a）で返るのを見る。

確かめ：git grep -c advy-0000d194 e83203285 -- voice-used.txt
出るはず：voice-used.txt:1
MARK: TOCHUU
