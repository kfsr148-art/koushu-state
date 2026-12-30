# kekka 1964-koe-oshi.md

2026-12-31 04:02 / machine: second

済み

紙 1964 のする事 1〜4 は済みました。辞書を合わせて main へ押し、声の走り（走り 52820084187）を起こしてあります。走りは窓の中で待っておらず、片 2 が残るので終わりは途中にしています。

## 1. 辞書を合わせた
- 502ebbfaa を作業場（`wt/1`・枝 `nidaime/w1964-koe-oshi`）へ cherry-pick しました。ぶつかったのは `voice-user-dict.json` だけで、ほかの 5 つ（`voice-plan/dial.txt`・`voice-plan/w1953-1.txt`・`w1953-2.txt`・`w1953-koe/README.md`・`w1953-koe/wari.js`）はそのまま入りました。
- 合わせ方は、紙 1953 の 166 語を並びのまま置き、その後ろに main にしか無い 16 語（紙 1954）を足しました。
  - main 93 語 ＋ 紙 1953 の 166 語 → 182 語です。
  - 二度出る語は 0 です。main の側・紙 1953 の側とも、欠けた語は 0、読みが変わった語も 0 です。
  - 両方に在って中身が違ったのは「マッシャロ」と「ヂャス」の 2 語だけでした。
    - マッシャロ：一つにまとめ、訳の字は紙 1947 と紙 1954 の両方を残しました。
    - ヂャス：priority 10 が付いた紙 1953 の側を取りました。
  - シュクジョ・キズツク・マツトは紙 1954 の側にしか無く、それぞれ 1 回ずつ入っています。
- 版は上げていません（声の台本と辞書だけ）。
- 合わせるのに使った小さな台本は作業場の外（`~/.claude/nidaime-jobs/1964-koe-oshi/tmp/`）に置き、commit には入れていません。

## 2. 確かめと押し
- `node w1953-koe/wari.js --check` は終了 0 でした。出た字は「台本 6999本・片 3500／3499・dial.txt に在る 3500／0・二度出る名 0・違い 0」です。
- 押し：`push-mine.ps1 -Repo wt/1` を切り離しで起こしました。
  - 出た字は「secret-gate：秘密の字と形は見つからない」「c916a3916..17f009ee4 HEAD -> main」「git push の終了コード 0」です。
  - 押した後の commit は **17f009ee41a07e90634a2d3c0c3b09b49f86e312** です。
- fetch した後、`merge-base --is-ancestor` で origin/main に入っているのを確かめました。

## 3. 02:16 の走りで無い 63 本
- 02:16 の走りは 52799600619（印 w1954-koe）です。関門で外れたのは 63 本、押した声は 179 本でした。
  - 走りの終わりは失敗（終了 1）でした。記録には「nothing added to commit」と出ています。
- 走りの出し物（カナの表 242 行）を手元の読みの関門にもう一度掛けると、同じ 63 本が出ました（合う 179／違い 63）。
- 63 本の名は `tmp/names63.txt` にあり、全部 `dial.txt` に在ります。
- 当たり具合：
  - 62 本は、紙 1953 で足した語（シュツジン・セッシャ・ギョリン・トキョウソウ・チャシャク・セメルッチャガ など）が字に当たります。
  - 残りの 1 本（advy-728a8ef1・イーシャンテンヂャス）は、priority 10 に替えたヂャスが当たります。
  - どの語も当たらない本は 0 です。
- これは字に語が含まれるかを見ただけで、正しく読まれるかどうかは今の走りの読みの関門で分かります。
- 一本ごとの表は `tmp/hit63.tsv` です。

## 4. 声の走りを起こした
- 起こす前に、voice-m4a・job.yml とも走っている物が 0 なのを見ました。
- `kumo-run.ps1 -Workflow voice-m4a.yml -Mark w1964 -Field kind=dial -Sha 17f009ee4` で起こしました。
  - **走りの番号は 52820084187**、題は「声をm4aで作る（印 w1964）」で、17f009ee4 の上で動いています。
  - 片 1 の 3,500 本と、無い 63 本が入ります。
- 雲待ちへの登録は kumo-run.ps1 が同じ命令の中でしますが、道具の時間切れ（50 秒）で裏に回りました。終わったかどうかは見ていません。
- **片 2（3,499 本）の起こし方**：
  1. 片 1 の声が `voice/` に入ったのを見る。
  2. 作業場で `node w1953-koe/wari.js --add 2` を打ち、片 2 を `dial.txt` の末に足す。
  3. `node w1953-koe/wari.js --check` が違い 0 になるのを見る。
  4. commit して `push-mine.ps1` で押す。
  5. `kumo-run.ps1 -Workflow voice-m4a.yml -Mark w1964-2 -Field kind=dial -Sha <押した commit>` で起こす。

## 関門
| 関門 | 結果 |
|---|---|
| `core.hooksPath` | `.githooks` |
| `node --check w1953-koe/wari.js`（変えた .js はこれだけ） | 通った |
| `split-build.js check` | parts を触っていないので要らない（pre-commit の中で koushu-handan・panel の繋ぎは一字も違わず ok） |
| `serifu-extract.js --check` | 台詞を触っていないので要らない |
| pre-commit を通した commit | 通った |
| `push-mine.ps1`（secret-gate・pre-push） | 通った |

- 守る事から外れた所が一つあります：書き込みの git の `git fetch` に `timeout 10` を付けてしまいました。fetch はそのまま済みました。
- 無駄（関門で外れて作り直した本）：今の走りの分はまだ出ていません。前の走り 52799600619 の分は 63 本です。

残り：
1. 走り 52820084187 の結果を見て、63 本が関門を通ったかを数える。
2. 片 2 の 3,499 本を上の手順で起こす。
3. kumo-run の雲待ちの登録が済んだかを見る。

MARK: TOCHUU

kumo-run.ps1 は終了 3 で終わりました。走り 52820084187 は起きて動いていますが、雲待ちの台帳には載っていません。

出た字は二行です。

```
https://github.com/kfsr148-art/koushu-handan/actions/runs/52820084187
走りが拾えないので台帳を書かなかった：w1964
```

走り 52820084187（印 w1964・kind=dial・17f009ee4 の上）は、起こした直後に `gh run view` で in_progress なのを見ました。台帳に載っていないので、終わっても常駐は窓を起こしません。

kumo-set.ps1 を手で打って登録をやり直すことはしていません。同じ事を別の道で試し直さない決まりがあるためです。台帳に載せたい時は、本人に次の一行を打ってもらうか、打ってよいと一言もらえば窓が打ちます。

```
powershell -NoProfile -ExecutionPolicy Bypass -File C:\Users\kokoa\.claude\kumo-set.ps1 -State waiting -Mark w1964 -Workflow voice-m4a.yml -Sha 17f009ee41a07e90634a2d3c0c3b09b49f86e312 -Subj '紙1964 耳打ち片1と残り63本の声' -Next '片1が voice/ に入ったら wari.js --add 2 で片2を足して押し、kind=dial で起こし直す'
```

残り3件
1. 走り 52820084187 の結果を見て、63 本が読みの関門を通ったかを数える（台帳に載っていないので、終わっても知らせは来ません）。
2. 片 2 の 3,499 本を `wari.js --add 2` → `--check` → commit → `push-mine.ps1` → `kumo-run.ps1 -Mark w1964-2 -Field kind=dial` の順で起こす。
3. 雲待ちの台帳に w1964 を載せる（上の一行・人手待ち）。

MARK: TOCHUU
